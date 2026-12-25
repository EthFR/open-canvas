  ;; Function 800
  (func $fn_800 (type 3) (param i32 i32) (result i32)
    i32.const 51520
    local.get 1
    call $fn_441
    local.tee 1
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      i32.const -2
      return
    end
    local.get 0
    local.get 1
    i32.const 29
    i32.le_u
    if (result i32)  ;; label = @1
      i64.const 1
      local.get 1
      i64.extend_i32_u
      i64.shl
      i32.wrap_i64
    else
      local.get 1
      i32.const 2
      i32.shl
      i32.const 52072
      i32.add
      i32.load
    end
    call $fn_795)
  ;; Function 801
  (func $fn_801 (type 4) (param i32) (result i32)
    local.get 0
    i32.const 48
    i32.sub
    i32.const 10
    i32.lt_u
    local.get 0
    i32.const 65
    i32.sub
    i32.const 26
    i32.lt_u
    i32.or
    local.get 0
    i32.const 97
    i32.sub
    i32.const 26
    i32.lt_u
    i32.or
    local.get 0
    i32.const 95
    i32.eq
    i32.or)
  ;; Function 802
  (func $fn_802 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    i32.load
    local.tee 2
    i32.const 131070
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.const 8320
      i32.const 0
      call $fn_52
      i32.const -1
      return
    end
    block  ;; label = @1
      local.get 2
      i32.const 1
      i32.shr_u
      local.tee 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 3
        i32.const -1
        call $fn_189
        drop
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.tee 4
      i32.const 4
      i32.sub
      i32.load
      local.tee 2
      i32.const -1
      i32.eq
      if  ;; label = @2
        local.get 4
        i32.const 8
        i32.sub
        i32.load
        local.set 2
      end
      local.get 0
      i32.load offset=48
      local.set 4
      local.get 2
      i32.const 65535
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 37
        i32.const 36
        local.get 4
        select
        local.get 3
        call $fn_567
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.get 1
          i32.load
          i32.ge_s
          br_if 2 (;@1;)
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          local.tee 3
          local.get 1
          i32.load offset=8
          i32.add
          i32.load16_u
          call $via_QTS_bjson_encode_26
          local.get 0
          i32.const -1
          local.get 1
          i32.load offset=8
          local.get 3
          i32.add
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 3
          local.get 3
          i32.const -2
          i32.eq
          select
          i32.const 65535
          i32.and
          call $via_QTS_bjson_encode_26
          local.get 2
          i32.const 2
          i32.add
          local.set 2
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      i32.const 39
      i32.const 38
      local.get 4
      select
      local.get 3
      call $fn_567
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.get 1
        i32.load
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        local.get 2
        i32.const 2
        i32.shl
        local.tee 3
        local.get 1
        i32.load offset=8
        i32.add
        i32.load
        call $fn_190
        drop
        local.get 0
        local.get 1
        i32.load offset=8
        local.get 3
        i32.add
        i32.load offset=4
        i32.const 1
        i32.sub
        call $fn_190
        drop
        local.get 2
        i32.const 2
        i32.add
        local.set 2
        br 0 (;@2;)
      end
      unreachable
    end
    i32.const 0)
  ;; Function 803
  (func $fn_803 (type 1) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load
        i32.load8_u
        i32.const 91
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          call $fn_571
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        local.get 1
        local.get 2
        i32.const 1
        call $fn_357
        local.tee 2
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        i32.const 1073741823
        i32.gt_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=76
        local.set 3
        local.get 1
        i64.const 0
        i64.store offset=20 align=4
        local.get 1
        i32.const 42
        i32.store offset=16
        local.get 1
        local.get 3
        i32.store offset=12
        local.get 1
        i32.const 0
        i32.store offset=8
        local.get 1
        i64.const 0
        i64.store align=4
        local.get 1
        i64.const 0
        i64.store offset=28 align=4
        local.get 0
        i32.load offset=48
        if  ;; label = @3
          local.get 2
          local.get 0
          i32.load offset=40
          call $fn_165
          local.set 2
        end
        local.get 1
        local.get 2
        local.get 2
        call $fn_442
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        call $fn_121
      end
      i32.const -1
      return
    end
    i32.const 0)
  ;; Function 804
  (func $fn_804 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=16
    local.set 4
    local.get 2
    local.get 0
    i32.load offset=12
    local.tee 3
    i32.store offset=52
    local.get 2
    i32.const 0
    i32.store offset=48
    local.get 2
    i64.const 0
    i64.store offset=40 align=4
    local.get 2
    local.get 3
    i32.store offset=72
    local.get 2
    i32.const 0
    i32.store offset=68
    local.get 2
    i64.const 0
    i64.store offset=60 align=4
    local.get 2
    local.get 3
    i32.store offset=32
    local.get 2
    i32.const 0
    i32.store offset=28
    local.get 2
    i64.const 0
    i64.store offset=20 align=4
    local.get 2
    local.get 3
    i32.store offset=12
    local.get 2
    i32.const 0
    i32.store offset=8
    local.get 2
    i64.const 0
    i64.store align=4
    local.get 2
    local.get 4
    i32.const 84
    local.get 4
    select
    local.tee 3
    i32.store offset=56
    local.get 2
    local.get 3
    i32.store offset=76
    local.get 2
    local.get 3
    i32.store offset=36
    local.get 2
    local.get 3
    i32.store offset=16
    local.get 2
    i32.const 40
    i32.add
    local.tee 4
    i32.const 4
    i32.const 1
    local.get 1
    select
    call $fn_356
    local.set 3
    local.get 2
    i32.load offset=48
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          br_if 0 (;@3;)
          local.get 2
          i32.const 60
          i32.add
          local.get 9
          local.get 2
          i32.load offset=40
          local.get 0
          i32.load offset=8
          local.get 0
          i32.load
          i32.const 1
          call $fn_258
          br_if 1 (;@2;)
          local.get 4
          call $fn_259
          local.get 2
          i32.load offset=48
          local.set 9
          br_if 0 (;@3;)
          local.get 2
          local.get 9
          local.get 2
          i32.load offset=40
          local.get 0
          i32.load offset=8
          local.get 0
          i32.load
          i32.const 1
          call $fn_258
          br_if 0 (;@3;)
          i32.const 2136624
          local.set 11
          i32.const 65
          local.set 7
          i32.const 26
          local.set 12
          local.get 2
          i32.load offset=68
          local.set 13
          local.get 2
          i32.load offset=60
          local.set 14
          i32.const -1
          local.set 4
          i32.const -1
          local.set 8
          block  ;; label = @4
            loop  ;; label = @5
              local.get 10
              local.get 14
              i32.lt_u
              if  ;; label = @6
                local.get 13
                local.get 10
                i32.const 2
                i32.shl
                i32.add
                local.tee 3
                i32.load
                local.tee 5
                local.get 3
                i32.load offset=4
                local.tee 3
                local.get 3
                local.get 5
                i32.lt_u
                select
                local.set 15
                loop  ;; label = @7
                  local.get 5
                  local.get 15
                  i32.ne
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 5
                      local.get 7
                      local.get 12
                      i32.add
                      i32.lt_u
                      local.get 5
                      local.get 7
                      i32.ge_u
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 6
                        i32.const 1
                        i32.add
                        local.tee 6
                        i32.const 378
                        i32.ge_u
                        br_if 6 (;@4;)
                        local.get 6
                        i32.const 2
                        i32.shl
                        i32.load offset=40144
                        local.tee 11
                        i32.const 15
                        i32.shr_u
                        local.set 7
                        local.get 11
                        i32.const 8
                        i32.shr_u
                        i32.const 127
                        i32.and
                        local.set 12
                        br 1 (;@9;)
                      end
                    end
                    local.get 5
                    local.get 6
                    local.get 11
                    local.get 1
                    call $fn_798
                    local.set 3
                    block  ;; label = @9
                      local.get 4
                      i32.const -1
                      i32.ne
                      if  ;; label = @10
                        local.get 3
                        local.get 8
                        i32.eq
                        if  ;; label = @11
                          local.get 8
                          local.set 3
                          br 2 (;@9;)
                        end
                        local.get 2
                        i32.const 20
                        i32.add
                        local.get 4
                        local.get 8
                        call $fn_112
                        drop
                      end
                      local.get 3
                      local.set 4
                    end
                    local.get 5
                    i32.const 1
                    i32.add
                    local.set 5
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 8
                    br 1 (;@7;)
                  end
                end
                local.get 10
                i32.const 2
                i32.add
                local.set 10
                br 1 (;@5;)
              end
            end
            block  ;; label = @5
              local.get 4
              i32.const -1
              i32.eq
              if  ;; label = @6
                local.get 2
                i32.load offset=28
                local.set 5
                br 1 (;@5;)
              end
              local.get 2
              i32.const 20
              i32.add
              local.get 4
              local.get 8
              call $fn_112
              local.get 2
              i32.load offset=28
              local.set 5
              br_if 3 (;@2;)
            end
            i32.const 0
            local.set 7
            local.get 5
            local.get 2
            i32.load offset=20
            local.tee 1
            i32.const 2
            i32.div_s
            i32.const 8
            i32.const 85
            i32.const 0
            call $fn_217
            i32.const 0
            local.set 3
            loop  ;; label = @5
              local.get 1
              local.get 7
              i32.le_u
              i32.eqz
              if  ;; label = @6
                local.get 5
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                local.tee 4
                i32.load
                local.set 8
                local.get 4
                i32.load offset=4
                local.set 6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    i32.const 2
                    i32.add
                    local.tee 7
                    local.get 1
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 4
                    i32.load
                    local.get 6
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 4
                    i32.load offset=4
                    local.tee 4
                    local.get 6
                    local.get 4
                    local.get 6
                    i32.gt_u
                    select
                    local.set 6
                    br 1 (;@7;)
                  end
                end
                local.get 5
                local.get 3
                i32.const 2
                i32.shl
                i32.add
                local.tee 4
                local.get 6
                i32.store offset=4
                local.get 4
                local.get 8
                i32.store
                local.get 3
                i32.const 2
                i32.add
                local.set 3
                br 1 (;@5;)
              end
            end
            i32.const 0
            local.set 6
            local.get 0
            i32.const 0
            i32.store
            local.get 0
            local.get 5
            local.get 3
            local.get 2
            i32.load offset=8
            local.tee 0
            local.get 2
            i32.load
            i32.const 0
            call $fn_258
            br_if 2 (;@2;)
            local.get 2
            i32.load offset=72
            local.get 13
            i32.const 0
            local.get 2
            i32.load offset=76
            call_indirect (type 1)
            drop
            local.get 2
            i32.load offset=52
            local.get 9
            i32.const 0
            local.get 2
            i32.load offset=56
            call_indirect (type 1)
            drop
            local.get 2
            i32.load offset=32
            local.get 5
            i32.const 0
            local.get 2
            i32.load offset=36
            call_indirect (type 1)
            drop
            local.get 2
            i32.load offset=12
            local.get 0
            i32.const 0
            local.get 2
            i32.load offset=16
            call_indirect (type 1)
            drop
            br 3 (;@1;)
          end
          i32.const 23173
          i32.const 18591
          i32.const 699
          i32.const 14110
          call $host_b
          unreachable
        end
      end
      local.get 2
      i32.load offset=72
      local.get 2
      i32.load offset=68
      i32.const 0
      local.get 2
      i32.load offset=76
      call_indirect (type 1)
      drop
      local.get 2
      i32.load offset=52
      local.get 9
      i32.const 0
      local.get 2
      i32.load offset=56
      call_indirect (type 1)
      drop
      local.get 2
      i32.load offset=32
      local.get 5
      i32.const 0
      local.get 2
      i32.load offset=36
      call_indirect (type 1)
      drop
      local.get 2
      i32.load offset=12
      local.get 2
      i32.load offset=8
      i32.const 0
      local.get 2
      i32.load offset=16
      call_indirect (type 1)
      drop
      i32.const -1
      local.set 6
    end
    local.get 2
    i32.const 80
    i32.add
    global.set 0
    local.get 6)
  ;; Function 805
  (func $fn_805 (type 19) (param i32 i32 i32 i32)
    local.get 0
    local.get 1
    call $fn_21
    local.get 0
    i32.const 0
    call $fn_21
    local.get 0
    local.get 2
    call $fn_190
    drop
    local.get 0
    local.get 3
    local.get 0
    i32.load offset=4
    i32.sub
    i32.const 4
    i32.sub
    call $fn_190
    drop)
  ;; Function 806
  (func $fn_806 (type 6) (param i32 i32 i32)
    local.get 0
    local.get 1
    call $fn_21
    local.get 0
    local.get 2
    local.get 0
    i32.load offset=4
    i32.sub
    i32.const 4
    i32.sub
    call $fn_190
    drop)
  ;; Function 807
  (func $fn_807 (type 0) (param i32 i32)
    (local i32)
    local.get 0
    i32.load offset=48
    local.set 2
    local.get 1
    i32.const 65535
    i32.le_s
    if  ;; label = @1
      local.get 0
      i32.const 2
      i32.const 1
      local.get 2
      select
      local.get 1
      call $fn_567
      return
    end
    local.get 0
    i32.const 4
    i32.const 3
    local.get 2
    select
    local.get 1
    call $fn_189
    drop)
  ;; Function 808
  (func $fn_808 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=20
            local.tee 3
            i32.eqz
            if  ;; label = @5
              i32.const -1
              local.set 2
              local.get 0
              local.get 1
              call $fn_802
              i32.eqz
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 0
            i32.load offset=76
            i32.load offset=16
            local.tee 2
            i32.const 16
            i32.add
            i32.const 0
            local.get 3
            i32.const 2
            i32.shl
            local.get 2
            i32.load offset=8
            call_indirect (type 1)
            local.tee 7
            i32.eqz
            br_if 2 (;@2;)
            local.get 1
            i32.load offset=24
            local.set 8
            loop  ;; label = @5
              local.get 5
              local.get 8
              i32.eq
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load offset=32
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                local.set 2
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    local.get 2
                    i32.load
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1
                    local.set 6
                    local.get 2
                    i32.load offset=8
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 7
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 2
                    i32.store
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    local.set 6
                    br 1 (;@7;)
                  end
                end
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                br 1 (;@5;)
              end
            end
            local.get 4
            local.get 1
            i32.load offset=20
            i32.gt_u
            br_if 3 (;@1;)
            i32.const 0
            local.set 5
            local.get 7
            local.get 4
            i32.const 4
            i32.const 83
            i32.const 0
            call $fn_217
            local.get 4
            i32.const 0
            local.get 4
            i32.const 0
            i32.gt_s
            select
            local.set 10
            i32.const -1
            local.set 3
            local.get 4
            i32.const 1
            i32.sub
            local.set 11
            loop  ;; label = @5
              local.get 5
              local.get 10
              i32.ne
              if  ;; label = @6
                local.get 7
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.set 8
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load
                    local.get 5
                    local.get 11
                    i32.ne
                    i32.or
                    br_if 0 (;@8;)
                    i32.const 1
                    local.set 9
                    i32.const 0
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.set 9
                  local.get 0
                  i32.const 15
                  i32.const 0
                  call $fn_189
                end
                local.set 4
                local.get 8
                i32.const 12
                i32.add
                local.set 12
                i32.const 0
                local.set 2
                loop  ;; label = @7
                  local.get 2
                  local.get 8
                  i32.load offset=8
                  i32.ge_u
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    local.get 12
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    call $fn_807
                    local.get 2
                    i32.const 1
                    i32.add
                    local.set 2
                    br 1 (;@7;)
                  end
                end
                local.get 9
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.const 13
                  local.get 3
                  call $fn_189
                  local.set 3
                  local.get 0
                  i32.load
                  local.get 4
                  i32.add
                  local.get 0
                  i32.load offset=4
                  local.get 4
                  i32.sub
                  i32.const 4
                  i32.sub
                  i32.store align=1
                end
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                br 1 (;@5;)
              end
            end
            block  ;; label = @5
              local.get 1
              i32.load
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              if (result i32)  ;; label = @6
                local.get 0
                i32.const 15
                i32.const 0
                call $fn_189
              else
                i32.const 0
              end
              local.set 2
              local.get 0
              local.get 1
              call $fn_802
              if  ;; label = @6
                local.get 0
                i32.load offset=76
                i32.load offset=16
                local.tee 0
                i32.const 16
                i32.add
                local.get 7
                i32.const 0
                local.get 0
                i32.load offset=8
                call_indirect (type 1)
                drop
                i32.const -1
                return
              end
              local.get 6
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load
              local.get 2
              i32.add
              local.get 0
              i32.load offset=4
              local.get 2
              i32.sub
              i32.const 4
              i32.sub
              i32.store align=1
            end
            loop  ;; label = @5
              local.get 3
              i32.const -1
              i32.eq
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load
                local.get 3
                i32.add
                local.tee 6
                i32.load align=1
                local.get 6
                local.get 0
                i32.load offset=4
                local.get 3
                i32.sub
                i32.const 4
                i32.sub
                i32.store align=1
                local.set 3
                br 1 (;@5;)
              end
            end
            local.get 0
            i32.load offset=76
            i32.load offset=16
            local.tee 0
            i32.const 16
            i32.add
            local.get 7
            i32.const 0
            local.get 0
            i32.load offset=8
            call_indirect (type 1)
            drop
          end
          i32.const 0
          local.set 2
        end
        local.get 2
        return
      end
      local.get 0
      call $fn_233
      i32.const -1
      return
    end
    i32.const 7906
    i32.const 18558
    i32.const 1306
    i32.const 5118
    call $host_b
    unreachable)
  ;; Function 809
  (func $fn_809 (type 4) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=68
    local.tee 1
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      local.get 0
      local.get 0
      i32.const 72
      i32.add
      i32.const 0
      i32.const 0
      call $fn_572
      local.tee 1
      i32.store offset=68
    end
    local.get 1)
  ;; Function 810
  (func $fn_810 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=80
      local.tee 3
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 3
      local.get 0
      i32.load offset=84
      i32.add
      local.set 7
      local.get 1
      call $fn_65
      local.set 6
      i32.const 1
      local.set 5
      loop  ;; label = @2
        local.get 3
        local.get 7
        i32.ge_u
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 3
          call $fn_65
          local.tee 8
          local.get 6
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          local.get 6
          call $fn_125
          br_if 0 (;@3;)
          local.get 2
          if  ;; label = @4
            local.get 0
            local.get 5
            i32.const 255
            i32.and
            call $fn_21
          end
          local.get 4
          i32.const 1
          i32.add
          local.set 4
        end
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        local.get 3
        local.get 8
        i32.add
        i32.const 2
        i32.add
        local.set 3
        br 0 (;@2;)
      end
      unreachable
    end
    local.get 4)
  ;; Function 811
  (func $fn_811 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.load
    local.set 3
    loop  ;; label = @1
      block  ;; label = @2
        i32.const 2
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  i32.load8_u
                  local.tee 6
                  i32.const 105
                  i32.sub
                  br_table 4 (;@3;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 0 (;@7;) 1 (;@6;)
                end
                i32.const 4
                local.set 4
                br 3 (;@3;)
              end
              local.get 6
              i32.const 115
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 1
            local.get 3
            i32.store
            br 2 (;@2;)
          end
          i32.const 8
          local.set 4
        end
        local.get 2
        local.get 4
        i32.and
        if  ;; label = @3
          local.get 5
          local.get 6
          i32.store
          local.get 0
          i32.const 23871
          local.get 5
          call $fn_52
          i32.const -1
          local.set 2
        else
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 2
          local.get 4
          i32.or
          local.set 2
          br 2 (;@1;)
        end
      end
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 812
  (func $fn_812 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    i32.const 20
    local.get 1
    i32.sub
    local.set 21
    local.get 1
    i32.const 19
    i32.add
    local.set 22
    local.get 0
    i32.const 80
    i32.add
    local.set 15
    local.get 0
    i32.const 104
    i32.add
    local.set 10
    local.get 1
    i32.const 1
    i32.shl
    i32.const 32
    i32.or
    local.set 18
    local.get 0
    i32.load offset=4
    local.set 16
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 0
              i32.load offset=24
              local.tee 6
              local.get 0
              i32.load offset=28
              i32.ge_u
              br_if 4 (;@1;)
              local.get 6
              i32.load8_u
              local.tee 2
              i32.const 41
              i32.eq
              local.get 2
              i32.const 124
              i32.eq
              i32.or
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=4
              local.set 12
              local.get 4
              local.get 6
              i32.store offset=40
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
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 2
                                            i32.const 91
                                            i32.sub
                                            br_table 2 (;@18;) 1 (;@19;) 4 (;@16;) 9 (;@11;) 0 (;@20;)
                                          end
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    local.get 2
                                                    i32.const 36
                                                    i32.sub
                                                    br_table 1 (;@23;) 10 (;@14;) 10 (;@14;) 10 (;@14;) 4 (;@20;) 10 (;@14;) 21 (;@3;) 21 (;@3;) 10 (;@14;) 10 (;@14;) 2 (;@22;) 0 (;@24;)
                                                  end
                                                  local.get 2
                                                  i32.const 123
                                                  i32.sub
                                                  br_table 2 (;@21;) 9 (;@14;) 7 (;@16;) 8 (;@15;)
                                                end
                                                local.get 4
                                                local.get 6
                                                i32.const 1
                                                i32.add
                                                local.tee 6
                                                i32.store offset=40
                                                local.get 0
                                                i32.const 12
                                                i32.const 11
                                                local.get 0
                                                i32.load offset=52
                                                select
                                                call $fn_21
                                                br 15 (;@7;)
                                              end
                                              local.get 4
                                              local.get 6
                                              i32.const 1
                                              i32.add
                                              i32.store offset=40
                                              local.get 0
                                              i32.load offset=64
                                              local.set 8
                                              local.get 1
                                              i32.eqz
                                              br_if 8 (;@13;)
                                              local.get 0
                                              i32.const 44
                                              call $fn_21
                                              local.get 0
                                              i32.const 6
                                              i32.const 5
                                              local.get 0
                                              i32.load offset=56
                                              select
                                              call $fn_21
                                              br 4 (;@17;)
                                            end
                                            local.get 0
                                            i32.load offset=40
                                            if  ;; label = @21
                                              local.get 0
                                              i32.const 8982
                                              i32.const 0
                                              call $fn_52
                                              br 19 (;@2;)
                                            end
                                            local.get 6
                                            i32.load8_u offset=1
                                            i32.const 58
                                            i32.sub
                                            i32.const 255
                                            i32.and
                                            i32.const 246
                                            i32.lt_u
                                            br_if 6 (;@14;)
                                            local.get 4
                                            local.get 6
                                            i32.const 1
                                            i32.add
                                            i32.store offset=44
                                            local.get 4
                                            i32.const 44
                                            i32.add
                                            local.tee 3
                                            i32.const 1
                                            call $fn_358
                                            drop
                                            block  ;; label = @21
                                              local.get 4
                                              i32.load offset=44
                                              local.tee 2
                                              i32.load8_u
                                              local.tee 5
                                              i32.const 44
                                              i32.ne
                                              br_if 0 (;@21;)
                                              local.get 4
                                              local.get 2
                                              i32.const 1
                                              i32.add
                                              i32.store offset=44
                                              local.get 2
                                              i32.load8_u offset=1
                                              local.tee 5
                                              i32.const 58
                                              i32.sub
                                              i32.const 255
                                              i32.and
                                              i32.const 246
                                              i32.lt_u
                                              br_if 0 (;@21;)
                                              local.get 3
                                              i32.const 1
                                              call $fn_358
                                              drop
                                              local.get 4
                                              i32.load offset=44
                                              i32.load8_u
                                              local.set 5
                                            end
                                            local.get 5
                                            i32.const 255
                                            i32.and
                                            i32.const 125
                                            i32.ne
                                            br_if 6 (;@14;)
                                            br 17 (;@3;)
                                          end
                                          block  ;; label = @20
                                            local.get 6
                                            i32.load8_u offset=1
                                            i32.const 63
                                            i32.eq
                                            if  ;; label = @21
                                              i32.const 3
                                              local.set 9
                                              i32.const 0
                                              local.set 8
                                              i32.const 0
                                              local.set 7
                                              i32.const 0
                                              local.set 5
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            local.get 6
                                                            i32.load8_u offset=2
                                                            local.tee 3
                                                            i32.const 58
                                                            i32.sub
                                                            br_table 1 (;@27;) 6 (;@22;) 3 (;@25;) 4 (;@24;) 0 (;@28;)
                                                          end
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              local.get 3
                                                              i32.const 105
                                                              i32.sub
                                                              br_table 1 (;@28;) 7 (;@22;) 7 (;@22;) 7 (;@22;) 1 (;@28;) 0 (;@29;)
                                                            end
                                                            local.get 3
                                                            i32.const 33
                                                            i32.eq
                                                            if  ;; label = @29
                                                              br 5 (;@24;)
                                                            end
                                                            local.get 3
                                                            i32.const 45
                                                            i32.eq
                                                            br_if 0 (;@28;)
                                                            local.get 3
                                                            i32.const 115
                                                            i32.ne
                                                            br_if 6 (;@22;)
                                                          end
                                                          local.get 4
                                                          local.get 6
                                                          i32.const 2
                                                          i32.add
                                                          i32.store offset=40
                                                          local.get 0
                                                          local.get 4
                                                          i32.const 40
                                                          i32.add
                                                          local.tee 9
                                                          call $fn_811
                                                          local.tee 2
                                                          i32.const 0
                                                          i32.lt_s
                                                          br_if 25 (;@2;)
                                                          local.get 4
                                                          i32.load offset=40
                                                          local.tee 3
                                                          i32.load8_u
                                                          i32.const 45
                                                          i32.eq
                                                          if  ;; label = @28
                                                            local.get 4
                                                            local.get 3
                                                            i32.const 1
                                                            i32.add
                                                            i32.store offset=40
                                                            local.get 0
                                                            local.get 9
                                                            call $fn_811
                                                            local.tee 5
                                                            i32.const 0
                                                            i32.lt_s
                                                            br_if 26 (;@2;)
                                                          end
                                                          i32.const 0
                                                          local.get 2
                                                          local.get 5
                                                          i32.or
                                                          local.get 2
                                                          local.get 5
                                                          i32.and
                                                          select
                                                          br_if 1 (;@26;)
                                                          local.get 0
                                                          i32.const 7520
                                                          i32.const 0
                                                          call $fn_52
                                                          br 25 (;@2;)
                                                        end
                                                        local.get 0
                                                        local.get 6
                                                        i32.const 3
                                                        i32.add
                                                        i32.store offset=24
                                                        local.get 0
                                                        i32.load offset=64
                                                        local.set 8
                                                        local.get 0
                                                        local.get 1
                                                        call $fn_310
                                                        br_if 24 (;@2;)
                                                        local.get 4
                                                        local.get 0
                                                        i32.load offset=24
                                                        i32.store offset=40
                                                        local.get 12
                                                        local.set 2
                                                        local.get 0
                                                        local.get 4
                                                        i32.const 40
                                                        i32.add
                                                        i32.const 41
                                                        call $fn_292
                                                        i32.eqz
                                                        br_if 18 (;@8;)
                                                        br 24 (;@2;)
                                                      end
                                                      local.get 0
                                                      local.get 4
                                                      i32.const 40
                                                      i32.add
                                                      local.tee 9
                                                      i32.const 58
                                                      call $fn_292
                                                      br_if 23 (;@2;)
                                                      local.get 0
                                                      i32.const 0
                                                      i32.const 1
                                                      local.get 0
                                                      i32.load offset=56
                                                      local.tee 3
                                                      local.get 2
                                                      i32.const 8
                                                      i32.and
                                                      select
                                                      local.get 5
                                                      i32.const 8
                                                      i32.and
                                                      select
                                                      i32.store offset=56
                                                      local.get 0
                                                      i32.const 0
                                                      i32.const 1
                                                      local.get 0
                                                      i32.load offset=52
                                                      local.tee 6
                                                      local.get 2
                                                      i32.const 4
                                                      i32.and
                                                      select
                                                      local.get 5
                                                      i32.const 4
                                                      i32.and
                                                      select
                                                      i32.store offset=52
                                                      local.get 0
                                                      i32.const 0
                                                      i32.const 1
                                                      local.get 0
                                                      i32.load offset=48
                                                      local.tee 7
                                                      local.get 2
                                                      i32.const 2
                                                      i32.and
                                                      select
                                                      local.get 5
                                                      i32.const 2
                                                      i32.and
                                                      select
                                                      i32.store offset=48
                                                      local.get 0
                                                      local.get 4
                                                      i32.load offset=40
                                                      i32.store offset=24
                                                      local.get 0
                                                      i32.load offset=64
                                                      local.set 8
                                                      local.get 0
                                                      i32.load offset=4
                                                      local.set 2
                                                      local.get 0
                                                      local.get 1
                                                      call $fn_310
                                                      br_if 23 (;@2;)
                                                      local.get 4
                                                      local.get 0
                                                      i32.load offset=24
                                                      i32.store offset=40
                                                      local.get 0
                                                      local.get 9
                                                      i32.const 41
                                                      call $fn_292
                                                      br_if 23 (;@2;)
                                                      local.get 0
                                                      local.get 3
                                                      i32.store offset=56
                                                      local.get 0
                                                      local.get 6
                                                      i32.store offset=52
                                                      local.get 0
                                                      local.get 7
                                                      i32.store offset=48
                                                      br 17 (;@8;)
                                                    end
                                                    i32.const 1
                                                    local.set 7
                                                    i32.const 4
                                                    local.set 9
                                                    local.get 6
                                                    i32.load8_u offset=3
                                                    local.tee 3
                                                    i32.const 61
                                                    i32.eq
                                                    if  ;; label = @25
                                                      i32.const 1
                                                      local.set 5
                                                      br 1 (;@24;)
                                                    end
                                                    i32.const 1
                                                    local.set 5
                                                    local.get 3
                                                    i32.const 33
                                                    i32.ne
                                                    br_if 1 (;@23;)
                                                  end
                                                  local.get 6
                                                  local.get 9
                                                  i32.add
                                                  local.set 6
                                                  i32.const -1
                                                  local.set 2
                                                  block  ;; label = @24
                                                    local.get 7
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load offset=40
                                                    br_if 0 (;@24;)
                                                    local.get 0
                                                    i32.load offset=64
                                                    local.set 8
                                                    local.get 12
                                                    local.set 2
                                                  end
                                                  local.get 0
                                                  i32.const 41
                                                  i32.const 40
                                                  local.get 3
                                                  i32.const 33
                                                  i32.eq
                                                  local.tee 7
                                                  select
                                                  i32.const 0
                                                  call $fn_189
                                                  local.set 3
                                                  local.get 0
                                                  local.get 6
                                                  i32.store offset=24
                                                  local.get 0
                                                  local.get 5
                                                  call $fn_310
                                                  br_if 21 (;@2;)
                                                  local.get 4
                                                  local.get 0
                                                  i32.load offset=24
                                                  i32.store offset=40
                                                  local.get 0
                                                  local.get 4
                                                  i32.const 40
                                                  i32.add
                                                  i32.const 41
                                                  call $fn_292
                                                  br_if 21 (;@2;)
                                                  local.get 0
                                                  i32.const 18
                                                  i32.const 17
                                                  local.get 7
                                                  select
                                                  call $fn_21
                                                  local.get 0
                                                  i32.load offset=12
                                                  br_if 21 (;@2;)
                                                  local.get 0
                                                  i32.load
                                                  local.get 3
                                                  i32.add
                                                  local.get 0
                                                  i32.load offset=4
                                                  local.get 3
                                                  i32.sub
                                                  i32.const 4
                                                  i32.sub
                                                  i32.store align=1
                                                  br 15 (;@8;)
                                                end
                                                local.get 4
                                                local.get 6
                                                i32.const 3
                                                i32.add
                                                i32.store offset=40
                                                local.get 10
                                                local.get 4
                                                i32.const 40
                                                i32.add
                                                call $fn_574
                                                if  ;; label = @23
                                                  local.get 0
                                                  i32.const 15161
                                                  i32.const 0
                                                  call $fn_52
                                                  br 21 (;@2;)
                                                end
                                                block  ;; label = @23
                                                  local.get 0
                                                  i32.load offset=80
                                                  local.tee 5
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 5
                                                  local.get 0
                                                  i32.load offset=84
                                                  i32.add
                                                  local.set 3
                                                  local.get 10
                                                  call $fn_65
                                                  local.set 2
                                                  local.get 0
                                                  i32.load8_u offset=60
                                                  local.set 6
                                                  loop  ;; label = @24
                                                    local.get 3
                                                    local.get 5
                                                    i32.le_u
                                                    br_if 1 (;@23;)
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        local.get 5
                                                        call $fn_65
                                                        local.tee 8
                                                        local.get 2
                                                        i32.ne
                                                        br_if 0 (;@26;)
                                                        local.get 10
                                                        local.get 5
                                                        local.get 2
                                                        call $fn_125
                                                        br_if 0 (;@26;)
                                                        local.get 6
                                                        local.get 2
                                                        local.get 5
                                                        i32.add
                                                        i32.load8_u offset=1
                                                        i32.eq
                                                        br_if 1 (;@25;)
                                                      end
                                                      local.get 5
                                                      local.get 8
                                                      i32.add
                                                      i32.const 2
                                                      i32.add
                                                      local.set 5
                                                      br 1 (;@24;)
                                                    end
                                                  end
                                                  local.get 0
                                                  i32.const 15140
                                                  i32.const 0
                                                  call $fn_52
                                                  br 21 (;@2;)
                                                end
                                                local.get 15
                                                local.get 10
                                                local.get 10
                                                call $fn_65
                                                i32.const 1
                                                i32.add
                                                call $fn_96
                                                drop
                                                local.get 15
                                                local.get 0
                                                i32.load8_u offset=60
                                                call $fn_21
                                                local.get 0
                                                i32.const 1
                                                i32.store offset=72
                                                br 2 (;@20;)
                                              end
                                              local.get 0
                                              i32.const 10527
                                              i32.const 0
                                              call $fn_52
                                              br 19 (;@2;)
                                            end
                                            local.get 4
                                            local.get 6
                                            i32.const 1
                                            i32.add
                                            i32.store offset=40
                                            local.get 15
                                            i32.const 0
                                            call $fn_21
                                            local.get 15
                                            i32.const 0
                                            call $fn_21
                                          end
                                          local.get 0
                                          i32.load offset=64
                                          local.tee 8
                                          i32.const 255
                                          i32.ge_s
                                          if  ;; label = @20
                                            local.get 0
                                            i32.const 8080
                                            i32.const 0
                                            call $fn_52
                                            br 18 (;@2;)
                                          end
                                          local.get 0
                                          local.get 8
                                          i32.const 1
                                          i32.add
                                          i32.store offset=64
                                          local.get 0
                                          i32.load offset=4
                                          local.set 2
                                          local.get 0
                                          local.get 22
                                          local.get 8
                                          call $fn_234
                                          local.get 0
                                          local.get 4
                                          i32.load offset=40
                                          i32.store offset=24
                                          local.get 0
                                          local.get 1
                                          call $fn_310
                                          br_if 17 (;@2;)
                                          local.get 4
                                          local.get 0
                                          i32.load offset=24
                                          i32.store offset=40
                                          local.get 0
                                          local.get 21
                                          local.get 8
                                          call $fn_234
                                          local.get 0
                                          local.get 4
                                          i32.const 40
                                          i32.add
                                          i32.const 41
                                          call $fn_292
                                          i32.eqz
                                          br_if 11 (;@8;)
                                          br 17 (;@2;)
                                        end
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 0
                                              block (result i32)  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      local.get 6
                                                      i32.load8_u offset=1
                                                      local.tee 2
                                                      i32.const 48
                                                      i32.sub
                                                      br_table 5 (;@20;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 6 (;@19;) 11 (;@14;) 11 (;@14;) 11 (;@14;) 11 (;@14;) 11 (;@14;) 11 (;@14;) 11 (;@14;) 11 (;@14;) 1 (;@24;) 0 (;@25;)
                                                    end
                                                    local.get 2
                                                    i32.const 98
                                                    i32.eq
                                                    br_if 1 (;@23;)
                                                    local.get 2
                                                    i32.const 107
                                                    i32.ne
                                                    br_if 10 (;@14;)
                                                    local.get 6
                                                    i32.load8_u offset=2
                                                    i32.const 60
                                                    i32.eq
                                                    br_if 3 (;@21;)
                                                    i32.const 15119
                                                    local.set 5
                                                    local.get 0
                                                    i32.load offset=40
                                                    br_if 20 (;@4;)
                                                    local.get 0
                                                    call $fn_573
                                                    i32.eqz
                                                    br_if 10 (;@14;)
                                                    br 20 (;@4;)
                                                  end
                                                  i32.const 30
                                                  local.get 0
                                                  i32.load offset=48
                                                  i32.eqz
                                                  br_if 1 (;@22;)
                                                  drop
                                                  i32.const 31
                                                  i32.const 30
                                                  local.get 0
                                                  i32.load offset=40
                                                  select
                                                  br 1 (;@22;)
                                                end
                                                i32.const 28
                                                local.get 0
                                                i32.load offset=48
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                drop
                                                i32.const 29
                                                i32.const 28
                                                local.get 0
                                                i32.load offset=40
                                                select
                                              end
                                              call $fn_21
                                              local.get 4
                                              local.get 6
                                              i32.const 2
                                              i32.add
                                              local.tee 6
                                              i32.store offset=40
                                              br 14 (;@7;)
                                            end
                                            local.get 4
                                            local.get 6
                                            i32.const 3
                                            i32.add
                                            i32.store offset=44
                                            local.get 10
                                            local.get 4
                                            i32.const 44
                                            i32.add
                                            call $fn_574
                                            if  ;; label = @21
                                              i32.const 15161
                                              local.set 5
                                              local.get 0
                                              i32.load offset=40
                                              br_if 17 (;@4;)
                                              local.get 0
                                              call $fn_573
                                              br_if 17 (;@4;)
                                              br 7 (;@14;)
                                            end
                                            local.get 0
                                            local.get 10
                                            i32.const 0
                                            call $fn_810
                                            local.tee 5
                                            local.set 3
                                            block  ;; label = @21
                                              local.get 5
                                              br_if 0 (;@21;)
                                              local.get 0
                                              local.get 4
                                              local.get 10
                                              i32.const 0
                                              call $fn_572
                                              local.tee 3
                                              br_if 0 (;@21;)
                                              i32.const 18208
                                              local.set 5
                                              local.get 0
                                              i32.load offset=40
                                              br_if 17 (;@4;)
                                              local.get 0
                                              call $fn_573
                                              br_if 17 (;@4;)
                                              br 7 (;@14;)
                                            end
                                            local.get 0
                                            i32.load offset=64
                                            local.set 8
                                            local.get 0
                                            i32.load offset=4
                                            local.set 2
                                            local.get 0
                                            local.get 18
                                            local.get 0
                                            i32.load offset=48
                                            i32.add
                                            local.get 3
                                            call $fn_234
                                            block  ;; label = @21
                                              local.get 5
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 4
                                                local.get 10
                                                i32.const 1
                                                call $fn_572
                                                drop
                                                br 1 (;@21;)
                                              end
                                              local.get 0
                                              local.get 10
                                              i32.const 1
                                              call $fn_810
                                              drop
                                            end
                                            local.get 4
                                            local.get 4
                                            i32.load offset=44
                                            i32.store offset=40
                                            br 12 (;@8;)
                                          end
                                          local.get 4
                                          local.get 6
                                          i32.const 2
                                          i32.add
                                          i32.store offset=40
                                          local.get 6
                                          i32.load8_u offset=2
                                          local.set 2
                                          local.get 0
                                          i32.load offset=40
                                          if  ;; label = @20
                                            local.get 2
                                            i32.const 58
                                            i32.sub
                                            i32.const 255
                                            i32.and
                                            i32.const 246
                                            i32.lt_u
                                            br_if 10 (;@10;)
                                            local.get 0
                                            i32.const 11339
                                            i32.const 0
                                            call $fn_52
                                            br 18 (;@2;)
                                          end
                                          local.get 2
                                          i32.const 248
                                          i32.and
                                          i32.const 48
                                          i32.ne
                                          br_if 9 (;@10;)
                                          local.get 4
                                          local.get 6
                                          i32.const 3
                                          i32.add
                                          i32.store offset=40
                                          local.get 2
                                          i32.const 48
                                          i32.sub
                                          local.set 3
                                          local.get 6
                                          i32.load8_u offset=3
                                          local.tee 2
                                          i32.const 248
                                          i32.and
                                          i32.const 48
                                          i32.ne
                                          br_if 10 (;@9;)
                                          local.get 4
                                          local.get 6
                                          i32.const 4
                                          i32.add
                                          i32.store offset=40
                                          local.get 3
                                          i32.const 3
                                          i32.shl
                                          local.get 2
                                          i32.add
                                          i32.const 48
                                          i32.sub
                                          local.set 3
                                          br 10 (;@9;)
                                        end
                                        local.get 4
                                        local.get 6
                                        i32.const 1
                                        i32.add
                                        local.tee 7
                                        i32.store offset=40
                                        block  ;; label = @19
                                          local.get 4
                                          i32.const 40
                                          i32.add
                                          i32.const 0
                                          call $fn_358
                                          local.tee 3
                                          i32.const 0
                                          i32.lt_s
                                          br_if 0 (;@19;)
                                          local.get 12
                                          local.set 2
                                          local.get 0
                                          i32.load offset=64
                                          local.tee 8
                                          local.get 3
                                          i32.le_s
                                          if  ;; label = @20
                                            local.get 0
                                            call $fn_809
                                            local.get 3
                                            i32.le_s
                                            br_if 1 (;@19;)
                                            local.get 0
                                            i32.load offset=64
                                            local.set 8
                                            local.get 0
                                            i32.load offset=4
                                            local.set 2
                                          end
                                          local.get 0
                                          local.get 18
                                          local.get 0
                                          i32.load offset=48
                                          i32.add
                                          i32.const 1
                                          call $fn_234
                                          local.get 0
                                          local.get 3
                                          i32.const 255
                                          i32.and
                                          call $fn_21
                                          br 11 (;@8;)
                                        end
                                        local.get 0
                                        i32.load offset=40
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 4
                                          local.get 7
                                          i32.store offset=40
                                          local.get 7
                                          i32.load8_u
                                          local.tee 3
                                          i32.const 55
                                          i32.le_u
                                          if  ;; label = @20
                                            i32.const 0
                                            local.set 5
                                            local.get 3
                                            i32.const 51
                                            i32.le_u
                                            if  ;; label = @21
                                              local.get 4
                                              local.get 6
                                              i32.const 2
                                              i32.add
                                              local.tee 7
                                              i32.store offset=40
                                              local.get 3
                                              i32.const 48
                                              i32.sub
                                              local.set 5
                                              local.get 6
                                              i32.load8_u offset=2
                                              local.set 3
                                            end
                                            local.get 3
                                            i32.const 248
                                            i32.and
                                            i32.const 48
                                            i32.ne
                                            if  ;; label = @21
                                              local.get 5
                                              local.set 3
                                              br 12 (;@9;)
                                            end
                                            local.get 4
                                            local.get 7
                                            i32.const 1
                                            i32.add
                                            i32.store offset=40
                                            local.get 3
                                            i32.const 255
                                            i32.and
                                            local.get 5
                                            i32.const 3
                                            i32.shl
                                            i32.add
                                            i32.const 48
                                            i32.sub
                                            local.set 3
                                            local.get 7
                                            i32.load8_u offset=1
                                            local.tee 2
                                            i32.const 248
                                            i32.and
                                            i32.const 48
                                            i32.ne
                                            br_if 11 (;@9;)
                                            local.get 4
                                            local.get 7
                                            i32.const 2
                                            i32.add
                                            i32.store offset=40
                                            local.get 3
                                            i32.const 3
                                            i32.shl
                                            local.get 2
                                            i32.add
                                            i32.const 48
                                            i32.sub
                                            local.set 3
                                            br 11 (;@9;)
                                          end
                                          local.get 4
                                          local.get 6
                                          i32.const 2
                                          i32.add
                                          i32.store offset=40
                                          br 10 (;@9;)
                                        end
                                        local.get 0
                                        i32.const 11384
                                        i32.const 0
                                        call $fn_52
                                        br 16 (;@2;)
                                      end
                                      local.get 0
                                      i32.load offset=64
                                      local.set 8
                                      local.get 1
                                      if  ;; label = @18
                                        local.get 0
                                        i32.const 44
                                        call $fn_21
                                      end
                                      local.get 0
                                      local.get 4
                                      i32.const 44
                                      i32.add
                                      local.tee 3
                                      local.get 4
                                      i32.const 40
                                      i32.add
                                      call $fn_571
                                      br_if 15 (;@2;)
                                      local.get 0
                                      local.get 3
                                      call $fn_808
                                      local.get 3
                                      call $fn_121
                                      br_if 15 (;@2;)
                                      local.get 1
                                      i32.eqz
                                      br_if 5 (;@12;)
                                    end
                                    local.get 0
                                    i32.const 44
                                    call $fn_21
                                    br 4 (;@12;)
                                  end
                                  local.get 0
                                  i32.load offset=40
                                  i32.eqz
                                  br_if 1 (;@14;)
                                  local.get 0
                                  i32.const 8982
                                  i32.const 0
                                  call $fn_52
                                  br 13 (;@2;)
                                end
                                local.get 2
                                i32.const 63
                                i32.eq
                                br_if 11 (;@3;)
                              end
                              local.get 0
                              local.get 4
                              i32.const 4
                              i32.add
                              local.get 4
                              i32.const 40
                              i32.add
                              i32.const 0
                              call $fn_357
                              local.tee 3
                              i32.const 0
                              i32.lt_s
                              br_if 11 (;@2;)
                              br 4 (;@9;)
                            end
                            local.get 0
                            i32.const 6
                            i32.const 5
                            local.get 0
                            i32.load offset=56
                            select
                            call $fn_21
                          end
                          local.get 12
                          local.set 2
                          br 3 (;@8;)
                        end
                        local.get 4
                        local.get 6
                        i32.const 1
                        i32.add
                        local.tee 6
                        i32.store offset=40
                        local.get 0
                        i32.const 10
                        i32.const 9
                        local.get 0
                        i32.load offset=52
                        select
                        call $fn_21
                        br 3 (;@7;)
                      end
                      i32.const 0
                      local.set 3
                    end
                    local.get 0
                    i32.load offset=64
                    local.set 8
                    local.get 0
                    i32.load offset=4
                    local.set 2
                    local.get 1
                    if  ;; label = @9
                      local.get 0
                      i32.const 44
                      call $fn_21
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 3
                          i32.const 1073741824
                          i32.ge_s
                          if  ;; label = @12
                            i32.const 7
                            local.set 5
                            block  ;; label = @13
                              local.get 3
                              i32.const 1073741826
                              i32.sub
                              br_table 3 (;@10;) 2 (;@11;) 0 (;@13;)
                            end
                            local.get 0
                            local.get 4
                            i32.const 4
                            i32.add
                            local.tee 9
                            call $fn_808
                            local.get 9
                            call $fn_121
                            i32.eqz
                            br_if 3 (;@9;)
                            br 10 (;@2;)
                          end
                          local.get 0
                          local.get 0
                          i32.load offset=48
                          if (result i32)  ;; label = @12
                            local.get 3
                            local.get 0
                            i32.load offset=40
                            call $fn_165
                          else
                            local.get 3
                          end
                          call $fn_807
                          br 2 (;@9;)
                        end
                        i32.const 8
                        local.set 5
                      end
                      local.get 0
                      local.get 5
                      call $fn_21
                      local.get 4
                      i32.const 4
                      i32.add
                      call $fn_121
                    end
                    local.get 1
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 44
                    call $fn_21
                  end
                  local.get 4
                  i32.load offset=40
                  local.set 6
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 6
                              i32.load8_u
                              local.tee 3
                              i32.const 42
                              i32.sub
                              br_table 1 (;@12;) 2 (;@11;) 0 (;@13;)
                            end
                            local.get 3
                            i32.const 63
                            i32.eq
                            br_if 2 (;@10;)
                            local.get 3
                            i32.const 123
                            i32.ne
                            br_if 5 (;@7;)
                            local.get 6
                            i32.load8_u offset=1
                            i32.const 58
                            i32.sub
                            i32.const 255
                            i32.and
                            i32.const 245
                            i32.gt_u
                            br_if 3 (;@9;)
                            local.get 0
                            i32.load offset=40
                            i32.eqz
                            br_if 5 (;@7;)
                            br 6 (;@6;)
                          end
                          local.get 6
                          i32.const 1
                          i32.add
                          local.set 6
                          i32.const 0
                          local.set 11
                          i32.const 2147483647
                          local.set 7
                          br 3 (;@8;)
                        end
                        i32.const 1
                        local.set 11
                        local.get 6
                        i32.const 1
                        i32.add
                        local.set 6
                        i32.const 2147483647
                        local.set 7
                        br 2 (;@8;)
                      end
                      i32.const 1
                      local.set 7
                      local.get 4
                      local.get 6
                      i32.const 1
                      i32.add
                      local.tee 6
                      i32.store offset=40
                      i32.const 0
                      local.set 11
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 6
                    i32.const 1
                    i32.add
                    i32.store offset=40
                    local.get 4
                    i32.const 40
                    i32.add
                    local.tee 9
                    i32.const 1
                    call $fn_358
                    local.tee 11
                    local.set 7
                    block  ;; label = @9
                      local.get 4
                      i32.load offset=40
                      local.tee 3
                      i32.load8_u
                      local.tee 5
                      i32.const 44
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 4
                      local.get 3
                      i32.const 1
                      i32.add
                      i32.store offset=40
                      i32.const 2147483647
                      local.set 7
                      local.get 3
                      i32.load8_u offset=1
                      local.tee 5
                      i32.const 58
                      i32.sub
                      i32.const 255
                      i32.and
                      i32.const 246
                      i32.lt_u
                      br_if 0 (;@9;)
                      local.get 9
                      i32.const 1
                      call $fn_358
                      local.tee 7
                      local.get 11
                      i32.lt_s
                      br_if 3 (;@6;)
                      local.get 4
                      i32.load offset=40
                      i32.load8_u
                      local.set 5
                    end
                    local.get 5
                    i32.const 255
                    i32.and
                    i32.const 125
                    i32.ne
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=40
                      i32.eqz
                      br_if 2 (;@7;)
                    end
                    local.get 0
                    local.get 4
                    i32.const 40
                    i32.add
                    i32.const 125
                    call $fn_292
                    br_if 6 (;@2;)
                    local.get 4
                    i32.load offset=40
                    local.set 6
                  end
                  i32.const 1
                  local.set 13
                  local.get 6
                  i32.load8_u
                  i32.const 63
                  i32.ne
                  if (result i32)  ;; label = @8
                    i32.const 1
                  else
                    local.get 4
                    local.get 6
                    i32.const 1
                    i32.add
                    local.tee 6
                    i32.store offset=40
                    i32.const 0
                  end
                  local.set 14
                  local.get 0
                  i32.load offset=4
                  local.get 2
                  i32.sub
                  local.set 9
                  local.get 0
                  i32.load
                  local.get 2
                  i32.add
                  local.set 23
                  i32.const 0
                  local.set 5
                  i32.const 0
                  local.set 20
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            loop  ;; label = @13
                              local.get 5
                              local.get 9
                              i32.lt_s
                              if  ;; label = @14
                                local.get 5
                                local.get 23
                                i32.add
                                local.tee 17
                                i32.load8_u
                                local.tee 24
                                i32.load8_u offset=40096
                                local.set 3
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          local.get 24
                                          i32.const 1
                                          i32.sub
                                          br_table 2 (;@17;) 2 (;@17;) 2 (;@17;) 2 (;@17;) 2 (;@17;) 2 (;@17;) 2 (;@17;) 2 (;@17;) 4 (;@15;) 4 (;@15;) 4 (;@15;) 4 (;@15;) 7 (;@12;) 7 (;@12;) 7 (;@12;) 7 (;@12;) 7 (;@12;) 7 (;@12;) 4 (;@15;) 4 (;@15;) 4 (;@15;) 7 (;@12;) 7 (;@12;) 7 (;@12;) 7 (;@12;) 7 (;@12;) 4 (;@15;) 4 (;@15;) 4 (;@15;) 4 (;@15;) 4 (;@15;) 3 (;@16;) 3 (;@16;) 3 (;@16;) 3 (;@16;) 0 (;@19;) 0 (;@19;) 1 (;@18;) 1 (;@18;) 7 (;@12;) 7 (;@12;) 4 (;@15;) 7 (;@12;) 4 (;@15;) 7 (;@12;)
                                        end
                                        local.get 17
                                        i32.load16_u offset=1 align=1
                                        i32.const 2
                                        i32.shl
                                        local.get 3
                                        i32.add
                                        local.set 3
                                        br 1 (;@17;)
                                      end
                                      local.get 17
                                      i32.load16_u offset=1 align=1
                                      i32.const 3
                                      i32.shl
                                      local.get 3
                                      i32.add
                                      local.set 3
                                    end
                                    i32.const 0
                                    local.set 13
                                    br 1 (;@15;)
                                  end
                                  i32.const 1
                                  local.set 20
                                  local.get 17
                                  i32.load8_u offset=1
                                  local.get 3
                                  i32.add
                                  local.set 3
                                end
                                local.get 3
                                local.get 5
                                i32.add
                                local.set 5
                                br 1 (;@13;)
                              end
                            end
                            local.get 20
                            i32.eqz
                            br_if 1 (;@11;)
                          end
                          local.get 0
                          i32.load offset=64
                          local.get 8
                          i32.ne
                          if  ;; label = @12
                            local.get 0
                            local.get 2
                            i32.const 3
                            call $fn_293
                            br_if 4 (;@8;)
                            local.get 0
                            i32.load
                            local.get 2
                            i32.add
                            i32.const 21
                            i32.store8
                            local.get 0
                            i32.load
                            local.get 2
                            i32.add
                            local.get 8
                            i32.store8 offset=1
                            local.get 0
                            i32.load
                            local.get 2
                            i32.add
                            local.get 0
                            i32.load8_u offset=64
                            i32.const 1
                            i32.sub
                            i32.store8 offset=2
                            local.get 0
                            i32.load offset=4
                            local.get 2
                            i32.sub
                            local.set 9
                          end
                          local.get 11
                          i32.eqz
                          br_if 1 (;@10;)
                          br 2 (;@9;)
                        end
                        local.get 11
                        br_if 1 (;@9;)
                        local.get 8
                        local.get 0
                        i32.load offset=64
                        i32.eq
                        br_if 0 (;@10;)
                        local.get 0
                        local.get 2
                        i32.const 3
                        call $fn_293
                        br_if 2 (;@8;)
                        local.get 0
                        i32.load
                        local.get 2
                        i32.add
                        i32.const 21
                        i32.store8
                        local.get 0
                        i32.load
                        local.get 2
                        i32.add
                        local.get 8
                        i32.store8 offset=1
                        local.get 0
                        i32.load
                        local.get 2
                        i32.add
                        local.get 0
                        i32.load8_u offset=64
                        i32.const 1
                        i32.sub
                        i32.store8 offset=2
                        local.get 2
                        i32.const 3
                        i32.add
                        local.set 2
                      end
                      local.get 7
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        i32.store offset=4
                        br 3 (;@7;)
                      end
                      local.get 13
                      i32.const 1
                      i32.shl
                      local.set 3
                      local.get 7
                      i32.const 2147483647
                      i32.eq
                      local.tee 5
                      i32.eqz
                      local.get 7
                      i32.const 1
                      i32.ne
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        local.get 3
                        i32.const 5
                        i32.add
                        call $fn_293
                        br_if 2 (;@8;)
                        local.get 0
                        i32.load
                        local.get 2
                        i32.add
                        local.get 14
                        i32.const 14
                        i32.or
                        i32.store8
                        local.get 0
                        i32.load
                        local.get 2
                        i32.add
                        local.tee 3
                        local.get 13
                        i32.const 2
                        i32.shl
                        i32.const 5
                        i32.const 0
                        local.get 5
                        select
                        i32.add
                        local.get 9
                        i32.add
                        i32.store offset=1 align=1
                        local.get 13
                        if  ;; label = @11
                          local.get 3
                          i32.const 42
                          i32.store8 offset=5
                          local.get 0
                          i32.load
                          local.get 2
                          i32.add
                          i32.const 0
                          i32.store8 offset=6
                          local.get 0
                          i32.const 43
                          i32.const 0
                          call $fn_234
                        end
                        local.get 7
                        i32.const 2147483647
                        i32.ne
                        br_if 3 (;@7;)
                        local.get 0
                        i32.const 13
                        local.get 2
                        call $fn_806
                        br 3 (;@7;)
                      end
                      local.get 0
                      local.get 2
                      local.get 3
                      i32.const 11
                      i32.add
                      call $fn_293
                      br_if 1 (;@8;)
                      local.get 0
                      i32.load
                      local.get 2
                      i32.add
                      local.get 14
                      i32.const 14
                      i32.or
                      i32.store8
                      local.get 0
                      i32.load
                      local.get 2
                      i32.add
                      local.tee 5
                      i32.const 27
                      i32.store8 offset=5
                      local.get 5
                      local.get 3
                      local.get 9
                      i32.add
                      i32.const 16
                      i32.add
                      i32.store offset=1 align=1
                      local.get 0
                      i32.load
                      local.get 2
                      i32.add
                      i32.const 0
                      i32.store8 offset=6
                      local.get 0
                      i32.load
                      local.tee 3
                      local.get 2
                      i32.add
                      local.get 7
                      i32.store offset=7 align=1
                      local.get 2
                      i32.const 11
                      i32.add
                      local.set 5
                      local.get 0
                      local.get 13
                      if (result i32)  ;; label = @10
                        local.get 3
                        local.get 5
                        i32.add
                        i32.const 42
                        i32.store8
                        local.get 0
                        i32.load
                        local.get 2
                        i32.add
                        i32.const 0
                        i32.store8 offset=12
                        i32.const 26
                      else
                        i32.const 24
                      end
                      local.get 14
                      i32.sub
                      local.get 7
                      local.get 5
                      call $fn_805
                      br 2 (;@7;)
                    end
                    local.get 13
                    local.get 11
                    i32.const 1
                    i32.ne
                    local.get 7
                    i32.const 2147483647
                    i32.ne
                    i32.or
                    i32.or
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      local.get 14
                      i32.const 15
                      i32.xor
                      local.get 2
                      call $fn_806
                      br 2 (;@7;)
                    end
                    local.get 0
                    local.get 2
                    local.get 13
                    local.get 7
                    local.get 11
                    i32.ne
                    i32.and
                    local.tee 3
                    i32.const 1
                    i32.shl
                    i32.const 6
                    i32.add
                    call $fn_293
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load
                    local.get 2
                    i32.add
                    i32.const 27
                    i32.store8
                    local.get 0
                    i32.load
                    local.get 2
                    i32.add
                    i32.const 0
                    i32.store8 offset=1
                    local.get 0
                    i32.load
                    local.tee 8
                    local.get 2
                    i32.add
                    local.get 7
                    i32.store offset=2 align=1
                    local.get 2
                    i32.const 6
                    i32.add
                    local.set 5
                    local.get 3
                    if  ;; label = @9
                      local.get 5
                      local.get 8
                      i32.add
                      i32.const 42
                      i32.store8
                      local.get 0
                      i32.load
                      local.get 2
                      i32.add
                      i32.const 0
                      i32.store8 offset=7
                    end
                    local.get 7
                    local.get 11
                    i32.eq
                    if  ;; label = @9
                      local.get 0
                      i32.const 22
                      call $fn_21
                      local.get 0
                      i32.const 0
                      call $fn_21
                      local.get 0
                      local.get 2
                      local.get 0
                      i32.load offset=4
                      i32.sub
                      i32.const 2
                      i32.add
                      call $fn_190
                      drop
                      br 2 (;@7;)
                    end
                    local.get 0
                    i32.const 26
                    i32.const 24
                    local.get 3
                    select
                    local.get 14
                    i32.sub
                    local.get 7
                    local.get 11
                    i32.sub
                    local.get 5
                    call $fn_805
                    br 1 (;@7;)
                  end
                  local.get 0
                  call $fn_233
                  br 5 (;@2;)
                end
                local.get 0
                local.get 6
                i32.store offset=24
                local.get 1
                i32.eqz
                br_if 1 (;@5;)
                local.get 0
                local.get 0
                i32.load offset=4
                local.tee 3
                local.get 12
                i32.sub
                local.tee 2
                call $fn_203
                br_if 4 (;@2;)
                local.get 3
                local.get 16
                i32.sub
                local.tee 12
                if  ;; label = @7
                  local.get 0
                  i32.load
                  local.get 16
                  i32.add
                  local.tee 5
                  local.get 2
                  i32.add
                  local.get 5
                  local.get 12
                  memory.copy
                end
                local.get 2
                i32.eqz
                br_if 1 (;@5;)
                local.get 0
                i32.load
                local.tee 12
                local.get 16
                i32.add
                local.get 3
                local.get 12
                i32.add
                local.get 2
                memory.copy
                br 1 (;@5;)
              end
            end
            local.get 0
            i32.const 5767
            i32.const 0
            call $fn_52
            br 2 (;@2;)
          end
          local.get 0
          local.get 5
          i32.const 0
          call $fn_52
          br 1 (;@2;)
        end
        local.get 0
        i32.const 6886
        i32.const 0
        call $fn_52
      end
      i32.const -1
      local.set 19
    end
    local.get 4
    i32.const 80
    i32.add
    global.set 0
    local.get 19)
  ;; Function 813
  (func $fn_813 (type 6) (param i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 4
    i32.add
    local.set 3
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load
    local.tee 4
    i32.const 1
    i32.ne
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 3
      local.get 2
      i32.store
      return
    end
    block  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 0
          i32.lt_s
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.tee 5
            local.get 5
            i32.load
            i32.store offset=4
            local.get 1
            i32.const 1
            i32.sub
            local.set 1
            br 1 (;@3;)
          end
        end
        local.get 3
        local.get 2
        i32.store
        br 1 (;@1;)
      end
      local.get 3
      local.get 3
      local.get 4
      local.get 1
      local.get 2
      call $fn_408
      local.set 1
      local.get 3
      local.get 0
      i32.load
      i32.const 2
      i32.shl
      i32.add
      local.get 1
      i32.store
      local.get 0
      i32.load
      local.set 4
    end
    local.get 0
    local.get 4
    i32.const 1
    i32.add
    i32.store
    local.get 0
    call $fn_359)
  ;; Function 814
  ;; Direct call path from QTS_RuntimeDumpMemoryUsage
  ;; Direct callers in the API: QTS_RuntimeDumpMemoryUsage
  (func $via_QTS_RuntimeDumpMemoryUsage_814 (type 6) (param i32 i32 i32)
    local.get 1
    block (result i32)  ;; label = @1
      local.get 2
      i32.load offset=76
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_583
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 2
      call $fn_583
    end
    local.tee 0
    i32.eq
    if  ;; label = @1
      return
    end
    local.get 0
    local.get 1
    i32.div_u
    drop)
  ;; Function 815
  (func $fn_815 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.const 5
    i32.shr_u
    local.tee 3
    local.get 0
    i32.load
    i32.lt_s
    if (result i32)  ;; label = @1
      local.get 0
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      i32.load offset=4
      local.get 1
      i32.shr_u
      i32.const 1
      i32.and
    else
      i32.const 0
    end)
  ;; Function 816
  (func $fn_816 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 3
    i32.const 31
    i32.le_u
    if  ;; label = @1
      local.get 2
      i32.const 0
      local.get 2
      i32.const 0
      i32.gt_s
      select
      local.set 5
      i32.const 32
      local.get 3
      i32.sub
      local.set 6
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 2
        local.get 5
        i32.eq
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          local.tee 7
          i32.add
          local.get 4
          local.get 1
          local.get 7
          i32.add
          i32.load
          local.tee 4
          local.get 3
          i32.shl
          i32.or
          i32.store
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          local.get 4
          local.get 6
          i32.shr_u
          local.set 4
          br 1 (;@2;)
        end
      end
      local.get 4
      return
    end
    i32.const 19634
    i32.const 18625
    i32.const 176
    i32.const 12377
    call $host_b
    unreachable)
  ;; Function 817
  (func $fn_817 (type 4) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.load
    local.tee 1
    i32.const 5
    i32.shl
    local.get 0
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    i32.load
    local.tee 0
    i32.clz
    i32.const -1
    i32.xor
    i32.add
    i32.const -1
    local.get 0
    select)
  ;; Function 818
  (func $fn_818 (type 22) (param i32 i32 i32) (result i64)
    (local i64)
    local.get 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        br_if 0 (;@2;)
        local.get 1
        i32.load
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        i32.const 0
        br 1 (;@1;)
      end
      local.get 1
      local.get 1
      call $fn_817
      local.tee 0
      i32.const -1021
      local.get 0
      local.get 2
      i32.sub
      i32.const 1
      i32.add
      local.tee 2
      local.get 2
      i32.const -1021
      i32.ge_s
      select
      local.tee 0
      i32.sub
      i32.const 1073
      i32.sub
      i32.const 0
      call $fn_344
      block (result i64)  ;; label = @2
        local.get 1
        i32.load
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          i64.load32_u offset=4
          br 1 (;@2;)
        end
        local.get 1
        i64.load offset=4 align=4
      end
      i32.const -1021
      local.get 0
      i32.sub
      i64.extend_i32_u
      i64.shl
      local.tee 3
      local.get 3
      i64.const 9007199254740991
      i64.gt_u
      local.tee 1
      i64.extend_i32_u
      i64.shr_u
      local.set 3
      local.get 1
      local.get 2
      i32.add
    end
    i32.store
    local.get 3)
  ;; Function 819
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_819 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=16
        local.tee 6
        local.get 2
        i32.gt_u
        if  ;; label = @3
          local.get 0
          i32.load
          local.get 2
          call $fn_32
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.set 5
        local.get 2
        local.get 6
        i32.sub
        local.tee 2
        local.get 0
        i32.load offset=20
        i32.ge_u
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.load offset=8
          local.get 0
          i32.load offset=4
          i32.sub
          i32.store
          local.get 5
          i32.const 22500
          local.get 3
          call $fn_149
          local.get 1
          i32.const 0
          i32.store
          i32.const -1
          local.set 4
          local.get 0
          i32.const -1
          i32.store offset=28
          br 2 (;@1;)
        end
        local.get 5
        local.get 0
        i32.load offset=24
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        call $fn_32
        local.set 2
      end
      local.get 1
      local.get 2
      i32.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 4)
  ;; Function 820
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_820 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=8
    local.tee 2
    i32.sub
    i32.const 1
    i32.le_s
    if  ;; label = @1
      local.get 1
      i32.const 0
      i32.store16
      local.get 0
      call $via_QTS_bjson_decode_205
      i32.const -1
      return
    end
    local.get 1
    local.get 2
    i32.load16_u align=1
    i32.store16
    local.get 0
    local.get 2
    i32.const 2
    i32.add
    i32.store offset=8
    i32.const 0)
  ;; Function 821
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_821 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=8
    local.tee 2
    i32.sub
    i32.const 7
    i32.le_s
    if  ;; label = @1
      local.get 1
      i64.const 0
      i64.store
      local.get 0
      call $via_QTS_bjson_decode_205
      i32.const -1
      return
    end
    local.get 1
    local.get 2
    i64.load align=1
    i64.store
    local.get 0
    local.get 2
    i32.const 8
    i32.add
    i32.store offset=8
    i32.const 0)
  ;; Function 822
  ;; Direct call path from QTS_bjson_encode
  (func $via_QTS_bjson_encode_822 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.load offset=32
        local.tee 3
        i32.lt_u
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          local.get 3
          i32.sub
          local.tee 3
          local.get 0
          i32.load offset=40
          local.tee 2
          i32.lt_u
          if  ;; label = @4
            local.get 0
            i32.load offset=36
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 2
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          i32.const -1
          local.set 4
          local.get 0
          i32.load
          local.get 0
          i32.const 36
          i32.add
          i32.const 4
          local.get 0
          i32.const 40
          i32.add
          local.get 3
          i32.const 1
          i32.add
          call $fn_84
          br_if 2 (;@1;)
          loop  ;; label = @4
            local.get 2
            local.get 0
            i32.load offset=40
            i32.ge_s
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=36
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.const 0
            i32.store
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 0
        i32.load
        local.get 0
        i32.const 44
        i32.add
        i32.const 4
        local.get 0
        i32.const 52
        i32.add
        local.get 0
        i32.load offset=48
        i32.const 1
        i32.add
        call $fn_84
        if  ;; label = @3
          i32.const -1
          local.set 4
          i32.const 0
          local.set 2
          br 1 (;@2;)
        end
        local.get 0
        local.get 0
        i32.load offset=48
        local.tee 2
        i32.const 1
        i32.add
        i32.store offset=48
        local.get 0
        i32.load offset=44
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 0
        i32.load offset=32
        local.get 3
        i32.add
        i32.store
        local.get 0
        i32.load offset=36
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.get 2
        local.get 0
        i32.load offset=32
        i32.add
        local.tee 2
        i32.store
        i32.const 0
        local.set 4
      end
      local.get 1
      local.get 2
      i32.store
    end
    local.get 4)
  ;; Function 823
  ;; Direct call path from QTS_bjson_encode
  (func $via_QTS_bjson_encode_823 (type 10) (param i32 i64)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i64.store offset=8
    local.get 0
    i32.const 4
    i32.add
    local.get 2
    i32.const 8
    i32.add
    i32.const 8
    call $fn_96
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 824
  (func $fn_824 (type 25) (param i32 i64 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 1
      i64.const -4294967297
      i64.le_u
      if  ;; label = @2
        local.get 0
        call $fn_37
        i32.const -1
        local.set 3
        br 1 (;@1;)
      end
      i32.const -1
      local.set 3
      local.get 0
      local.get 2
      call $fn_38
      local.tee 9
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i32.const 12
      i32.add
      local.get 4
      i32.const 8
      i32.add
      local.get 9
      i32.wrap_i64
      i32.const 19
      call $fn_119
      local.set 3
      i64.const 12884901888
      local.set 2
      local.get 4
      i32.load offset=8
      local.set 6
      local.get 4
      i32.load offset=12
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 5
            local.get 6
            i32.eq
            if  ;; label = @5
              i32.const 0
              local.set 3
              br 3 (;@2;)
            end
            local.get 0
            local.get 2
            call $fn_19
            local.get 0
            local.get 9
            local.get 7
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            local.tee 8
            i32.load offset=4
            local.get 9
            i32.const 0
            call $fn_24
            local.tee 2
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            i32.const -1
            local.set 3
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            local.get 0
            local.get 1
            local.get 8
            i32.load offset=4
            local.get 2
            i32.const 16384
            call $fn_841
            i32.const 0
            i32.ge_s
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        i32.const -1
        local.set 3
      end
      local.get 0
      local.get 7
      local.get 6
      call $fn_88
      local.get 0
      local.get 9
      call $fn_19
      local.get 0
      local.get 2
      call $fn_19
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 825
  ;; Direct callers in the API: QTS_GetSymbolDescriptionOrKey, QTS_IsGlobalSymbol
  (func $fn_825 (type 13) (param i32 i32) (result i64)
    (local i64 i64 i64 i32)
    local.get 0
    i64.load offset=208
    local.tee 2
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 2
      i32.wrap_i64
      local.tee 5
      local.get 5
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 0
    local.get 2
    i32.const 12080
    call $fn_295
    local.set 3
    local.get 0
    local.get 2
    call $fn_19
    local.get 0
    local.get 0
    local.get 3
    i32.const 9030
    call $fn_295
    local.tee 2
    local.get 3
    i32.const 1
    local.get 1
    call $fn_28
    local.get 0
    local.get 2
    call $fn_19
    local.get 0
    local.get 3
    call $fn_19)
  ;; Function 826
  (func $fn_826 (type 20) (param i32 i64 i32) (result i32)
    local.get 1
    i64.const -4294967297
    i64.le_u
    if  ;; label = @1
      local.get 0
      call $fn_37
      i32.const -1
      return
    end
    local.get 0
    i32.const 0
    local.get 1
    i32.wrap_i64
    local.get 2
    call $fn_74)
  ;; Function 827
  (func $fn_827 (type 4) (param i32) (result i32)
    i32.const 24011
    local.get 0
    i32.const 11
    call $fn_238
    i32.const 0
    i32.ne)
  ;; Function 828
  (func $fn_828 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    i32.const 23998
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        local.get 1
        i32.load offset=4
        local.tee 5
        i32.const 2147483647
        i32.and
        local.tee 6
        i32.ge_s
        br_if 0 (;@2;)
        local.get 1
        i32.const 16
        i32.add
        local.set 4
        block (result i32)  ;; label = @3
          local.get 5
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            br 1 (;@3;)
          end
          local.get 2
          local.get 4
          i32.add
          i32.load8_u
        end
        i32.const 37
        i32.ne
        br_if 0 (;@2;)
        i32.const 6179
        local.set 3
        local.get 2
        i32.const 2
        i32.add
        local.get 6
        i32.ge_s
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.const 1
        i32.add
        i32.const 2
        call $fn_580
        local.tee 2
        i32.const 0
        i32.ge_s
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 3
      call $fn_581
      i32.const -1
      local.set 2
    end
    local.get 2)
  ;; Function 829
  ;; Initial table slot: 310
  (func $fn_829 (type 2) (param i32 i64 i32 i32) (result i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 2
    i32.const 8
    i32.add
    local.get 3
    i64.load
    call $fn_72
    if (result i64)  ;; label = @1
      i64.const 25769803776
    else
      local.get 2
      i64.load offset=8
      i64.const 9218868437227405312
      i64.and
      i64.const 9218868437227405312
      i64.ne
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 830
  ;; Initial table slot: 309
  (func $fn_830 (type 2) (param i32 i64 i32 i32) (result i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 2
    i32.const 8
    i32.add
    local.get 3
    i64.load
    call $fn_72
    if (result i64)  ;; label = @1
      i64.const 25769803776
    else
      local.get 2
      i64.load offset=8
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405312
      i64.gt_u
      i64.extend_i32_u
      i64.const 4294967296
      i64.or
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 831
  (func $fn_831 (type 7) (param i32 i64) (result i64)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            i32.const 1
            i32.add
            br_table 1 (;@3;) 2 (;@2;) 0 (;@4;) 2 (;@2;)
          end
          local.get 1
          i64.const -38654705664
          i64.lt_u
          br_if 2 (;@1;)
          local.get 1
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
        local.get 1
        i32.wrap_i64
        local.tee 2
        i32.load16_u offset=6
        i32.const 6
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i64.load offset=32
        local.tee 1
        i64.const -4294967296
        i64.and
        i64.const 4294967296
        i64.eq
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 11937
      i32.const 0
      call $fn_22
      i64.const 25769803776
      local.set 1
    end
    local.get 1)
  ;; Function 832
  (func $fn_832 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 127
      i32.gt_u
      if  ;; label = @2
        i32.const 377
        local.set 3
        loop  ;; label = @3
          local.get 3
          local.get 4
          i32.lt_s
          br_if 2 (;@1;)
          local.get 3
          local.get 4
          i32.add
          i32.const 1
          i32.shr_u
          local.tee 5
          i32.const 2
          i32.shl
          i32.load offset=40144
          local.tee 6
          i32.const 15
          i32.shr_u
          local.tee 7
          local.get 1
          i32.gt_u
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.sub
            local.set 3
            br 1 (;@3;)
          end
          local.get 6
          i32.const 8
          i32.shr_u
          i32.const 127
          i32.and
          local.get 7
          i32.add
          local.get 1
          i32.le_u
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.add
            local.set 4
            br 1 (;@3;)
          end
        end
        local.get 0
        local.get 1
        local.get 2
        local.get 5
        local.get 6
        call $fn_564
        return
      end
      local.get 2
      if  ;; label = @2
        local.get 1
        i32.const 32
        i32.or
        local.get 1
        local.get 1
        i32.const 65
        i32.sub
        i32.const 26
        i32.lt_u
        select
        local.set 1
        br 1 (;@1;)
      end
      local.get 1
      i32.const 32
      i32.sub
      local.get 1
      local.get 1
      i32.const 97
      i32.sub
      i32.const 26
      i32.lt_u
      select
      local.set 1
    end
    local.get 0
    local.get 1
    i32.store
    i32.const 1)
  ;; Function 833
  (func $fn_833 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    i32.const 377
    local.set 1
    loop  ;; label = @1
      local.get 1
      local.get 2
      i32.ge_s
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.add
        i32.const 1
        i32.shr_u
        local.tee 3
        i32.const 2
        i32.shl
        i32.load offset=40144
        local.tee 4
        i32.const 15
        i32.shr_u
        local.tee 5
        local.get 0
        i32.gt_u
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.sub
          local.set 1
          br 2 (;@1;)
        end
        local.get 4
        i32.const 8
        i32.shr_u
        i32.const 127
        i32.and
        local.get 5
        i32.add
        local.get 0
        i32.gt_u
        if  ;; label = @3
          i32.const 1
          return
        else
          local.get 3
          i32.const 1
          i32.add
          local.set 2
          br 2 (;@1;)
        end
        unreachable
      end
    end
    local.get 0
    i32.const 41664
    i32.const 41856
    i32.const 6
    call $via_QTS_Eval_439)
  ;; Function 834
  (func $fn_834 (type 4) (param i32) (result i32)
    local.get 0
    i32.const 41888
    i32.const 42688
    i32.const 25
    call $via_QTS_Eval_439)

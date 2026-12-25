  ;; Function 800
  (func $fn_800 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 8
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i32.load offset=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 51520
        local.get 1
        call $fn_441
        local.tee 1
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          i32.const -2
          return
        end
        local.get 1
        i32.const 29
        i32.le_u
        if (result i32)  ;; label = @3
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
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_795
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 0
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i32.store offset=4
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store
    i32.const 0)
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
    (local i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=8
      local.set 2
      local.get 5
      i32.load offset=12
      local.set 3
      local.get 5
      i32.load offset=16
      local.set 4
      local.get 5
      i32.load offset=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load
        local.tee 2
        i32.const 131070
        i32.ge_u
        local.set 3
      end
      local.get 3
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 6
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 8320
          i32.const 0
          call $fn_53
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.shr_u
        local.tee 3
        i32.eqz
        local.set 4
      end
      block  ;; label = @2
        local.get 4
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 3
            i32.const -1
            call $fn_190
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 0
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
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
          if (result i32)  ;; label = @4
            local.get 4
            i32.const 8
            i32.sub
            i32.load
          else
            local.get 2
          end
          i32.const 65535
          i32.le_u
          local.set 2
          local.get 0
          i32.load offset=48
          local.set 4
        end
        local.get 2
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          i32.const 37
          i32.const 36
          local.get 4
          select
          global.get 1
          select
          local.set 2
          global.get 1
          i32.eqz
          local.get 6
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 3
            call $fn_568
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 2
          i32.const 0
          global.get 1
          select
          local.set 2
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.get 1
              i32.load
              i32.ge_s
              br_if 3 (;@2;)
              local.get 2
              i32.const 2
              i32.shl
              local.tee 3
              local.get 1
              i32.load offset=8
              i32.add
              i32.load16_u
              local.set 4
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 4
              call $via_QTS_bjson_encode_27
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.load offset=8
              local.get 3
              i32.add
              i32.load offset=4
              i32.const 1
              i32.sub
              local.tee 3
              i32.const -2
              i32.eq
              local.set 4
              i32.const -1
              local.get 3
              local.get 4
              select
              i32.const 65535
              i32.and
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 3
              call $via_QTS_bjson_encode_27
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 2
              i32.add
              local.set 2
              br 1 (;@4;)
            end
          end
        end
        local.get 2
        i32.const 39
        i32.const 38
        local.get 4
        select
        global.get 1
        select
        local.set 2
        global.get 1
        i32.eqz
        local.get 6
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          local.get 3
          call $fn_568
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 2
        i32.const 0
        global.get 1
        select
        local.set 2
        loop  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 1
            i32.load
            i32.ge_s
            br_if 2 (;@2;)
            local.get 2
            i32.const 2
            i32.shl
            local.tee 3
            local.get 1
            i32.load offset=8
            i32.add
            i32.load
            local.set 4
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 4
            call $fn_191
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=8
            local.tee 4
            local.get 3
            i32.add
            i32.load offset=4
            i32.const 1
            i32.sub
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            call $fn_191
            i32.const 7
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 2
            i32.add
            local.set 2
            br 1 (;@3;)
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      unreachable
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i32.store offset=4
    local.get 5
    local.get 2
    i32.store offset=8
    local.get 5
    local.get 3
    i32.store offset=12
    local.get 5
    local.get 4
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 803
  (func $fn_803 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
      local.set 2
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 4
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          if (result i32)  ;; label = @4
            local.get 3
          else
            local.get 2
            i32.load
            i32.load8_u
            i32.const 91
            i32.eq
          end
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 4
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 2
              call $fn_572
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 0
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 2
            i32.const 1
            call $fn_358
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 2
            i32.const 1073741823
            i32.gt_u
            br_if 2 (;@2;)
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
            if (result i32)  ;; label = @5
              local.get 2
              local.get 0
              i32.load offset=40
              local.tee 0
              call $fn_166
            else
              local.get 2
            end
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 1
            local.get 2
            local.get 2
            call $fn_442
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 0
          end
          global.get 1
          local.get 0
          i32.or
          i32.eqz
          br_if 1 (;@2;)
          global.get 1
          i32.eqz
          local.get 4
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 1
            call $fn_122
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i32.const 0)
  ;; Function 804
  (func $fn_804 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 68
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 3
      i32.load offset=16
      local.set 5
      local.get 3
      i32.load offset=20
      local.set 6
      local.get 3
      i32.load offset=24
      local.set 8
      local.get 3
      i32.load offset=28
      local.set 9
      local.get 3
      i32.load offset=32
      local.set 10
      local.get 3
      i32.load offset=36
      local.set 11
      local.get 3
      i32.load offset=40
      local.set 12
      local.get 3
      i32.load offset=44
      local.set 13
      local.get 3
      i32.load offset=48
      local.set 14
      local.get 3
      i32.load offset=52
      local.set 15
      local.get 3
      i32.load offset=56
      local.set 16
      local.get 3
      i32.load offset=60
      local.set 17
      local.get 3
      i32.load offset=64
      local.set 18
      local.get 3
      i32.load offset=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 80
        i32.sub
        local.tee 4
        global.set 0
        local.get 0
        i32.load offset=16
        local.set 5
        local.get 4
        local.get 0
        i32.load offset=12
        local.tee 2
        i32.store offset=52
        local.get 4
        i32.const 0
        i32.store offset=48
        local.get 4
        i64.const 0
        i64.store offset=40 align=4
        local.get 4
        local.get 2
        i32.store offset=72
        local.get 4
        i32.const 0
        i32.store offset=68
        local.get 4
        i64.const 0
        i64.store offset=60 align=4
        local.get 4
        local.get 2
        i32.store offset=32
        local.get 4
        i32.const 0
        i32.store offset=28
        local.get 4
        i64.const 0
        i64.store offset=20 align=4
        local.get 4
        local.get 2
        i32.store offset=12
        local.get 4
        i32.const 0
        i32.store offset=8
        local.get 4
        i64.const 0
        i64.store align=4
        local.get 4
        local.get 5
        i32.const 84
        local.get 5
        select
        local.tee 2
        i32.store offset=56
        local.get 4
        local.get 2
        i32.store offset=76
        local.get 4
        local.get 2
        i32.store offset=36
        local.get 4
        local.get 2
        i32.store offset=16
        local.get 4
        i32.const 40
        i32.add
        local.set 5
        i32.const 4
        i32.const 1
        local.get 1
        select
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 5
        local.get 2
        call $fn_357
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.load offset=48
        local.set 12
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=40
            local.set 9
            local.get 0
            i32.load offset=8
            local.set 10
            local.get 0
            i32.load
            local.set 11
            local.get 4
            i32.const 60
            i32.add
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            local.get 12
            local.get 9
            local.get 10
            local.get 11
            i32.const 1
            call $fn_259
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.const 1
          local.get 2
          select
          i32.eqz
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 7
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 5
            call $fn_260
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.load offset=48
            local.set 12
            local.get 2
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=8
            local.set 5
            local.get 0
            i32.load
            local.set 9
            local.get 4
            i32.load offset=40
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 4
            local.get 12
            local.get 2
            local.get 5
            local.get 9
            i32.const 1
            call $fn_259
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            br_if 1 (;@3;)
            i32.const 2136624
            local.set 11
            i32.const 65
            local.set 10
            i32.const 26
            local.set 16
            local.get 4
            i32.load offset=68
            local.set 17
            local.get 4
            i32.load offset=60
            local.set 18
            i32.const -1
            local.set 9
            i32.const -1
            local.set 5
          end
          block  ;; label = @4
            loop  ;; label = @5
              local.get 2
              local.get 15
              local.get 18
              i32.lt_u
              global.get 1
              select
              local.tee 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 17
                  local.get 15
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 2
                  i32.load
                  local.set 6
                  local.get 6
                  local.get 2
                  i32.load offset=4
                  local.tee 2
                  i32.gt_u
                  local.set 14
                  local.get 6
                  local.get 2
                  local.get 14
                  select
                  local.set 14
                end
                loop  ;; label = @7
                  local.get 2
                  local.get 6
                  local.get 14
                  i32.ne
                  global.get 1
                  select
                  local.tee 2
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 6
                        local.get 10
                        local.get 16
                        i32.add
                        i32.lt_u
                        local.get 6
                        local.get 10
                        i32.ge_u
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          local.get 8
                          i32.const 1
                          i32.add
                          local.tee 8
                          i32.const 378
                          i32.ge_u
                          local.tee 2
                          br_if 7 (;@4;)
                          local.get 8
                          i32.const 2
                          i32.shl
                          i32.load offset=40144
                          local.tee 11
                          i32.const 15
                          i32.shr_u
                          local.set 10
                          local.get 11
                          i32.const 8
                          i32.shr_u
                          i32.const 127
                          i32.and
                          local.set 16
                          br 1 (;@10;)
                        end
                      end
                      local.get 5
                      i32.const -1
                      i32.ne
                      local.set 13
                      local.get 6
                      local.get 8
                      local.get 11
                      local.get 1
                      call $fn_798
                      local.set 2
                    end
                    block  ;; label = @9
                      local.get 13
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if (result i32)  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          local.get 9
                          i32.eq
                          local.tee 13
                          if  ;; label = @12
                            local.get 9
                            local.set 2
                            br 3 (;@9;)
                          end
                          local.get 4
                          i32.const 20
                          i32.add
                          local.set 13
                        end
                        global.get 1
                        i32.eqz
                        local.get 7
                        i32.const 4
                        i32.eq
                        i32.or
                        if (result i32)  ;; label = @11
                          local.get 13
                          local.get 5
                          local.get 9
                          call $fn_113
                          i32.const 4
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        else
                          local.get 5
                        end
                      else
                        local.get 5
                      end
                      local.get 2
                      global.get 1
                      select
                      local.set 5
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      i32.const 1
                      i32.add
                      local.set 6
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 9
                      br 2 (;@7;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 15
                  i32.const 2
                  i32.add
                  local.set 15
                  br 2 (;@5;)
                end
              end
            end
            local.get 1
            local.get 5
            i32.const -1
            i32.eq
            global.get 1
            select
            local.set 1
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                if  ;; label = @7
                  local.get 4
                  i32.load offset=28
                  local.set 6
                  br 2 (;@5;)
                end
                local.get 4
                i32.const 20
                i32.add
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 1
                local.get 5
                local.get 9
                call $fn_113
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 4
                i32.load offset=28
                local.set 6
                local.get 1
                br_if 3 (;@3;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 10
              local.get 4
              i32.load offset=20
              local.tee 1
              i32.const 2
              i32.div_s
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 6
              local.get 2
              i32.const 8
              i32.const 85
              i32.const 0
              call $fn_218
              i32.const 6
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 1
                local.get 10
                i32.gt_u
                if  ;; label = @7
                  local.get 6
                  local.get 10
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 5
                  i32.load
                  local.set 9
                  local.get 5
                  i32.load offset=4
                  local.set 8
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 10
                      i32.const 2
                      i32.add
                      local.tee 10
                      local.get 1
                      i32.ge_u
                      br_if 0 (;@9;)
                      local.get 6
                      local.get 10
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 5
                      i32.load
                      local.get 8
                      i32.gt_u
                      br_if 0 (;@9;)
                      local.get 8
                      local.get 5
                      i32.load offset=4
                      local.tee 5
                      i32.lt_u
                      local.set 11
                      local.get 5
                      local.get 8
                      local.get 11
                      select
                      local.set 8
                      br 1 (;@8;)
                    end
                  end
                  local.get 6
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 5
                  local.get 8
                  i32.store offset=4
                  local.get 5
                  local.get 9
                  i32.store
                  local.get 2
                  i32.const 2
                  i32.add
                  local.set 2
                  br 1 (;@6;)
                end
              end
              i32.const 0
              local.set 8
              local.get 0
              i32.const 0
              i32.store
              local.get 0
              local.set 1
              local.get 4
              i32.load
              local.set 5
              local.get 4
              i32.load offset=8
              local.set 0
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 1
              local.get 6
              local.get 2
              local.get 0
              local.get 5
              i32.const 0
              call $fn_259
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              br_if 2 (;@3;)
              local.get 4
              i32.load offset=76
              local.set 2
              local.get 4
              i32.load offset=72
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 1
              local.get 17
              i32.const 0
              local.get 2
              call_indirect (type 1)
              i32.const 8
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.load offset=56
              local.set 2
              local.get 4
              i32.load offset=52
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 1
              local.get 12
              i32.const 0
              local.get 2
              call_indirect (type 1)
              i32.const 9
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.load offset=36
              local.set 2
              local.get 4
              i32.load offset=32
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 1
              local.get 6
              i32.const 0
              local.get 2
              call_indirect (type 1)
              i32.const 10
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.load offset=16
              local.set 2
              local.get 4
              i32.load offset=12
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 1
              local.get 0
              i32.const 0
              local.get 2
              call_indirect (type 1)
              i32.const 11
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 0
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 23173
            i32.const 18591
            i32.const 699
            i32.const 14110
            call $host_b
            unreachable
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.load offset=68
          local.set 1
          local.get 4
          i32.load offset=76
          local.set 2
          local.get 4
          i32.load offset=72
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 12
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 0
          local.get 2
          call_indirect (type 1)
          i32.const 12
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 0
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.load offset=56
          local.set 1
          local.get 4
          i32.load offset=52
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 13
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          i32.const 0
          local.get 1
          call_indirect (type 1)
          i32.const 13
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 0
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.load offset=36
          local.set 1
          local.get 4
          i32.load offset=32
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          i32.const 0
          local.get 1
          call_indirect (type 1)
          i32.const 14
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 0
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.load offset=8
          local.set 1
          local.get 4
          i32.load offset=16
          local.set 2
          local.get 4
          i32.load offset=12
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 15
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 0
          local.get 2
          call_indirect (type 1)
          drop
          i32.const 15
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 8
        i32.const -1
        global.get 1
        select
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 80
        i32.add
        global.set 0
        local.get 8
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 5
    i32.store offset=16
    local.get 3
    local.get 6
    i32.store offset=20
    local.get 3
    local.get 8
    i32.store offset=24
    local.get 3
    local.get 9
    i32.store offset=28
    local.get 3
    local.get 10
    i32.store offset=32
    local.get 3
    local.get 11
    i32.store offset=36
    local.get 3
    local.get 12
    i32.store offset=40
    local.get 3
    local.get 13
    i32.store offset=44
    local.get 3
    local.get 14
    i32.store offset=48
    local.get 3
    local.get 15
    i32.store offset=52
    local.get 3
    local.get 16
    i32.store offset=56
    local.get 3
    local.get 17
    i32.store offset=60
    local.get 3
    local.get 18
    i32.store offset=64
    global.get 2
    global.get 2
    i32.load
    i32.const 68
    i32.add
    i32.store
    i32.const 0)
  ;; Function 805
  (func $fn_805 (type 19) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 16
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 3
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_22
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        i32.const 0
        call $fn_22
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_191
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        local.get 0
        i32.load offset=4
        i32.sub
        i32.const 4
        i32.sub
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_191
        drop
        i32.const 3
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store)
  ;; Function 806
  (func $fn_806 (type 6) (param i32 i32 i32)
    (local i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
      local.set 2
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_22
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 0
        i32.load offset=4
        i32.sub
        i32.const 4
        i32.sub
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_191
        drop
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 807
  (func $fn_807 (type 0) (param i32 i32)
    (local i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
      local.set 2
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 65535
        i32.le_s
        local.set 4
        local.get 0
        i32.load offset=48
        local.set 2
      end
      local.get 4
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 2
        i32.const 2
        i32.const 1
        local.get 2
        select
        global.get 1
        select
        local.set 2
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          local.get 1
          call $fn_568
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          return
        end
      end
      local.get 2
      i32.const 4
      i32.const 3
      local.get 2
      select
      global.get 1
      select
      local.set 2
      global.get 1
      i32.eqz
      local.get 3
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 1
        call $fn_190
        drop
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 808
  (func $fn_808 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 60
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=8
      local.set 3
      local.get 2
      i32.load offset=12
      local.set 4
      local.get 2
      i32.load offset=16
      local.set 5
      local.get 2
      i32.load offset=20
      local.set 6
      local.get 2
      i32.load offset=24
      local.set 8
      local.get 2
      i32.load offset=28
      local.set 9
      local.get 2
      i32.load offset=32
      local.set 10
      local.get 2
      i32.load offset=36
      local.set 11
      local.get 2
      i32.load offset=40
      local.set 12
      local.get 2
      i32.load offset=44
      local.set 13
      local.get 2
      i32.load offset=48
      local.set 14
      local.get 2
      i32.load offset=52
      local.set 15
      local.get 2
      i32.load offset=56
      local.set 16
      local.get 2
      i32.load offset=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=20
        local.tee 4
        i32.eqz
        local.set 3
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                i32.const -1
                global.get 1
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 7
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_802
                  i32.const 0
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 0
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.eqz
                  local.tee 0
                  br_if 2 (;@5;)
                  br 3 (;@4;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.load offset=76
                i32.load offset=16
                local.tee 3
                i32.const 16
                i32.add
                local.set 8
                local.get 3
                i32.load offset=8
                local.set 3
                local.get 4
                i32.const 2
                i32.shl
                local.set 4
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 8
                i32.const 0
                local.get 4
                local.get 3
                call_indirect (type 1)
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 8
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 8
                i32.eqz
                br_if 3 (;@3;)
                local.get 1
                i32.load offset=24
                local.set 10
                loop  ;; label = @7
                  local.get 6
                  local.get 10
                  i32.ne
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=32
                    local.get 6
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 3
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 9
                        local.get 3
                        i32.load
                        local.tee 3
                        i32.eqz
                        local.tee 11
                        br_if 0 (;@10;)
                        i32.const 1
                        local.set 9
                        local.get 3
                        i32.load offset=8
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 8
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 3
                        i32.store
                        local.get 5
                        i32.const 1
                        i32.add
                        local.set 5
                        local.set 9
                        br 1 (;@9;)
                      end
                    end
                    local.get 6
                    i32.const 1
                    i32.add
                    local.set 6
                    br 1 (;@7;)
                  end
                end
                local.get 5
                local.get 1
                i32.load offset=20
                i32.gt_u
                local.tee 4
                br_if 4 (;@2;)
                i32.const 0
                local.set 6
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 8
                local.get 5
                i32.const 4
                i32.const 83
                i32.const 0
                call $fn_218
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.const 0
                local.get 5
                i32.const 0
                i32.gt_s
                select
                local.set 14
                local.get 5
                i32.const 1
                i32.sub
                local.set 15
                i32.const -1
                local.set 4
              end
              loop  ;; label = @6
                local.get 3
                local.get 6
                local.get 14
                i32.ne
                global.get 1
                select
                local.tee 3
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    local.get 6
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 3
                    i32.load
                    local.set 10
                  end
                  block (result i32)  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 9
                        br_if 0 (;@10;)
                        local.get 6
                        local.get 15
                        i32.ne
                        local.tee 5
                        local.get 1
                        i32.load
                        i32.or
                        local.tee 3
                        br_if 0 (;@10;)
                        i32.const 1
                        local.set 11
                        i32.const 0
                        br 2 (;@8;)
                      end
                      i32.const 0
                      local.set 11
                    end
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 3
                    i32.eq
                    i32.or
                    if (result i32)  ;; label = @9
                      local.get 0
                      i32.const 15
                      i32.const 0
                      call $fn_190
                      i32.const 3
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    else
                      local.get 5
                    end
                  end
                  local.set 5
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 10
                    i32.const 12
                    i32.add
                    local.set 16
                    i32.const 0
                    local.set 3
                  end
                  loop  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      local.get 10
                      i32.load offset=8
                      i32.lt_u
                      local.set 12
                    end
                    local.get 12
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 16
                        local.get 3
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.set 12
                      end
                      global.get 1
                      i32.eqz
                      local.get 7
                      i32.const 4
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 12
                        call $fn_807
                        i32.const 4
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        i32.const 1
                        i32.add
                        local.set 3
                        br 2 (;@8;)
                      end
                    end
                  end
                  local.get 3
                  local.get 11
                  i32.eqz
                  global.get 1
                  select
                  local.tee 3
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 5
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 13
                      local.get 4
                      call $fn_190
                      i32.const 5
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 4
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 5
                      local.get 0
                      i32.load
                      i32.add
                      local.tee 3
                      local.get 0
                      i32.load offset=4
                      local.tee 10
                      local.get 5
                      i32.sub
                      i32.const 4
                      i32.sub
                      local.tee 5
                      i32.store align=1
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.add
                    local.set 6
                    br 2 (;@6;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load
                i32.eqz
                local.set 3
              end
              block  ;; label = @6
                global.get 1
                i32.const 1
                local.get 3
                select
                i32.eqz
                br_if 0 (;@6;)
                i32.const 0
                local.get 13
                local.get 9
                global.get 1
                select
                local.tee 13
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if (result i32)  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 6
                  i32.eq
                  i32.or
                  if (result i32)  ;; label = @8
                    local.get 0
                    i32.const 15
                    i32.const 0
                    call $fn_190
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  else
                    local.get 3
                  end
                else
                  local.get 3
                end
                global.get 1
                i32.eqz
                local.get 13
                i32.eqz
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                i32.and
                select
                local.set 3
                global.get 1
                i32.eqz
                local.get 7
                i32.const 7
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_802
                  i32.const 7
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 1
                end
                local.get 1
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=76
                    i32.load offset=16
                    local.tee 0
                    i32.const 16
                    i32.add
                    local.set 1
                    local.get 0
                    i32.load offset=8
                    local.set 0
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 1
                    local.get 8
                    i32.const 0
                    local.get 0
                    call_indirect (type 1)
                    i32.const 8
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 0
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const -1
                    return
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  i32.eqz
                  local.tee 1
                  br_if 1 (;@6;)
                  local.get 3
                  local.get 0
                  i32.load
                  i32.add
                  local.tee 1
                  local.get 0
                  i32.load offset=4
                  local.get 3
                  i32.sub
                  i32.const 4
                  i32.sub
                  i32.store align=1
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 4
                  i32.const -1
                  i32.ne
                  if  ;; label = @8
                    local.get 4
                    local.get 0
                    i32.load
                    i32.add
                    local.tee 9
                    i32.load align=1
                    local.get 9
                    local.get 0
                    i32.load offset=4
                    local.tee 3
                    local.get 4
                    i32.sub
                    i32.const 4
                    i32.sub
                    i32.store align=1
                    local.set 4
                    br 1 (;@7;)
                  end
                end
                local.get 0
                i32.load offset=76
                i32.load offset=16
                local.tee 0
                i32.const 16
                i32.add
                local.set 1
                local.get 0
                i32.load offset=8
                local.set 0
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 9
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 1
                local.get 8
                i32.const 0
                local.get 0
                call_indirect (type 1)
                i32.const 9
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 0
              end
            end
            local.get 3
            i32.const 0
            global.get 1
            select
            local.set 3
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            return
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 10
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_234
          i32.const 10
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 7906
        i32.const 18558
        i32.const 1306
        i32.const 5118
        call $host_b
        unreachable
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i32.store offset=4
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    local.get 4
    i32.store offset=12
    local.get 2
    local.get 5
    i32.store offset=16
    local.get 2
    local.get 6
    i32.store offset=20
    local.get 2
    local.get 8
    i32.store offset=24
    local.get 2
    local.get 9
    i32.store offset=28
    local.get 2
    local.get 10
    i32.store offset=32
    local.get 2
    local.get 11
    i32.store offset=36
    local.get 2
    local.get 12
    i32.store offset=40
    local.get 2
    local.get 13
    i32.store offset=44
    local.get 2
    local.get 14
    i32.store offset=48
    local.get 2
    local.get 15
    i32.store offset=52
    local.get 2
    local.get 16
    i32.store offset=56
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i32.const 0)
  ;; Function 809
  (func $fn_809 (type 4) (param i32) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 8
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i32.load offset=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 2
      end
      global.get 1
      if (result i32)  ;; label = @2
        local.get 1
      else
        local.get 0
        i32.load offset=68
        local.tee 1
        i32.const 0
        i32.lt_s
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.const 72
        i32.add
        global.get 1
        select
        local.set 1
        global.get 1
        i32.eqz
        local.get 2
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 0
          i32.const 0
          call $fn_573
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store offset=68
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i32.store offset=4
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store
    i32.const 0)
  ;; Function 810
  (func $fn_810 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 40
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 5
      local.get 3
      i32.load offset=16
      local.set 6
      local.get 3
      i32.load offset=20
      local.set 7
      local.get 3
      i32.load offset=24
      local.set 8
      local.get 3
      i32.load offset=28
      local.set 9
      local.get 3
      i32.load offset=32
      local.set 10
      local.get 3
      i32.load offset=36
      local.set 3
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=80
        local.tee 6
        i32.eqz
        local.set 5
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=84
          local.get 6
          i32.add
          local.set 10
          i32.const 1
          local.set 5
          local.get 1
          call $fn_66
          local.set 9
        end
        loop  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            local.get 10
            i32.ge_u
            br_if 2 (;@2;)
            local.get 9
            local.get 6
            call $fn_66
            local.tee 3
            i32.ne
            local.set 7
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              br_if 1 (;@4;)
              local.get 1
              local.get 6
              local.get 9
              call $fn_126
              local.tee 7
              br_if 1 (;@4;)
            end
            local.get 2
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 7
              local.get 5
              i32.const 255
              i32.and
              global.get 1
              select
              local.set 7
              global.get 1
              i32.eqz
              local.get 4
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                call $fn_22
                i32.const 0
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
            end
            local.get 8
            local.get 8
            i32.const 1
            i32.add
            global.get 1
            select
            local.set 8
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            local.get 3
            local.get 6
            i32.add
            i32.const 2
            i32.add
            local.set 6
            br 1 (;@3;)
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 5
    i32.store offset=12
    local.get 4
    local.get 6
    i32.store offset=16
    local.get 4
    local.get 7
    i32.store offset=20
    local.get 4
    local.get 8
    i32.store offset=24
    local.get 4
    local.get 9
    i32.store offset=28
    local.get 4
    local.get 10
    i32.store offset=32
    local.get 4
    local.get 3
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i32.const 0)
  ;; Function 811
  (func $fn_811 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 36
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
      local.set 4
      local.get 2
      i32.load offset=12
      local.set 5
      local.get 2
      i32.load offset=16
      local.set 6
      local.get 2
      i32.load offset=20
      local.set 7
      local.get 2
      i32.load offset=24
      local.set 8
      local.get 2
      i32.load offset=28
      local.set 9
      local.get 2
      i32.load offset=32
      local.set 2
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        local.get 1
        i32.load
        local.set 5
      end
      loop  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 2
            local.set 6
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      i32.load8_u
                      local.tee 8
                      i32.const 105
                      i32.sub
                      br_table 4 (;@5;) 2 (;@7;) 2 (;@7;) 2 (;@7;) 0 (;@9;) 1 (;@8;)
                    end
                    i32.const 4
                    local.set 6
                    br 3 (;@5;)
                  end
                  local.get 8
                  i32.const 115
                  i32.eq
                  br_if 1 (;@6;)
                end
                local.get 1
                local.get 5
                i32.store
                br 3 (;@3;)
              end
              i32.const 8
              local.set 6
            end
            local.get 4
            local.get 6
            i32.and
            local.set 9
          end
          local.get 2
          local.get 9
          global.get 1
          select
          local.tee 2
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              local.get 8
              i32.store
            end
            global.get 1
            i32.eqz
            local.get 3
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 23871
              local.get 7
              call $fn_53
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            local.get 4
            i32.const -1
            global.get 1
            select
            local.set 4
          end
          global.get 1
          i32.eqz
          local.get 2
          i32.eqz
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          i32.and
          if  ;; label = @4
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            local.get 4
            local.get 6
            i32.or
            local.set 4
            br 2 (;@2;)
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 16
        i32.add
        global.set 0
        local.get 4
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 4
    i32.store offset=8
    local.get 3
    local.get 5
    i32.store offset=12
    local.get 3
    local.get 6
    i32.store offset=16
    local.get 3
    local.get 7
    i32.store offset=20
    local.get 3
    local.get 8
    i32.store offset=24
    local.get 3
    local.get 9
    i32.store offset=28
    local.get 3
    local.get 2
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i32.const 0)
  ;; Function 812
  (func $fn_812 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 92
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=8
      local.set 2
      local.get 5
      i32.load offset=12
      local.set 3
      local.get 5
      i32.load offset=16
      local.set 4
      local.get 5
      i32.load offset=20
      local.set 7
      local.get 5
      i32.load offset=24
      local.set 8
      local.get 5
      i32.load offset=28
      local.set 9
      local.get 5
      i32.load offset=32
      local.set 10
      local.get 5
      i32.load offset=36
      local.set 11
      local.get 5
      i32.load offset=40
      local.set 12
      local.get 5
      i32.load offset=44
      local.set 13
      local.get 5
      i32.load offset=48
      local.set 14
      local.get 5
      i32.load offset=52
      local.set 15
      local.get 5
      i32.load offset=56
      local.set 16
      local.get 5
      i32.load offset=60
      local.set 17
      local.get 5
      i32.load offset=64
      local.set 18
      local.get 5
      i32.load offset=68
      local.set 19
      local.get 5
      i32.load offset=72
      local.set 22
      local.get 5
      i32.load offset=76
      local.set 20
      local.get 5
      i32.load offset=80
      local.set 21
      local.get 5
      i32.load offset=84
      local.set 23
      local.get 5
      i32.load offset=88
      local.set 24
      local.get 5
      i32.load offset=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 80
        i32.sub
        local.tee 7
        global.set 0
        i32.const 20
        local.get 1
        i32.sub
        local.set 23
        local.get 0
        i32.const 80
        i32.add
        local.set 17
        local.get 1
        i32.const 1
        i32.shl
        local.tee 2
        i32.const 32
        i32.or
        local.set 19
        local.get 0
        i32.load offset=4
        local.set 18
        local.get 1
        i32.const 19
        i32.add
        local.set 22
        local.get 0
        i32.const 104
        i32.add
        local.set 14
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              loop  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load offset=24
                  local.tee 8
                  local.get 0
                  i32.load offset=28
                  i32.ge_u
                  br_if 5 (;@2;)
                  local.get 8
                  i32.load8_u
                  local.tee 2
                  i32.const 41
                  i32.eq
                  local.get 2
                  i32.const 124
                  i32.eq
                  i32.or
                  br_if 5 (;@2;)
                  local.get 0
                  i32.load offset=4
                  local.set 12
                  local.get 7
                  local.get 8
                  i32.store offset=40
                  local.get 2
                  i32.const 91
                  i32.sub
                  local.set 3
                end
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
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              block  ;; label = @22
                                                local.get 3
                                                br_table 3 (;@19;) 2 (;@20;) 5 (;@17;) 10 (;@12;) 0 (;@22;)
                                              end
                                              local.get 2
                                              i32.const 36
                                              i32.sub
                                              local.set 3
                                            end
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        local.get 3
                                                        br_table 1 (;@25;) 11 (;@15;) 11 (;@15;) 11 (;@15;) 5 (;@21;) 11 (;@15;) 22 (;@4;) 22 (;@4;) 11 (;@15;) 11 (;@15;) 3 (;@23;) 0 (;@26;)
                                                      end
                                                      local.get 2
                                                      i32.const 123
                                                      i32.sub
                                                      local.tee 3
                                                      br_table 3 (;@22;) 10 (;@15;) 8 (;@17;) 9 (;@16;)
                                                    end
                                                    local.get 7
                                                    local.get 8
                                                    i32.const 1
                                                    i32.add
                                                    local.tee 8
                                                    i32.store offset=40
                                                    i32.const 12
                                                    i32.const 11
                                                    local.get 0
                                                    i32.load offset=52
                                                    select
                                                    local.set 2
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 6
                                                  i32.eqz
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 0
                                                    local.get 2
                                                    call $fn_22
                                                    i32.const 0
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  br_if 15 (;@8;)
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 7
                                                  local.get 8
                                                  i32.const 1
                                                  i32.add
                                                  i32.store offset=40
                                                  local.get 0
                                                  i32.load offset=64
                                                  local.set 10
                                                  local.get 1
                                                  i32.eqz
                                                  local.tee 2
                                                  br_if 9 (;@14;)
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 6
                                                i32.const 1
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  i32.const 44
                                                  call $fn_22
                                                  i32.const 1
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  i32.const 6
                                                  i32.const 5
                                                  local.get 0
                                                  i32.load offset=56
                                                  select
                                                  local.set 2
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 6
                                                i32.const 2
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 2
                                                  call $fn_22
                                                  i32.const 2
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                end
                                                global.get 1
                                                i32.eqz
                                                br_if 4 (;@18;)
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 0
                                                i32.load offset=40
                                                local.set 2
                                              end
                                              local.get 2
                                              global.get 1
                                              i32.const 2
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                local.get 6
                                                i32.const 3
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  i32.const 8982
                                                  i32.const 0
                                                  call $fn_53
                                                  i32.const 3
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                end
                                                global.get 1
                                                i32.eqz
                                                br_if 19 (;@3;)
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 8
                                                i32.load8_u offset=1
                                                i32.const 58
                                                i32.sub
                                                i32.const 255
                                                i32.and
                                                i32.const 246
                                                i32.lt_u
                                                local.tee 2
                                                br_if 7 (;@15;)
                                                local.get 7
                                                local.get 8
                                                i32.const 1
                                                i32.add
                                                i32.store offset=44
                                                local.get 7
                                                i32.const 44
                                                i32.add
                                                local.tee 3
                                                i32.const 1
                                                call $fn_359
                                                drop
                                                block  ;; label = @23
                                                  local.get 7
                                                  i32.load offset=44
                                                  local.tee 2
                                                  i32.load8_u
                                                  local.tee 4
                                                  i32.const 44
                                                  i32.ne
                                                  local.tee 9
                                                  br_if 0 (;@23;)
                                                  local.get 7
                                                  local.get 2
                                                  i32.const 1
                                                  i32.add
                                                  i32.store offset=44
                                                  local.get 2
                                                  i32.load8_u offset=1
                                                  local.tee 4
                                                  i32.const 58
                                                  i32.sub
                                                  i32.const 255
                                                  i32.and
                                                  i32.const 246
                                                  i32.lt_u
                                                  br_if 0 (;@23;)
                                                  local.get 3
                                                  i32.const 1
                                                  call $fn_359
                                                  drop
                                                  local.get 7
                                                  i32.load offset=44
                                                  i32.load8_u
                                                  local.set 4
                                                end
                                                local.get 4
                                                i32.const 255
                                                i32.and
                                                i32.const 125
                                                i32.ne
                                                local.tee 2
                                                br_if 7 (;@15;)
                                                br 18 (;@4;)
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 8
                                              i32.load8_u offset=1
                                              i32.const 63
                                              i32.eq
                                              local.set 2
                                            end
                                            block  ;; label = @21
                                              local.get 2
                                              global.get 1
                                              i32.const 2
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  i32.const 3
                                                  local.set 11
                                                  i32.const 0
                                                  local.set 10
                                                  i32.const 0
                                                  local.set 9
                                                  i32.const 0
                                                  local.set 4
                                                  local.get 8
                                                  i32.load8_u offset=2
                                                  local.tee 3
                                                  i32.const 58
                                                  i32.sub
                                                  local.set 2
                                                end
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            global.get 1
                                                            i32.eqz
                                                            if  ;; label = @29
                                                              block  ;; label = @30
                                                                local.get 2
                                                                br_table 2 (;@28;) 7 (;@23;) 4 (;@26;) 5 (;@25;) 0 (;@30;)
                                                              end
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  local.get 3
                                                                  i32.const 105
                                                                  i32.sub
                                                                  local.tee 2
                                                                  br_table 1 (;@30;) 8 (;@23;) 8 (;@23;) 8 (;@23;) 1 (;@30;) 0 (;@31;)
                                                                end
                                                                local.get 3
                                                                i32.const 33
                                                                i32.eq
                                                                local.tee 2
                                                                br_if 5 (;@25;)
                                                                local.get 3
                                                                i32.const 45
                                                                i32.eq
                                                                br_if 0 (;@30;)
                                                                local.get 3
                                                                i32.const 115
                                                                i32.ne
                                                                local.tee 2
                                                                br_if 7 (;@23;)
                                                              end
                                                              local.get 7
                                                              local.get 8
                                                              i32.const 2
                                                              i32.add
                                                              local.tee 2
                                                              i32.store offset=40
                                                              local.get 7
                                                              i32.const 40
                                                              i32.add
                                                              local.set 11
                                                            end
                                                            global.get 1
                                                            i32.eqz
                                                            local.get 6
                                                            i32.const 4
                                                            i32.eq
                                                            i32.or
                                                            if  ;; label = @29
                                                              local.get 0
                                                              local.get 11
                                                              call $fn_811
                                                              i32.const 4
                                                              global.get 1
                                                              i32.const 1
                                                              i32.eq
                                                              br_if 28 (;@1;)
                                                              drop
                                                              local.set 2
                                                            end
                                                            global.get 1
                                                            i32.eqz
                                                            if  ;; label = @29
                                                              local.get 2
                                                              i32.const 0
                                                              i32.lt_s
                                                              br_if 26 (;@3;)
                                                              local.get 7
                                                              i32.load offset=40
                                                              local.tee 3
                                                              i32.load8_u
                                                              i32.const 45
                                                              i32.eq
                                                              local.set 9
                                                            end
                                                            local.get 9
                                                            global.get 1
                                                            i32.const 2
                                                            i32.eq
                                                            i32.or
                                                            if  ;; label = @29
                                                              global.get 1
                                                              i32.eqz
                                                              if  ;; label = @30
                                                                local.get 7
                                                                local.get 3
                                                                i32.const 1
                                                                i32.add
                                                                local.tee 3
                                                                i32.store offset=40
                                                              end
                                                              global.get 1
                                                              i32.eqz
                                                              local.get 6
                                                              i32.const 5
                                                              i32.eq
                                                              i32.or
                                                              if  ;; label = @30
                                                                local.get 0
                                                                local.get 11
                                                                call $fn_811
                                                                i32.const 5
                                                                global.get 1
                                                                i32.const 1
                                                                i32.eq
                                                                br_if 29 (;@1;)
                                                                drop
                                                                local.set 4
                                                              end
                                                              global.get 1
                                                              i32.eqz
                                                              if  ;; label = @30
                                                                local.get 4
                                                                i32.const 0
                                                                i32.lt_s
                                                                local.tee 3
                                                                br_if 27 (;@3;)
                                                              end
                                                            end
                                                            global.get 1
                                                            i32.eqz
                                                            if  ;; label = @29
                                                              i32.const 0
                                                              local.get 2
                                                              local.get 4
                                                              i32.or
                                                              local.get 2
                                                              local.get 4
                                                              i32.and
                                                              local.tee 9
                                                              select
                                                              local.tee 3
                                                              br_if 2 (;@27;)
                                                            end
                                                            global.get 1
                                                            i32.eqz
                                                            local.get 6
                                                            i32.const 6
                                                            i32.eq
                                                            i32.or
                                                            if  ;; label = @29
                                                              local.get 0
                                                              i32.const 7520
                                                              i32.const 0
                                                              call $fn_53
                                                              i32.const 6
                                                              global.get 1
                                                              i32.const 1
                                                              i32.eq
                                                              br_if 28 (;@1;)
                                                              drop
                                                            end
                                                            global.get 1
                                                            i32.eqz
                                                            br_if 25 (;@3;)
                                                          end
                                                          global.get 1
                                                          i32.eqz
                                                          if  ;; label = @28
                                                            local.get 0
                                                            local.get 8
                                                            i32.const 3
                                                            i32.add
                                                            local.tee 2
                                                            i32.store offset=24
                                                            local.get 0
                                                            i32.load offset=64
                                                            local.set 10
                                                          end
                                                          global.get 1
                                                          i32.eqz
                                                          local.get 6
                                                          i32.const 7
                                                          i32.eq
                                                          i32.or
                                                          if  ;; label = @28
                                                            local.get 0
                                                            local.get 1
                                                            call $fn_311
                                                            i32.const 7
                                                            global.get 1
                                                            i32.const 1
                                                            i32.eq
                                                            br_if 27 (;@1;)
                                                            drop
                                                            local.set 2
                                                          end
                                                          global.get 1
                                                          i32.eqz
                                                          if  ;; label = @28
                                                            local.get 2
                                                            br_if 25 (;@3;)
                                                            local.get 7
                                                            local.get 0
                                                            i32.load offset=24
                                                            i32.store offset=40
                                                            local.get 12
                                                            local.set 2
                                                            local.get 7
                                                            i32.const 40
                                                            i32.add
                                                            local.set 3
                                                          end
                                                          global.get 1
                                                          i32.eqz
                                                          local.get 6
                                                          i32.const 8
                                                          i32.eq
                                                          i32.or
                                                          if  ;; label = @28
                                                            local.get 0
                                                            local.get 3
                                                            i32.const 41
                                                            call $fn_293
                                                            i32.const 8
                                                            global.get 1
                                                            i32.const 1
                                                            i32.eq
                                                            br_if 27 (;@1;)
                                                            drop
                                                            local.set 3
                                                          end
                                                          global.get 1
                                                          i32.eqz
                                                          if  ;; label = @28
                                                            local.get 3
                                                            i32.eqz
                                                            local.tee 3
                                                            br_if 19 (;@9;)
                                                            br 25 (;@3;)
                                                          end
                                                        end
                                                        local.get 11
                                                        local.get 7
                                                        i32.const 40
                                                        i32.add
                                                        global.get 1
                                                        select
                                                        local.set 11
                                                        global.get 1
                                                        i32.eqz
                                                        local.get 6
                                                        i32.const 9
                                                        i32.eq
                                                        i32.or
                                                        if  ;; label = @27
                                                          local.get 0
                                                          local.get 11
                                                          i32.const 58
                                                          call $fn_293
                                                          i32.const 9
                                                          global.get 1
                                                          i32.const 1
                                                          i32.eq
                                                          br_if 26 (;@1;)
                                                          drop
                                                          local.set 3
                                                        end
                                                        global.get 1
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          local.get 3
                                                          br_if 24 (;@3;)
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
                                                          local.get 4
                                                          i32.const 8
                                                          i32.and
                                                          select
                                                          i32.store offset=56
                                                          local.get 0
                                                          i32.const 0
                                                          i32.const 1
                                                          local.get 0
                                                          i32.load offset=52
                                                          local.tee 8
                                                          local.get 2
                                                          i32.const 4
                                                          i32.and
                                                          select
                                                          local.get 4
                                                          i32.const 4
                                                          i32.and
                                                          local.tee 13
                                                          select
                                                          i32.store offset=52
                                                          local.get 0
                                                          i32.const 0
                                                          i32.const 1
                                                          local.get 0
                                                          i32.load offset=48
                                                          local.tee 9
                                                          local.get 2
                                                          i32.const 2
                                                          i32.and
                                                          select
                                                          local.get 4
                                                          i32.const 2
                                                          i32.and
                                                          local.tee 4
                                                          select
                                                          i32.store offset=48
                                                          local.get 0
                                                          local.get 7
                                                          i32.load offset=40
                                                          i32.store offset=24
                                                          local.get 0
                                                          i32.load offset=64
                                                          local.set 10
                                                          local.get 0
                                                          i32.load offset=4
                                                          local.set 2
                                                        end
                                                        global.get 1
                                                        i32.eqz
                                                        local.get 6
                                                        i32.const 10
                                                        i32.eq
                                                        i32.or
                                                        if  ;; label = @27
                                                          local.get 0
                                                          local.get 1
                                                          call $fn_311
                                                          i32.const 10
                                                          global.get 1
                                                          i32.const 1
                                                          i32.eq
                                                          br_if 26 (;@1;)
                                                          drop
                                                          local.set 4
                                                        end
                                                        global.get 1
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          local.get 4
                                                          br_if 24 (;@3;)
                                                          local.get 7
                                                          local.get 0
                                                          i32.load offset=24
                                                          local.tee 4
                                                          i32.store offset=40
                                                        end
                                                        global.get 1
                                                        i32.eqz
                                                        local.get 6
                                                        i32.const 11
                                                        i32.eq
                                                        i32.or
                                                        if  ;; label = @27
                                                          local.get 0
                                                          local.get 11
                                                          i32.const 41
                                                          call $fn_293
                                                          i32.const 11
                                                          global.get 1
                                                          i32.const 1
                                                          i32.eq
                                                          br_if 26 (;@1;)
                                                          drop
                                                          local.set 4
                                                        end
                                                        global.get 1
                                                        i32.eqz
                                                        if  ;; label = @27
                                                          local.get 4
                                                          br_if 24 (;@3;)
                                                          local.get 0
                                                          local.get 3
                                                          i32.store offset=56
                                                          local.get 0
                                                          local.get 8
                                                          i32.store offset=52
                                                          local.get 0
                                                          local.get 9
                                                          i32.store offset=48
                                                          br 18 (;@9;)
                                                        end
                                                      end
                                                      global.get 1
                                                      i32.eqz
                                                      if  ;; label = @26
                                                        i32.const 1
                                                        local.set 9
                                                        i32.const 4
                                                        local.set 11
                                                        local.get 8
                                                        i32.load8_u offset=3
                                                        local.tee 3
                                                        i32.const 61
                                                        i32.eq
                                                        local.tee 2
                                                        if  ;; label = @27
                                                          i32.const 1
                                                          local.set 4
                                                          br 2 (;@25;)
                                                        end
                                                        i32.const 1
                                                        local.set 4
                                                        local.get 3
                                                        i32.const 33
                                                        i32.ne
                                                        local.tee 2
                                                        br_if 2 (;@24;)
                                                      end
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 8
                                                      local.get 11
                                                      i32.add
                                                      local.set 8
                                                      i32.const -1
                                                      local.set 2
                                                      block  ;; label = @26
                                                        local.get 9
                                                        br_if 0 (;@26;)
                                                        local.get 0
                                                        i32.load offset=40
                                                        br_if 0 (;@26;)
                                                        local.get 0
                                                        i32.load offset=64
                                                        local.set 10
                                                        local.get 12
                                                        local.set 2
                                                      end
                                                      i32.const 41
                                                      i32.const 40
                                                      local.get 3
                                                      i32.const 33
                                                      i32.eq
                                                      local.tee 9
                                                      select
                                                      local.set 3
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    local.get 6
                                                    i32.const 12
                                                    i32.eq
                                                    i32.or
                                                    if  ;; label = @25
                                                      local.get 0
                                                      local.get 3
                                                      i32.const 0
                                                      call $fn_190
                                                      i32.const 12
                                                      global.get 1
                                                      i32.const 1
                                                      i32.eq
                                                      br_if 24 (;@1;)
                                                      drop
                                                      local.set 3
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 0
                                                      local.get 8
                                                      i32.store offset=24
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    local.get 6
                                                    i32.const 13
                                                    i32.eq
                                                    i32.or
                                                    if  ;; label = @25
                                                      local.get 0
                                                      local.get 4
                                                      call $fn_311
                                                      i32.const 13
                                                      global.get 1
                                                      i32.const 1
                                                      i32.eq
                                                      br_if 24 (;@1;)
                                                      drop
                                                      local.set 4
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 4
                                                      br_if 22 (;@3;)
                                                      local.get 7
                                                      local.get 0
                                                      i32.load offset=24
                                                      i32.store offset=40
                                                      local.get 7
                                                      i32.const 40
                                                      i32.add
                                                      local.set 4
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    local.get 6
                                                    i32.const 14
                                                    i32.eq
                                                    i32.or
                                                    if  ;; label = @25
                                                      local.get 0
                                                      local.get 4
                                                      i32.const 41
                                                      call $fn_293
                                                      i32.const 14
                                                      global.get 1
                                                      i32.const 1
                                                      i32.eq
                                                      br_if 24 (;@1;)
                                                      drop
                                                      local.set 4
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 4
                                                      br_if 22 (;@3;)
                                                      i32.const 18
                                                      i32.const 17
                                                      local.get 9
                                                      select
                                                      local.set 4
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    local.get 6
                                                    i32.const 15
                                                    i32.eq
                                                    i32.or
                                                    if  ;; label = @25
                                                      local.get 0
                                                      local.get 4
                                                      call $fn_22
                                                      i32.const 15
                                                      global.get 1
                                                      i32.const 1
                                                      i32.eq
                                                      br_if 24 (;@1;)
                                                      drop
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 0
                                                      i32.load offset=12
                                                      br_if 22 (;@3;)
                                                      local.get 0
                                                      i32.load
                                                      local.get 3
                                                      i32.add
                                                      local.tee 4
                                                      local.get 0
                                                      i32.load offset=4
                                                      local.tee 9
                                                      local.get 3
                                                      i32.sub
                                                      i32.const 4
                                                      i32.sub
                                                      local.tee 3
                                                      i32.store align=1
                                                      br 16 (;@9;)
                                                    end
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 7
                                                    local.get 8
                                                    i32.const 3
                                                    i32.add
                                                    i32.store offset=40
                                                    local.get 14
                                                    local.get 7
                                                    i32.const 40
                                                    i32.add
                                                    call $fn_575
                                                    local.set 2
                                                  end
                                                  local.get 2
                                                  global.get 1
                                                  i32.const 2
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    global.get 1
                                                    i32.eqz
                                                    local.get 6
                                                    i32.const 16
                                                    i32.eq
                                                    i32.or
                                                    if  ;; label = @25
                                                      local.get 0
                                                      i32.const 15161
                                                      i32.const 0
                                                      call $fn_53
                                                      i32.const 16
                                                      global.get 1
                                                      i32.const 1
                                                      i32.eq
                                                      br_if 24 (;@1;)
                                                      drop
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    br_if 21 (;@3;)
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 0
                                                    i32.load offset=80
                                                    local.tee 4
                                                    i32.eqz
                                                    local.set 2
                                                  end
                                                  block  ;; label = @24
                                                    global.get 1
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 2
                                                      br_if 1 (;@24;)
                                                      local.get 4
                                                      local.get 0
                                                      i32.load offset=84
                                                      i32.add
                                                      local.set 3
                                                      local.get 14
                                                      call $fn_66
                                                      local.set 2
                                                      local.get 0
                                                      i32.load8_u offset=60
                                                      local.set 8
                                                      loop  ;; label = @26
                                                        local.get 3
                                                        local.get 4
                                                        i32.le_u
                                                        local.tee 9
                                                        br_if 2 (;@24;)
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            local.get 4
                                                            call $fn_66
                                                            local.tee 10
                                                            local.get 2
                                                            i32.ne
                                                            br_if 0 (;@28;)
                                                            local.get 14
                                                            local.get 4
                                                            local.get 2
                                                            call $fn_126
                                                            br_if 0 (;@28;)
                                                            local.get 8
                                                            local.get 2
                                                            local.get 4
                                                            i32.add
                                                            i32.load8_u offset=1
                                                            i32.eq
                                                            local.tee 9
                                                            br_if 1 (;@27;)
                                                          end
                                                          local.get 4
                                                          local.get 10
                                                          i32.add
                                                          i32.const 2
                                                          i32.add
                                                          local.set 4
                                                          br 1 (;@26;)
                                                        end
                                                      end
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    local.get 6
                                                    i32.const 17
                                                    i32.eq
                                                    i32.or
                                                    if  ;; label = @25
                                                      local.get 0
                                                      i32.const 15140
                                                      i32.const 0
                                                      call $fn_53
                                                      i32.const 17
                                                      global.get 1
                                                      i32.const 1
                                                      i32.eq
                                                      br_if 24 (;@1;)
                                                      drop
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    br_if 21 (;@3;)
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 14
                                                    call $fn_66
                                                    i32.const 1
                                                    i32.add
                                                    local.set 2
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 6
                                                  i32.const 18
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 17
                                                    local.get 14
                                                    local.get 2
                                                    call $fn_97
                                                    i32.const 18
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                    local.set 2
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 0
                                                    i32.load8_u offset=60
                                                    local.set 2
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 6
                                                  i32.const 19
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 17
                                                    local.get 2
                                                    call $fn_22
                                                    i32.const 19
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 0
                                                    i32.const 1
                                                    i32.store offset=72
                                                    br 3 (;@21;)
                                                  end
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 6
                                                i32.const 20
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  i32.const 10527
                                                  i32.const 0
                                                  call $fn_53
                                                  i32.const 20
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                end
                                                global.get 1
                                                i32.eqz
                                                br_if 19 (;@3;)
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 7
                                                local.get 8
                                                i32.const 1
                                                i32.add
                                                local.tee 2
                                                i32.store offset=40
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 6
                                              i32.const 21
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 17
                                                i32.const 0
                                                call $fn_22
                                                i32.const 21
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 6
                                              i32.const 22
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 17
                                                i32.const 0
                                                call $fn_22
                                                i32.const 22
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 0
                                              i32.load offset=64
                                              local.tee 10
                                              i32.const 255
                                              i32.ge_s
                                              local.set 2
                                            end
                                            local.get 2
                                            global.get 1
                                            i32.const 2
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              local.get 6
                                              i32.const 23
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                i32.const 8080
                                                i32.const 0
                                                call $fn_53
                                                i32.const 23
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              br_if 18 (;@3;)
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 10
                                              i32.const 1
                                              i32.add
                                              i32.store offset=64
                                              local.get 0
                                              i32.load offset=4
                                              local.set 2
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 6
                                            i32.const 24
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 22
                                              local.get 10
                                              call $fn_235
                                              i32.const 24
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 7
                                              i32.load offset=40
                                              local.tee 3
                                              i32.store offset=24
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 6
                                            i32.const 25
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 1
                                              call $fn_311
                                              i32.const 25
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 3
                                              br_if 18 (;@3;)
                                              local.get 7
                                              local.get 0
                                              i32.load offset=24
                                              local.tee 3
                                              i32.store offset=40
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 6
                                            i32.const 26
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 23
                                              local.get 10
                                              call $fn_235
                                              i32.const 26
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            local.get 3
                                            local.get 7
                                            i32.const 40
                                            i32.add
                                            global.get 1
                                            select
                                            local.set 3
                                            global.get 1
                                            i32.eqz
                                            local.get 6
                                            i32.const 27
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 3
                                              i32.const 41
                                              call $fn_293
                                              i32.const 27
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                              local.set 3
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 3
                                              i32.eqz
                                              local.tee 3
                                              br_if 12 (;@9;)
                                              br 18 (;@3;)
                                            end
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 8
                                            i32.load8_u offset=1
                                            local.tee 2
                                            i32.const 48
                                            i32.sub
                                            local.set 3
                                          end
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block (result i32)  ;; label = @23
                                                  block  ;; label = @24
                                                    block  ;; label = @25
                                                      global.get 1
                                                      i32.eqz
                                                      if  ;; label = @26
                                                        block  ;; label = @27
                                                          local.get 3
                                                          br_table 6 (;@21;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 7 (;@20;) 12 (;@15;) 12 (;@15;) 12 (;@15;) 12 (;@15;) 12 (;@15;) 12 (;@15;) 12 (;@15;) 12 (;@15;) 2 (;@25;) 0 (;@27;)
                                                        end
                                                        local.get 2
                                                        i32.const 98
                                                        i32.eq
                                                        local.tee 3
                                                        br_if 2 (;@24;)
                                                        local.get 2
                                                        i32.const 107
                                                        i32.ne
                                                        local.tee 2
                                                        br_if 11 (;@15;)
                                                        local.get 8
                                                        i32.load8_u offset=2
                                                        i32.const 60
                                                        i32.eq
                                                        local.tee 2
                                                        br_if 4 (;@22;)
                                                        i32.const 15119
                                                        local.set 4
                                                        local.get 0
                                                        i32.load offset=40
                                                        local.tee 2
                                                        br_if 21 (;@5;)
                                                      end
                                                      global.get 1
                                                      i32.eqz
                                                      local.get 6
                                                      i32.const 28
                                                      i32.eq
                                                      i32.or
                                                      if  ;; label = @26
                                                        local.get 0
                                                        call $fn_574
                                                        i32.const 28
                                                        global.get 1
                                                        i32.const 1
                                                        i32.eq
                                                        br_if 25 (;@1;)
                                                        drop
                                                        local.set 2
                                                      end
                                                      global.get 1
                                                      i32.eqz
                                                      if  ;; label = @26
                                                        local.get 2
                                                        i32.eqz
                                                        local.tee 2
                                                        br_if 11 (;@15;)
                                                        br 21 (;@5;)
                                                      end
                                                    end
                                                    global.get 1
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      i32.const 30
                                                      local.get 0
                                                      i32.load offset=48
                                                      i32.eqz
                                                      local.tee 3
                                                      br_if 2 (;@23;)
                                                      drop
                                                      i32.const 31
                                                      i32.const 30
                                                      local.get 0
                                                      i32.load offset=40
                                                      select
                                                      br 2 (;@23;)
                                                    end
                                                  end
                                                  global.get 1
                                                  if (result i32)  ;; label = @24
                                                    local.get 2
                                                  else
                                                    i32.const 28
                                                    local.get 0
                                                    i32.load offset=48
                                                    i32.eqz
                                                    local.tee 3
                                                    br_if 1 (;@23;)
                                                    drop
                                                    i32.const 29
                                                    i32.const 28
                                                    local.get 0
                                                    i32.load offset=40
                                                    select
                                                  end
                                                end
                                                local.set 2
                                                global.get 1
                                                i32.eqz
                                                local.get 6
                                                i32.const 29
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 2
                                                  call $fn_22
                                                  i32.const 29
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 7
                                                  local.get 8
                                                  i32.const 2
                                                  i32.add
                                                  local.tee 8
                                                  i32.store offset=40
                                                  br 15 (;@8;)
                                                end
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 7
                                                local.get 8
                                                i32.const 3
                                                i32.add
                                                i32.store offset=44
                                                local.get 14
                                                local.get 7
                                                i32.const 44
                                                i32.add
                                                call $fn_575
                                                local.set 2
                                              end
                                              local.get 2
                                              global.get 1
                                              i32.const 2
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  i32.const 15161
                                                  local.set 4
                                                  local.get 0
                                                  i32.load offset=40
                                                  local.tee 2
                                                  br_if 18 (;@5;)
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 6
                                                i32.const 30
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  call $fn_574
                                                  i32.const 30
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                  local.set 2
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 2
                                                  br_if 18 (;@5;)
                                                  br 8 (;@15;)
                                                end
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 6
                                              i32.const 31
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 14
                                                i32.const 0
                                                call $fn_810
                                                i32.const 31
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 4
                                              end
                                              block  ;; label = @22
                                                global.get 1
                                                i32.const 1
                                                local.get 3
                                                local.get 4
                                                global.get 1
                                                select
                                                local.tee 3
                                                select
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                global.get 1
                                                i32.eqz
                                                local.get 6
                                                i32.const 32
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 7
                                                  local.get 14
                                                  i32.const 0
                                                  call $fn_573
                                                  i32.const 32
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                  local.set 3
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 3
                                                  br_if 1 (;@22;)
                                                  i32.const 18208
                                                  local.set 4
                                                  local.get 0
                                                  i32.load offset=40
                                                  local.tee 2
                                                  br_if 18 (;@5;)
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 6
                                                i32.const 33
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  call $fn_574
                                                  i32.const 33
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                  local.set 2
                                                end
                                                global.get 1
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 2
                                                  br_if 18 (;@5;)
                                                  br 8 (;@15;)
                                                end
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 0
                                                i32.load offset=64
                                                local.set 10
                                                local.get 19
                                                local.get 0
                                                i32.load offset=48
                                                i32.add
                                                local.set 9
                                                local.get 0
                                                i32.load offset=4
                                                local.set 2
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 6
                                              i32.const 34
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                local.get 9
                                                local.get 3
                                                call $fn_235
                                                i32.const 34
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              block  ;; label = @22
                                                local.get 3
                                                local.get 4
                                                i32.eqz
                                                global.get 1
                                                select
                                                local.tee 3
                                                global.get 1
                                                i32.const 2
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  global.get 1
                                                  i32.eqz
                                                  local.get 6
                                                  i32.const 35
                                                  i32.eq
                                                  i32.or
                                                  if  ;; label = @24
                                                    local.get 0
                                                    local.get 7
                                                    local.get 14
                                                    i32.const 1
                                                    call $fn_573
                                                    i32.const 35
                                                    global.get 1
                                                    i32.const 1
                                                    i32.eq
                                                    br_if 23 (;@1;)
                                                    drop
                                                    local.set 3
                                                  end
                                                  global.get 1
                                                  i32.eqz
                                                  br_if 1 (;@22;)
                                                end
                                                global.get 1
                                                i32.eqz
                                                local.get 6
                                                i32.const 36
                                                i32.eq
                                                i32.or
                                                if  ;; label = @23
                                                  local.get 0
                                                  local.get 14
                                                  i32.const 1
                                                  call $fn_810
                                                  i32.const 36
                                                  global.get 1
                                                  i32.const 1
                                                  i32.eq
                                                  br_if 22 (;@1;)
                                                  drop
                                                  local.set 3
                                                end
                                              end
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 7
                                                local.get 7
                                                i32.load offset=44
                                                local.tee 3
                                                i32.store offset=40
                                                br 13 (;@9;)
                                              end
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 8
                                              i32.const 2
                                              i32.add
                                              i32.store offset=40
                                              local.get 8
                                              i32.load8_u offset=2
                                              local.set 2
                                              local.get 0
                                              i32.load offset=40
                                              local.set 3
                                            end
                                            local.get 3
                                            global.get 1
                                            i32.const 2
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 2
                                                i32.const 58
                                                i32.sub
                                                i32.const 255
                                                i32.and
                                                i32.const 246
                                                i32.lt_u
                                                local.tee 2
                                                br_if 11 (;@11;)
                                              end
                                              global.get 1
                                              i32.eqz
                                              local.get 6
                                              i32.const 37
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                i32.const 11339
                                                i32.const 0
                                                call $fn_53
                                                i32.const 37
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                              end
                                              global.get 1
                                              i32.eqz
                                              br_if 18 (;@3;)
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.const 248
                                              i32.and
                                              i32.const 48
                                              i32.ne
                                              local.tee 3
                                              br_if 10 (;@11;)
                                              local.get 7
                                              local.get 8
                                              i32.const 3
                                              i32.add
                                              i32.store offset=40
                                              local.get 2
                                              i32.const 48
                                              i32.sub
                                              local.set 3
                                              local.get 8
                                              i32.load8_u offset=3
                                              local.tee 2
                                              i32.const 248
                                              i32.and
                                              i32.const 48
                                              i32.ne
                                              local.tee 4
                                              br_if 11 (;@10;)
                                              local.get 7
                                              local.get 8
                                              i32.const 4
                                              i32.add
                                              local.tee 4
                                              i32.store offset=40
                                              local.get 3
                                              i32.const 3
                                              i32.shl
                                              local.get 2
                                              i32.add
                                              local.tee 2
                                              i32.const 48
                                              i32.sub
                                              local.set 3
                                              br 11 (;@10;)
                                            end
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 7
                                            local.get 8
                                            i32.const 1
                                            i32.add
                                            local.tee 9
                                            i32.store offset=40
                                            local.get 7
                                            i32.const 40
                                            i32.add
                                            i32.const 0
                                            call $fn_359
                                            local.tee 3
                                            i32.const 0
                                            i32.lt_s
                                            local.set 2
                                          end
                                          block  ;; label = @20
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              br_if 1 (;@20;)
                                              local.get 0
                                              i32.load offset=64
                                              local.tee 10
                                              local.get 3
                                              i32.le_s
                                              local.set 4
                                              local.get 12
                                              local.set 2
                                            end
                                            local.get 4
                                            global.get 1
                                            i32.const 2
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              global.get 1
                                              i32.eqz
                                              local.get 6
                                              i32.const 38
                                              i32.eq
                                              i32.or
                                              if  ;; label = @22
                                                local.get 0
                                                call $fn_809
                                                i32.const 38
                                                global.get 1
                                                i32.const 1
                                                i32.eq
                                                br_if 21 (;@1;)
                                                drop
                                                local.set 2
                                              end
                                              global.get 1
                                              if (result i32)  ;; label = @22
                                                local.get 2
                                              else
                                                local.get 2
                                                local.get 3
                                                i32.le_s
                                                local.tee 2
                                                br_if 2 (;@20;)
                                                local.get 0
                                                i32.load offset=64
                                                local.set 10
                                                local.get 0
                                                i32.load offset=4
                                              end
                                              local.set 2
                                            end
                                            global.get 1
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 19
                                              local.get 0
                                              i32.load offset=48
                                              i32.add
                                              local.set 4
                                            end
                                            global.get 1
                                            i32.eqz
                                            local.get 6
                                            i32.const 39
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 4
                                              i32.const 1
                                              call $fn_235
                                              i32.const 39
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            local.get 3
                                            local.get 3
                                            i32.const 255
                                            i32.and
                                            global.get 1
                                            select
                                            local.set 3
                                            global.get 1
                                            i32.eqz
                                            local.get 6
                                            i32.const 40
                                            i32.eq
                                            i32.or
                                            if  ;; label = @21
                                              local.get 0
                                              local.get 3
                                              call $fn_22
                                              i32.const 40
                                              global.get 1
                                              i32.const 1
                                              i32.eq
                                              br_if 20 (;@1;)
                                              drop
                                            end
                                            global.get 1
                                            i32.eqz
                                            br_if 11 (;@9;)
                                          end
                                          global.get 1
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 0
                                            i32.load offset=40
                                            i32.eqz
                                            local.tee 2
                                            if  ;; label = @21
                                              local.get 7
                                              local.get 9
                                              i32.store offset=40
                                              local.get 9
                                              i32.load8_u
                                              local.tee 3
                                              i32.const 55
                                              i32.le_u
                                              if  ;; label = @22
                                                i32.const 0
                                                local.set 4
                                                local.get 3
                                                i32.const 51
                                                i32.le_u
                                                if  ;; label = @23
                                                  local.get 7
                                                  local.get 8
                                                  i32.const 2
                                                  i32.add
                                                  local.tee 9
                                                  i32.store offset=40
                                                  local.get 3
                                                  i32.const 48
                                                  i32.sub
                                                  local.set 4
                                                  local.get 8
                                                  i32.load8_u offset=2
                                                  local.set 3
                                                end
                                                local.get 3
                                                i32.const 248
                                                i32.and
                                                i32.const 48
                                                i32.ne
                                                local.tee 2
                                                if  ;; label = @23
                                                  local.get 4
                                                  local.set 3
                                                  br 13 (;@10;)
                                                end
                                                local.get 7
                                                local.get 9
                                                i32.const 1
                                                i32.add
                                                i32.store offset=40
                                                local.get 3
                                                i32.const 255
                                                i32.and
                                                local.get 4
                                                i32.const 3
                                                i32.shl
                                                i32.add
                                                i32.const 48
                                                i32.sub
                                                local.set 3
                                                local.get 9
                                                i32.load8_u offset=1
                                                local.tee 2
                                                i32.const 248
                                                i32.and
                                                i32.const 48
                                                i32.ne
                                                local.tee 4
                                                br_if 12 (;@10;)
                                                local.get 7
                                                local.get 9
                                                i32.const 2
                                                i32.add
                                                local.tee 4
                                                i32.store offset=40
                                                local.get 3
                                                i32.const 3
                                                i32.shl
                                                local.get 2
                                                i32.add
                                                local.tee 2
                                                i32.const 48
                                                i32.sub
                                                local.set 3
                                                br 12 (;@10;)
                                              end
                                              local.get 7
                                              local.get 8
                                              i32.const 2
                                              i32.add
                                              local.tee 2
                                              i32.store offset=40
                                              br 11 (;@10;)
                                            end
                                          end
                                          global.get 1
                                          i32.eqz
                                          local.get 6
                                          i32.const 41
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            i32.const 11384
                                            i32.const 0
                                            call $fn_53
                                            i32.const 41
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                          end
                                          global.get 1
                                          i32.eqz
                                          br_if 16 (;@3;)
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 0
                                          i32.load offset=64
                                          local.set 10
                                        end
                                        local.get 1
                                        global.get 1
                                        i32.const 2
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          global.get 1
                                          i32.eqz
                                          local.get 6
                                          i32.const 42
                                          i32.eq
                                          i32.or
                                          if  ;; label = @20
                                            local.get 0
                                            i32.const 44
                                            call $fn_22
                                            i32.const 42
                                            global.get 1
                                            i32.const 1
                                            i32.eq
                                            br_if 19 (;@1;)
                                            drop
                                          end
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 7
                                          i32.const 40
                                          i32.add
                                          local.set 2
                                          local.get 7
                                          i32.const 44
                                          i32.add
                                          local.set 3
                                        end
                                        global.get 1
                                        i32.eqz
                                        local.get 6
                                        i32.const 43
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 0
                                          local.get 3
                                          local.get 2
                                          call $fn_572
                                          i32.const 43
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                          local.set 2
                                        end
                                        global.get 1
                                        i32.const 1
                                        local.get 2
                                        select
                                        i32.eqz
                                        br_if 15 (;@3;)
                                        global.get 1
                                        i32.eqz
                                        local.get 6
                                        i32.const 44
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 0
                                          local.get 3
                                          call $fn_808
                                          i32.const 44
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                          local.set 2
                                        end
                                        global.get 1
                                        i32.eqz
                                        local.get 6
                                        i32.const 45
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 3
                                          call $fn_122
                                          i32.const 45
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 2
                                          br_if 16 (;@3;)
                                          local.get 1
                                          i32.eqz
                                          local.tee 2
                                          br_if 6 (;@13;)
                                        end
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 6
                                      i32.const 46
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 0
                                        i32.const 44
                                        call $fn_22
                                        i32.const 46
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                      end
                                      global.get 1
                                      i32.eqz
                                      br_if 4 (;@13;)
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 0
                                      i32.load offset=40
                                      i32.eqz
                                      local.tee 2
                                      br_if 2 (;@15;)
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 6
                                    i32.const 47
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      i32.const 8982
                                      i32.const 0
                                      call $fn_53
                                      i32.const 47
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 13 (;@3;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 63
                                    i32.eq
                                    local.tee 2
                                    br_if 12 (;@4;)
                                  end
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 7
                                  i32.const 4
                                  i32.add
                                  local.set 2
                                  local.get 7
                                  i32.const 40
                                  i32.add
                                  local.set 3
                                end
                                global.get 1
                                i32.eqz
                                local.get 6
                                i32.const 48
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 2
                                  local.get 3
                                  i32.const 0
                                  call $fn_358
                                  i32.const 48
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 3
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 0
                                  i32.lt_s
                                  local.tee 2
                                  br_if 12 (;@3;)
                                  br 5 (;@10;)
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                i32.const 6
                                i32.const 5
                                local.get 0
                                i32.load offset=56
                                select
                                local.set 2
                              end
                              global.get 1
                              i32.eqz
                              local.get 6
                              i32.const 49
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 2
                                call $fn_22
                                i32.const 49
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 12
                              local.set 2
                              br 4 (;@9;)
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 7
                            local.get 8
                            i32.const 1
                            i32.add
                            local.tee 8
                            i32.store offset=40
                            i32.const 10
                            i32.const 9
                            local.get 0
                            i32.load offset=52
                            select
                            local.set 2
                          end
                          global.get 1
                          i32.eqz
                          local.get 6
                          i32.const 50
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 2
                            call $fn_22
                            i32.const 50
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          br_if 3 (;@8;)
                        end
                        local.get 3
                        i32.const 0
                        global.get 1
                        select
                        local.set 3
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=64
                        local.set 10
                        local.get 0
                        i32.load offset=4
                        local.set 2
                      end
                      local.get 1
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 51
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          i32.const 44
                          call $fn_22
                          i32.const 51
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                      end
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 4
                            local.get 3
                            i32.const 1073741824
                            i32.ge_s
                            global.get 1
                            select
                            local.tee 4
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                i32.const 7
                                local.set 4
                                block  ;; label = @15
                                  local.get 3
                                  i32.const 1073741826
                                  i32.sub
                                  local.tee 3
                                  br_table 4 (;@11;) 3 (;@12;) 0 (;@15;)
                                end
                                local.get 7
                                i32.const 4
                                i32.add
                                local.set 11
                              end
                              global.get 1
                              i32.eqz
                              local.get 6
                              i32.const 52
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 11
                                call $fn_808
                                i32.const 52
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 3
                              end
                              global.get 1
                              i32.eqz
                              local.get 6
                              i32.const 53
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 11
                                call $fn_122
                                i32.const 53
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 3
                                i32.eqz
                                local.tee 3
                                br_if 4 (;@10;)
                                br 11 (;@3;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.load offset=48
                              local.tee 4
                              if  ;; label = @14
                                local.get 3
                                local.get 0
                                i32.load offset=40
                                local.tee 4
                                call $fn_166
                                local.set 3
                              end
                            end
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 54
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              local.get 3
                              call $fn_807
                              i32.const 54
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            br_if 2 (;@10;)
                          end
                          local.get 4
                          i32.const 8
                          global.get 1
                          select
                          local.set 4
                        end
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 55
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 4
                          call $fn_22
                          i32.const 55
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        local.get 3
                        local.get 7
                        i32.const 4
                        i32.add
                        global.get 1
                        select
                        local.set 3
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 56
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 3
                          call $fn_122
                          i32.const 56
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i32.eqz
                        local.tee 3
                        br_if 1 (;@9;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 57
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        i32.const 44
                        call $fn_22
                        i32.const 57
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 7
                      i32.load offset=40
                      local.set 8
                      local.get 2
                      i32.const 0
                      i32.lt_s
                      local.tee 3
                      br_if 1 (;@8;)
                      local.get 8
                      i32.load8_u
                      local.tee 3
                      i32.const 42
                      i32.sub
                      local.set 4
                    end
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 4
                                  br_table 1 (;@14;) 2 (;@13;) 0 (;@15;)
                                end
                                local.get 3
                                i32.const 63
                                i32.eq
                                local.tee 4
                                br_if 2 (;@12;)
                                local.get 3
                                i32.const 123
                                i32.ne
                                local.tee 3
                                br_if 6 (;@8;)
                                local.get 8
                                i32.load8_u offset=1
                                i32.const 58
                                i32.sub
                                i32.const 255
                                i32.and
                                i32.const 245
                                i32.gt_u
                                local.tee 3
                                br_if 3 (;@11;)
                                local.get 0
                                i32.load offset=40
                                i32.eqz
                                local.tee 2
                                br_if 6 (;@8;)
                                br 7 (;@7;)
                              end
                              local.get 8
                              i32.const 1
                              i32.add
                              local.set 8
                              i32.const 0
                              local.set 13
                              i32.const 2147483647
                              local.set 9
                              br 4 (;@9;)
                            end
                            i32.const 1
                            local.set 13
                            local.get 8
                            i32.const 1
                            i32.add
                            local.set 8
                            i32.const 2147483647
                            local.set 9
                            br 3 (;@9;)
                          end
                          i32.const 1
                          local.set 9
                          local.get 7
                          local.get 8
                          i32.const 1
                          i32.add
                          local.tee 8
                          i32.store offset=40
                          i32.const 0
                          local.set 13
                          br 2 (;@9;)
                        end
                        local.get 7
                        local.get 8
                        i32.const 1
                        i32.add
                        i32.store offset=40
                        local.get 7
                        i32.const 40
                        i32.add
                        local.tee 11
                        i32.const 1
                        call $fn_359
                        local.tee 13
                        local.set 9
                        block  ;; label = @11
                          local.get 7
                          i32.load offset=40
                          local.tee 3
                          i32.load8_u
                          local.tee 4
                          i32.const 44
                          i32.ne
                          local.tee 16
                          br_if 0 (;@11;)
                          local.get 7
                          local.get 3
                          i32.const 1
                          i32.add
                          i32.store offset=40
                          i32.const 2147483647
                          local.set 9
                          local.get 3
                          i32.load8_u offset=1
                          local.tee 4
                          i32.const 58
                          i32.sub
                          i32.const 255
                          i32.and
                          i32.const 246
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 13
                          local.get 11
                          i32.const 1
                          call $fn_359
                          local.tee 9
                          i32.gt_s
                          br_if 4 (;@7;)
                          local.get 7
                          i32.load offset=40
                          i32.load8_u
                          local.set 4
                        end
                        local.get 4
                        i32.const 255
                        i32.and
                        i32.const 125
                        i32.ne
                        if  ;; label = @11
                          local.get 0
                          i32.load offset=40
                          i32.eqz
                          local.tee 3
                          br_if 3 (;@8;)
                        end
                        local.get 7
                        i32.const 40
                        i32.add
                        local.set 3
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 58
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 3
                        i32.const 125
                        call $fn_293
                        i32.const 58
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 3
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        br_if 7 (;@3;)
                        local.get 7
                        i32.load offset=40
                        local.set 8
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      i32.const 1
                      local.set 15
                      local.get 8
                      i32.load8_u
                      i32.const 63
                      i32.ne
                      if (result i32)  ;; label = @10
                        i32.const 1
                      else
                        local.get 7
                        local.get 8
                        i32.const 1
                        i32.add
                        local.tee 8
                        i32.store offset=40
                        i32.const 0
                      end
                      local.set 16
                      local.get 0
                      i32.load offset=4
                      local.get 2
                      i32.sub
                      local.set 11
                      local.get 0
                      i32.load
                      local.tee 3
                      local.get 2
                      i32.add
                      local.set 24
                      i32.const 0
                      local.set 20
                      i32.const 0
                      local.set 4
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              block  ;; label = @14
                                loop  ;; label = @15
                                  local.get 4
                                  local.get 11
                                  i32.lt_s
                                  if  ;; label = @16
                                    local.get 4
                                    local.get 24
                                    i32.add
                                    local.tee 5
                                    i32.load8_u
                                    local.tee 25
                                    i32.load8_u offset=40096
                                    local.set 3
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              local.get 25
                                              i32.const 1
                                              i32.sub
                                              br_table 2 (;@19;) 2 (;@19;) 2 (;@19;) 2 (;@19;) 2 (;@19;) 2 (;@19;) 2 (;@19;) 2 (;@19;) 4 (;@17;) 4 (;@17;) 4 (;@17;) 4 (;@17;) 7 (;@14;) 7 (;@14;) 7 (;@14;) 7 (;@14;) 7 (;@14;) 7 (;@14;) 4 (;@17;) 4 (;@17;) 4 (;@17;) 7 (;@14;) 7 (;@14;) 7 (;@14;) 7 (;@14;) 7 (;@14;) 4 (;@17;) 4 (;@17;) 4 (;@17;) 4 (;@17;) 4 (;@17;) 3 (;@18;) 3 (;@18;) 3 (;@18;) 3 (;@18;) 0 (;@21;) 0 (;@21;) 1 (;@20;) 1 (;@20;) 7 (;@14;) 7 (;@14;) 4 (;@17;) 7 (;@14;) 4 (;@17;) 7 (;@14;)
                                            end
                                            local.get 5
                                            i32.load16_u offset=1 align=1
                                            i32.const 2
                                            i32.shl
                                            local.get 3
                                            i32.add
                                            local.set 3
                                            br 1 (;@19;)
                                          end
                                          local.get 5
                                          i32.load16_u offset=1 align=1
                                          i32.const 3
                                          i32.shl
                                          local.get 3
                                          i32.add
                                          local.set 3
                                        end
                                        i32.const 0
                                        local.set 15
                                        br 1 (;@17;)
                                      end
                                      i32.const 1
                                      local.set 20
                                      local.get 5
                                      i32.load8_u offset=1
                                      local.get 3
                                      i32.add
                                      local.set 3
                                    end
                                    local.get 3
                                    local.get 4
                                    i32.add
                                    local.set 4
                                    br 1 (;@15;)
                                  end
                                end
                                local.get 20
                                i32.eqz
                                local.tee 3
                                br_if 2 (;@12;)
                              end
                              local.get 10
                              local.get 0
                              i32.load offset=64
                              i32.ne
                              local.set 3
                            end
                            local.get 3
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              global.get 1
                              i32.eqz
                              local.get 6
                              i32.const 59
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 0
                                local.get 2
                                i32.const 3
                                call $fn_294
                                i32.const 59
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                                local.set 3
                              end
                              global.get 1
                              if (result i32)  ;; label = @14
                                local.get 11
                              else
                                local.get 3
                                br_if 5 (;@9;)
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
                                local.get 10
                                i32.store8 offset=1
                                local.get 0
                                i32.load
                                local.get 2
                                i32.add
                                local.get 0
                                i32.load8_u offset=64
                                i32.const 1
                                i32.sub
                                local.tee 4
                                i32.store8 offset=2
                                local.get 0
                                i32.load offset=4
                                local.tee 3
                                local.get 2
                                i32.sub
                              end
                              local.set 11
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 13
                              i32.eqz
                              local.tee 3
                              br_if 2 (;@11;)
                              br 3 (;@10;)
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 13
                            br_if 2 (;@10;)
                            local.get 10
                            local.get 0
                            i32.load offset=64
                            i32.eq
                            local.tee 3
                            br_if 1 (;@11;)
                          end
                          global.get 1
                          i32.eqz
                          local.get 6
                          i32.const 60
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 2
                            i32.const 3
                            call $fn_294
                            i32.const 60
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 3
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 3
                            br_if 3 (;@9;)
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
                            local.get 10
                            i32.store8 offset=1
                            local.get 0
                            i32.load
                            local.get 2
                            i32.add
                            local.tee 3
                            local.get 0
                            i32.load8_u offset=64
                            i32.const 1
                            i32.sub
                            local.tee 4
                            i32.store8 offset=2
                            local.get 2
                            i32.const 3
                            i32.add
                            local.set 2
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 9
                          i32.eqz
                          local.tee 3
                          if  ;; label = @12
                            local.get 0
                            local.get 2
                            i32.store offset=4
                            br 4 (;@8;)
                          end
                          local.get 9
                          i32.const 1
                          i32.ne
                          local.tee 10
                          local.get 9
                          i32.const 2147483647
                          i32.eq
                          local.tee 4
                          i32.eqz
                          i32.and
                          i32.eqz
                          local.set 13
                          local.get 15
                          i32.const 1
                          i32.shl
                          local.set 3
                        end
                        local.get 13
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 3
                          local.get 3
                          i32.const 5
                          i32.add
                          global.get 1
                          select
                          local.set 3
                          global.get 1
                          i32.eqz
                          local.get 6
                          i32.const 61
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 2
                            local.get 3
                            call $fn_294
                            i32.const 61
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 3
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 3
                            br_if 3 (;@9;)
                            local.get 0
                            i32.load
                            local.get 2
                            i32.add
                            local.get 16
                            i32.const 14
                            i32.or
                            i32.store8
                            local.get 0
                            i32.load
                            local.get 2
                            i32.add
                            local.tee 3
                            local.get 11
                            local.get 15
                            i32.const 2
                            i32.shl
                            local.tee 13
                            i32.const 5
                            i32.const 0
                            local.get 4
                            select
                            i32.add
                            i32.add
                            local.tee 4
                            i32.store offset=1 align=1
                          end
                          local.get 15
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.const 42
                              i32.store8 offset=5
                              local.get 0
                              i32.load
                              local.get 2
                              i32.add
                              local.tee 3
                              i32.const 0
                              i32.store8 offset=6
                            end
                            global.get 1
                            i32.eqz
                            local.get 6
                            i32.const 62
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              i32.const 43
                              i32.const 0
                              call $fn_235
                              i32.const 62
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 9
                            i32.const 2147483647
                            i32.ne
                            local.tee 3
                            br_if 4 (;@8;)
                          end
                          global.get 1
                          i32.eqz
                          local.get 6
                          i32.const 63
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            i32.const 13
                            local.get 2
                            call $fn_806
                            i32.const 63
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          br_if 3 (;@8;)
                        end
                        local.get 4
                        local.get 3
                        i32.const 11
                        i32.add
                        global.get 1
                        select
                        local.set 4
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 64
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 2
                          local.get 4
                          call $fn_294
                          i32.const 64
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 4
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 4
                          br_if 2 (;@9;)
                          local.get 0
                          i32.load
                          local.get 2
                          i32.add
                          local.get 16
                          i32.const 14
                          i32.or
                          local.tee 13
                          i32.store8
                          local.get 0
                          i32.load
                          local.get 2
                          i32.add
                          local.tee 4
                          i32.const 27
                          i32.store8 offset=5
                          local.get 4
                          local.get 3
                          local.get 11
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
                          local.get 9
                          i32.store offset=7 align=1
                          local.get 2
                          i32.const 11
                          i32.add
                          local.set 4
                          local.get 15
                          if (result i32)  ;; label = @12
                            local.get 3
                            local.get 4
                            i32.add
                            i32.const 42
                            i32.store8
                            local.get 0
                            i32.load
                            local.tee 3
                            local.get 2
                            i32.add
                            i32.const 0
                            i32.store8 offset=12
                            i32.const 26
                          else
                            i32.const 24
                          end
                          local.get 16
                          i32.sub
                          local.set 2
                        end
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 65
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 2
                          local.get 9
                          local.get 4
                          call $fn_805
                          i32.const 65
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        br_if 2 (;@8;)
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 15
                        local.get 9
                        i32.const 2147483647
                        i32.ne
                        local.tee 4
                        local.get 13
                        i32.const 1
                        i32.ne
                        i32.or
                        i32.or
                        i32.eqz
                        local.set 3
                      end
                      local.get 3
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 3
                        local.get 16
                        i32.const 15
                        i32.xor
                        global.get 1
                        select
                        local.set 3
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 66
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 3
                          local.get 2
                          call $fn_806
                          i32.const 66
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        br_if 2 (;@8;)
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 15
                        local.get 9
                        local.get 13
                        i32.ne
                        i32.and
                        local.tee 3
                        i32.const 1
                        i32.shl
                        i32.const 6
                        i32.add
                        local.set 4
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 67
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        local.get 4
                        call $fn_294
                        i32.const 67
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 4
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 4
                        br_if 1 (;@9;)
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
                        local.tee 10
                        local.get 2
                        i32.add
                        local.get 9
                        i32.store offset=2 align=1
                        local.get 2
                        i32.const 6
                        i32.add
                        local.set 4
                        local.get 3
                        if  ;; label = @11
                          local.get 4
                          local.get 10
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
                        local.get 9
                        local.get 13
                        i32.eq
                        local.set 10
                      end
                      local.get 10
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 68
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          i32.const 22
                          call $fn_22
                          i32.const 68
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 69
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          i32.const 0
                          call $fn_22
                          i32.const 69
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          local.get 0
                          i32.load offset=4
                          local.tee 3
                          i32.sub
                          i32.const 2
                          i32.add
                          local.set 2
                        end
                        global.get 1
                        i32.eqz
                        local.get 6
                        i32.const 70
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 2
                          call $fn_191
                          i32.const 70
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 2
                        end
                        global.get 1
                        i32.eqz
                        br_if 2 (;@8;)
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        i32.const 26
                        i32.const 24
                        local.get 3
                        select
                        local.get 16
                        i32.sub
                        local.set 2
                        local.get 9
                        local.get 13
                        i32.sub
                        local.set 3
                      end
                      global.get 1
                      i32.eqz
                      local.get 6
                      i32.const 71
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        local.get 3
                        local.get 4
                        call $fn_805
                        i32.const 71
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 6
                    i32.const 72
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      call $fn_234
                      i32.const 72
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    br_if 5 (;@3;)
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    local.get 8
                    i32.store offset=24
                    local.get 1
                    i32.eqz
                    local.tee 2
                    br_if 2 (;@6;)
                    local.get 0
                    i32.load offset=4
                    local.tee 3
                    local.get 12
                    i32.sub
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 73
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    call $fn_204
                    i32.const 73
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 12
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 12
                    br_if 5 (;@3;)
                    local.get 3
                    local.get 18
                    i32.sub
                    local.tee 12
                    if  ;; label = @9
                      local.get 18
                      local.get 0
                      i32.load
                      i32.add
                      local.tee 4
                      local.get 2
                      i32.add
                      local.tee 9
                      local.get 4
                      local.get 12
                      memory.copy
                    end
                    local.get 2
                    i32.eqz
                    local.tee 12
                    br_if 2 (;@6;)
                    local.get 18
                    local.get 0
                    i32.load
                    local.tee 12
                    i32.add
                    local.tee 4
                    local.get 3
                    local.get 12
                    i32.add
                    local.tee 12
                    local.get 2
                    memory.copy
                    br 2 (;@6;)
                  end
                end
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 74
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 5767
                i32.const 0
                call $fn_53
                i32.const 74
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 75
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 4
              i32.const 0
              call $fn_53
              i32.const 75
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 76
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 6886
            i32.const 0
            call $fn_53
            i32.const 76
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        local.get 21
        i32.const -1
        global.get 1
        select
        local.set 21
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 80
        i32.add
        global.set 0
        local.get 21
        return
      end
      unreachable
    end
    local.set 5
    global.get 2
    i32.load
    local.get 5
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 5
    local.get 0
    i32.store
    local.get 5
    local.get 1
    i32.store offset=4
    local.get 5
    local.get 2
    i32.store offset=8
    local.get 5
    local.get 3
    i32.store offset=12
    local.get 5
    local.get 4
    i32.store offset=16
    local.get 5
    local.get 7
    i32.store offset=20
    local.get 5
    local.get 8
    i32.store offset=24
    local.get 5
    local.get 9
    i32.store offset=28
    local.get 5
    local.get 10
    i32.store offset=32
    local.get 5
    local.get 11
    i32.store offset=36
    local.get 5
    local.get 12
    i32.store offset=40
    local.get 5
    local.get 13
    i32.store offset=44
    local.get 5
    local.get 14
    i32.store offset=48
    local.get 5
    local.get 15
    i32.store offset=52
    local.get 5
    local.get 16
    i32.store offset=56
    local.get 5
    local.get 17
    i32.store offset=60
    local.get 5
    local.get 18
    i32.store offset=64
    local.get 5
    local.get 19
    i32.store offset=68
    local.get 5
    local.get 22
    i32.store offset=72
    local.get 5
    local.get 20
    i32.store offset=76
    local.get 5
    local.get 21
    i32.store offset=80
    local.get 5
    local.get 23
    i32.store offset=84
    local.get 5
    local.get 24
    i32.store offset=88
    global.get 2
    global.get 2
    i32.load
    i32.const 92
    i32.add
    i32.store
    i32.const 0)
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
    call $fn_360)
  ;; Function 814
  (func $fn_814 (type 3) (param i32 i32) (result i32)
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
  ;; Function 815
  ;; Direct call path from QTS_RuntimeDumpMemoryUsage
  ;; Direct callers in the API: QTS_RuntimeDumpMemoryUsage
  (func $via_QTS_RuntimeDumpMemoryUsage_815 (type 6) (param i32 i32 i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
      local.set 2
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 4
      end
      block  ;; label = @2
        global.get 1
        if (result i32)  ;; label = @3
          local.get 3
        else
          local.get 2
          i32.load offset=76
          i32.const 0
          i32.lt_s
        end
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 4
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 2
            call $fn_584
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 0
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          call $fn_584
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 0
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.eq
        if  ;; label = @3
          return
        end
        local.get 0
        local.get 1
        i32.div_u
        drop
      end
      return
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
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
      call $fn_345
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
    (local i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 6
      local.get 3
      i32.load offset=16
      local.set 7
      local.get 3
      i32.load offset=20
      local.set 3
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 6
        global.set 0
        local.get 2
        i32.const 0
        i32.lt_s
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=16
            local.tee 5
            local.get 2
            i32.gt_u
            if  ;; label = @5
              local.get 0
              i32.load
              local.get 2
              call $fn_33
              local.set 2
              br 2 (;@3;)
            end
            local.get 2
            local.get 5
            i32.sub
            local.tee 2
            local.get 0
            i32.load offset=20
            i32.ge_u
            local.set 5
            local.get 0
            i32.load
            local.set 7
          end
          local.get 5
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              local.get 0
              i32.load offset=8
              local.get 0
              i32.load offset=4
              i32.sub
              local.tee 2
              i32.store
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 7
              i32.const 22500
              local.get 6
              call $fn_150
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store
              i32.const -1
              local.set 3
              local.get 0
              i32.const -1
              i32.store offset=28
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            local.get 0
            i32.load offset=24
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.load
            call $fn_33
            local.set 2
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.store
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 16
        i32.add
        global.set 0
        local.get 3
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 6
    i32.store offset=12
    local.get 4
    local.get 7
    i32.store offset=16
    local.get 4
    local.get 3
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 820
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_820 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
      local.set 2
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 3
      end
      global.get 1
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=8
        local.tee 2
        i32.sub
        i32.const 1
        i32.le_s
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 0
          i32.store16
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          call $via_QTS_bjson_decode_206
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.load16_u align=1
        i32.store16
        local.get 0
        local.get 2
        i32.const 2
        i32.add
        i32.store offset=8
        i32.const 0
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i32.const 0)
  ;; Function 821
  ;; Direct call path from QTS_bjson_decode
  (func $via_QTS_bjson_decode_821 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
      local.set 2
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 3
      end
      global.get 1
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=8
        local.tee 2
        i32.sub
        i32.const 7
        i32.le_s
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const 0
          i64.store
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          call $via_QTS_bjson_decode_206
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 2
        i64.load align=1
        i64.store
        local.get 0
        local.get 2
        i32.const 8
        i32.add
        i32.store offset=8
        i32.const 0
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i32.const 0)
  ;; Function 822
  ;; Direct call path from QTS_bjson_encode
  (func $via_QTS_bjson_encode_822 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 36
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 3
      i32.load offset=16
      local.set 5
      local.get 3
      i32.load offset=20
      local.set 6
      local.get 3
      i32.load offset=24
      local.set 7
      local.get 3
      i32.load offset=28
      local.set 8
      local.get 3
      i32.load offset=32
      local.set 9
      local.get 3
      i32.load offset=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 10
      end
      local.get 5
      local.get 2
      i32.const 0
      i32.lt_s
      global.get 1
      select
      local.set 5
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=32
            local.tee 5
            local.get 2
            i32.gt_u
            br_if 1 (;@3;)
            local.get 2
            local.get 5
            i32.sub
            local.set 5
            local.get 5
            local.get 0
            i32.load offset=40
            local.tee 2
            i32.lt_u
            local.set 4
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              if  ;; label = @6
                local.get 5
                i32.const 2
                i32.shl
                local.tee 4
                local.get 0
                i32.load offset=36
                i32.add
                i32.load
                local.tee 2
                br_if 3 (;@3;)
                br 2 (;@4;)
              end
              i32.const -1
              local.set 6
              local.get 0
              i32.const 36
              i32.add
              local.set 7
              local.get 0
              i32.const 40
              i32.add
              local.set 8
              local.get 5
              i32.const 1
              i32.add
              local.set 9
              local.get 0
              i32.load
              local.set 4
            end
            global.get 1
            i32.eqz
            local.get 10
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 4
              local.get 7
              i32.const 4
              local.get 8
              local.get 9
              call $fn_85
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 4
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              br_if 3 (;@2;)
              loop  ;; label = @6
                local.get 0
                i32.load offset=40
                local.get 2
                i32.le_s
                local.tee 6
                br_if 2 (;@4;)
                local.get 2
                i32.const 2
                i32.shl
                local.tee 4
                local.get 0
                i32.load offset=36
                i32.add
                i32.const 0
                i32.store
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                br 0 (;@6;)
              end
              unreachable
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 44
            i32.add
            local.set 6
            local.get 0
            i32.const 52
            i32.add
            local.set 4
            local.get 0
            i32.load offset=48
            i32.const 1
            i32.add
            local.set 7
            local.get 0
            i32.load
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 10
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            local.get 6
            i32.const 4
            local.get 4
            local.get 7
            call $fn_85
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            if  ;; label = @5
              i32.const -1
              local.set 6
              i32.const 0
              local.set 2
              br 2 (;@3;)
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
            local.get 5
            local.get 0
            i32.load offset=32
            i32.add
            i32.store
            local.get 0
            i32.load offset=36
            local.get 5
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
            local.set 6
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.store
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 5
    i32.store offset=16
    local.get 3
    local.get 6
    i32.store offset=20
    local.get 3
    local.get 7
    i32.store offset=24
    local.get 3
    local.get 8
    i32.store offset=28
    local.get 3
    local.get 9
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i32.const 0)
  ;; Function 823
  ;; Direct call path from QTS_bjson_encode
  (func $via_QTS_bjson_encode_823 (type 10) (param i32 i64)
    (local i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 4
      local.get 2
      i32.load offset=8
      local.set 2
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 4
        global.set 0
        local.get 4
        local.get 1
        i64.store offset=8
        local.get 4
        i32.const 8
        i32.add
        local.set 2
        local.get 0
        i32.const 4
        i32.add
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 8
        call $fn_97
        drop
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 16
        i32.add
        global.set 0
      end
      return
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 4
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 824
  (func $fn_824 (type 25) (param i32 i64 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 52
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=12 align=4
      local.set 2
      local.get 3
      i32.load offset=20
      local.set 4
      local.get 3
      i32.load offset=24
      local.set 5
      local.get 3
      i32.load offset=28
      local.set 7
      local.get 3
      i64.load offset=32 align=4
      local.set 11
      local.get 3
      i32.load offset=40
      local.set 8
      local.get 3
      i32.load offset=44
      local.set 9
      local.get 3
      i32.load offset=48
      local.set 10
      local.get 3
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        local.get 1
        i64.const -4294967297
        i64.le_u
        local.set 4
      end
      block  ;; label = @2
        local.get 4
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_38
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const -1
            local.set 4
            br 2 (;@2;)
          end
        end
        local.get 4
        i32.const -1
        global.get 1
        select
        local.set 4
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_39
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 11
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 11
          i64.const -4294967296
          i64.and
          local.tee 2
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 7
          i32.const 8
          i32.add
          local.set 8
          local.get 11
          i32.wrap_i64
          local.set 9
          local.get 7
          i32.const 12
          i32.add
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 4
          local.get 8
          local.get 9
          i32.const 19
          call $fn_120
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 4
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          i32.load offset=8
          local.set 8
          local.get 7
          i32.load offset=12
          local.set 9
          local.get 4
          i32.const 0
          i32.lt_s
          local.set 4
          i64.const 12884901888
          local.set 2
        end
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.const 1
            local.get 4
            select
            i32.eqz
            br_if 0 (;@4;)
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 8
                local.get 10
                i32.eq
                local.tee 4
                if  ;; label = @7
                  i32.const 0
                  local.set 4
                  br 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_20
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 9
                local.get 10
                i32.const 3
                i32.shl
                i32.add
                local.tee 5
                i32.load offset=4
                local.set 4
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 11
                local.get 4
                local.get 11
                i32.const 0
                call $fn_25
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                local.tee 4
                br_if 2 (;@4;)
                local.get 10
                i32.const 1
                i32.add
                local.set 10
                i32.const -1
                local.set 4
                local.get 5
                i32.load offset=4
                local.set 5
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 5
                local.get 2
                i32.const 16384
                call $fn_841
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 5
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.const 0
                i32.ge_s
                local.tee 5
                br_if 1 (;@5;)
              end
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 4
          i32.const -1
          global.get 1
          select
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          local.get 8
          call $fn_89
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
          call $fn_20
          i32.const 7
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 8
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_20
          i32.const 8
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 16
        i32.add
        global.set 0
        local.get 4
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i64.store offset=12 align=4
    local.get 3
    local.get 4
    i32.store offset=20
    local.get 3
    local.get 5
    i32.store offset=24
    local.get 3
    local.get 7
    i32.store offset=28
    local.get 3
    local.get 11
    i64.store offset=32 align=4
    local.get 3
    local.get 8
    i32.store offset=40
    local.get 3
    local.get 9
    i32.store offset=44
    local.get 3
    local.get 10
    i32.store offset=48
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i32.const 0)
  ;; Function 825
  ;; Direct callers in the API: QTS_GetSymbolDescriptionOrKey, QTS_IsGlobalSymbol
  (func $fn_825 (type 13) (param i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 32
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=8 align=4
      local.set 5
      local.get 3
      i64.load offset=16 align=4
      local.set 6
      local.get 3
      i64.load offset=24 align=4
      local.set 8
      local.get 3
      i32.load offset=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i64.load offset=208
        local.tee 5
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 5
          i32.wrap_i64
          local.tee 3
          i32.load
          i32.const 1
          i32.add
          local.set 4
          local.get 3
          local.get 4
          i32.store
        end
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        i32.const 12080
        call $fn_296
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        call $fn_20
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        i32.const 9030
        call $fn_296
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 6
        i32.const 1
        local.get 1
        call $fn_29
        i32.const 3
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.const 4
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        call $fn_20
        i32.const 4
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.const 5
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        call $fn_20
        i32.const 5
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i32.store offset=4
    local.get 2
    local.get 5
    i64.store offset=8 align=4
    local.get 2
    local.get 6
    i64.store offset=16 align=4
    local.get 2
    local.get 8
    i64.store offset=24 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 826
  (func $fn_826 (type 20) (param i32 i64 i32) (result i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=4 align=4
      local.set 1
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 3
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 4
      end
      local.get 3
      local.get 1
      i64.const -4294967297
      i64.le_u
      global.get 1
      select
      local.tee 3
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_38
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
      end
      local.get 3
      local.get 1
      i32.wrap_i64
      global.get 1
      select
      local.set 3
      global.get 1
      i32.eqz
      local.get 4
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        i32.const 0
        local.get 3
        local.get 2
        call $fn_75
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 0
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        return
      end
      unreachable
    end
    local.set 4
    global.get 2
    i32.load
    local.get 4
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 4
    local.get 0
    i32.store
    local.get 4
    local.get 1
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 827
  (func $fn_827 (type 4) (param i32) (result i32)
    i32.const 24011
    local.get 0
    i32.const 11
    call $fn_239
    i32.const 0
    i32.ne)
  ;; Function 828
  (func $fn_828 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 2
      local.get 3
      i32.load offset=8
      local.set 3
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 6
        i32.const 2147483647
        i32.and
        local.tee 7
        local.get 2
        i32.le_s
        local.set 4
        i32.const 23998
        local.set 3
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 4
            br_if 0 (;@4;)
            local.get 1
            i32.const 16
            i32.add
            local.set 4
            block (result i32)  ;; label = @5
              local.get 6
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 4
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                br 1 (;@5;)
              end
              local.get 2
              local.get 4
              i32.add
              i32.load8_u
            end
            i32.const 37
            i32.ne
            br_if 0 (;@4;)
            i32.const 6179
            local.set 3
            local.get 7
            local.get 2
            i32.const 2
            i32.add
            i32.le_s
            br_if 0 (;@4;)
            local.get 1
            local.get 2
            i32.const 1
            i32.add
            i32.const 2
            call $fn_581
            local.tee 2
            i32.const 0
            i32.ge_s
            br_if 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_582
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 2
        i32.const -1
        global.get 1
        select
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        return
      end
      unreachable
    end
    local.set 1
    global.get 2
    i32.load
    local.get 1
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 1
    local.get 0
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    local.get 3
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i32.const 0)
  ;; Function 829
  ;; Initial table slot: 310
  (func $fn_829 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=4 align=4
      local.set 1
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 4
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        i32.const 8
        i32.add
        local.set 4
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 1
        call $fn_73
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 0
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        if (result i64)  ;; label = @3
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
        global.set 0
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 3
    local.get 4
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 830
  ;; Initial table slot: 309
  (func $fn_830 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 20
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=4 align=4
      local.set 1
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 4
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        i32.const 8
        i32.add
        local.set 4
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 1
        call $fn_73
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 0
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        if (result i64)  ;; label = @3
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
        global.set 0
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 3
    local.get 4
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 831
  (func $fn_831 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 12
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.const 2
      i32.eq
      if  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.const 1
        i32.add
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                br_table 1 (;@5;) 2 (;@4;) 0 (;@6;) 2 (;@4;)
              end
              local.get 1
              i64.const -38654705664
              i64.lt_u
              br_if 3 (;@2;)
              local.get 1
              i32.wrap_i64
              local.tee 0
              i32.load
              i32.const 1
              i32.add
              local.set 2
              local.get 0
              local.get 2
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
            br_if 0 (;@4;)
            local.get 2
            i64.load offset=32
            local.tee 1
            i64.const -4294967296
            i64.and
            i64.const 4294967296
            i64.eq
            br_if 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 11937
          i32.const 0
          call $fn_23
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 1
        i64.const 25769803776
        global.get 1
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      unreachable
    end
    local.set 2
    global.get 2
    i32.load
    local.get 2
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    local.get 1
    i64.store offset=4 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i64.const 0)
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
        call $fn_565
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

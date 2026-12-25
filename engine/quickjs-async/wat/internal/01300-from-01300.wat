  ;; Function 1300
  ;; Initial table slot: 322
  (func $fn_1300 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 f64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i64.load offset=20 align=4
      local.set 7
      local.get 4
      f64.load offset=28 align=4
      local.set 9
      local.get 4
      i32.load offset=36
      local.set 5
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_361
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      block  ;; label = @2
        global.get 1
        i32.const 1
        local.get 5
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        global.get 1
        select
        local.tee 5
        select
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.set 7
          br 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          local.get 1
          call $fn_105
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 5
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 3
          i64.load
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.eq
          local.set 3
        end
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              if  ;; label = @6
                local.get 2
                f64.load
                local.set 9
                br 2 (;@4;)
              end
              local.get 2
              i32.const 12
              i32.add
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 3
              local.get 1
              call $fn_193
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              br_if 3 (;@2;)
              local.get 2
              f64.load
              local.tee 9
              i64.reinterpret_f64
              i64.const 9223372036854775807
              i64.and
              local.tee 1
              i64.const 9218868437227405312
              i64.lt_u
              local.tee 3
              br_if 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const -42949672960
            local.get 9
            i64.reinterpret_f64
            i64.const 9221120279990763520
            i64.sub
            local.get 9
            f64.abs
            local.tee 9
            i64.reinterpret_f64
            local.tee 7
            i64.const 9218868437227405312
            i64.gt_u
            local.tee 3
            select
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_65
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 7
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get 5
        else
          local.get 2
          i32.load offset=12
          local.tee 3
          i32.const 101
          i32.sub
          i32.const -101
          i32.le_u
        end
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 7204
            i32.const 0
            call $fn_51
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          i32.const 10
          local.get 3
          i32.const 1
          call $fn_283
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 7
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 7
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
    local.get 4
    local.get 7
    i64.store offset=20 align=4
    local.get 4
    local.get 9
    f64.store offset=28 align=4
    local.get 4
    local.get 5
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1301
  ;; Initial table slot: 321
  (func $fn_1301 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 f64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 7
      local.get 4
      f64.load offset=32 align=4
      local.set 9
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_361
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      block  ;; label = @2
        global.get 1
        i32.const 1
        local.get 5
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        global.get 1
        select
        local.tee 5
        select
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.set 7
          br 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          local.get 1
          call $fn_105
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 5
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 2
          i32.const 12
          i32.add
          local.set 5
          local.get 3
          i64.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 1
          call $fn_193
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=12
          local.tee 3
          i32.const 101
          i32.ge_u
          local.set 5
        end
        local.get 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 7204
            i32.const 0
            call $fn_51
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 0
          i32.const 2
          local.get 2
          f64.load
          local.tee 9
          f64.abs
          f64.const 0x1.b1ae4d6e2ef5p+69 (;=1e+21;)
          f64.ge
          select
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          i32.const 10
          local.get 3
          local.get 5
          call $fn_283
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 7
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 7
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 7
    i64.store offset=24 align=4
    local.get 4
    local.get 9
    f64.store offset=32 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1302
  ;; Initial table slot: 320
  (func $fn_1302 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 f64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 7
      local.get 4
      f64.load offset=32 align=4
      local.set 9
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_361
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      block  ;; label = @2
        global.get 1
        i32.const 1
        local.get 5
        local.get 1
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        global.get 1
        select
        local.tee 5
        select
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.set 7
          br 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          local.get 1
          call $fn_105
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 5
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 2
          i32.const 12
          i32.add
          local.set 5
          local.get 3
          i64.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 1
          call $fn_193
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 5
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 2
          f64.load
          local.tee 9
          i64.reinterpret_f64
          local.tee 1
          i64.const 9218868437227405312
          i64.and
          i64.const 9218868437227405312
          i64.eq
          local.set 5
        end
        local.get 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const -42949672960
            local.get 1
            i64.const 9221120279990763520
            i64.sub
            local.tee 7
            local.get 1
            i64.const 9223372036854775807
            i64.and
            i64.const 9218868437227405312
            i64.gt_u
            local.tee 3
            select
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_65
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 7
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          i64.load32_u offset=4
          i64.const 32
          i64.shl
          i64.const 12884901888
          i64.eq
          local.set 3
        end
        local.get 3
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            i32.const 10
            i32.const 0
            i32.const 4
            call $fn_283
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 7
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get 5
        else
          local.get 2
          i32.load offset=12
          local.tee 3
          i32.const 101
          i32.ge_u
        end
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 7204
            i32.const 0
            call $fn_51
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 3
        i32.const 1
        i32.add
        global.get 1
        select
        local.set 3
        global.get 1
        i32.eqz
        local.get 6
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          i32.const 10
          local.get 3
          i32.const 5
          call $fn_283
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 7
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 7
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 7
    i64.store offset=24 align=4
    local.get 4
    local.get 9
    f64.store offset=32 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1303
  ;; Initial table slot: 326
  (func $fn_1303 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32)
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
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      global.get 1
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      if (result i32)  ;; label = @2
        global.get 2
        global.get 2
        i32.load
        i32.const 4
        i32.sub
        i32.store
        global.get 2
        i32.load
        i32.load
      else
        local.get 5
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_831
        i32.const 0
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
  ;; Function 1304
  ;; Initial table slot: 325
  (func $fn_1304 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i64 i32 i32)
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
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 5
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
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_831
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 5
      local.get 2
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      global.get 1
      select
      local.tee 2
      global.get 1
      select
      i32.or
      if  ;; label = @2
        local.get 2
        i32.const 3
        i32.const 2
        local.get 1
        i32.wrap_i64
        select
        global.get 1
        select
        local.set 2
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if (result i64)  ;; label = @3
          local.get 0
          local.get 2
          call $fn_52
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 1
        end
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
    local.get 5
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1305
  ;; Initial table slot: 329
  (func $fn_1305 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 84
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=24
      local.set 7
      local.get 4
      i64.load offset=28 align=4
      local.set 8
      local.get 4
      i64.load offset=36 align=4
      local.set 10
      local.get 4
      i64.load offset=44 align=4
      local.set 11
      local.get 4
      i64.load offset=52 align=4
      local.set 12
      local.get 4
      i64.load offset=60 align=4
      local.set 13
      local.get 4
      i64.load offset=68 align=4
      local.set 14
      local.get 4
      i64.load offset=76 align=4
      local.set 15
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 7
        global.set 0
        local.get 7
        i32.const 8
        i32.add
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        i32.const 0
        call $fn_68
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i64.const 25769803776
        local.set 13
        i64.const 12884901888
        local.set 10
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 11
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 11
        i64.const -4294967296
        i64.and
        local.tee 1
        i64.const 25769803776
        i64.eq
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.const 1
            local.get 5
            select
            i32.eqz
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 6
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 11
              i32.const 116
              local.get 11
              i32.const 0
              call $fn_25
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_747
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 10
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 10
              i64.const -4294967296
              i64.and
              local.tee 1
              i64.const 25769803776
              i64.eq
              local.tee 5
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 7
              local.get 10
              call $fn_57
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 5
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.const 0
              i32.lt_s
              br_if 1 (;@4;)
              local.get 7
              i64.load
              local.tee 12
              i64.const 0
              i64.gt_s
              local.set 5
              local.get 12
              i64.const 0
              local.get 5
              select
              local.set 14
              local.get 12
              i64.const 1
              i64.sub
              local.set 12
              local.get 2
              i64.extend_i32_s
              local.set 15
              i64.const 0
              local.set 1
            end
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.get 14
                i64.eq
                local.tee 2
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 10
                local.get 1
                call $via_QTS_Dump_115
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 8
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 8
                call $fn_65
                i32.const 6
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
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                local.tee 2
                br_if 2 (;@4;)
                local.get 7
                i32.const 8
                i32.add
                local.set 5
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 5
                local.get 8
                call $via_QTS_Dump_174
                i32.const 7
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
                local.get 1
                local.get 12
                i64.ge_s
                local.get 15
                local.get 1
                i64.const 1
                i64.add
                local.tee 1
                i64.le_s
                i32.or
                local.tee 2
                br_if 1 (;@5;)
                local.get 3
                local.get 1
                i32.wrap_i64
                i32.const 3
                i32.shl
                i32.add
                local.tee 2
                i64.load
                local.set 8
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 5
                local.get 8
                call $fn_141
                i32.const 8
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
                i32.eqz
                local.tee 2
                br_if 1 (;@5;)
              end
            end
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 9
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $fn_20
            i32.const 9
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 10
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            call $fn_20
            i32.const 10
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            i32.load offset=8
            i32.load offset=16
            local.tee 0
            i32.const 16
            i32.add
            local.set 2
            local.get 7
            i32.load offset=12
            local.set 3
            local.get 0
            i32.load offset=4
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 11
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            local.get 3
            local.get 0
            call_indirect (type 0)
            i32.const 11
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 12
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
          call $fn_20
          i32.const 12
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 13
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          call $fn_20
          i32.const 13
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 0
        local.get 7
        i32.const 8
        i32.add
        global.get 1
        select
        local.set 0
        global.get 1
        i32.eqz
        local.get 6
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_61
          i32.const 14
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 13
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 32
        i32.add
        global.set 0
        local.get 13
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 7
    i32.store offset=24
    local.get 4
    local.get 8
    i64.store offset=28 align=4
    local.get 4
    local.get 10
    i64.store offset=36 align=4
    local.get 4
    local.get 11
    i64.store offset=44 align=4
    local.get 4
    local.get 12
    i64.store offset=52 align=4
    local.get 4
    local.get 13
    i64.store offset=60 align=4
    local.get 4
    local.get 14
    i64.store offset=68 align=4
    local.get 4
    local.get 15
    i64.store offset=76 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 84
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1306
  ;; Initial table slot: 328
  (func $fn_1306 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 f64 i64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=24
      local.set 6
      local.get 4
      i32.load offset=28
      local.set 8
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 5
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 2
        call $fn_68
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 1 (;@3;)
            local.get 2
            i32.const 0
            local.get 2
            i32.const 0
            i32.gt_s
            select
            local.set 6
          end
          block  ;; label = @4
            loop  ;; label = @5
              local.get 2
              local.get 6
              local.get 8
              i32.ne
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
                  local.get 3
                  local.get 8
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.load
                  local.tee 1
                  i64.const 4294967295
                  i64.le_u
                  local.set 2
                end
                block (result i32)  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    if  ;; label = @9
                      local.get 1
                      i64.const 1114111
                      i64.gt_u
                      local.tee 2
                      br_if 5 (;@4;)
                      local.get 1
                      i32.wrap_i64
                      br 2 (;@7;)
                    end
                    local.get 5
                    i32.const 24
                    i32.add
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 1
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    local.get 1
                    call $fn_73
                    i32.const 1
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  if (result i32)  ;; label = @8
                    local.get 2
                  else
                    local.get 2
                    br_if 5 (;@3;)
                    local.get 5
                    f64.load offset=24
                    local.tee 9
                    i64.reinterpret_f64
                    i64.const 9223372036854775807
                    i64.and
                    local.tee 1
                    i64.const 9218868437227405312
                    i64.gt_u
                    local.get 9
                    f64.const 0x0p+0 (;=0;)
                    f64.lt
                    i32.or
                    local.get 9
                    f64.trunc
                    local.get 9
                    f64.ne
                    local.get 9
                    f64.const 0x1.0ffffp+20 (;=1.11411e+06;)
                    f64.gt
                    i32.or
                    i32.or
                    local.tee 2
                    br_if 4 (;@4;)
                    local.get 9
                    i32.trunc_sat_f64_s
                  end
                end
                local.set 2
                local.get 8
                local.get 8
                i32.const 1
                i32.add
                global.get 1
                select
                local.set 8
                global.get 1
                i32.eqz
                local.get 7
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 5
                  local.get 2
                  call $via_QTS_Dump_172
                  i32.const 2
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.eqz
                  local.tee 2
                  br_if 2 (;@5;)
                  br 4 (;@3;)
                end
              end
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 5
              call $fn_61
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 1
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 5797
            i32.const 0
            call $fn_51
            i32.const 4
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
          local.get 5
          i32.load
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.set 2
          local.get 5
          i32.load offset=4
          local.set 3
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 0
          call_indirect (type 0)
          i32.const 5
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
        local.get 5
        i32.const 32
        i32.add
        global.set 0
        local.get 1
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 8
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1307
  ;; Initial table slot: 327
  (func $fn_1307 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=24
      local.set 6
      local.get 4
      i32.load offset=28
      local.set 8
      local.get 4
      i32.load offset=32
      local.set 9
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 6
        global.set 0
        local.get 6
        i32.const 8
        i32.add
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 2
        call $fn_68
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 0
        local.get 2
        i32.const 0
        i32.gt_s
        local.tee 5
        select
        local.set 2
      end
      block (result i64)  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 2
          local.get 8
          i32.ne
          global.get 1
          select
          local.tee 5
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.const 4
              i32.add
              local.set 5
              local.get 8
              i32.const 3
              i32.shl
              local.get 3
              i32.add
              local.tee 9
              i64.load
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 5
              local.get 1
              call $fn_129
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 5
            end
            block  ;; label = @5
              local.get 5
              local.get 5
              i32.eqz
              global.get 1
              select
              local.tee 5
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.load16_u offset=4
                  local.set 9
                  local.get 6
                  i32.const 8
                  i32.add
                  local.set 5
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 5
                  local.get 9
                  call $fn_133
                  i32.const 2
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 5
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.eqz
                  local.tee 5
                  br_if 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.load offset=8
                i32.load offset=16
                local.tee 0
                i32.const 16
                i32.add
                local.set 2
                local.get 6
                i32.load offset=12
                local.set 3
                local.get 0
                i32.load offset=4
                local.set 0
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 2
                local.get 3
                local.get 0
                call_indirect (type 0)
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              i64.const 25769803776
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.const 1
              i32.add
              local.set 8
              br 2 (;@3;)
            end
          end
        end
        local.get 0
        local.get 6
        i32.const 8
        i32.add
        global.get 1
        select
        local.set 0
        global.get 1
        i32.eqz
        local.get 7
        i32.const 4
        i32.eq
        i32.or
        if (result i64)  ;; label = @3
          local.get 0
          call $fn_61
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 1
        end
      end
      local.set 1
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 32
        i32.add
        global.set 0
        local.get 1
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 8
    i32.store offset=28
    local.get 4
    local.get 9
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1308
  ;; Initial table slot: 349
  (func $fn_1308 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 56
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i32.load offset=24
      local.set 7
      local.get 5
      i64.load offset=28 align=4
      local.set 11
      local.get 5
      i32.load offset=36
      local.set 8
      local.get 5
      i32.load offset=40
      local.set 9
      local.get 5
      i64.load offset=44 align=4
      local.set 12
      local.get 5
      i32.load offset=52
      local.set 10
      local.get 5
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
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 12
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 11
        i64.const 25769803776
        i64.eq
        local.set 7
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          br_if 1 (;@2;)
          local.get 2
          i32.const 8
          i32.add
          local.set 7
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          i32.const 7
          call $fn_68
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 9
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 7
          i32.const 60
          call $fn_54
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 9
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const 3
          i32.shl
          i32.const 36000
          i32.add
          local.tee 9
          i32.load
          local.set 10
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 7
          local.get 10
          call $via_QTS_Dump_125
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 8
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 1
          local.get 4
          i32.shl
          i32.const 7838
          i32.and
          i32.eqz
          local.set 4
        end
        local.get 4
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if (result i32)  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 7
            i32.const 32
            call $fn_54
            i32.const 4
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
            local.get 9
            i32.load offset=4
            local.set 4
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 7
            local.get 4
            call $via_QTS_Dump_125
            i32.const 5
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 7
            i32.const 24040
            call $via_QTS_Dump_125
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
            local.get 3
            i64.load
            local.set 11
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $via_QTS_Dump_86
            i32.const 7
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 11
          end
          local.get 3
          local.get 11
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          global.get 1
          select
          local.tee 3
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 6
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 8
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
              i32.load offset=8
              i32.load offset=16
              local.tee 0
              i32.const 16
              i32.add
              local.set 3
              local.get 2
              i32.load offset=12
              local.set 4
              local.get 0
              i32.load offset=4
              local.set 0
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 4
              local.get 0
              call_indirect (type 0)
              i32.const 9
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 11
            i32.wrap_i64
            local.tee 7
            i32.const 16
            i32.add
            local.set 9
            i32.const 0
            local.set 4
          end
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              local.get 7
              i32.load offset=4
              local.tee 3
              i32.const 2147483647
              i32.and
              i32.lt_u
              local.set 8
            end
            local.get 8
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 3
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 9
                    local.get 4
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.load16_u
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 9
                  i32.add
                  i32.load8_u
                end
                local.tee 3
                i32.const 34
                i32.eq
                local.set 8
              end
              block  ;; label = @6
                local.get 8
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  local.get 2
                  i32.const 8
                  i32.add
                  global.get 1
                  select
                  local.set 3
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 10
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 3
                    i32.const 21417
                    call $via_QTS_Dump_125
                    i32.const 10
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 8
                local.get 2
                i32.const 8
                i32.add
                global.get 1
                select
                local.set 8
                global.get 1
                i32.eqz
                local.get 6
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 8
                  local.get 3
                  call $fn_133
                  i32.const 11
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                br 2 (;@4;)
              end
            end
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 12
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $fn_20
            i32.const 12
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 0
          local.get 2
          i32.const 8
          i32.add
          global.get 1
          select
          local.set 0
          global.get 1
          i32.eqz
          local.get 6
          i32.const 13
          i32.eq
          i32.or
          if (result i32)  ;; label = @4
            local.get 0
            i32.const 34
            call $fn_54
            i32.const 13
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          else
            local.get 0
          end
        else
          local.get 0
        end
        local.get 2
        i32.const 8
        i32.add
        global.get 1
        select
        local.set 0
        global.get 1
        i32.eqz
        local.get 6
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 62
          call $fn_54
          drop
          i32.const 14
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 15
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $via_QTS_Dump_174
          drop
          i32.const 15
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 16
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 22420
          call $via_QTS_Dump_125
          drop
          i32.const 16
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 17
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 10
          call $via_QTS_Dump_125
          drop
          i32.const 17
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 18
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 62
          call $fn_54
          drop
          i32.const 18
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 19
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_61
          i32.const 19
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 12
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 32
        i32.add
        global.set 0
        local.get 12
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
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 7
    i32.store offset=24
    local.get 5
    local.get 11
    i64.store offset=28 align=4
    local.get 5
    local.get 8
    i32.store offset=36
    local.get 5
    local.get 9
    i32.store offset=40
    local.get 5
    local.get 12
    i64.store offset=44 align=4
    local.get 5
    local.get 10
    i32.store offset=52
    global.get 2
    global.get 2
    i32.load
    i32.const 56
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1309
  ;; Initial table slot: 348
  (func $fn_1309 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 48
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i32.load offset=24
      local.set 6
      local.get 5
      i32.load offset=28
      local.set 7
      local.get 5
      i32.load offset=32
      local.set 9
      local.get 5
      i32.load offset=36
      local.set 10
      local.get 5
      i32.load offset=40
      local.set 11
      local.get 5
      i32.load offset=44
      local.set 12
      local.get 5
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 2
        i32.const 48
        i32.sub
        local.tee 6
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      local.get 2
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      global.get 1
      select
      local.set 2
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 9
          i32.load offset=4
          i32.const 2147483647
          i32.and
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 6
          i32.const 20
          i32.add
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 2
          call $fn_68
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            br_if 1 (;@3;)
            local.get 6
            i32.const 0
            i32.store offset=16
            local.get 9
            i32.const 16
            i32.add
            local.set 10
            i32.const 0
            local.set 2
          end
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 9
              i32.load offset=4
              local.tee 11
              i32.const 2147483647
              i32.and
              local.tee 12
              local.get 2
              i32.gt_s
              local.set 2
            end
            block  ;; label = @5
              local.get 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.eqz
                      local.get 9
                      local.get 6
                      i32.const 16
                      i32.add
                      call $via_QTS_Dump_237
                      local.tee 5
                      i32.const 931
                      i32.ne
                      i32.or
                      br_if 0 (;@9;)
                      local.get 6
                      i32.load offset=16
                      local.tee 13
                      i32.const 1
                      i32.sub
                      local.set 2
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          i32.const 0
                          i32.le_s
                          if  ;; label = @12
                            i32.const 0
                            local.set 7
                            br 1 (;@11;)
                          end
                          local.get 2
                          i32.const 1
                          i32.sub
                          local.set 3
                          block  ;; label = @12
                            local.get 11
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 2
                              i32.const 1
                              i32.eq
                              local.get 10
                              local.get 3
                              i32.const 1
                              i32.shl
                              i32.add
                              i32.load16_u
                              local.tee 7
                              i32.const 64512
                              i32.and
                              i32.const 56320
                              i32.ne
                              i32.or
                              br_if 1 (;@12;)
                              local.get 10
                              local.get 2
                              i32.const 1
                              i32.shl
                              i32.add
                              i32.const 4
                              i32.sub
                              i32.load16_u
                              local.tee 14
                              i32.const 64512
                              i32.and
                              i32.const 55296
                              i32.ne
                              br_if 1 (;@12;)
                              local.get 2
                              i32.const 2
                              i32.sub
                              local.set 2
                              local.get 7
                              local.get 14
                              i32.const 10
                              i32.shl
                              i32.add
                              i32.const 56613888
                              i32.sub
                              local.set 7
                              br 2 (;@11;)
                            end
                            local.get 3
                            local.get 10
                            i32.add
                            i32.load8_u
                            local.set 7
                          end
                          local.get 3
                          local.set 2
                        end
                        local.get 7
                        call $fn_834
                        br_if 0 (;@10;)
                      end
                      local.get 7
                      call $fn_833
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 6
                      local.get 13
                      i32.store offset=44
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 12
                          local.get 6
                          i32.load offset=44
                          i32.le_s
                          br_if 1 (;@10;)
                          local.get 9
                          local.get 6
                          i32.const 44
                          i32.add
                          call $via_QTS_Dump_237
                          local.tee 2
                          call $fn_834
                          br_if 0 (;@11;)
                        end
                        local.get 2
                        call $fn_833
                        br_if 1 (;@9;)
                      end
                      local.get 6
                      i32.const 962
                      i32.store offset=4
                      i32.const 1
                      br 1 (;@8;)
                    end
                    local.get 6
                    i32.const 4
                    i32.add
                    local.get 5
                    local.get 4
                    call $fn_832
                  end
                  local.set 3
                  i32.const 0
                  local.set 2
                end
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    local.get 3
                    i32.eq
                    local.tee 7
                    br_if 3 (;@5;)
                    local.get 6
                    i32.const 20
                    i32.add
                    local.set 11
                    local.get 6
                    i32.const 4
                    i32.add
                    local.tee 12
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 7
                    local.get 2
                    i32.const 1
                    i32.add
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 11
                    local.get 7
                    call $via_QTS_Dump_172
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i32.eqz
                    local.tee 7
                    br_if 1 (;@7;)
                  end
                end
                global.get 1
                i32.eqz
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_20
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              local.get 0
              local.get 6
              i32.const 20
              i32.add
              global.get 1
              select
              local.set 0
              global.get 1
              i32.eqz
              local.get 8
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                call $fn_61
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.load offset=16
              local.set 2
              br 1 (;@4;)
            end
          end
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.load offset=20
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.set 2
          local.get 6
          i32.load offset=24
          local.set 3
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 0
          call_indirect (type 0)
          i32.const 6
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
        local.get 6
        i32.const 48
        i32.add
        global.set 0
        local.get 1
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
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 6
    i32.store offset=24
    local.get 5
    local.get 7
    i32.store offset=28
    local.get 5
    local.get 9
    i32.store offset=32
    local.get 5
    local.get 10
    i32.store offset=36
    local.get 5
    local.get 11
    i32.store offset=40
    local.get 5
    local.get 12
    i32.store offset=44
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1310
  ;; Initial table slot: 347
  (func $fn_1310 (type 2) (param i32 i64 i32 i32) (result i64)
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
      local.tee 3
      i32.load
      local.set 0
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.const 7
        i32.add
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  br_table 0 (;@7;) 0 (;@7;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 2 (;@5;) 1 (;@6;) 2 (;@5;)
                end
                local.get 1
                i64.const -38654705664
                i64.lt_u
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              local.get 1
              i32.wrap_i64
              local.tee 2
              i32.load16_u offset=6
              i32.const 5
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i64.load offset=32
              local.tee 1
              i64.const -4294967296
              i64.and
              i64.const -30064771072
              i64.ne
              br_if 0 (;@5;)
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 13321
            i32.const 0
            call $fn_23
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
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
        if  ;; label = @3
          local.get 1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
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
  ;; Function 1311
  ;; Initial table slot: 346
  (func $fn_1311 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64)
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
      i32.load offset=12
      local.set 3
      local.get 2
      i32.load offset=16
      local.set 4
      local.get 2
      i32.load offset=20
      local.set 5
      local.get 2
      i32.load offset=24
      local.set 6
      local.get 2
      i64.load offset=28 align=4
      local.set 10
      local.get 2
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
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 10
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 1
          return
        end
        local.get 1
        i32.wrap_i64
        local.tee 6
        i32.load offset=4
        local.tee 8
        i32.const 2147483647
        i32.and
        local.set 2
        block  ;; label = @3
          local.get 4
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          i32.const 16
          i32.add
          local.set 3
          local.get 8
          i32.const 0
          i32.ge_s
          local.set 9
          loop  ;; label = @4
            local.get 2
            local.get 5
            i32.eq
            if  ;; label = @5
              local.get 2
              local.set 5
              br 2 (;@3;)
            end
            block (result i32)  ;; label = @5
              local.get 9
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.const 1
                i32.shl
                local.get 3
                i32.add
                i32.load16_u
                br 1 (;@5;)
              end
              local.get 3
              local.get 5
              i32.add
              i32.load8_u
            end
            call $fn_215
            i32.eqz
            br_if 1 (;@3;)
            local.get 5
            i32.const 1
            i32.add
            local.set 5
            br 0 (;@4;)
          end
          unreachable
        end
        block  ;; label = @3
          local.get 4
          i32.const 2
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.set 3
            br 1 (;@3;)
          end
          local.get 6
          i32.const 16
          i32.add
          local.set 4
          loop  ;; label = @4
            local.get 2
            local.set 3
            local.get 2
            local.get 5
            i32.le_s
            br_if 1 (;@3;)
            local.get 2
            i32.const 1
            i32.sub
            local.set 2
            block (result i32)  ;; label = @5
              local.get 8
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.shl
                local.get 4
                i32.add
                i32.load16_u
                br 1 (;@5;)
              end
              local.get 2
              local.get 4
              i32.add
              i32.load8_u
            end
            call $fn_215
            br_if 0 (;@4;)
          end
        end
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 5
        local.get 3
        call $via_QTS_Dump_146
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 10
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 2
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 10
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
    local.get 2
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 4
    i32.store offset=16
    local.get 2
    local.get 5
    i32.store offset=20
    local.get 2
    local.get 6
    i32.store offset=24
    local.get 2
    local.get 10
    i64.store offset=28 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1312
  ;; Initial table slot: 345
  (func $fn_1312 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 72
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i32.load offset=24
      local.set 6
      local.get 5
      i32.load offset=28
      local.set 8
      local.get 5
      i64.load offset=32 align=4
      local.set 13
      local.get 5
      i32.load offset=40
      local.set 9
      local.get 5
      i64.load offset=44 align=4
      local.set 14
      local.get 5
      i32.load offset=52
      local.set 10
      local.get 5
      i32.load offset=56
      local.set 11
      local.get 5
      i32.load offset=60
      local.set 12
      local.get 5
      i64.load offset=64 align=4
      local.set 16
      local.get 5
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 6
        i32.const 32
        i32.sub
        local.tee 8
        global.set 0
        i64.const 25769803776
        local.set 14
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 13
        i64.const 25769803776
        i64.eq
        local.set 6
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          br_if 1 (;@2;)
          local.get 3
          i64.load
          local.set 13
          local.get 8
          i32.const 4
          i32.add
          local.set 6
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 13
          call $fn_193
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              br_if 1 (;@4;)
              local.get 8
              i32.load offset=4
              local.tee 10
              local.get 1
              i32.wrap_i64
              local.tee 12
              i32.load offset=4
              i32.const 2147483647
              i32.and
              local.tee 11
              i32.le_s
              br_if 2 (;@3;)
              i32.const 32
              local.set 6
              i64.const 12884901888
              local.set 13
              local.get 2
              i32.const 2
              i32.lt_s
              local.set 2
            end
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                br_if 1 (;@5;)
                local.get 3
                i64.load offset=8
                local.tee 16
                i64.const -4294967296
                i64.and
                i64.const 12884901888
                i64.eq
                local.tee 2
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 16
                call $fn_41
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 13
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 13
                i64.const -4294967296
                i64.and
                i64.const 25769803776
                i64.eq
                br_if 2 (;@4;)
                local.get 13
                i32.wrap_i64
                local.tee 9
                i32.load offset=4
                local.tee 2
                i32.const 2147483647
                i32.and
                local.set 3
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    br_table 0 (;@8;) 2 (;@6;) 3 (;@5;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 13
                  call $fn_20
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  local.tee 2
                  if  ;; label = @8
                    local.get 9
                    i32.load16_u offset=16
                    br 1 (;@7;)
                  end
                  local.get 9
                  i32.load8_u offset=16
                end
                local.set 6
                i32.const 0
                local.set 9
              end
            end
            block  ;; label = @5
              local.get 2
              local.get 10
              i32.const 1073741824
              i32.ge_u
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
                local.get 7
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 12944
                  i32.const 0
                  call $fn_51
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 2
              local.get 8
              i32.const 8
              i32.add
              global.get 1
              select
              local.set 2
              global.get 1
              i32.eqz
              local.get 7
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                local.get 10
                call $fn_68
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.const 1
              local.get 3
              select
              i32.eqz
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get 4
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 2
                    local.get 12
                    i32.const 0
                    local.get 11
                    call $fn_77
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.const 1
                  local.get 2
                  select
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 3
                local.get 10
                local.get 11
                i32.sub
                global.get 1
                select
                local.set 3
                block  ;; label = @7
                  local.get 9
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    loop  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        i32.const 0
                        i32.le_s
                        local.tee 2
                        br_if 3 (;@7;)
                        local.get 3
                        local.get 9
                        i32.load offset=4
                        i32.const 2147483647
                        i32.and
                        local.tee 2
                        i32.lt_u
                        local.set 6
                        local.get 3
                        local.get 3
                        local.get 2
                        local.get 6
                        select
                        local.tee 2
                        i32.sub
                        local.set 3
                        local.get 8
                        i32.const 8
                        i32.add
                        local.set 6
                      end
                      global.get 1
                      i32.eqz
                      local.get 7
                      i32.const 7
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 6
                        local.get 9
                        i32.const 0
                        local.get 2
                        call $fn_77
                        i32.const 7
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 2
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i32.eqz
                        local.tee 2
                        br_if 1 (;@9;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    br_if 2 (;@6;)
                  end
                  local.get 2
                  local.get 8
                  i32.const 8
                  i32.add
                  global.get 1
                  select
                  local.set 2
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 2
                    local.get 6
                    local.get 3
                    call $fn_836
                    i32.const 8
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.const 1
                  local.get 2
                  select
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 2
                local.get 4
                i32.eqz
                global.get 1
                select
                local.tee 2
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  local.get 8
                  i32.const 8
                  i32.add
                  global.get 1
                  select
                  local.set 2
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 9
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 2
                    local.get 12
                    i32.const 0
                    local.get 11
                    call $fn_77
                    i32.const 9
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.const 1
                  local.get 2
                  select
                  i32.eqz
                  br_if 1 (;@6;)
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 13
                  call $fn_20
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_20
                  i32.const 11
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                local.get 0
                local.get 8
                i32.const 8
                i32.add
                global.get 1
                select
                local.set 0
                global.get 1
                i32.eqz
                local.get 7
                i32.const 12
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_61
                  i32.const 12
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 14
                end
                global.get 1
                i32.eqz
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 8
                i32.load offset=8
                i32.load offset=16
                local.tee 2
                i32.const 16
                i32.add
                local.set 3
                local.get 8
                i32.load offset=12
                local.set 4
                local.get 2
                i32.load offset=4
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 13
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 4
                local.get 2
                call_indirect (type 0)
                i32.const 13
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 14
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 13
              call $fn_20
              i32.const 14
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 15
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 15
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 14
        local.get 1
        global.get 1
        select
        local.set 14
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
        i32.const 32
        i32.add
        global.set 0
        local.get 14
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
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 6
    i32.store offset=24
    local.get 5
    local.get 8
    i32.store offset=28
    local.get 5
    local.get 13
    i64.store offset=32 align=4
    local.get 5
    local.get 9
    i32.store offset=40
    local.get 5
    local.get 14
    i64.store offset=44 align=4
    local.get 5
    local.get 10
    i32.store offset=52
    local.get 5
    local.get 11
    i32.store offset=56
    local.get 5
    local.get 12
    i32.store offset=60
    local.get 5
    local.get 16
    i64.store offset=64 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 72
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1313
  ;; Initial table slot: 344
  (func $fn_1313 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 96
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i32.load offset=24
      local.set 6
      local.get 5
      i64.load offset=28 align=4
      local.set 14
      local.get 5
      i64.load offset=36 align=4
      local.set 15
      local.get 5
      i64.load offset=44 align=4
      local.set 16
      local.get 5
      i64.load offset=52 align=4
      local.set 17
      local.get 5
      i32.load offset=60
      local.set 8
      local.get 5
      i32.load offset=64
      local.set 9
      local.get 5
      i64.load offset=68 align=4
      local.set 18
      local.get 5
      i32.load offset=76
      local.set 10
      local.get 5
      i64.load offset=80 align=4
      local.set 19
      local.get 5
      i32.load offset=88
      local.set 11
      local.get 5
      i32.load offset=92
      local.set 12
      local.get 5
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const -64
        i32.add
        local.tee 2
        global.set 0
        local.get 1
        i64.const 4294967296
        i64.or
        i64.const -4294967296
        i64.and
        local.tee 14
        i64.const 12884901888
        i64.eq
        local.set 6
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 7
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 6605
                  i32.const 0
                  call $fn_23
                  i32.const 0
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i64.load offset=8
                local.set 19
                local.get 3
                i64.load
                local.tee 16
                i64.const -4294967296
                i64.lt_u
                local.tee 3
                br_if 3 (;@3;)
                local.get 4
                i32.eqz
                local.tee 3
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 16
                call $fn_838
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.const 0
                i32.ge_s
                local.tee 3
                br_if 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i64.const 25769803776
              local.set 15
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 16
            i32.const 229
            local.get 16
            i32.const 0
            call $fn_25
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 14
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 14
            i64.const -4294967296
            i64.and
            local.tee 15
            i64.const 8589934592
            i64.eq
            local.set 6
            local.get 6
            local.get 15
            i64.const 12884901888
            i64.eq
            i32.or
            local.tee 3
            br_if 1 (;@3;)
            local.get 15
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            local.get 2
            local.get 19
            i64.store offset=40
            local.get 2
            local.get 1
            i64.store offset=32
            local.get 2
            i32.const 32
            i32.add
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 14
            local.get 16
            i32.const 2
            local.get 3
            call $fn_62
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 15
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 2
        i32.const 8
        i32.add
        global.get 1
        select
        local.set 3
        global.get 1
        i32.eqz
        local.get 7
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.const 0
          call $fn_68
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 12884901888
          local.set 17
          i64.const 25769803776
          local.set 15
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_41
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 14
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 14
          i64.const -4294967296
          i64.and
          local.tee 1
          i64.const 25769803776
          i64.eq
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          i32.const 1
          local.get 3
          select
          i32.eqz
          if  ;; label = @4
            i64.const 12884901888
            local.set 1
            br 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 16
            call $fn_41
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i64.const -4294967296
            i64.and
            local.tee 18
            i64.const 25769803776
            i64.eq
            local.tee 3
            br_if 1 (;@3;)
            local.get 0
            local.get 19
            call $fn_49
            local.tee 12
            i32.eqz
            local.set 3
          end
          local.get 3
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 7
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 19
              call $fn_41
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 17
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 17
              i64.const -4294967296
              i64.and
              local.tee 18
              i64.const 25769803776
              i64.eq
              local.tee 3
              br_if 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 14
            i32.wrap_i64
            local.set 8
            local.get 1
            i32.wrap_i64
            local.tee 11
            i32.load offset=4
            local.set 3
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              local.get 3
              i32.const 2147483647
              i32.and
              i32.eqz
              global.get 1
              select
              local.set 3
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  if  ;; label = @8
                    i32.const 0
                    local.set 3
                    local.get 9
                    i32.eqz
                    local.tee 6
                    br_if 2 (;@6;)
                    local.get 10
                    local.get 8
                    i32.load offset=4
                    i32.const 2147483647
                    i32.and
                    i32.ge_u
                    local.tee 3
                    br_if 3 (;@5;)
                    local.get 10
                    i32.const 1
                    i32.add
                    local.set 3
                    br 2 (;@6;)
                  end
                  local.get 8
                  local.get 11
                  local.get 10
                  call $fn_837
                  local.tee 3
                  i32.const 0
                  i32.ge_s
                  local.tee 6
                  br_if 1 (;@6;)
                  local.get 9
                  br_if 2 (;@5;)
                  local.get 2
                  i32.load offset=8
                  i32.load offset=16
                  local.tee 3
                  i32.const 16
                  i32.add
                  local.set 6
                  local.get 2
                  i32.load offset=12
                  local.set 4
                  local.get 3
                  i32.load offset=4
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 6
                  local.get 4
                  local.get 3
                  call_indirect (type 0)
                  i32.const 8
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_20
                  i32.const 9
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 17
                  call $fn_20
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 14
                  local.set 15
                  br 5 (;@2;)
                end
              end
              local.get 9
              local.get 2
              i32.const 8
              i32.add
              global.get 1
              select
              local.set 9
              global.get 1
              i32.eqz
              local.get 7
              i32.const 11
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 9
                local.get 8
                local.get 10
                local.get 3
                call $fn_77
                i32.const 11
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 6
              end
              block  ;; label = @6
                local.get 12
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    local.get 14
                    i64.store offset=48
                    local.get 2
                    local.get 1
                    i64.store offset=32
                    local.get 2
                    local.get 3
                    i64.extend_i32_u
                    local.tee 18
                    i64.store offset=40
                    local.get 2
                    i32.const 32
                    i32.add
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 12
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 19
                    i64.const 12884901888
                    i32.const 3
                    local.get 6
                    call $fn_29
                    i32.const 12
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 18
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 13
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 18
                    call $fn_65
                    i32.const 13
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 16
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 16
                    i64.const -4294967296
                    i64.and
                    local.tee 18
                    i64.const 25769803776
                    i64.eq
                    local.tee 6
                    br_if 5 (;@3;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 14
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 9
                    local.get 16
                    call $via_QTS_Dump_174
                    i32.const 14
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 6
                local.get 2
                i32.const 8
                i32.add
                global.get 1
                select
                local.set 6
                global.get 1
                i32.eqz
                local.get 7
                i32.const 15
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 6
                  local.get 1
                  local.get 8
                  local.get 3
                  i64.const 12884901888
                  i64.const 12884901888
                  local.get 17
                  i32.const 0
                  i32.const 0
                  call $fn_468
                  i32.const 15
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 6
                end
                global.get 1
                i32.const 1
                local.get 6
                select
                i32.eqz
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.tee 6
                local.get 11
                i32.load offset=4
                local.tee 3
                i32.const 2147483647
                i32.and
                i32.add
                local.set 10
                i32.const 1
                local.set 9
                local.get 4
                br_if 2 (;@4;)
              end
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.set 4
            local.get 2
            i32.const 8
            i32.add
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 16
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 8
            local.get 10
            local.get 4
            call $fn_77
            i32.const 16
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 17
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 17
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 18
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 17
            call $fn_20
            i32.const 18
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 19
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 14
            call $fn_20
            i32.const 19
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 20
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            call $fn_61
            i32.const 20
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 15
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load offset=8
          i32.load offset=16
          local.tee 3
          i32.const 16
          i32.add
          local.set 6
          local.get 2
          i32.load offset=12
          local.set 4
          local.get 3
          i32.load offset=4
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 21
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 6
          local.get 4
          local.get 3
          call_indirect (type 0)
          i32.const 21
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 22
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 22
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 23
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 17
          call $fn_20
          i32.const 23
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 24
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 14
          call $fn_20
          i32.const 24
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
        local.get 2
        i32.const -64
        i32.sub
        global.set 0
        local.get 15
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
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 6
    i32.store offset=24
    local.get 5
    local.get 14
    i64.store offset=28 align=4
    local.get 5
    local.get 15
    i64.store offset=36 align=4
    local.get 5
    local.get 16
    i64.store offset=44 align=4
    local.get 5
    local.get 17
    i64.store offset=52 align=4
    local.get 5
    local.get 8
    i32.store offset=60
    local.get 5
    local.get 9
    i32.store offset=64
    local.get 5
    local.get 18
    i64.store offset=68 align=4
    local.get 5
    local.get 10
    i32.store offset=76
    local.get 5
    local.get 19
    i64.store offset=80 align=4
    local.get 5
    local.get 11
    i32.store offset=88
    local.get 5
    local.get 12
    i32.store offset=92
    global.get 2
    global.get 2
    i32.load
    i32.const 96
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1314
  ;; Initial table slot: 343
  (func $fn_1314 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 56
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=24
      local.set 6
      local.get 4
      i64.load offset=28 align=4
      local.set 11
      local.get 4
      i32.load offset=36
      local.set 8
      local.get 4
      i64.load offset=40 align=4
      local.set 12
      local.get 4
      i32.load offset=48
      local.set 9
      local.get 4
      i32.load offset=52
      local.set 10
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 12
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 11
        i64.const 25769803776
        i64.eq
        local.set 6
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              br_if 1 (;@4;)
              local.get 3
              i64.load
              local.set 11
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              local.get 11
              call $via_QTS_bjson_decode_241
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              br_if 1 (;@4;)
              local.get 2
              i64.load
              local.tee 11
              i64.const 2147483647
              i64.gt_u
              local.set 3
            end
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                if (result i32)  ;; label = @7
                  i32.const 5746
                else
                  local.get 11
                  i64.const 1
                  i64.eq
                  br_if 4 (;@3;)
                  local.get 1
                  i32.wrap_i64
                  local.tee 6
                  i32.load offset=4
                  local.tee 5
                  i32.const 2147483647
                  i32.and
                  local.tee 8
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 8
                  i64.extend_i32_u
                  local.get 11
                  i64.mul
                  i64.const 1073741823
                  i64.le_u
                  local.tee 3
                  br_if 2 (;@5;)
                  i32.const 12944
                end
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                i32.const 0
                call $fn_51
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 8
              i32.add
              local.set 9
              local.get 8
              local.get 11
              i32.wrap_i64
              local.tee 3
              i32.mul
              local.set 10
              local.get 5
              i32.const 31
              i32.shr_u
              local.set 5
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              local.get 10
              local.get 5
              call $fn_284
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 5
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              br_if 1 (;@4;)
              local.get 8
              i32.const 1
              i32.ne
              local.set 5
            end
            block  ;; label = @5
              local.get 5
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 0
                    i32.le_s
                    br_if 3 (;@5;)
                    local.get 2
                    i32.const 8
                    i32.add
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 5
                    local.get 6
                    i32.const 0
                    local.get 8
                    call $fn_77
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 5
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.sub
                    local.set 3
                    br 1 (;@7;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 8
                i32.add
                local.set 8
                block (result i32)  ;; label = @7
                  local.get 6
                  i32.load offset=4
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 6
                    i32.load16_u offset=16
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.load8_u offset=16
                end
                local.set 6
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 8
                local.get 6
                local.get 3
                call $fn_836
                drop
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 6
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            local.get 0
            local.get 2
            i32.const 8
            i32.add
            global.get 1
            select
            local.set 0
            global.get 1
            i32.eqz
            local.get 7
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              call $fn_61
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 12
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 8
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_20
            i32.const 8
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 12
        local.get 1
        global.get 1
        select
        local.set 12
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 32
        i32.add
        global.set 0
        local.get 12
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 11
    i64.store offset=28 align=4
    local.get 4
    local.get 8
    i32.store offset=36
    local.get 4
    local.get 12
    i64.store offset=40 align=4
    local.get 4
    local.get 9
    i32.store offset=48
    local.get 4
    local.get 10
    i32.store offset=52
    global.get 2
    global.get 2
    i32.load
    i32.const 56
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1315
  ;; Initial table slot: 342
  (func $fn_1315 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 48
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=24
      local.set 6
      local.get 4
      i64.load offset=28 align=4
      local.set 9
      local.get 4
      i64.load offset=36 align=4
      local.set 10
      local.get 4
      i32.load offset=44
      local.set 8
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 2
        i32.const 16
        i32.sub
        local.tee 5
        global.set 0
        i64.const 25769803776
        local.set 9
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 10
        i64.const 25769803776
        i64.eq
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 1
            local.set 9
            br 2 (;@2;)
          end
          local.get 5
          i32.const 12
          i32.add
          local.set 6
          local.get 3
          i64.load
          local.set 10
          local.get 1
          i32.wrap_i64
          local.tee 8
          i32.load offset=4
          i32.const 2147483647
          i32.and
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 10
          local.get 2
          local.get 2
          call $via_QTS_Dump_91
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 1 (;@3;)
            local.get 5
            local.get 2
            i32.store offset=8
            local.get 3
            i64.load offset=8
            local.tee 10
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.ne
            local.set 3
          end
          local.get 3
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 5
            i32.const 8
            i32.add
            global.get 1
            select
            local.set 3
            global.get 1
            i32.eqz
            local.get 7
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 3
              local.get 10
              local.get 2
              local.get 2
              call $via_QTS_Dump_91
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            if (result i32)  ;; label = @5
              local.get 2
            else
              local.get 2
              br_if 2 (;@3;)
              local.get 5
              i32.load offset=8
            end
            local.set 2
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.load offset=12
            local.tee 3
            local.get 2
            i32.lt_s
            local.set 6
            local.get 2
            local.get 3
            local.get 6
            select
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            local.get 3
            local.get 2
            call $via_QTS_Dump_146
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 9
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 4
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
        local.get 5
        i32.const 16
        i32.add
        global.set 0
        local.get 9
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 9
    i64.store offset=28 align=4
    local.get 4
    local.get 10
    i64.store offset=36 align=4
    local.get 4
    local.get 8
    i32.store offset=44
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1316
  ;; Initial table slot: 341
  (func $fn_1316 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i64 i64 i64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=24
      local.set 6
      local.get 4
      i64.load offset=28 align=4
      local.set 10
      local.get 4
      i64.load offset=36 align=4
      local.set 11
      local.get 4
      i32.load offset=44
      local.set 8
      local.get 4
      i32.load offset=48
      local.set 9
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 10
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 11
        i64.const 25769803776
        i64.eq
        local.set 5
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          if  ;; label = @4
            local.get 1
            local.set 10
            br 2 (;@2;)
          end
          local.get 3
          i64.load
          local.set 11
          local.get 1
          i32.wrap_i64
          local.tee 8
          i32.load offset=4
          i32.const 2147483647
          i32.and
          local.set 5
          local.get 2
          i32.const 12
          i32.add
          local.set 6
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 11
          local.get 5
          local.get 5
          call $via_QTS_Dump_91
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 1 (;@3;)
            local.get 2
            local.get 5
            local.get 2
            i32.load offset=12
            local.tee 6
            i32.sub
            local.tee 5
            i32.store offset=8
            local.get 3
            i64.load offset=8
            local.tee 11
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.ne
            local.set 3
          end
          global.get 1
          i32.const 2
          i32.eq
          local.get 9
          local.get 3
          global.get 1
          select
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.const 8
            i32.add
            global.get 1
            select
            local.set 3
            global.get 1
            i32.eqz
            local.get 7
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 3
              local.get 11
              local.get 5
              i32.const 0
              call $via_QTS_Dump_91
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            if (result i32)  ;; label = @5
              local.get 5
            else
              local.get 3
              br_if 2 (;@3;)
              local.get 2
              i32.load offset=8
            end
            local.set 5
          end
          local.get 3
          local.get 5
          local.get 6
          i32.add
          global.get 1
          select
          local.set 3
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            local.get 6
            local.get 3
            call $via_QTS_Dump_146
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 10
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 4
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
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 10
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 10
    i64.store offset=28 align=4
    local.get 4
    local.get 11
    i64.store offset=36 align=4
    local.get 4
    local.get 8
    i32.store offset=44
    local.get 4
    local.get 9
    i32.store offset=48
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1317
  ;; Initial table slot: 340
  (func $fn_1317 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 48
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=24
      local.set 6
      local.get 4
      i64.load offset=28 align=4
      local.set 9
      local.get 4
      i64.load offset=36 align=4
      local.set 10
      local.get 4
      i32.load offset=44
      local.set 8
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 9
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 10
        i64.const 25769803776
        i64.eq
        local.set 5
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          if  ;; label = @4
            local.get 1
            local.set 9
            br 2 (;@2;)
          end
          local.get 3
          i64.load
          local.set 10
          local.get 1
          i32.wrap_i64
          local.tee 8
          i32.load offset=4
          i32.const 2147483647
          i32.and
          local.set 6
          local.get 2
          i32.const 12
          i32.add
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 10
          local.get 6
          i32.const 0
          call $via_QTS_Dump_91
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 5
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 2
            local.get 8
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.tee 5
            i32.store offset=8
            local.get 3
            i64.load offset=8
            local.tee 10
            i64.const -4294967296
            i64.and
            i64.const 12884901888
            i64.ne
            local.set 3
          end
          local.get 3
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.const 8
            i32.add
            global.get 1
            select
            local.set 3
            global.get 1
            i32.eqz
            local.get 7
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 3
              local.get 10
              local.get 5
              i32.const 0
              call $via_QTS_Dump_91
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            if (result i32)  ;; label = @5
              local.get 5
            else
              local.get 3
              br_if 2 (;@3;)
              local.get 2
              i32.load offset=8
            end
            local.set 5
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            local.get 2
            i32.load offset=12
            local.tee 3
            i32.gt_s
            local.set 6
            local.get 3
            local.get 5
            local.get 6
            select
            local.set 6
            local.get 3
            local.get 5
            local.get 3
            local.get 5
            i32.gt_s
            select
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            local.get 6
            local.get 3
            call $via_QTS_Dump_146
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 9
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 4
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
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 9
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 9
    i64.store offset=28 align=4
    local.get 4
    local.get 10
    i64.store offset=36 align=4
    local.get 4
    local.get 8
    i32.store offset=44
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1318
  ;; Initial table slot: 339
  (func $fn_1318 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 112
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i64.load offset=20 align=4
      local.set 11
      local.get 4
      i64.load offset=28 align=4
      local.set 12
      local.get 4
      i32.load offset=36
      local.set 6
      local.get 4
      i64.load offset=40 align=4
      local.set 14
      local.get 4
      i64.load offset=48 align=4
      local.set 15
      local.get 4
      i32.load offset=56
      local.set 7
      local.get 4
      i64.load offset=60 align=4
      local.set 16
      local.get 4
      i32.load offset=68
      local.set 8
      local.get 4
      i64.load offset=72 align=4
      local.set 17
      local.get 4
      i64.load offset=80 align=4
      local.set 18
      local.get 4
      i32.load offset=88
      local.set 9
      local.get 4
      i32.load offset=92
      local.set 10
      local.get 4
      i64.load offset=96 align=4
      local.set 19
      local.get 4
      i64.load offset=104 align=4
      local.set 20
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
        local.get 1
        i64.const 4294967296
        i64.or
        i64.const -4294967296
        i64.and
        local.tee 14
        i64.const 12884901888
        i64.eq
        local.set 6
      end
      block  ;; label = @2
        local.get 6
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 5
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 6605
            i32.const 0
            call $fn_23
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
            i64.const 25769803776
            local.set 14
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          i64.load offset=8
          local.set 15
          local.get 3
          i64.load
          local.tee 11
          i64.const -4294967296
          i64.lt_u
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          i32.const 1
          local.get 3
          select
          i32.eqz
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            i32.const 231
            local.get 11
            i32.const 0
            call $fn_25
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 12
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 12
            i64.const -4294967296
            i64.and
            local.tee 14
            i64.const 8589934592
            i64.eq
            local.get 14
            i64.const 12884901888
            i64.eq
            local.tee 6
            i32.or
            local.tee 3
            br_if 1 (;@3;)
            local.get 14
            i64.const 25769803776
            i64.eq
            local.tee 3
            br_if 2 (;@2;)
            local.get 2
            local.get 15
            i64.store offset=8
            local.get 2
            local.get 1
            i64.store
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 12
            local.get 11
            i32.const 2
            local.get 2
            call $fn_62
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 14
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 12884901888
          local.set 16
          i64.const 25769803776
          local.set 14
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_41
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 17
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 12884901888
          local.set 12
          local.get 17
          i64.const -4294967296
          i64.and
          local.tee 1
          i64.const 25769803776
          i64.eq
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          i32.const 1
          local.get 3
          select
          i32.eqz
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 5
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $fn_67
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            local.set 12
            local.get 1
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 15
            i64.const -4294967296
            i64.and
            local.tee 12
            i64.const 12884901888
            i64.eq
            local.set 3
          end
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.const 1
              local.get 3
              select
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const -1
                i32.store
                br 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                local.get 15
                call $fn_129
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i32.const 0
                i32.lt_s
                local.tee 3
                br_if 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 17
              i32.wrap_i64
              local.tee 3
              i64.load32_u offset=4
              local.set 12
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 11
              call $fn_41
              i32.const 6
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 16
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 16
              i64.const -4294967296
              i64.and
              local.tee 15
              i64.const 25769803776
              i64.eq
              br_if 1 (;@4;)
              local.get 2
              i32.load
              local.tee 6
              i32.eqz
              local.set 8
            end
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 8
                br_if 1 (;@5;)
                local.get 12
                i64.const 2147483647
                i64.and
                local.tee 18
                i32.wrap_i64
                local.set 8
                local.get 11
                i64.const -4294967296
                i64.and
                local.tee 11
                i64.const 12884901888
                i64.eq
                local.set 9
                i64.const 0
                local.set 12
              end
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  br_if 1 (;@6;)
                  local.get 16
                  i32.wrap_i64
                  local.tee 9
                  i64.load32_u offset=4
                  local.tee 11
                  i64.const 2147483647
                  i64.and
                  local.tee 15
                  i32.wrap_i64
                  local.set 10
                end
                local.get 8
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 18
                    local.get 15
                    i64.sub
                    local.get 10
                    i32.eqz
                    local.tee 7
                    i64.extend_i32_u
                    local.tee 18
                    i64.sub
                    local.set 19
                    local.get 6
                    i64.extend_i32_u
                    local.set 20
                    i64.const 0
                    local.set 11
                  end
                  loop  ;; label = @8
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 19
                        local.get 11
                        local.get 18
                        i64.add
                        local.tee 13
                        i64.lt_s
                        local.tee 7
                        br_if 1 (;@9;)
                        local.get 3
                        local.get 9
                        local.get 13
                        i32.wrap_i64
                        call $fn_837
                        local.tee 7
                        i32.const 0
                        i32.lt_s
                        br_if 1 (;@9;)
                        local.get 11
                        i32.wrap_i64
                        local.set 6
                      end
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 7
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 3
                        local.get 6
                        local.get 7
                        call $via_QTS_Dump_146
                        i32.const 7
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 11
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 11
                        i64.const 25769803776
                        i64.eq
                        local.tee 6
                        br_if 6 (;@4;)
                      end
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 8
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        local.get 12
                        local.get 11
                        i32.const 0
                        call $fn_240
                        i32.const 8
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 6
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 6
                        i32.const 0
                        i32.lt_s
                        local.tee 6
                        br_if 6 (;@4;)
                        local.get 15
                        local.get 7
                        i64.extend_i32_s
                        i64.add
                        local.set 11
                        local.get 20
                        local.get 12
                        i64.const 1
                        i64.add
                        local.tee 12
                        i64.ne
                        local.tee 7
                        br_if 2 (;@8;)
                        br 5 (;@5;)
                      end
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 12
                    i64.const 4294967295
                    i64.and
                    local.set 12
                    local.get 11
                    i32.wrap_i64
                    local.set 7
                    br 2 (;@6;)
                  end
                end
                global.get 1
                local.get 10
                i32.or
                i32.eqz
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 9
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                local.get 7
                local.get 8
                call $via_QTS_Dump_146
                i32.const 9
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 11
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 11
                i64.const 25769803776
                i64.eq
                local.tee 3
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 10
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 12
                local.get 11
                i32.const 0
                call $fn_240
                i32.const 10
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 3
              i32.const 0
              i32.lt_s
              i32.and
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 17
              call $fn_20
              i32.const 11
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 12
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 16
              call $fn_20
              i32.const 12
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
              local.set 14
              br 3 (;@2;)
            end
          end
          local.get 12
          local.get 1
          global.get 1
          select
          local.set 12
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 13
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
          i32.const 13
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 17
          call $fn_20
          i32.const 14
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 15
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 16
          call $fn_20
          i32.const 15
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
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 14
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
    local.get 4
    local.get 11
    i64.store offset=20 align=4
    local.get 4
    local.get 12
    i64.store offset=28 align=4
    local.get 4
    local.get 6
    i32.store offset=36
    local.get 4
    local.get 14
    i64.store offset=40 align=4
    local.get 4
    local.get 15
    i64.store offset=48 align=4
    local.get 4
    local.get 7
    i32.store offset=56
    local.get 4
    local.get 16
    i64.store offset=60 align=4
    local.get 4
    local.get 8
    i32.store offset=68
    local.get 4
    local.get 17
    i64.store offset=72 align=4
    local.get 4
    local.get 18
    i64.store offset=80 align=4
    local.get 4
    local.get 9
    i32.store offset=88
    local.get 4
    local.get 10
    i32.store offset=92
    local.get 4
    local.get 19
    i64.store offset=96 align=4
    local.get 4
    local.get 20
    i64.store offset=104 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 112
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1319
  ;; Initial table slot: 338
  (func $fn_1319 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64 i64 i64)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i64.load offset=24 align=4
      local.set 8
      local.get 5
      i64.load offset=32 align=4
      local.set 9
      local.get 5
      i64.load offset=40 align=4
      local.set 10
      local.get 5
      i32.load offset=48
      local.set 7
      local.get 5
      i64.load offset=52 align=4
      local.set 12
      local.get 5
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
        i32.const 48
        i32.sub
        local.tee 2
        global.set 0
        local.get 2
        local.get 1
        i64.store offset=40
        local.get 1
        i64.const 4294967296
        i64.or
        i64.const -4294967296
        i64.and
        local.tee 8
        i64.const 12884901888
        i64.eq
        local.set 7
      end
      block  ;; label = @2
        local.get 7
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
            i32.const 6605
            i32.const 0
            call $fn_23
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
            i64.const 25769803776
            local.set 9
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          i64.load
          local.tee 8
          i64.const -4294967296
          i64.lt_u
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            br_if 1 (;@3;)
            i64.const 25769803776
            local.set 9
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            local.get 4
            local.get 8
            i32.const 0
            call $fn_25
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 10
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 10
            i64.const -4294967296
            i64.and
            local.tee 12
            i64.const 25769803776
            i64.eq
            br_if 2 (;@2;)
            local.get 4
            i32.const 228
            i32.ne
            local.set 3
          end
          block  ;; label = @4
            global.get 1
            i32.const 1
            local.get 3
            select
            i32.eqz
            br_if 0 (;@4;)
            global.get 1
            i32.eqz
            local.get 6
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 8
              call $fn_838
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.ge_s
              local.tee 3
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 10
              call $fn_20
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 12
            i64.const 4294967296
            i64.or
            local.tee 9
            i64.const 12884901888
            i64.eq
            local.tee 3
            br_if 1 (;@3;)
            local.get 2
            i32.const 40
            i32.add
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            local.get 8
            i32.const 1
            local.get 3
            call $fn_62
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 9
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_41
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 10
        end
        block  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 10
                i64.store offset=8
                i64.const 25769803776
                local.set 9
                local.get 10
                i64.const -4294967296
                i64.and
                local.tee 1
                i64.const 25769803776
                i64.eq
                br_if 4 (;@2;)
                local.get 2
                local.get 8
                i64.store offset=16
                local.get 4
                i32.const 228
                i32.ne
                local.set 3
              end
              global.get 1
              i32.const 1
              local.get 3
              select
              i32.eqz
              if  ;; label = @6
                i64.const 12884901888
                local.set 1
                i32.const 1
                br 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 13618
                call $fn_201
                i32.const 6
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
              global.get 1
              if (result i32)  ;; label = @6
                local.get 3
              else
                local.get 1
                i64.const 25769803776
                i64.eq
                local.tee 3
                br_if 2 (;@4;)
                local.get 2
                local.get 1
                i64.store offset=24
                i32.const 2
              end
            end
            local.set 3
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 16
              i32.add
              local.set 7
              local.get 0
              i64.load offset=88
              local.set 8
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 7
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 8
              local.get 3
              local.get 7
              call $fn_176
              i32.const 7
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 8
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 8
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              i64.const -4294967296
              i64.and
              local.tee 1
              i64.const 25769803776
              i64.ne
              local.tee 3
              br_if 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 9
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            call $fn_20
            i32.const 9
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 2
        i32.const 8
        i32.add
        global.get 1
        select
        local.set 3
        global.get 1
        i32.eqz
        local.get 6
        i32.const 10
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
          local.get 4
          i32.const 1
          local.get 3
          call $fn_318
          i32.const 10
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 9
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i64.load offset=8
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 11
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 11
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
        local.get 2
        i32.const 48
        i32.add
        global.set 0
        local.get 9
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
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 8
    i64.store offset=24 align=4
    local.get 5
    local.get 9
    i64.store offset=32 align=4
    local.get 5
    local.get 10
    i64.store offset=40 align=4
    local.get 5
    local.get 7
    i32.store offset=48
    local.get 5
    local.get 12
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1320
  ;; Initial table slot: 337
  (func $fn_1320 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 72
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i32.load offset=24
      local.set 6
      local.get 5
      i64.load offset=28 align=4
      local.set 13
      local.get 5
      i32.load offset=36
      local.set 8
      local.get 5
      i64.load offset=40 align=4
      local.set 14
      local.get 5
      i64.load offset=48 align=4
      local.set 15
      local.get 5
      i32.load offset=56
      local.set 9
      local.get 5
      i32.load offset=60
      local.set 10
      local.get 5
      i32.load offset=64
      local.set 11
      local.get 5
      i32.load offset=68
      local.set 12
      local.get 5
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 6
        i32.const 16
        i32.sub
        local.tee 8
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 14
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 14
        i64.const -4294967296
        i64.and
        local.tee 1
        i64.const 25769803776
        i64.eq
        local.set 6
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          if  ;; label = @4
            local.get 14
            local.set 1
            br 2 (;@2;)
          end
          local.get 3
          i64.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_470
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        block  ;; label = @3
          local.get 6
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              i64.const 25769803776
              local.set 1
              i64.const 12884901888
              local.set 13
              local.get 6
              i32.const 0
              i32.le_s
              local.tee 2
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 17542
              i32.const 0
              call $fn_23
              i32.const 2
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
          if  ;; label = @4
            local.get 3
            i64.load
            local.set 13
            i64.const 25769803776
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 13
            call $fn_41
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 13
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 13
            i64.const -4294967296
            i64.and
            local.tee 15
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 13
            i32.wrap_i64
            local.tee 10
            i32.load offset=4
            local.set 11
            local.get 8
            local.get 14
            i32.wrap_i64
            local.tee 12
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.tee 9
            i32.const 0
            local.get 4
            i32.const 2
            i32.eq
            select
            local.tee 6
            i32.store offset=12
            local.get 2
            i32.const 2
            i32.lt_s
            local.set 2
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              br_if 1 (;@4;)
              local.get 3
              i64.load offset=8
              local.tee 15
              i64.const -4294967296
              i64.and
              i64.const 12884901888
              i64.eq
              br_if 1 (;@4;)
              local.get 8
              i32.const 12
              i32.add
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              local.get 15
              local.get 9
              i32.const 0
              call $via_QTS_Dump_91
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 2
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              br_if 2 (;@3;)
              local.get 8
              i32.load offset=12
              local.set 6
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 9
            local.get 11
            i32.const 2147483647
            i32.and
            local.tee 3
            i32.sub
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  br_table 2 (;@5;) 0 (;@7;) 1 (;@6;)
                end
                local.get 2
                local.get 6
                i32.lt_s
                local.set 4
                local.get 6
                local.set 2
                local.get 4
                i32.eqz
                br_if 1 (;@5;)
                i64.const 4294967296
                local.set 1
                br 3 (;@3;)
              end
              local.get 6
              local.get 3
              i32.sub
              local.tee 6
              local.set 2
            end
            i64.const 4294967296
            local.set 1
            local.get 6
            i32.const 0
            i32.lt_s
            local.get 2
            local.get 6
            i32.lt_s
            i32.or
            br_if 1 (;@3;)
            loop  ;; label = @5
              local.get 12
              local.get 10
              local.get 6
              i32.const 0
              local.get 3
              call $fn_585
              i32.eqz
              if  ;; label = @6
                i64.const 4294967297
                local.set 1
                br 3 (;@3;)
              end
              local.get 2
              local.get 6
              i32.ne
              local.set 4
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              local.get 4
              br_if 0 (;@5;)
            end
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 14
          call $fn_20
          i32.const 5
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 13
          call $fn_20
          i32.const 6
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
        local.get 8
        i32.const 16
        i32.add
        global.set 0
        local.get 1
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
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 6
    i32.store offset=24
    local.get 5
    local.get 13
    i64.store offset=28 align=4
    local.get 5
    local.get 8
    i32.store offset=36
    local.get 5
    local.get 14
    i64.store offset=40 align=4
    local.get 5
    local.get 15
    i64.store offset=48 align=4
    local.get 5
    local.get 9
    i32.store offset=56
    local.get 5
    local.get 10
    i32.store offset=60
    local.get 5
    local.get 11
    i32.store offset=64
    local.get 5
    local.get 12
    i32.store offset=68
    global.get 2
    global.get 2
    i32.load
    i32.const 72
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1321
  ;; Initial table slot: 336
  (func $fn_1321 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 f64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 76
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i32.load offset=24
      local.set 6
      local.get 5
      i32.load offset=28
      local.set 7
      local.get 5
      i64.load offset=32 align=4
      local.set 14
      local.get 5
      i64.load offset=40 align=4
      local.set 15
      local.get 5
      i64.load offset=48 align=4
      local.set 16
      local.get 5
      i32.load offset=56
      local.set 9
      local.get 5
      i32.load offset=60
      local.set 10
      local.get 5
      i32.load offset=64
      local.set 11
      local.get 5
      i32.load offset=68
      local.set 12
      local.get 5
      i32.load offset=72
      local.set 13
      local.get 5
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 7
        global.set 0
        i64.const 25769803776
        local.set 15
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 14
        i64.const 25769803776
        i64.eq
        local.set 6
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          if  ;; label = @4
            local.get 1
            local.set 15
            br 2 (;@2;)
          end
          local.get 3
          i64.load
          local.set 14
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 14
          call $fn_41
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 14
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 14
          i64.const -4294967296
          i64.and
          local.tee 16
          i64.const 25769803776
          i64.eq
          local.set 6
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 1 (;@3;)
            local.get 1
            i32.wrap_i64
            local.tee 11
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.set 9
            local.get 14
            i32.wrap_i64
            local.tee 12
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.set 6
          end
          block  ;; label = @4
            local.get 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 7
                local.get 9
                local.get 6
                i32.sub
                local.tee 13
                i32.store offset=12
                i32.const -1
                local.set 10
                i32.const 0
                local.set 4
                local.get 2
                i32.const 2
                i32.lt_s
                local.tee 2
                br_if 2 (;@4;)
                local.get 3
                i64.load offset=8
                local.set 16
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                local.get 16
                call $fn_73
                i32.const 2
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
                br_if 3 (;@3;)
                local.get 7
                f64.load
                local.tee 18
                i64.reinterpret_f64
                i64.const 9223372036854775807
                i64.and
                local.tee 15
                i64.const 9218868437227405312
                i64.gt_u
                br_if 2 (;@4;)
                local.get 7
                local.get 18
                f64.const 0x0p+0 (;=0;)
                f64.le
                if (result i32)  ;; label = @7
                  i32.const 0
                else
                  local.get 13
                  f64.convert_i32_s
                  local.get 18
                  f64.gt
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 18
                  i32.trunc_sat_f64_s
                end
                i32.store offset=12
                br 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.const 0
              i32.store offset=12
              local.get 2
              i32.const 2
              i32.ge_s
              local.set 2
            end
            local.get 2
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                i64.load offset=8
                local.set 16
                local.get 7
                i32.const 12
                i32.add
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                local.get 16
                local.get 9
                i32.const 0
                call $via_QTS_Dump_91
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              global.get 1
              i32.const 1
              local.get 2
              select
              i32.eqz
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 1
              local.set 10
              local.get 9
              local.get 6
              i32.sub
              local.set 4
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 4294967295
            local.set 15
            local.get 6
            local.get 9
            i32.gt_u
            br_if 1 (;@3;)
            local.get 10
            local.get 4
            local.get 7
            i32.load offset=12
            local.tee 3
            i32.sub
            i32.mul
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            loop  ;; label = @5
              block  ;; label = @6
                local.get 11
                local.get 12
                local.get 3
                i32.const 0
                local.get 6
                call $fn_585
                if (result i32)  ;; label = @7
                  local.get 3
                  local.get 4
                  i32.ne
                  br_if 1 (;@6;)
                  i32.const -1
                else
                  local.get 3
                end
                i64.extend_i32_u
                local.set 15
                br 3 (;@3;)
              end
              local.get 3
              local.get 10
              i32.add
              local.set 3
              br 0 (;@5;)
            end
            unreachable
          end
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 5
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 14
          call $fn_20
          i32.const 5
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
        local.get 15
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
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 6
    i32.store offset=24
    local.get 5
    local.get 7
    i32.store offset=28
    local.get 5
    local.get 14
    i64.store offset=32 align=4
    local.get 5
    local.get 15
    i64.store offset=40 align=4
    local.get 5
    local.get 16
    i64.store offset=48 align=4
    local.get 5
    local.get 9
    i32.store offset=56
    local.get 5
    local.get 10
    i32.store offset=60
    local.get 5
    local.get 11
    i32.store offset=64
    local.get 5
    local.get 12
    i32.store offset=68
    local.get 5
    local.get 13
    i32.store offset=72
    global.get 2
    global.get 2
    i32.load
    i32.const 76
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1322
  ;; Initial table slot: 335
  (func $fn_1322 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i64.load offset=20 align=4
      local.set 7
      local.get 4
      i32.load offset=28
      local.set 5
      local.get 4
      i64.load offset=32 align=4
      local.set 8
      local.get 4
      i64.load offset=4 align=4
      local.set 1
    end
    block (result i32)  ;; label = @1
      local.get 8
      i64.const 25769803776
      global.get 1
      select
      local.set 8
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
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 7
        i64.const 25769803776
        i64.eq
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 3
          call $fn_377
          local.tee 2
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 1
            local.set 8
            br 2 (;@2;)
          end
          local.get 3
          i32.const 16
          i32.add
          local.set 5
          local.get 3
          i32.load offset=4
          i32.const 2147483647
          i32.and
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 3
          call $fn_397
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 7
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 7
          i32.wrap_i64
          local.tee 0
          i32.const 16
          i32.add
          local.set 3
          local.get 0
          i32.load offset=4
          i32.const 2147483647
          i32.and
          local.set 5
          loop  ;; label = @4
            local.get 2
            local.get 5
            i32.ge_s
            if  ;; label = @5
              local.get 7
              return
            else
              block  ;; label = @6
                local.get 3
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                local.tee 4
                i32.load16_u
                local.tee 0
                i32.const 63488
                i32.and
                i32.const 55296
                i32.eq
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.const 56320
                    i32.and
                    i32.const 55296
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 0
                    i32.const 1
                    i32.shl
                    local.get 3
                    i32.add
                    i32.load16_u
                    i32.const 64512
                    i32.and
                    i32.const 56320
                    i32.eq
                    br_if 2 (;@6;)
                  end
                  local.get 4
                  i32.const 65533
                  i32.store16
                end
                local.get 2
                local.set 0
              end
              local.get 0
              i32.const 1
              i32.add
              local.set 2
              br 1 (;@4;)
            end
            unreachable
          end
          unreachable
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
    i64.store offset=4 align=4
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    local.get 4
    local.get 7
    i64.store offset=20 align=4
    local.get 4
    local.get 5
    i32.store offset=28
    local.get 4
    local.get 8
    i64.store offset=32 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1323
  ;; Initial table slot: 334
  (func $fn_1323 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i64)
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
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 4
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
        call $via_QTS_Dump_86
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      i64.const 25769803776
      local.get 4
      local.get 2
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      global.get 1
      select
      local.tee 2
      global.get 1
      select
      local.tee 4
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if (result i64)  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          call $fn_377
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        if (result i64)  ;; label = @3
          local.get 1
        else
          local.get 2
          i32.const 31
          i32.shr_u
          i64.extend_i32_u
          i64.const 4294967296
          i64.or
        end
      else
        local.get 1
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      i32.and
      select
      local.set 1
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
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
  ;; Function 1324
  ;; Initial table slot: 333
  (func $fn_1324 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 7
      local.get 4
      i64.load offset=32 align=4
      local.set 8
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 8
        i64.const 25769803776
        i64.eq
        local.set 5
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          if  ;; label = @4
            local.get 1
            local.set 7
            br 2 (;@2;)
          end
          local.get 3
          i64.load
          local.set 8
          local.get 2
          i32.const 12
          i32.add
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 8
          call $fn_193
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 3
            br_if 0 (;@4;)
            i64.const 12884901888
            local.set 7
            local.get 2
            i32.load offset=12
            local.tee 3
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 3
            local.get 1
            i32.wrap_i64
            local.tee 3
            i32.load offset=4
            i32.const 2147483647
            i32.and
            i32.ge_u
            br_if 0 (;@4;)
            local.get 3
            local.get 5
            call $via_QTS_Dump_237
            i64.extend_i32_u
            local.set 7
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 2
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
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 7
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 7
    i64.store offset=24 align=4
    local.get 4
    local.get 8
    i64.store offset=32 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1325
  ;; Initial table slot: 332
  (func $fn_1325 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=24
      local.set 6
      local.get 4
      i64.load offset=28 align=4
      local.set 8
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
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      loop  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 5
          i32.le_s
          local.get 1
          i64.const -4294967296
          i64.and
          local.tee 8
          i64.const 25769803776
          i64.eq
          i32.or
          i32.eqz
          local.set 6
        end
        local.get 6
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.const 3
            i32.shl
            local.get 3
            i32.add
            i64.load
            local.tee 8
            i64.const -38654705664
            i64.ge_u
            local.tee 6
            if  ;; label = @5
              local.get 8
              i32.wrap_i64
              local.tee 6
              i32.load
              i32.const 1
              i32.add
              local.set 4
              local.get 6
              local.get 4
              i32.store
            end
            local.get 5
            i32.const 1
            i32.add
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 8
            call $fn_280
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 8
    i64.store offset=28 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1326
  ;; Initial table slot: 331
  (func $fn_1326 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64 i64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 7
      local.get 4
      i64.load offset=32 align=4
      local.set 8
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 8
        i64.const 25769803776
        i64.eq
        local.set 5
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          if  ;; label = @4
            local.get 1
            local.set 7
            br 2 (;@2;)
          end
          local.get 3
          i64.load
          local.set 8
          local.get 2
          i32.const 12
          i32.add
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 8
          call $fn_193
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 3
            br_if 0 (;@4;)
            i64.const -42949672960
            local.set 7
            local.get 2
            i32.load offset=12
            local.tee 3
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 1
            i32.wrap_i64
            local.tee 5
            i32.load offset=4
            local.tee 4
            i32.const 2147483647
            i32.and
            local.get 3
            i32.le_u
            br_if 0 (;@4;)
            local.get 5
            i32.const 16
            i32.add
            local.set 5
            local.get 4
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              local.get 3
              i32.const 1
              i32.shl
              i32.add
              i64.load16_u
              local.set 7
              br 1 (;@4;)
            end
            local.get 3
            local.get 5
            i32.add
            i64.load8_u
            local.set 7
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 2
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
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 7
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 7
    i64.store offset=24 align=4
    local.get 4
    local.get 8
    i64.store offset=32 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1327
  ;; Initial table slot: 330
  (func $fn_1327 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 48
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i32.load offset=16
      local.set 3
      local.get 5
      i32.load offset=20
      local.set 4
      local.get 5
      i32.load offset=24
      local.set 6
      local.get 5
      i64.load offset=28 align=4
      local.set 9
      local.get 5
      i32.load offset=36
      local.set 7
      local.get 5
      i64.load offset=40 align=4
      local.set 11
      local.get 5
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 9
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_QTS_Dump_86
        i32.const 0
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
        local.get 1
        i64.const -4294967296
        i64.and
        local.tee 11
        i64.const 25769803776
        i64.eq
        local.set 6
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          if  ;; label = @4
            local.get 1
            local.set 9
            br 2 (;@2;)
          end
          local.get 3
          i64.load
          local.set 11
          local.get 2
          i32.const 12
          i32.add
          local.set 6
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 11
          call $fn_193
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            br_if 1 (;@3;)
            local.get 1
            i32.wrap_i64
            local.set 6
            local.get 4
            i32.eqz
            local.get 2
            i32.load offset=12
            local.tee 3
            i32.const 0
            i32.ge_s
            i32.or
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.load offset=4
              i32.const 2147483647
              i32.and
              local.get 3
              i32.add
              local.set 3
            end
            local.get 3
            i32.const 0
            i32.ge_s
            local.set 7
          end
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              if  ;; label = @6
                local.get 6
                i32.load offset=4
                local.tee 7
                i32.const 2147483647
                i32.and
                local.get 3
                i32.gt_u
                br_if 2 (;@4;)
              end
              i64.const 12884901888
              local.set 9
              local.get 4
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 47
              call $fn_52
              i32.const 2
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 9
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 16
            i32.add
            local.set 4
            block (result i32)  ;; label = @5
              local.get 7
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 4
                local.get 3
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                br 1 (;@5;)
              end
              local.get 3
              local.get 4
              i32.add
              i32.load8_u
            end
            i32.const 65535
            i32.and
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            call $fn_342
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 9
          end
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_20
          i32.const 4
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
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 9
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
    i64.store offset=4 align=4
    local.get 5
    local.get 2
    i32.store offset=12
    local.get 5
    local.get 3
    i32.store offset=16
    local.get 5
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 6
    i32.store offset=24
    local.get 5
    local.get 9
    i64.store offset=28 align=4
    local.get 5
    local.get 7
    i32.store offset=36
    local.get 5
    local.get 11
    i64.store offset=40 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1328
  ;; Initial table slot: 350
  (func $fn_1328 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 44
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 6
      i32.load
      local.set 0
      local.get 6
      i32.load offset=12
      local.set 2
      local.get 6
      i32.load offset=16
      local.set 3
      local.get 6
      i32.load offset=20
      local.set 4
      local.get 6
      i32.load offset=24
      local.set 5
      local.get 6
      i32.load offset=28
      local.set 7
      local.get 6
      i64.load offset=32 align=4
      local.set 10
      local.get 6
      i32.load offset=40
      local.set 9
      local.get 6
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 46
        call $via_QTS_Eval_45
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      local.get 5
      local.get 3
      i32.eqz
      global.get 1
      select
      local.set 5
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          if  ;; label = @4
            local.get 4
            i32.const 0
            i32.store
            i64.const 25769803776
            local.set 1
            br 2 (;@2;)
          end
          local.get 3
          i64.load
          local.tee 10
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.ne
          local.set 5
          i64.const 12884901888
          local.set 1
        end
        block  ;; label = @3
          local.get 5
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.get 3
              i32.load offset=12
              local.tee 5
              i32.store offset=12
              local.get 10
              i32.wrap_i64
              local.tee 9
              i32.load offset=4
              i32.const 2147483647
              i32.and
              local.get 5
              i32.gt_u
              local.tee 7
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 10
              call $fn_20
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i64.const 12884901888
              i64.store
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.store
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 9
          local.get 2
          i32.const 12
          i32.add
          call $via_QTS_Dump_237
          local.set 7
          local.get 3
          local.get 2
          i32.load offset=12
          i32.store offset=12
          local.get 4
          i32.const 0
          i32.store
          local.get 7
          i32.const 65535
          i32.le_u
          local.set 3
        end
        local.get 3
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 8
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            call $fn_342
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 9
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          i32.const 16
          i32.add
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.const 2
          call $fn_397
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 6
    global.get 2
    i32.load
    local.get 6
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 6
    local.get 0
    i32.store
    local.get 6
    local.get 1
    i64.store offset=4 align=4
    local.get 6
    local.get 2
    i32.store offset=12
    local.get 6
    local.get 3
    i32.store offset=16
    local.get 6
    local.get 4
    i32.store offset=20
    local.get 6
    local.get 5
    i32.store offset=24
    local.get 6
    local.get 7
    i32.store offset=28
    local.get 6
    local.get 10
    i64.store offset=32 align=4
    local.get 6
    local.get 9
    i32.store offset=40
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1329
  ;; Initial table slot: 386
  (func $fn_1329 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 f64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 5
      local.get 4
      i64.load offset=20 align=4
      local.set 11
      local.get 4
      f64.load offset=28 align=4
      local.set 17
      local.get 4
      i64.load offset=36 align=4
      local.set 12
      local.get 4
      i32.load offset=44
      local.set 8
      local.get 4
      i32.load offset=48
      local.set 9
      local.get 4
      i64.load offset=52 align=4
      local.set 15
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 2
        i32.const 336
        i32.sub
        local.tee 5
        global.set 0
        i64.const 25769803776
        local.set 11
        local.get 3
        i64.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 0
        call $fn_198
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 12
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 12
        i64.const -4294967296
        i64.and
        local.tee 1
        i64.const 25769803776
        i64.ne
        local.set 2
      end
      local.get 2
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          i32.const 110
          local.get 12
          i32.const 0
          call $fn_25
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 15
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 15
          i64.const -4294967296
          i64.and
          local.tee 1
          i64.const 25769803776
          i64.eq
          local.set 2
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            br_if 1 (;@3;)
            local.get 5
            i32.const 16
            i32.add
            local.tee 8
            i32.const 0
            i32.const 312
            memory.fill
            local.get 5
            i32.const 0
            i32.store offset=8
            local.get 5
            i64.const 1073741824000
            i64.store
            local.get 5
            i32.const 8
            i32.add
            local.set 9
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i64.const 25769803776
                    local.set 11
                    local.get 5
                    i32.const 332
                    i32.add
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 12
                    local.get 15
                    local.get 2
                    call $fn_58
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i64.const -4294967296
                    i64.and
                    i64.const 25769803776
                    i64.eq
                    br_if 5 (;@3;)
                    local.get 5
                    i32.load offset=332
                    i32.eqz
                    local.tee 2
                    if  ;; label = @9
                      local.get 1
                      i64.const 32
                      i64.shr_u
                      local.tee 14
                      i32.wrap_i64
                      i32.const 8
                      i32.sub
                      i32.const -18
                      i32.le_u
                      if (result i64)  ;; label = @10
                        local.get 1
                        i64.const 9221120279990763520
                        i64.add
                      else
                        local.get 14
                        i64.const 0
                        i64.ne
                        local.tee 2
                        br_if 4 (;@6;)
                        local.get 1
                        i32.wrap_i64
                        f64.convert_i32_s
                        local.tee 17
                        i64.reinterpret_f64
                      end
                      local.tee 1
                      i64.const 4503599627370495
                      i64.and
                      local.set 11
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i64.const 52
                          i64.shr_u
                          i32.wrap_i64
                          i32.const 2047
                          i32.and
                          local.tee 2
                          if  ;; label = @12
                            local.get 2
                            i32.const 2047
                            i32.ne
                            br_if 1 (;@11;)
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 11
                                i64.const 0
                                i64.ne
                                local.tee 2
                                br_if 0 (;@14;)
                                local.get 5
                                i32.load
                                local.tee 2
                                i32.const 3
                                i32.eq
                                br_if 0 (;@14;)
                                i32.const 1
                                i32.const 2
                                local.get 1
                                i64.const 0
                                i64.lt_s
                                select
                                local.get 2
                                i32.ne
                                local.tee 2
                                br_if 1 (;@13;)
                              end
                              local.get 5
                              i32.const 3
                              i32.store
                              br 6 (;@7;)
                            end
                            local.get 5
                            local.get 1
                            i64.const 63
                            i64.shr_u
                            local.tee 1
                            i32.wrap_i64
                            i32.const 1
                            i32.add
                            local.tee 2
                            i32.store
                            br 5 (;@7;)
                          end
                          local.get 5
                          i32.load offset=8
                          local.set 3
                          local.get 11
                          i64.const 0
                          i64.ne
                          if  ;; label = @12
                            i32.const 0
                            local.set 2
                            i32.const 0
                            local.set 4
                            br 2 (;@10;)
                          end
                          local.get 5
                          local.get 3
                          local.get 3
                          i32.const 1
                          local.get 3
                          select
                          local.get 1
                          i64.const 0
                          i64.lt_s
                          select
                          local.tee 2
                          i32.store offset=8
                          br 4 (;@7;)
                        end
                        local.get 2
                        i32.const 1
                        i32.sub
                        local.tee 3
                        i32.const 65535
                        i32.and
                        i32.const 56
                        i32.div_u
                        local.tee 2
                        i32.const -56
                        i32.mul
                        local.set 4
                        local.get 3
                        local.get 4
                        i32.add
                        i32.const 65535
                        i32.and
                        local.set 4
                        local.get 11
                        i64.const 4503599627370496
                        i64.or
                        local.set 11
                        local.get 5
                        i32.load offset=8
                        local.set 3
                      end
                      i64.const 0
                      local.get 11
                      i32.const 56
                      local.get 4
                      i32.sub
                      i64.extend_i32_u
                      i64.shr_u
                      local.tee 14
                      i64.sub
                      local.set 16
                      local.get 8
                      local.get 2
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 6
                      i64.load offset=8
                      local.get 14
                      local.get 16
                      local.get 1
                      i64.const 0
                      i64.ge_s
                      local.tee 10
                      select
                      i64.add
                      local.set 1
                      local.get 6
                      local.get 1
                      i64.store offset=8
                      i64.const 0
                      local.get 11
                      local.get 4
                      i64.extend_i32_u
                      i64.shl
                      i64.const 72057594037927935
                      i64.and
                      local.tee 1
                      i64.sub
                      local.set 11
                      local.get 6
                      local.get 6
                      i64.load
                      local.get 1
                      local.get 11
                      local.get 10
                      select
                      i64.add
                      local.tee 1
                      i64.store
                      local.get 3
                      local.get 2
                      i32.const 2
                      i32.add
                      local.tee 2
                      i32.gt_s
                      local.set 4
                      local.get 5
                      local.get 3
                      local.get 2
                      local.get 4
                      select
                      i32.store offset=8
                      local.get 5
                      local.get 5
                      i32.load offset=4
                      i32.const 1
                      i32.sub
                      local.tee 2
                      i32.store offset=4
                      local.get 2
                      br_if 2 (;@7;)
                      local.get 5
                      i32.const 250
                      i32.store offset=4
                      local.get 5
                      call $fn_839
                      br 2 (;@7;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  f64.const inf (;=inf;)
                  local.set 17
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        i32.load
                        br_table 2 (;@8;) 6 (;@4;) 0 (;@10;) 1 (;@9;) 6 (;@4;)
                      end
                      f64.const -inf (;=-inf;)
                      local.set 17
                      br 5 (;@4;)
                    end
                    f64.const nan (;=nan;)
                    local.set 17
                    br 4 (;@4;)
                  end
                  local.get 5
                  call $fn_839
                  local.get 5
                  i32.load offset=8
                  local.tee 3
                  i32.eqz
                  if  ;; label = @8
                    f64.const -0x0p+0 (;=-0;)
                    local.set 17
                    br 4 (;@4;)
                  end
                  local.get 3
                  local.get 3
                  i32.const 31
                  i32.shr_s
                  i32.and
                  local.set 2
                  loop  ;; label = @8
                    local.get 3
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      local.get 9
                      local.get 3
                      i32.const 3
                      i32.shl
                      i32.add
                      i64.load
                      i64.eqz
                      if  ;; label = @10
                        local.get 3
                        i32.const 1
                        i32.sub
                        local.set 3
                        br 2 (;@8;)
                      else
                        local.get 3
                        local.set 2
                        br 5 (;@5;)
                      end
                      unreachable
                    end
                  end
                  local.get 2
                  br_if 2 (;@5;)
                  f64.const 0x0p+0 (;=0;)
                  local.set 17
                  br 3 (;@4;)
                end
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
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
              local.get 7
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 10131
                i32.const 0
                call $fn_23
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 12
                i32.const 1
                call $fn_69
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              global.get 1
              i32.eqz
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              local.get 2
              i32.const 1
              i32.sub
              local.tee 4
              i32.const 3
              i32.shl
              i32.add
              local.tee 6
              i64.load
              local.tee 1
              i64.const -9223372036854775808
              i64.and
              local.set 11
              block  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  i64.const 0
                  i64.ge_s
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 3
                  local.get 4
                  i32.const 0
                  local.get 4
                  i32.const 0
                  i32.gt_s
                  select
                  local.set 4
                  i64.const 1
                  local.set 1
                  loop  ;; label = @8
                    local.get 3
                    local.get 4
                    i32.ne
                    if  ;; label = @9
                      local.get 1
                      local.get 8
                      local.get 3
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 9
                      i64.load
                      i64.sub
                      i64.const 72057594037927935
                      i64.add
                      local.tee 1
                      i64.const 72057594037927935
                      i64.and
                      local.set 13
                      local.get 9
                      local.get 13
                      i64.store
                      local.get 3
                      i32.const 1
                      i32.add
                      local.set 3
                      local.get 1
                      i64.const 56
                      i64.shr_u
                      local.set 1
                      br 1 (;@8;)
                    end
                  end
                  local.get 6
                  local.get 6
                  i64.load
                  i64.const -1
                  i64.xor
                  local.get 1
                  i64.add
                  i64.store
                  i32.const 1
                  local.get 2
                  local.get 2
                  i32.const 0
                  i32.gt_s
                  select
                  local.set 3
                  loop  ;; label = @8
                    local.get 2
                    i32.const 2
                    i32.lt_s
                    if  ;; label = @9
                      local.get 3
                      local.set 2
                      br 2 (;@7;)
                    end
                    local.get 8
                    local.get 2
                    i32.const 3
                    i32.shl
                    i32.add
                    i32.const 8
                    i32.sub
                    i64.load
                    i64.const 0
                    i64.ne
                    br_if 2 (;@6;)
                    local.get 2
                    i32.const 1
                    i32.sub
                    local.set 2
                    br 0 (;@8;)
                  end
                  unreachable
                end
                local.get 2
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                i32.const 1
                local.set 2
                local.get 5
                i64.load offset=16
                local.tee 1
                i64.const 4503599627370495
                i64.gt_u
                br_if 0 (;@6;)
                local.get 1
                local.get 11
                i64.or
                f64.reinterpret_i64
                local.set 17
                br 2 (;@4;)
              end
              local.get 2
              i32.const 56
              i32.mul
              block  ;; label = @6
                local.get 8
                local.get 2
                i32.const 1
                i32.sub
                local.tee 3
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.tee 1
                i64.clz
                local.tee 14
                i32.wrap_i64
                i32.const 8
                i32.sub
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                local.get 4
                i64.extend_i32_u
                i64.shl
                local.set 1
                local.get 2
                i32.const 2
                i32.lt_s
                br_if 0 (;@6;)
                local.get 1
                local.get 5
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.tee 1
                i64.const 64
                local.get 14
                i64.sub
                local.tee 14
                i64.shr_s
                i64.const -1
                local.get 14
                i64.shl
                i64.const -1
                i64.xor
                local.get 1
                i64.and
                i64.const 0
                i64.ne
                i64.extend_i32_u
                i64.or
                i64.or
                local.set 1
                local.get 2
                i32.const 2
                i32.sub
                local.set 3
              end
              local.get 4
              i32.sub
              block  ;; label = @6
                local.get 3
                i32.const 0
                i32.le_s
                local.get 1
                i64.const 7
                i64.and
                i64.const 4
                i64.ne
                i32.or
                br_if 0 (;@6;)
                loop  ;; label = @7
                  local.get 8
                  local.get 3
                  i32.const 1
                  i32.sub
                  local.tee 2
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.load
                  i64.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 2
                    i32.lt_u
                    local.get 2
                    local.set 3
                    i32.eqz
                    br_if 1 (;@7;)
                    br 2 (;@6;)
                  end
                end
                local.get 1
                i64.const 1
                i64.or
                local.set 1
              end
              i32.const -51
              i32.const -52
              local.get 1
              i64.const 3
              i64.shr_u
              i64.const 1
              i64.and
              local.get 1
              i64.add
              i64.const 3
              i64.add
              i64.const 3
              i64.shr_u
              local.tee 1
              i64.const 9007199254740992
              i64.eq
              select
              i32.add
              local.tee 2
              i32.const 2047
              i32.ge_s
              if  ;; label = @6
                local.get 11
                i64.const 9218868437227405312
                i64.or
                f64.reinterpret_i64
                local.set 17
                br 2 (;@4;)
              end
              local.get 11
              local.get 1
              i64.const 4503599627370495
              i64.and
              local.get 2
              i64.extend_i32_u
              i64.const 52
              i64.shl
              i64.or
              i64.or
              f64.reinterpret_i64
              local.set 17
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const -42949672960
            local.get 17
            i64.reinterpret_f64
            local.tee 1
            i64.const 9221120279990763520
            i64.sub
            local.get 1
            i64.const 9223372036854775807
            i64.and
            i64.const 9218868437227405312
            i64.gt_u
            select
            local.set 11
          end
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 12
          call $fn_20
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 15
          call $fn_20
          i32.const 7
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
        local.get 5
        i32.const 336
        i32.add
        global.set 0
        local.get 11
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
    local.get 5
    i32.store offset=16
    local.get 3
    local.get 11
    i64.store offset=20 align=4
    local.get 3
    local.get 17
    f64.store offset=28 align=4
    local.get 3
    local.get 12
    i64.store offset=36 align=4
    local.get 3
    local.get 8
    i32.store offset=44
    local.get 3
    local.get 9
    i32.store offset=48
    local.get 3
    local.get 15
    i64.store offset=52 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1330
  ;; Initial table slot: 385
  (func $fn_1330 (type 2) (param i32 i64 i32 i32) (result i64)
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
        i32.const 12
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
        call $fn_129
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
        local.get 2
        i32.load offset=12
        local.set 3
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        i64.const 25769803776
        local.get 3
        i32.clz
        i64.extend_i32_u
        local.get 0
        select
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
  ;; Function 1331
  ;; Initial table slot: 384
  (func $fn_1331 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 7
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
        local.set 6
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
        i32.const 12
        i32.add
        local.set 5
        local.get 3
        i64.load
        local.set 7
        i64.const 25769803776
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 7
        call $fn_129
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 3
          i64.load offset=8
          local.set 7
          local.get 2
          i32.const 8
          i32.add
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 7
          call $fn_129
          i32.const 1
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
          local.get 0
          br_if 1 (;@2;)
          local.get 2
          i32.load offset=8
          local.get 2
          i32.load offset=12
          i32.mul
          i64.extend_i32_u
          local.set 1
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 1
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 7
    i64.store offset=24 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1332
  ;; Initial table slot: 383
  (func $fn_1332 (type 12) (param f64) (result f64)
    local.get 0
    f32.demote_f64
    f64.promote_f32)
  ;; Function 1333
  ;; Initial table slot: 382
  (func $fn_1333 (type 12) (param f64) (result f64)
    local.get 0
    call $fn_331
    call $fn_246)
  ;; Function 1334
  ;; Initial table slot: 381
  (func $fn_1334 (type 2) (param i32 i64 i32 i32) (result i64)
    local.get 0
    local.get 0
    i64.load offset=224
    local.tee 1
    i64.const 12
    i64.shr_u
    local.get 1
    i64.xor
    local.tee 1
    i64.const 25
    i64.shl
    local.get 1
    i64.xor
    local.tee 1
    i64.const 27
    i64.shr_u
    local.get 1
    i64.xor
    local.tee 1
    i64.store offset=224
    i64.const -42949672960
    local.get 1
    i64.const 2685821657736338717
    i64.mul
    i64.const 12
    i64.shr_u
    i64.const 4607182418800017408
    i64.or
    f64.reinterpret_i64
    f64.const -0x1p+0 (;=-1;)
    f64.add
    i64.reinterpret_f64
    local.tee 1
    i64.const 9221120279990763520
    i64.sub
    local.get 1
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405312
    i64.gt_u
    select)
  ;; Function 1335
  ;; Initial table slot: 380
  (func $fn_1335 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 f64 f64 f64 f64 i64 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 48
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=12
      local.set 2
      local.get 4
      i32.load offset=16
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      f64.load offset=24 align=4
      local.set 9
      local.get 4
      i64.load offset=32 align=4
      local.set 13
      local.get 4
      i32.load offset=40
      local.set 6
      local.get 4
      i32.load offset=44
      local.set 7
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 6
        global.set 0
        local.get 6
        i64.const 0
        i64.store offset=8
        local.get 2
        i32.const 0
        i32.le_s
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 6
            i32.const 8
            i32.add
            local.set 5
            local.get 3
            i64.load
            local.set 13
            i64.const 25769803776
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            local.get 13
            call $fn_73
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 5
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 2 (;@2;)
            i32.const 1
            local.set 7
            local.get 6
            f64.load offset=8
            local.set 9
            local.get 2
            i32.const 1
            i32.ne
            local.set 5
          end
          local.get 5
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 7
                i32.eq
                br_if 3 (;@3;)
                local.get 7
                i32.const 3
                i32.shl
                local.get 3
                i32.add
                local.tee 5
                i64.load
                local.set 13
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 6
                local.get 13
                call $fn_73
                i32.const 1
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
                br_if 4 (;@2;)
                local.get 7
                i32.const 1
                i32.add
                local.set 7
                local.get 6
                f64.load
                global.get 0
                i32.const 32
                i32.sub
                local.tee 5
                global.set 0
                f64.abs
                local.tee 11
                i64.reinterpret_f64
                local.tee 13
                local.get 9
                f64.abs
                local.tee 12
                i64.reinterpret_f64
                i64.gt_u
                local.set 4
                block  ;; label = @7
                  local.get 12
                  local.get 11
                  local.get 4
                  select
                  local.tee 9
                  i64.reinterpret_f64
                  local.tee 14
                  i64.const 52
                  i64.shr_u
                  local.tee 15
                  i64.const 2047
                  i64.eq
                  br_if 0 (;@7;)
                  local.get 11
                  local.get 12
                  local.get 4
                  select
                  local.set 10
                  block  ;; label = @8
                    local.get 14
                    i64.eqz
                    br_if 0 (;@8;)
                    local.get 10
                    i64.reinterpret_f64
                    local.tee 16
                    i64.const 52
                    i64.shr_u
                    local.tee 13
                    i64.const 2047
                    i64.eq
                    br_if 0 (;@8;)
                    local.get 13
                    i32.wrap_i64
                    local.get 15
                    i32.wrap_i64
                    i32.sub
                    i32.const 65
                    i32.ge_s
                    if  ;; label = @9
                      local.get 12
                      local.get 11
                      f64.add
                      local.set 9
                      br 2 (;@7;)
                    end
                    block (result f64)  ;; label = @9
                      local.get 16
                      i64.const 6908521828386340864
                      i64.ge_u
                      if  ;; label = @10
                        local.get 9
                        f64.const 0x1p-700 (;=1.90109e-211;)
                        f64.mul
                        local.set 9
                        local.get 10
                        f64.const 0x1p-700 (;=1.90109e-211;)
                        f64.mul
                        local.set 10
                        f64.const 0x1p+700 (;=5.26014e+210;)
                        br 1 (;@9;)
                      end
                      f64.const 0x1p+0 (;=1;)
                      local.get 14
                      i64.const 2580562586483294207
                      i64.gt_u
                      br_if 0 (;@9;)
                      drop
                      local.get 9
                      f64.const 0x1p+700 (;=5.26014e+210;)
                      f64.mul
                      local.set 9
                      local.get 10
                      f64.const 0x1p+700 (;=5.26014e+210;)
                      f64.mul
                      local.set 10
                      f64.const 0x1p-700 (;=1.90109e-211;)
                    end
                    local.get 5
                    i32.const 24
                    i32.add
                    local.get 5
                    i32.const 16
                    i32.add
                    local.get 10
                    call $fn_791
                    local.get 5
                    i32.const 8
                    i32.add
                    local.get 5
                    local.get 9
                    call $fn_791
                    local.get 5
                    f64.load
                    local.get 5
                    f64.load offset=16
                    f64.add
                    local.get 5
                    f64.load offset=8
                    f64.add
                    local.get 5
                    f64.load offset=24
                    f64.add
                    f64.sqrt
                    f64.mul
                    local.set 9
                    br 1 (;@7;)
                  end
                  local.get 10
                  local.set 9
                end
                local.get 5
                i32.const 32
                i32.add
                local.tee 5
                global.set 0
                br 1 (;@5;)
              end
            end
          end
          local.get 9
          local.get 9
          f64.abs
          global.get 1
          select
          local.set 9
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 9
            f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
            f64.le
            local.get 9
            f64.const -0x1p+31 (;=-2.14748e+09;)
            f64.ge
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 9
              i64.reinterpret_f64
              local.set 1
              br 1 (;@4;)
            end
            local.get 9
            i64.reinterpret_f64
            local.tee 1
            local.get 9
            i32.trunc_sat_f64_s
            local.tee 0
            f64.convert_i32_s
            i64.reinterpret_f64
            i64.ne
            br_if 0 (;@4;)
            local.get 0
            i64.extend_i32_u
            local.set 1
            br 2 (;@2;)
          end
          i64.const -42949672960
          local.get 1
          i64.const 9221120279990763520
          i64.sub
          local.get 9
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.gt_u
          select
          local.set 1
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 16
        i32.add
        global.set 0
        local.get 1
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
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 9
    f64.store offset=24 align=4
    local.get 4
    local.get 13
    i64.store offset=32 align=4
    local.get 4
    local.get 6
    i32.store offset=40
    local.get 4
    local.get 7
    i32.store offset=44
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1336
  ;; Initial table slot: 368
  (func $fn_1336 (type 12) (param f64) (result f64)
    local.get 0
    local.get 0
    f64.const -0x1p+0 (;=-1;)
    f64.const 0x1p+0 (;=1;)
    local.get 0
    f64.const 0x0p+0 (;=0;)
    f64.lt
    select
    local.get 0
    i64.reinterpret_f64
    i64.const 9223372036854775807
    i64.and
    i64.const 9218868437227405312
    i64.gt_u
    select
    local.get 0
    f64.const 0x0p+0 (;=0;)
    f64.eq
    select)
  ;; Function 1337
  ;; Initial table slot: 364
  (func $fn_1337 (type 28) (param f64 f64) (result f64)
    block (result f64)  ;; label = @1
      local.get 1
      i64.reinterpret_f64
      i64.const 9223372036854775807
      i64.and
      i64.const 9218868437227405312
      i64.ge_u
      if  ;; label = @2
        f64.const nan (;=nan;)
        local.get 0
        f64.abs
        f64.const 0x1p+0 (;=1;)
        f64.eq
        br_if 1 (;@1;)
        drop
      end
      local.get 0
      local.get 1
      call $fn_546
    end)
  ;; Function 1338
  ;; Initial table slot: 355
  (func $fn_1338 (type 12) (param f64) (result f64)
    (local i64 i32)
    local.get 0
    i64.reinterpret_f64
    local.tee 1
    i64.const 52
    i64.shr_u
    i32.wrap_i64
    i32.const 2047
    i32.and
    local.tee 2
    i32.const 1022
    i32.le_u
    if  ;; label = @1
      local.get 2
      i32.const 1022
      i32.ne
      local.get 1
      i64.const -4620693217682128896
      i64.eq
      i32.or
      i32.eqz
      if  ;; label = @2
        f64.const 0x1p+0 (;=1;)
        local.get 0
        f64.copysign
        return
      end
      local.get 1
      i64.const -9223372036854775808
      i64.and
      f64.reinterpret_i64
      return
    end
    local.get 2
    i32.const 1074
    i32.le_u
    if (result f64)  ;; label = @1
      local.get 1
      i64.const 63
      i64.shr_s
      local.get 1
      i64.add
      i64.const 1
      i32.const 1075
      local.get 2
      i32.sub
      i64.extend_i32_u
      i64.shl
      local.tee 1
      i64.const 1
      i64.shr_u
      i64.add
      i64.const 0
      local.get 1
      i64.sub
      i64.and
      f64.reinterpret_i64
    else
      local.get 0
    end)

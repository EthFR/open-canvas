  ;; Function 11271
  ;; Exports: yj = pencil_text_blob_make_from_rsxform
  (func $pencil_text_blob_make_from_rsxform (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        call $fn_631
        unreachable
      end
      local.get 3
      i32.const 268435455
      i32.lt_u
      br_if 0 (;@1;)
      call $fn_613
      unreachable
    end
    local.get 6
    local.get 3
    i32.store offset=24
    local.get 6
    local.get 2
    i32.store offset=20
    local.get 6
    local.get 6
    i64.load offset=20 align=4
    i64.store offset=8
    i32.const 0
    local.set 3
    global.get 0
    i32.const 112
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 0
    i64.store offset=24
    local.get 2
    i64.const 0
    i64.store offset=40 align=4
    block  ;; label = @1
      local.get 4
      local.get 0
      local.get 1
      local.get 5
      local.get 2
      i32.const 24
      i32.add
      call $fn_1128
      local.tee 7
      i32.const 1
      i32.sub
      local.get 6
      i32.load offset=12
      i32.ge_u
      if  ;; label = @2
        local.get 6
        i32.const 0
        i32.store offset=28
        br 1 (;@1;)
      end
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=56 align=8
      local.get 2
      i32.const 0
      i32.store8 offset=72
      local.get 2
      i32.const 0
      i32.store offset=76
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=40 align=8
      local.get 2
      i64.const 0
      i64.store offset=16
      local.get 2
      i64.const 0
      i64.store offset=96 align=4
      local.get 2
      i32.const 40
      i32.add
      local.get 4
      i32.const 3
      local.get 7
      i32.const 0
      local.get 2
      i32.const 16
      i32.add
      i32.const 0
      call $fn_1226
      local.get 2
      local.get 7
      i32.store offset=36
      local.get 2
      local.get 2
      i32.load offset=80
      i32.store offset=32
      local.get 2
      local.get 2
      i64.load offset=32 align=4
      i64.store offset=8
      local.get 2
      i32.load offset=84
      local.set 8
      local.get 4
      local.get 0
      local.get 1
      local.get 5
      local.get 2
      i32.const 8
      i32.add
      call $fn_1128
      drop
      local.get 7
      i32.const 4
      i32.shl
      local.tee 0
      if  ;; label = @2
        local.get 8
        local.get 6
        i32.load offset=8
        local.get 0
        memory.copy
      end
      local.get 2
      i32.load offset=68
      if  ;; label = @2
        local.get 2
        i32.load8_u offset=72
        i32.const 1
        i32.eq
        if  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=40
            local.get 2
            i32.load offset=76
            i32.add
            local.tee 0
            i32.load8_u offset=32
            i32.const 3
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 96
              i32.add
              local.get 0
              call $fn_1371
              br 1 (;@4;)
            end
            local.get 2
            i32.const 96
            i32.add
            local.get 0
            call $fn_1535
          end
          local.get 2
          i32.const 52
          i32.add
          local.get 2
          i32.const 96
          i32.add
          call $fn_338
          local.get 2
          i32.const 0
          i32.store8 offset=72
        end
        local.get 2
        i32.load offset=40
        local.tee 3
        local.get 2
        i32.load offset=76
        i32.add
        local.tee 0
        local.get 0
        i32.load offset=32
        i32.const 4
        i32.or
        i32.store offset=32
        local.get 2
        i32.const 0
        i32.store offset=40
        local.get 3
        i32.const 1
        i32.store
        local.get 3
        local.get 2
        v128.load offset=52 align=4
        v128.store offset=4 align=4
        loop  ;; label = @3
          i32.const 928840
          i32.const 1
          i32.atomic.rmw.add
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
        end
        local.get 3
        i64.const 0
        i64.store offset=24 align=4
        local.get 3
        local.get 0
        i32.store offset=20
        local.get 2
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=52 align=4
        local.get 2
        i32.const 0
        i32.store offset=68
        local.get 2
        i64.const 0
        i64.store offset=44 align=4
        local.get 2
        i32.const 0
        i32.store offset=76
      end
      local.get 6
      local.get 3
      i32.store offset=28
      local.get 2
      i32.const 40
      i32.add
      call $fn_1536
    end
    local.get 2
    i32.const 112
    i32.add
    global.set 0
    local.get 6
    i32.load offset=28
    local.get 6
    i32.const 32
    i32.add
    global.set 0)

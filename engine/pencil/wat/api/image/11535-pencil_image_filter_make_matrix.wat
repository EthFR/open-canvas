  ;; Function 11535
  ;; Exports: Je = pencil_image_filter_make_matrix
  (func $pencil_image_filter_make_matrix (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 f32 v128)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    f32.load offset=32
    local.set 5
    local.get 4
    local.get 0
    v128.load align=4
    v128.store offset=32
    local.get 0
    v128.load offset=16 align=4
    local.set 6
    local.get 4
    i32.const 128
    i32.store offset=68
    local.get 4
    local.get 5
    f32.store offset=64
    local.get 4
    local.get 6
    v128.store offset=48
    local.get 4
    local.get 2
    i32.store offset=28
    local.get 4
    local.get 1
    i32.store offset=24
    local.get 4
    i64.const 0
    i64.store offset=16 align=4
    local.get 4
    i32.const 0
    i32.store8 offset=12
    local.get 4
    i32.const 0
    i32.store offset=8
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 3
          i32.load offset=4
          local.tee 0
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 3
          local.get 0
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 4
        local.get 3
        i32.store
        local.get 4
        i32.const 4
        i32.add
        local.get 4
        i32.const 32
        i32.add
        local.get 4
        i32.const 8
        i32.add
        local.get 4
        call $fn_3313
        block  ;; label = @3
          local.get 4
          i32.load
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=4
          local.tee 1
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get 1
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 4
        i32.load offset=4
        local.get 4
        i32.const 80
        i32.add
        global.set 0
        return
      end
      call $fn_479
      unreachable
    end
    call $fn_407
    unreachable)

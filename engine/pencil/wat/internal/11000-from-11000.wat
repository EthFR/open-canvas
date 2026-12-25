  ;; Function 11000
  ;; Public source: SkLocalMatrixImageFilter::flatten(SkWriteBuffer&) const | src/core/SkLocalMatrixImageFilter.cpp | match: exact
  ;; Initial table slot: 917
  (func $fn_11000 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    call $fn_859
    local.get 1
    local.get 0
    i32.const 40
    i32.add
    local.get 1
    i32.load
    i32.load offset=80
    call_indirect (type 2))
  ;; Function 11001
  ;; Initial table slot: 912
  (func $fn_11001 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store8 offset=72
    local.get 2
    i32.const 0
    i32.store8 offset=56
    local.get 2
    i64.const 17179869184
    i64.store offset=88 align=4
    local.get 2
    local.get 2
    i32.const 76
    i32.add
    i32.store offset=84
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 56
        i32.add
        local.get 1
        i32.const 1
        call $fn_644
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          br 1 (;@2;)
        end
        local.get 2
        i64.const 69784829952
        i64.store offset=48
        local.get 2
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=32
        local.get 2
        v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
        v128.store offset=16
        local.get 1
        local.get 2
        i32.const 16
        i32.add
        call $fn_822
        local.get 2
        i32.load offset=88
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=84
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          drop
        end
        local.get 2
        local.get 1
        i32.store offset=8
        local.get 2
        i32.const 16
        i32.add
        local.set 1
        global.get 0
        i32.const -64
        i32.add
        local.tee 4
        global.set 0
        block  ;; label = @3
          local.get 2
          i32.const 8
          i32.add
          local.tee 5
          i32.load
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 1
          i32.load offset=36
          local.tee 3
          i32.const 128
          i32.and
          if  ;; label = @4
            local.get 1
            local.get 1
            call $fn_252
            local.tee 3
            i32.store offset=36
          end
          local.get 5
          i32.load
          local.set 6
          local.get 3
          i32.const 15
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.const 0
            i32.store
            local.get 2
            local.get 6
            i32.store offset=12
            br 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  call $fn_3319
                  br_table 0 (;@7;) 1 (;@6;) 3 (;@4;)
                end
                local.get 1
                i32.load offset=36
                local.tee 3
                i32.const 128
                i32.and
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  call $fn_252
                  local.tee 3
                  i32.store offset=36
                end
                local.get 3
                i32.const 14
                i32.and
                br_if 1 (;@5;)
                br 2 (;@4;)
              end
              local.get 1
              i32.load offset=36
              local.tee 3
              i32.const 128
              i32.and
              if  ;; label = @6
                local.get 1
                local.get 1
                call $fn_252
                local.tee 3
                i32.store offset=36
              end
              local.get 3
              i32.const 12
              i32.and
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 2
            i32.const 0
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 4
          i32.const 16
          i32.add
          local.get 1
          call $fn_303
          local.get 4
          i32.load8_u offset=56
          i32.const 1
          i32.eq
          if  ;; label = @4
            i32.const 120
            call $allocate_or_abort_207
            local.get 4
            i32.const 0
            i32.store16 offset=14
            local.get 4
            i32.const 0
            i32.store16 offset=62 align=1
            local.get 5
            i32.const 1
            local.get 4
            i32.const 14
            i32.add
            call $fn_582
            local.tee 3
            i32.const 912840
            i32.store
            local.get 3
            local.get 1
            i64.load align=4
            i64.store offset=40 align=4
            local.get 3
            local.get 1
            v128.load offset=8 align=4
            v128.store offset=48 align=4
            local.get 3
            i32.const -64
            i32.sub
            local.get 1
            v128.load offset=24 align=4
            v128.store align=4
            local.get 3
            local.get 4
            v128.load offset=24 align=4
            v128.store offset=88 align=4
            local.get 3
            local.get 4
            i64.load offset=16 align=4
            i64.store offset=80 align=4
            local.get 3
            local.get 4
            v128.load offset=40 align=4
            v128.store offset=104 align=4
            local.get 2
            local.get 3
            i32.store offset=12
            br 1 (;@3;)
          end
          local.get 2
          i32.const 0
          i32.store offset=12
        end
        local.get 4
        i32.const -64
        i32.sub
        global.set 0
        local.get 2
        i32.load offset=12
        local.set 1
        local.get 2
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 1
        i32.store
        local.get 2
        i32.load offset=8
        local.tee 0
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
      local.get 2
      i32.load offset=88
      local.tee 0
      if  ;; label = @2
        local.get 2
        i32.load offset=84
        local.tee 1
        local.get 0
        i32.const 2
        i32.shl
        i32.add
        local.set 4
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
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
      i32.load8_u offset=92
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 2
        i32.load offset=84
        call $free_if_nonzero_208
      end
      local.get 2
      i32.const 96
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 11002
  ;; Initial table slot: 892
  (func $fn_11002 (type 1) (param i32) (result i32)
    i32.const 42182)
  ;; Function 11003
  ;; Initial table slot: 891
  (func $fn_11003 (type 1) (param i32) (result i32)
    i32.const 888)
  ;; Function 11004
  ;; Initial table slot: 910
  (func $fn_11004 (type 4) (param i32 i32 i32)
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 1
      v128.load offset=8 align=4
      v128.store align=4
      local.get 2
      local.get 1
      i64.load offset=40 align=4
      i64.store offset=32 align=4
      local.get 2
      local.get 1
      v128.load offset=24 align=4
      v128.store offset=16 align=4
    end
    local.get 1
    i32.load offset=48
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 1
    i32.store)
  ;; Function 11005
  ;; Initial table slot: 904
  (func $fn_11005 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=48
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=28
    call_indirect (type 1))
  ;; Function 11006
  ;; Public source: SkLocalMatrixShader::getTypeName() const | src/shaders/SkLocalMatrixShader.cpp | match: exact
  ;; Initial table slot: 902
  (func $fn_11006 (type 1) (param i32) (result i32)
    i32.const 41864)
  ;; Function 11007
  ;; Initial table slot: 901
  (func $fn_11007 (type 1) (param i32) (result i32)
    i32.const 887)
  ;; Function 11008
  ;; Initial table slot: 900
  (func $fn_11008 (type 0) (param i32)
    (local i32)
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
    call $free)
  ;; Function 11009
  ;; Initial table slot: 899
  (func $fn_11009 (type 1) (param i32) (result i32)
    (local i32)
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
    local.get 0)
  ;; Function 11010
  ;; Initial table slot: 898
  (func $fn_11010 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=8
    local.get 1
    local.get 0
    i32.const 12
    i32.add
    call $fn_2487)
  ;; Function 11011
  ;; Initial table slot: 897
  (func $fn_11011 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load offset=8
    local.tee 0
    local.get 1
    local.get 2
    local.get 0
    i32.load
    i32.load offset=40
    call_indirect (type 5))
  ;; Function 11012
  ;; Initial table slot: 895
  (func $fn_11012 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=8
    local.tee 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 3))
  ;; Function 11013
  ;; Public source: SkLocalMatrixShader::appendStages(SkStageRec const&, SkShaders::MatrixRec const&) const | src/shaders/SkLocalMatrixShader.cpp | match: exact
  ;; Initial table slot: 908
  (func $fn_11013 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=48
    local.set 4
    local.get 3
    i32.const 4
    i32.add
    local.tee 5
    local.get 2
    local.get 0
    i32.const 8
    i32.add
    call $fn_5186
    local.get 4
    local.get 1
    local.get 5
    local.get 4
    i32.load
    i32.load offset=44
    call_indirect (type 5)
    local.get 3
    i32.const 128
    i32.add
    global.set 0)
  ;; Function 11014
  ;; Initial table slot: 911
  (func $fn_11014 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=48
    local.get 1
    call $fn_5185)
  ;; Function 11015
  ;; Initial table slot: 909
  (func $fn_11015 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i64.const 69784829952
    i64.store offset=80
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=64
    local.get 3
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=48
    local.get 0
    i32.load offset=48
    local.tee 4
    local.get 3
    i32.const 48
    i32.add
    local.tee 5
    local.get 2
    local.get 4
    i32.load
    i32.load offset=48
    call_indirect (type 5)
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i64.const 69784829952
      i64.store offset=32
      local.get 3
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=16
      local.get 3
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store
      local.get 3
      local.get 0
      i32.const 8
      i32.add
      local.get 5
      call $fn_406
      local.get 1
      local.get 3
      i64.load offset=32
      i64.store offset=32 align=4
      local.get 1
      local.get 3
      v128.load offset=16
      v128.store offset=16 align=4
      local.get 1
      local.get 3
      v128.load
      v128.store align=4
    end
    local.get 3
    i32.const 96
    i32.add
    global.set 0
    local.get 2)
  ;; Function 11016
  ;; Public source: SkLocalMatrixShader::flatten(SkWriteBuffer&) const | src/shaders/SkLocalMatrixShader.cpp | match: exact
  ;; Initial table slot: 903
  (func $fn_11016 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    i32.load
    i32.load offset=80
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=48
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 2))
  ;; Function 11017
  ;; Initial table slot: 887
  (func $fn_11017 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 2
    i64.const 69784829952
    i64.store offset=48
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 2
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 1
    local.get 2
    i32.const 16
    i32.add
    call $fn_822
    block  ;; label = @1
      local.get 1
      i32.const 7
      call $fn_459
      local.tee 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.const 12
      i32.add
      local.get 1
      local.get 2
      i32.const 16
      i32.add
      call $fn_701
      local.get 0
      local.get 2
      i32.load offset=12
      i32.store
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
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 11018
  ;; Initial table slot: 907
  (func $fn_11018 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=48
    local.tee 4
    local.get 1
    local.get 2
    local.get 4
    i32.load
    i32.load offset=40
    call_indirect (type 5)
    local.set 1
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i64.const 69784829952
      i64.store offset=32
      local.get 3
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=16
      local.get 3
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store
      local.get 3
      local.get 0
      i32.const 8
      i32.add
      local.get 2
      call $fn_406
      local.get 2
      local.get 3
      i64.load offset=32
      i64.store offset=32 align=4
      local.get 2
      local.get 3
      v128.load offset=16
      v128.store offset=16 align=4
      local.get 2
      local.get 3
      v128.load
      v128.store align=4
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    local.get 1)
  ;; Function 11019
  ;; Initial table slot: 905
  (func $fn_11019 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load offset=48
    local.tee 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 3))
  ;; Function 11020
  ;; Initial table slot: 885
  (func $fn_11020 (type 1) (param i32) (result i32)
    i32.const 14)
  ;; Function 11021
  ;; Public source: SkWorkingColorSpaceShader::getTypeName() const | src/shaders/SkWorkingColorSpaceShader.cpp | match: exact
  ;; Initial table slot: 882
  (func $fn_11021 (type 1) (param i32) (result i32)
    i32.const 42131)
  ;; Function 11022
  ;; Initial table slot: 881
  (func $fn_11022 (type 1) (param i32) (result i32)
    i32.const 878)
  ;; Function 11023
  ;; Initial table slot: 880
  (func $fn_11023 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=16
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
    block  ;; label = @1
      local.get 0
      i32.load offset=12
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
    block  ;; label = @1
      local.get 0
      i32.load offset=8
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
  ;; Function 11024
  ;; Initial table slot: 879
  (func $fn_11024 (type 1) (param i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=16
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
    block  ;; label = @1
      local.get 0
      i32.load offset=12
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
    block  ;; label = @1
      local.get 0
      i32.load offset=8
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
  ;; Function 11025
  ;; Initial table slot: 878
  (func $fn_11025 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.const 7
    call $fn_459
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=24
                i32.const 1
                i32.sub
                local.tee 3
                i32.const 108
                i32.ge_u
                if  ;; label = @7
                  local.get 1
                  call $fn_541
                  local.set 7
                  local.get 1
                  call $fn_541
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 4
                i32.const 12
                i32.add
                local.get 1
                call $fn_905
                local.get 4
                i32.load offset=12
                local.tee 2
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load8_u offset=97
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.const 1
                    i32.store8 offset=97
                    local.get 1
                    local.get 1
                    i32.load offset=4
                    i32.store
                  end
                  local.get 4
                  i32.load offset=12
                  local.set 2
                end
                local.get 1
                i32.load8_u offset=97
                br_if 3 (;@3;)
                local.get 4
                i32.const 8
                i32.add
                local.get 2
                i32.load offset=12
                local.get 2
                i32.load offset=16
                call $fn_1735
                local.get 4
                i32.load offset=8
                local.tee 5
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load8_u offset=97
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.const 1
                    i32.store8 offset=97
                    local.get 1
                    local.get 1
                    i32.load offset=4
                    i32.store
                  end
                end
                local.get 4
                i32.load offset=12
                local.set 2
                local.get 1
                i32.load8_u offset=97
                br_if 3 (;@3;)
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  i32.const -1
                  i32.atomic.rmw.add
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  i32.load offset=4
                  local.tee 8
                  if  ;; label = @8
                    local.get 2
                    i32.load offset=12
                    local.get 2
                    i32.load offset=8
                    local.get 8
                    call_indirect (type 2)
                  end
                  local.get 2
                  call $free
                end
                local.get 3
                i32.const 108
                i32.ge_u
                br_if 0 (;@6;)
                i32.const 0
                local.set 2
                br 1 (;@5;)
              end
              local.get 1
              call $fn_541
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 2
                br 1 (;@5;)
              end
              local.get 4
              i32.const 12
              i32.add
              local.get 1
              call $fn_905
              local.get 4
              i32.load offset=12
              local.tee 3
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load8_u offset=97
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.store8 offset=97
                  local.get 1
                  local.get 1
                  i32.load offset=4
                  i32.store
                end
                local.get 4
                i32.load offset=12
                local.set 3
              end
              local.get 1
              i32.load8_u offset=97
              if  ;; label = @6
                i32.const 0
                local.set 2
                br 2 (;@4;)
              end
              local.get 4
              i32.const 8
              i32.add
              local.get 3
              i32.load offset=12
              local.get 3
              i32.load offset=16
              call $fn_1735
              local.get 4
              i32.load offset=8
              local.tee 2
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load8_u offset=97
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.store8 offset=97
                  local.get 1
                  local.get 1
                  i32.load offset=4
                  i32.store
                end
              end
              local.get 4
              i32.load offset=12
              local.set 3
              local.get 1
              i32.load8_u offset=97
              br_if 1 (;@4;)
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=4
              local.tee 1
              if  ;; label = @6
                local.get 3
                i32.load offset=12
                local.get 3
                i32.load offset=8
                local.get 1
                call_indirect (type 2)
              end
              local.get 3
              call $free
            end
            local.get 6
            if  ;; label = @5
              local.get 2
              local.get 5
              i32.or
              i32.const 0
              i32.ne
              local.get 7
              i32.or
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 0
                local.get 6
                i32.store
                br 5 (;@1;)
              end
              i32.const 24
              call $allocate_or_abort_207
              local.tee 1
              i32.const 1
              i32.store offset=4
              local.get 1
              i32.const 939912
              i32.store
              local.get 1
              local.get 7
              i32.store8 offset=20
              local.get 1
              local.get 2
              i32.store offset=16
              local.get 1
              local.get 5
              i32.store offset=12
              local.get 1
              local.get 6
              i32.store offset=8
              local.get 1
              i32.const 912624
              i32.store
              local.get 0
              local.get 1
              i32.store
              br 4 (;@1;)
            end
            local.get 0
            i32.const 0
            i32.store
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.const -1
              i32.atomic.rmw.add
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              call $free
            end
            local.get 5
            i32.eqz
            br_if 3 (;@1;)
            local.get 5
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 3 (;@1;)
            local.get 5
            call $free
            br 3 (;@1;)
          end
          local.get 0
          i32.const 0
          i32.store
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=4
            local.tee 0
            if  ;; label = @5
              local.get 3
              i32.load offset=12
              local.get 3
              i32.load offset=8
              local.get 0
              call_indirect (type 2)
            end
            local.get 3
            call $free
          end
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 2
          call $free
          br 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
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
        i32.load offset=4
        local.tee 0
        if  ;; label = @3
          local.get 2
          i32.load offset=12
          local.get 2
          i32.load offset=8
          local.get 0
          call_indirect (type 2)
        end
        local.get 2
        call $free
      end
      block  ;; label = @2
        local.get 5
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        call $free
      end
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 6
      local.get 6
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11026
  ;; Initial table slot: 883
  (func $fn_11026 (type 2) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    local.get 0
    i32.load offset=8
    local.get 1
    i32.load
    i32.load offset=44
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load8_u offset=20
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    local.get 1
    local.get 0
    i32.load offset=12
    i32.const 0
    i32.ne
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 12
      i32.add
      local.get 2
      call $fn_2024
      block  ;; label = @2
        local.get 3
        i32.load offset=12
        local.tee 2
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 0
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 1
        local.get 2
        i32.load offset=12
        local.get 2
        i32.load offset=16
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 4)
      end
      local.get 3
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
      local.tee 4
      if  ;; label = @2
        local.get 2
        i32.load offset=12
        local.get 2
        i32.load offset=8
        local.get 4
        call_indirect (type 2)
      end
      local.get 2
      call $free
    end
    local.get 1
    local.get 0
    i32.load offset=16
    i32.const 0
    i32.ne
    local.get 1
    i32.load
    i32.load offset=16
    call_indirect (type 2)
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 8
      i32.add
      local.get 0
      call $fn_2024
      block  ;; label = @2
        local.get 3
        i32.load offset=8
        local.tee 0
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 0
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 2)
          br 1 (;@2;)
        end
        local.get 1
        local.get 0
        i32.load offset=12
        local.get 0
        i32.load offset=16
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 4)
      end
      local.get 3
      i32.load offset=8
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
      i32.load offset=4
      local.tee 1
      if  ;; label = @2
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
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 11027
  ;; Initial table slot: 886
  (func $fn_11027 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 3
    global.set 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        local.tee 7
        if  ;; label = @3
          local.get 7
          i32.const 1
          i32.atomic.rmw.add
          drop
          br 1 (;@2;)
        end
        local.get 3
        i32.const 12
        i32.add
        call $fn_414
        local.get 3
        i32.load offset=12
        local.tee 7
        br_if 0 (;@2;)
        i32.const 0
        local.set 7
        i32.const 1
        br 1 (;@1;)
      end
      local.get 7
      i32.const 1
      i32.atomic.rmw.add
      drop
      i32.const 0
    end
    local.set 13
    local.get 0
    i32.load offset=12
    local.tee 5
    local.get 7
    local.get 5
    select
    local.tee 6
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    i32.load offset=16
    local.tee 5
    local.get 6
    local.get 5
    select
    local.tee 8
    if  ;; label = @1
      local.get 8
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    i32.load8_u offset=20
    local.set 11
    local.get 6
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    block  ;; label = @1
      local.get 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const 1
      i32.atomic.rmw.add
      drop
      local.get 8
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 8
      call $free
    end
    block  ;; label = @1
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 6
      call $free
    end
    block  ;; label = @1
      local.get 13
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 7
          call $free
        end
        local.get 1
        i32.load offset=8
        local.set 5
        local.get 7
        i32.const 1
        i32.atomic.rmw.add
        drop
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.set 5
    end
    local.get 3
    local.get 7
    i32.store offset=112
    local.get 3
    i32.load offset=112
    local.set 4
    local.get 3
    i32.const 0
    i32.store offset=112
    local.get 3
    i32.const 116
    i32.add
    local.tee 12
    i32.const 2
    i32.store offset=8
    local.get 12
    local.get 5
    i32.store offset=4
    local.get 12
    local.get 4
    i32.store
    block  ;; label = @1
      local.get 3
      i32.load offset=112
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      call $free
    end
    local.get 1
    i32.load offset=8
    local.set 4
    local.get 6
    if  ;; label = @1
      local.get 6
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 6
    i32.store offset=96
    local.get 3
    i32.load offset=96
    local.set 9
    local.get 3
    i32.const 0
    i32.store offset=96
    local.get 3
    i32.const 100
    i32.add
    local.tee 5
    i32.const 3
    i32.const 2
    local.get 11
    select
    local.tee 10
    i32.store offset=8
    local.get 5
    local.get 4
    i32.store offset=4
    local.get 5
    local.get 9
    i32.store
    block  ;; label = @1
      local.get 3
      i32.load offset=96
      local.tee 11
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 11
      call $free
    end
    local.get 1
    i32.load offset=8
    local.set 4
    local.get 8
    if  ;; label = @1
      local.get 8
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 3
    local.get 8
    i32.store offset=80
    local.get 3
    i32.load offset=80
    local.set 9
    local.get 3
    i32.const 0
    i32.store offset=80
    local.get 3
    i32.const 84
    i32.add
    local.tee 11
    local.get 10
    i32.store offset=8
    local.get 11
    local.get 4
    i32.store offset=4
    local.get 11
    local.get 9
    i32.store
    block  ;; label = @1
      local.get 3
      i32.load offset=80
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      call $free
    end
    i32.const 0
    local.get 1
    i32.load offset=4
    local.tee 10
    i32.load offset=4
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 9
    i32.const 132
    i32.or
    local.get 10
    i32.load offset=8
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 10
      i32.const 132
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 10
      i32.load offset=4
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 9
    end
    local.get 10
    local.get 4
    local.get 9
    i32.add
    local.tee 4
    i32.const 132
    i32.add
    i32.store offset=4
    local.get 4
    local.get 12
    i32.load
    local.get 12
    i32.load offset=8
    local.get 5
    i32.load
    local.get 5
    i32.load offset=8
    call $fn_428
    i32.const 0
    local.get 1
    i32.load offset=4
    local.tee 10
    i32.load offset=4
    local.tee 4
    i32.sub
    i32.const 3
    i32.and
    local.tee 9
    i32.const 132
    i32.or
    local.get 10
    i32.load offset=8
    local.get 4
    i32.sub
    i32.gt_u
    if  ;; label = @1
      local.get 10
      i32.const 132
      i32.const 4
      call $fn_232
      i32.const 0
      local.get 10
      i32.load offset=4
      local.tee 4
      i32.sub
      i32.const 3
      i32.and
      local.set 9
    end
    local.get 10
    local.get 4
    local.get 9
    i32.add
    local.tee 4
    i32.const 132
    i32.add
    i32.store offset=4
    local.get 4
    local.get 11
    i32.load
    local.get 11
    i32.load offset=8
    local.get 12
    i32.load
    local.get 12
    i32.load offset=8
    call $fn_428
    local.set 4
    local.get 3
    local.get 1
    f32.load offset=16
    f32.store offset=64
    local.get 3
    local.get 1
    f32.load offset=20
    f32.store offset=68
    local.get 3
    local.get 1
    f32.load offset=24
    f32.store offset=72
    local.get 3
    i32.const 1065353216
    i32.store offset=76
    local.get 3
    i32.const -64
    i32.sub
    call $fn_629
    local.get 3
    local.get 1
    i32.load
    i32.store offset=12
    local.get 3
    local.get 1
    i32.load offset=4
    i32.store offset=16
    local.get 3
    local.get 1
    i32.load offset=8
    i32.store offset=20
    local.get 3
    local.get 0
    i32.load offset=12
    i32.store offset=24
    local.get 3
    local.get 3
    v128.load offset=64 align=4
    v128.store offset=28 align=4
    local.get 3
    local.get 1
    i32.load offset=32
    i32.store offset=44
    local.get 3
    local.get 1
    v128.load offset=36 align=4
    v128.store offset=48 align=4
    local.get 0
    i32.load offset=8
    local.tee 0
    local.get 3
    i32.const 12
    i32.add
    local.get 2
    local.get 0
    i32.load
    i32.load offset=44
    call_indirect (type 5)
    local.tee 0
    if  ;; label = @1
      local.get 4
      local.get 1
      i32.load
      call $via_image_encode_to_bytes_983
    end
    local.get 11
    call $fn_211
    drop
    local.get 5
    call $fn_211
    drop
    local.get 12
    call $fn_211
    drop
    block  ;; label = @1
      local.get 8
      i32.eqz
      br_if 0 (;@1;)
      local.get 8
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 8
      call $free
    end
    block  ;; label = @1
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 6
      call $free
    end
    block  ;; label = @1
      local.get 13
      br_if 0 (;@1;)
      local.get 7
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 7
      call $free
    end
    local.get 3
    i32.const 128
    i32.add
    global.set 0
    local.get 0)
  ;; Function 11028
  ;; Public source: SkColorFilterShader::getTypeName() const | src/shaders/SkColorFilterShader.cpp | match: exact
  ;; Initial table slot: 866
  (func $fn_11028 (type 1) (param i32) (result i32)
    i32.const 41925)
  ;; Function 11029
  ;; Initial table slot: 865
  (func $fn_11029 (type 1) (param i32) (result i32)
    i32.const 862)
  ;; Function 11030
  ;; Initial table slot: 864
  (func $fn_11030 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.const 912552
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=12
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
      i32.load offset=8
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
  ;; Function 11031
  ;; Initial table slot: 863
  (func $fn_11031 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 912552
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=12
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
      i32.load offset=8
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
  ;; Function 11032
  ;; Public source: SkColorFilterShader::appendStages(SkStageRec const&, SkShaders::MatrixRec const&) const | src/shaders/SkColorFilterShader.cpp | match: exact
  ;; Initial table slot: 873
  (func $fn_11032 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 f32)
    local.get 0
    i32.load offset=8
    local.tee 3
    local.get 1
    local.get 2
    local.get 3
    i32.load
    i32.load offset=44
    call_indirect (type 5)
    if (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          f32.load offset=16
          local.tee 7
          f32.const 0x1p+0 (;=1;)
          f32.eq
          if  ;; label = @4
            local.get 0
            i32.load offset=12
            local.set 3
            br 1 (;@3;)
          end
          i32.const 0
          local.set 2
          local.get 1
          i32.load
          i32.const 0
          local.get 1
          i32.load offset=4
          local.tee 3
          i32.load offset=4
          local.tee 4
          i32.sub
          i32.const 3
          i32.and
          local.tee 5
          i32.const 4
          i32.or
          local.get 3
          i32.load offset=8
          local.get 4
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 3
            i32.const 4
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 3
            i32.load offset=4
            local.tee 4
            i32.sub
            i32.const 3
            i32.and
            local.set 5
            local.get 0
            f32.load offset=16
            local.set 7
          end
          local.get 3
          local.get 4
          local.get 5
          i32.add
          local.tee 3
          i32.const 4
          i32.add
          i32.store offset=4
          local.get 3
          local.get 7
          f32.store
          i32.const 54
          local.get 3
          call $via_image_encode_to_bytes_227
          local.get 0
          i32.load offset=12
          local.set 3
          local.get 0
          f32.load offset=16
          f32.const 0x1p+0 (;=1;)
          f32.ne
          br_if 1 (;@2;)
        end
        local.get 0
        i32.load offset=8
        local.tee 0
        local.get 0
        i32.load
        i32.load offset=28
        call_indirect (type 1)
        local.set 2
      end
      local.get 3
      local.get 1
      local.get 2
      local.get 3
      i32.load
      i32.load offset=28
      call_indirect (type 5)
    else
      i32.const 0
    end)
  ;; Function 11033
  ;; Initial table slot: 869
  (func $fn_11033 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 1
      local.get 1
      i32.load
      i32.load offset=28
      call_indirect (type 1)
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=16
      f32.const 0x1p+0 (;=1;)
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 0
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 0
      local.get 0
      i32.load
      i32.load offset=32
      call_indirect (type 1)
      local.set 2
      local.get 0
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 2)
  ;; Function 11034
  ;; Initial table slot: 862
  (func $fn_11034 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    i32.const 7
    call $fn_459
    local.set 3
    local.get 1
    i32.const 0
    call $fn_459
    local.set 1
    local.get 3
    if  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.store
        return
      end
      i32.const 20
      call $allocate_or_abort_207
      local.tee 2
      i32.const 1
      i32.store offset=4
      local.get 2
      i32.const 939912
      i32.store
      local.get 2
      i32.const 1065353216
      i32.store offset=16
      local.get 2
      local.get 1
      i32.store offset=12
      local.get 2
      local.get 3
      i32.store offset=8
      local.get 2
      i32.const 912552
      i32.store
      local.get 0
      local.get 2
      i32.store
      return
    end
    local.get 0
    i32.const 0
    i32.store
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
    end)
  ;; Function 11035
  ;; Public source: SkPixmap::erase(SkRGBA4f<(SkAlphaType)3> const&, SkIRect const*) const::$_4::__invoke(void*, unsigned long long, int) | src/core/SkPixmap.cpp | match: exact
  ;; Initial table slot: 858
  (func $fn_11035 (type 45) (param i32 i64 i32)
    (local i32 i32 i32 i32 i32 v128)
    local.get 1
    i32.wrap_i64
    local.set 3
    block  ;; label = @1
      local.get 2
      i32.const 4
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 4
      i32.sub
      local.tee 5
      i32.const 12
      i32.and
      i32.const 12
      i32.ne
      if  ;; label = @2
        local.get 5
        i32.const 2
        i32.shr_u
        i32.const 1
        i32.add
        i32.const 3
        i32.and
        local.set 6
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.store offset=12 align=1
          local.get 0
          local.get 3
          i32.store offset=8 align=1
          local.get 0
          local.get 3
          i32.store offset=4 align=1
          local.get 0
          local.get 3
          i32.store align=1
          local.get 2
          i32.const 4
          i32.sub
          local.set 2
          local.get 0
          i32.const 16
          i32.add
          local.set 0
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.const 11
      i32.le_u
      br_if 0 (;@1;)
      local.get 2
      local.set 4
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.store offset=60 align=1
        local.get 0
        local.get 3
        i32.store offset=56 align=1
        local.get 0
        local.get 3
        i32.store offset=52 align=1
        local.get 0
        local.get 3
        i32.store offset=48 align=1
        local.get 0
        local.get 3
        i32.store offset=44 align=1
        local.get 0
        local.get 3
        i32.store offset=40 align=1
        local.get 0
        local.get 3
        i32.store offset=36 align=1
        local.get 0
        local.get 3
        i32.store offset=32 align=1
        local.get 0
        local.get 3
        i32.store offset=28 align=1
        local.get 0
        local.get 3
        i32.store offset=24 align=1
        local.get 0
        local.get 3
        i32.store offset=20 align=1
        local.get 0
        local.get 3
        i32.store offset=16 align=1
        local.get 0
        local.get 3
        i32.store offset=12 align=1
        local.get 0
        local.get 3
        i32.store offset=8 align=1
        local.get 0
        local.get 3
        i32.store offset=4 align=1
        local.get 0
        local.get 3
        i32.store align=1
        local.get 0
        i32.const -64
        i32.sub
        local.set 0
        local.get 4
        i32.const 20
        i32.sub
        local.get 4
        i32.const 16
        i32.sub
        local.tee 2
        local.set 4
        i32.const -8
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.lt_u
        if  ;; label = @3
          local.get 2
          local.set 6
          local.get 0
          local.set 5
          br 1 (;@2;)
        end
        local.get 2
        i32.const 3
        i32.and
        local.set 6
        local.get 0
        local.get 2
        i32.const 2147483644
        i32.and
        local.tee 7
        i32.const 2
        i32.shl
        i32.add
        local.set 5
        local.get 3
        i32x4.splat
        local.set 8
        i32.const 0
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.get 8
          v128.store align=4
          local.get 4
          i32.const 4
          i32.add
          local.tee 4
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        local.get 7
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 5
      local.get 3
      i32.store
      local.get 6
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 5
      local.get 3
      i32.store offset=4
      local.get 6
      i32.const 3
      i32.sub
      i32.const -3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 5
      local.get 3
      i32.store offset=8
    end)
  ;; Function 11036
  ;; Public source: SkPixmap::erase(SkRGBA4f<(SkAlphaType)3> const&, SkIRect const*) const::$_3::__invoke(void*, unsigned long long, int) | src/core/SkPixmap.cpp | match: exact
  ;; Initial table slot: 857
  (func $fn_11036 (type 45) (param i32 i64 i32)
    (local i32 i32 i32 i32 i32 v128)
    local.get 1
    i32.wrap_i64
    local.set 3
    block  ;; label = @1
      local.get 2
      i32.const 8
      i32.lt_s
      if  ;; label = @2
        local.get 2
        local.set 4
        br 1 (;@1;)
      end
      local.get 2
      i32.const 8
      i32.sub
      local.tee 4
      i32.const 8
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.store16 offset=14 align=1
        local.get 0
        local.get 3
        i32.store16 offset=12 align=1
        local.get 0
        local.get 3
        i32.store16 offset=10 align=1
        local.get 0
        local.get 3
        i32.store16 offset=8 align=1
        local.get 0
        local.get 3
        i32.store16 offset=6 align=1
        local.get 0
        local.get 3
        i32.store16 offset=4 align=1
        local.get 0
        local.get 3
        i32.store16 offset=2 align=1
        local.get 0
        local.get 3
        i32.store16 align=1
        local.get 4
        local.set 2
        local.get 0
        i32.const 16
        i32.add
        local.set 0
      end
      local.get 4
      i32.const 7
      i32.le_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 3
        i32.store16 offset=30 align=1
        local.get 0
        local.get 3
        i32.store16 offset=28 align=1
        local.get 0
        local.get 3
        i32.store16 offset=26 align=1
        local.get 0
        local.get 3
        i32.store16 offset=24 align=1
        local.get 0
        local.get 3
        i32.store16 offset=22 align=1
        local.get 0
        local.get 3
        i32.store16 offset=20 align=1
        local.get 0
        local.get 3
        i32.store16 offset=18 align=1
        local.get 0
        local.get 3
        i32.store16 offset=16 align=1
        local.get 0
        local.get 3
        i32.store16 offset=14 align=1
        local.get 0
        local.get 3
        i32.store16 offset=12 align=1
        local.get 0
        local.get 3
        i32.store16 offset=10 align=1
        local.get 0
        local.get 3
        i32.store16 offset=8 align=1
        local.get 0
        local.get 3
        i32.store16 offset=6 align=1
        local.get 0
        local.get 3
        i32.store16 offset=4 align=1
        local.get 0
        local.get 3
        i32.store16 offset=2 align=1
        local.get 0
        local.get 3
        i32.store16 align=1
        local.get 0
        i32.const 32
        i32.add
        local.set 0
        local.get 2
        i32.const 24
        i32.sub
        local.get 2
        i32.const 16
        i32.sub
        local.tee 4
        local.set 2
        i32.const -16
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 4
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          local.get 4
          local.set 5
          local.get 0
          local.set 6
          br 1 (;@2;)
        end
        local.get 4
        i32.const 7
        i32.and
        local.set 5
        local.get 0
        local.get 4
        i32.const 2147483640
        i32.and
        local.tee 7
        i32.const 1
        i32.shl
        i32.add
        local.set 6
        local.get 3
        i16x8.splat
        local.set 8
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.get 8
          v128.store align=2
          local.get 2
          i32.const 8
          i32.add
          local.tee 2
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        local.get 7
        i32.eq
        br_if 1 (;@1;)
      end
      local.get 6
      local.get 3
      i32.store16
      local.get 5
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 6
      local.get 3
      i32.store16 offset=2
      local.get 5
      i32.const 3
      i32.sub
      i32.const -3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 6
      local.get 3
      i32.store16 offset=4
      local.get 5
      i32.const 6
      i32.and
      local.tee 0
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      local.get 6
      local.get 3
      i32.store16 offset=6
      local.get 5
      i32.const 5
      i32.sub
      i32.const -3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 6
      local.get 3
      i32.store16 offset=8
      local.get 0
      i32.const 4
      i32.eq
      br_if 0 (;@1;)
      local.get 6
      local.get 3
      i32.store16 offset=10
      local.get 5
      i32.const 7
      i32.sub
      i32.const -3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 6
      local.get 3
      i32.store16 offset=12
    end)
  ;; Function 11037
  ;; Public source: SkPixmap::erase(SkRGBA4f<(SkAlphaType)3> const&, SkIRect const*) const::$_2::__invoke(void*, unsigned long long, int) | src/core/SkPixmap.cpp | match: exact
  ;; Initial table slot: 856
  (func $fn_11037 (type 45) (param i32 i64 i32)
    (local i32 i32 i32)
    local.get 1
    i32.wrap_i64
    local.set 4
    local.get 2
    i32.const 16
    i32.ge_s
    if  ;; label = @1
      local.get 2
      i32.const 31
      i32.sub
      local.tee 3
      i32.const 0
      local.get 2
      local.get 3
      i32.ge_u
      select
      i32.const 15
      i32.add
      i32.const 2147483632
      i32.and
      local.tee 5
      i32.const 16
      i32.add
      local.tee 3
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 3
        memory.fill
      end
      local.get 2
      local.get 5
      i32.sub
      i32.const 16
      i32.sub
      local.set 2
      local.get 0
      local.get 3
      i32.add
      local.set 0
    end
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      local.get 2
      memory.fill
    end)

  ;; Function 2600
  ;; Public source: cf2_doFlex | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_2600 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 9
    global.set 0
    local.get 9
    local.get 1
    i32.load
    i32.store
    local.get 9
    local.get 2
    i32.load
    i32.store offset=4
    i32.const 10
    i32.const 9
    local.get 4
    i32.load8_u offset=9
    local.tee 12
    select
    local.set 13
    loop  ;; label = @1
      local.get 9
      local.get 7
      i32.const 2
      i32.shl
      i32.add
      local.tee 8
      local.tee 14
      i32.const 8
      i32.add
      local.get 8
      i32.load
      local.tee 11
      i32.store
      local.get 4
      local.get 7
      i32.add
      i32.load8_u
      if  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=8
          local.tee 8
          i32.sub
          i32.const 3
          i32.shr_s
          local.get 6
          i32.le_u
          if  ;; label = @4
            i32.const 0
            local.set 8
            local.get 0
            i32.load offset=4
            local.tee 10
            i32.eqz
            br_if 1 (;@3;)
            local.get 10
            i32.load
            br_if 1 (;@3;)
            local.get 10
            i32.const 130
            i32.store
            br 1 (;@3;)
          end
          local.get 8
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          local.tee 10
          i32.load
          local.set 8
          block  ;; label = @4
            block  ;; label = @5
              local.get 10
              i32.load offset=4
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 0 (;@5;) 2 (;@3;)
            end
            local.get 8
            i32.const 16
            i32.shl
            local.set 8
            br 1 (;@3;)
          end
          local.get 8
          local.get 8
          i32.const 31
          i32.shr_s
          i32.add
          i32.const -8192
          i32.sub
          i32.const 14
          i32.shr_s
          local.set 8
        end
        local.get 14
        local.get 8
        local.get 11
        i32.add
        i32.store offset=8
        local.get 6
        i32.const 1
        i32.add
        local.set 6
      end
      local.get 7
      i32.const 1
      i32.add
      local.tee 7
      local.get 13
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 12
    i32.eqz
    if  ;; label = @1
      local.get 9
      local.get 2
      i32.load
      i32.store offset=44
    end
    block  ;; label = @1
      local.get 5
      if  ;; label = @2
        local.get 9
        i32.load offset=44
        local.tee 8
        local.get 2
        i32.load
        i32.sub
        local.tee 4
        local.get 4
        i32.const 31
        i32.shr_s
        local.tee 4
        i32.xor
        local.get 4
        i32.sub
        local.set 11
        local.get 9
        i32.load offset=40
        local.tee 10
        local.get 1
        i32.load
        i32.sub
        local.tee 4
        local.get 4
        i32.const 31
        i32.shr_s
        local.tee 4
        i32.xor
        local.get 4
        i32.sub
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=8
          local.tee 4
          i32.sub
          i32.const 3
          i32.shr_s
          local.get 6
          i32.le_u
          if  ;; label = @4
            i32.const 0
            local.set 7
            local.get 0
            i32.load offset=4
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.load
            br_if 1 (;@3;)
            local.get 4
            i32.const 130
            i32.store
            br 1 (;@3;)
          end
          local.get 4
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          local.tee 4
          i32.load
          local.set 7
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load offset=4
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 0 (;@5;) 2 (;@3;)
            end
            local.get 7
            i32.const 16
            i32.shl
            local.set 7
            br 1 (;@3;)
          end
          local.get 7
          local.get 7
          i32.const 31
          i32.shr_s
          i32.add
          i32.const -8192
          i32.sub
          i32.const 14
          i32.shr_s
          local.set 7
        end
        local.get 11
        i32.gt_s
        if  ;; label = @3
          local.get 7
          local.get 10
          i32.add
          local.set 7
          local.get 2
          i32.load
          local.set 6
          br 2 (;@1;)
        end
        local.get 7
        local.get 8
        i32.add
        local.set 6
        local.get 1
        i32.load
        local.set 7
        br 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        local.get 4
        i32.load8_u offset=10
        if  ;; label = @3
          local.get 9
          i32.load offset=40
          local.set 8
          block  ;; label = @4
            local.get 0
            i32.load offset=12
            local.get 0
            i32.load offset=8
            local.tee 5
            i32.sub
            i32.const 3
            i32.shr_s
            local.get 6
            i32.le_u
            if  ;; label = @5
              i32.const 0
              local.set 7
              local.get 0
              i32.load offset=4
              local.tee 5
              i32.eqz
              br_if 1 (;@4;)
              local.get 5
              i32.load
              br_if 1 (;@4;)
              local.get 5
              i32.const 130
              i32.store
              br 1 (;@4;)
            end
            local.get 5
            local.get 6
            i32.const 3
            i32.shl
            i32.add
            local.tee 5
            i32.load
            local.set 7
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.load offset=4
                i32.const 1
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 2 (;@4;)
              end
              local.get 7
              i32.const 16
              i32.shl
              local.set 7
              br 1 (;@4;)
            end
            local.get 7
            local.get 7
            i32.const 31
            i32.shr_s
            i32.add
            i32.const -8192
            i32.sub
            i32.const 14
            i32.shr_s
            local.set 7
          end
          local.get 6
          i32.const 1
          i32.add
          local.set 6
          local.get 7
          local.get 8
          i32.add
          br 1 (;@2;)
        end
        local.get 1
        i32.load
      end
      local.set 7
      local.get 4
      i32.load8_u offset=11
      if  ;; label = @2
        local.get 9
        i32.load offset=44
        local.set 8
        block  ;; label = @3
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=8
          local.tee 4
          i32.sub
          i32.const 3
          i32.shr_s
          local.get 6
          i32.le_u
          if  ;; label = @4
            i32.const 0
            local.set 6
            local.get 0
            i32.load offset=4
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            local.get 4
            i32.load
            br_if 1 (;@3;)
            local.get 4
            i32.const 130
            i32.store
            local.get 8
            local.set 6
            br 3 (;@1;)
          end
          local.get 4
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          local.tee 4
          i32.load
          local.set 6
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load offset=4
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 0 (;@5;) 2 (;@3;)
            end
            local.get 6
            i32.const 16
            i32.shl
            local.get 8
            i32.add
            local.set 6
            br 3 (;@1;)
          end
          local.get 6
          local.get 6
          i32.const 31
          i32.shr_s
          i32.add
          i32.const -8192
          i32.sub
          i32.const 14
          i32.shr_s
          local.set 6
        end
        local.get 6
        local.get 8
        i32.add
        local.set 6
        br 1 (;@1;)
      end
      local.get 2
      i32.load
      local.set 6
      local.get 9
      i32.load offset=44
      local.set 8
    end
    local.get 3
    local.get 9
    i32.load offset=8
    local.get 9
    i32.load offset=12
    local.get 9
    i32.load offset=16
    local.get 9
    i32.load offset=20
    local.get 9
    i32.load offset=24
    local.get 9
    i32.load offset=28
    call $fn_1378
    local.get 3
    local.get 9
    i32.load offset=32
    local.get 9
    i32.load offset=36
    local.get 9
    i32.load offset=40
    local.get 8
    local.get 7
    local.get 6
    call $fn_1378
    local.get 0
    local.get 0
    i32.load offset=8
    i32.store offset=12
    local.get 1
    local.get 7
    i32.store
    local.get 2
    local.get 6
    i32.store
    local.get 9
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2601
  ;; Public source: cf2_doStems | third_party/externals/freetype/src/psaux/psaux.c | match: exact
  (func $fn_2601 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 1
    i32.load offset=12
    local.tee 6
    local.get 1
    i32.load offset=8
    local.tee 8
    i32.sub
    i32.const 3
    i32.shr_s
    local.tee 10
    i32.const 1
    i32.and
    local.set 9
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=8
      br_if 0 (;@1;)
      local.get 9
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load8_u
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        local.get 8
        i32.eq
        if  ;; label = @3
          i32.const 0
          local.set 6
          local.get 1
          i32.load offset=4
          local.tee 11
          i32.eqz
          br_if 1 (;@2;)
          local.get 11
          i32.load
          br_if 1 (;@2;)
          local.get 11
          i32.const 130
          i32.store
          br 1 (;@2;)
        end
        local.get 8
        i32.load
        local.set 6
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            i32.load offset=4
            i32.const 1
            i32.sub
            br_table 1 (;@3;) 0 (;@4;) 2 (;@2;)
          end
          local.get 6
          i32.const 16
          i32.shl
          local.set 6
          br 1 (;@2;)
        end
        local.get 6
        local.get 6
        i32.const 31
        i32.shr_s
        i32.add
        i32.const -8192
        i32.sub
        i32.const 14
        i32.shr_s
        local.set 6
      end
      local.get 3
      local.get 0
      i32.load offset=176
      i32.load offset=536
      i32.load offset=540
      i32.const 16
      i32.shl
      local.get 6
      i32.add
      i32.store
    end
    local.get 0
    i32.load offset=176
    i32.load8_u offset=548
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 10
      i32.const 2
      i32.ge_u
      if (result i32)  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=8
            local.tee 3
            i32.sub
            i32.const 3
            i32.shr_s
            local.tee 8
            local.get 9
            i32.le_u
            if  ;; label = @5
              i32.const 0
              local.set 0
              local.get 1
              i32.load offset=4
              local.tee 6
              i32.eqz
              br_if 1 (;@4;)
              local.get 6
              i32.load
              br_if 1 (;@4;)
              local.get 6
              i32.const 130
              i32.store
              br 1 (;@4;)
            end
            local.get 3
            local.get 9
            i32.const 3
            i32.shl
            i32.add
            local.tee 6
            i32.load
            local.set 0
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.load offset=4
                i32.const 1
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 2 (;@4;)
              end
              local.get 0
              i32.const 16
              i32.shl
              local.set 0
              br 1 (;@4;)
            end
            local.get 0
            local.get 0
            i32.const 31
            i32.shr_s
            i32.add
            i32.const -8192
            i32.sub
            i32.const 14
            i32.shr_s
            local.set 0
          end
          local.get 7
          local.get 0
          local.get 5
          i32.add
          local.tee 5
          i32.store offset=16
          block  ;; label = @4
            local.get 8
            local.get 9
            i32.const 1
            i32.add
            local.tee 0
            i32.le_u
            if  ;; label = @5
              i32.const 0
              local.set 0
              local.get 1
              i32.load offset=4
              local.tee 3
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i32.load
              br_if 1 (;@4;)
              local.get 3
              i32.const 130
              i32.store
              br 1 (;@4;)
            end
            local.get 3
            local.get 0
            i32.const 3
            i32.shl
            i32.add
            local.tee 3
            i32.load
            local.set 0
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.load offset=4
                i32.const 1
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 2 (;@4;)
              end
              local.get 0
              i32.const 16
              i32.shl
              local.set 0
              br 1 (;@4;)
            end
            local.get 0
            local.get 0
            i32.const 31
            i32.shr_s
            i32.add
            i32.const -8192
            i32.sub
            i32.const 14
            i32.shr_s
            local.set 0
          end
          local.get 7
          i64.const 0
          i64.store offset=24 align=4
          local.get 7
          i32.const 0
          i32.store8 offset=12
          local.get 7
          local.get 0
          local.get 5
          i32.add
          local.tee 5
          i32.store offset=20
          local.get 2
          local.get 7
          i32.const 12
          i32.add
          call $fn_5633
          local.get 9
          i32.const 2
          i32.add
          local.tee 9
          local.get 10
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 1
        i32.load offset=8
      else
        local.get 8
      end
      i32.store offset=12
    end
    local.get 4
    i32.const 1
    i32.store8
    local.get 7
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2602
  ;; Public source: cff_parse_real | third_party/externals/freetype/src/cff/cff.c | match: close
  (func $fn_2602 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 3
    if  ;; label = @1
      local.get 3
      i32.const 0
      i32.store
    end
    i32.const 4
    local.set 8
    i32.const 1
    local.set 9
    loop  ;; label = @1
      local.get 6
      local.tee 5
      i32.const 214748364
      i32.lt_s
      local.set 6
      loop  ;; label = @2
        block  ;; label = @3
          local.get 8
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.set 4
            br 1 (;@3;)
          end
          local.get 0
          i32.const 1
          i32.add
          local.set 4
          local.get 0
          i32.const 2
          i32.add
          local.get 1
          i32.le_u
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          i32.lt_u
          br_if 0 (;@3;)
          i32.const 0
          return
        end
        local.get 8
        i32.const 4
        i32.xor
        local.set 7
        block  ;; label = @3
          local.get 4
          i32.load8_u
          local.tee 0
          local.get 8
          i32.shr_u
          i32.const 15
          i32.and
          local.tee 10
          i32.const 14
          i32.eq
          if  ;; label = @4
            i32.const -1
            local.set 9
            br 1 (;@3;)
          end
          local.get 10
          i32.const 9
          i32.le_u
          if  ;; label = @4
            local.get 6
            i32.eqz
            if  ;; label = @5
              local.get 13
              i32.const 1
              i32.add
              local.set 13
              br 2 (;@3;)
            end
            i32.const 0
            local.set 6
            local.get 7
            local.set 8
            local.get 4
            local.set 0
            local.get 5
            local.get 10
            i32.or
            i32.eqz
            br_if 3 (;@1;)
            local.get 12
            i32.const 1
            i32.add
            local.set 12
            local.get 10
            local.get 5
            i32.const 10
            i32.mul
            i32.add
            local.set 6
            br 3 (;@1;)
          end
          i32.const 0
          local.set 8
          block  ;; label = @4
            local.get 10
            i32.const 10
            i32.ne
            if  ;; label = @5
              br 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 5
              i32.const 214748364
              i32.lt_s
              local.get 11
              i32.const 9
              i32.lt_s
              i32.and
              local.set 15
              block (result i32)  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 6
                    block  ;; label = @9
                      local.get 4
                      i32.const 2
                      i32.add
                      local.get 1
                      i32.le_u
                      br_if 0 (;@9;)
                      local.get 1
                      local.get 6
                      i32.lt_u
                      br_if 0 (;@9;)
                      i32.const 0
                      return
                    end
                    local.get 6
                    i32.load8_u
                    local.set 0
                  end
                  local.get 7
                  i32.const 4
                  i32.xor
                  local.set 14
                  local.get 0
                  i32.const 255
                  i32.and
                  local.get 7
                  i32.shr_u
                  i32.const 15
                  i32.and
                  local.tee 10
                  i32.const 9
                  i32.gt_u
                  if  ;; label = @8
                    local.get 14
                    local.set 7
                    local.get 6
                    local.set 4
                    br 4 (;@4;)
                  end
                  local.get 5
                  local.get 10
                  i32.or
                  i32.eqz
                  if  ;; label = @8
                    local.get 13
                    i32.const 1
                    i32.sub
                    local.set 13
                    i32.const 0
                    br 2 (;@6;)
                  end
                  local.get 14
                  local.set 7
                  local.get 6
                  local.set 4
                  local.get 15
                  i32.eqz
                  br_if 0 (;@7;)
                end
                local.get 11
                i32.const 1
                i32.add
                local.set 11
                local.get 10
                local.get 5
                i32.const 10
                i32.mul
                i32.add
              end
              local.set 5
              local.get 14
              local.set 7
              local.get 6
              local.set 4
              br 0 (;@5;)
            end
            unreachable
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 10
              i32.const 11
              i32.sub
              i32.const 1
              i32.le_u
              if  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      local.set 6
                      br 1 (;@8;)
                    end
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 6
                    block  ;; label = @9
                      local.get 4
                      i32.const 2
                      i32.add
                      local.get 1
                      i32.le_u
                      br_if 0 (;@9;)
                      local.get 1
                      local.get 6
                      i32.lt_u
                      br_if 0 (;@9;)
                      i32.const 0
                      return
                    end
                    local.get 6
                    i32.load8_u
                    local.set 0
                  end
                  local.get 0
                  i32.const 255
                  i32.and
                  local.get 7
                  i32.shr_u
                  i32.const 15
                  i32.and
                  local.tee 4
                  i32.const 9
                  i32.le_u
                  if  ;; label = @8
                    local.get 4
                    local.get 8
                    i32.const 10
                    i32.mul
                    i32.add
                    local.get 8
                    local.get 8
                    i32.const 204
                    i32.lt_s
                    select
                    local.set 8
                    local.get 7
                    i32.const 4
                    i32.xor
                    local.set 7
                    local.get 6
                    local.set 4
                    br 1 (;@7;)
                  end
                end
                i32.const 0
                local.set 4
                local.get 5
                i32.eqz
                br_if 2 (;@4;)
                i32.const 0
                local.get 8
                i32.sub
                local.get 8
                local.get 10
                i32.const 12
                i32.eq
                select
                local.tee 0
                i32.const -204
                i32.lt_s
                br_if 2 (;@4;)
                local.get 0
                local.tee 4
                i32.const 204
                i32.le_s
                br_if 1 (;@5;)
                local.get 9
                i32.const 2147483647
                i32.mul
                return
              end
              i32.const 0
              local.set 4
              local.get 5
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 2
            local.get 13
            i32.add
            local.get 4
            i32.add
            local.set 1
            local.get 3
            if  ;; label = @5
              local.get 1
              local.get 12
              i32.add
              local.set 0
              local.get 11
              local.get 12
              i32.add
              local.tee 2
              i32.const 5
              i32.le_s
              if  ;; label = @6
                local.get 5
                i32.const 32768
                i32.ge_s
                if  ;; label = @7
                  local.get 5
                  i32.const 10
                  call $fn_295
                  local.get 3
                  local.get 1
                  local.get 11
                  i32.sub
                  i32.const 1
                  i32.add
                  i32.store
                  local.get 9
                  i32.mul
                  return
                end
                local.get 3
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    i32.const 5
                    local.get 0
                    local.get 0
                    i32.const 5
                    i32.ge_u
                    select
                    local.tee 4
                    local.get 2
                    i32.sub
                    local.tee 2
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 4
                    i32.sub
                    local.tee 4
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.const 159568
                    i32.add
                    i32.load
                    local.get 5
                    i32.mul
                    local.tee 5
                    i32.const 32768
                    i32.lt_s
                    br_if 1 (;@7;)
                    drop
                    local.get 5
                    i32.const 10
                    i32.div_u
                    local.set 5
                    local.get 4
                    i32.const 1
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 11
                  i32.sub
                end
                i32.store
                local.get 5
                i32.const 16
                i32.shl
                local.get 9
                i32.mul
                return
              end
              local.get 2
              i32.const 2
              i32.shl
              local.tee 1
              i32.const 159548
              i32.add
              i32.load
              local.tee 2
              local.get 5
              i32.const 15
              i32.shr_s
              i32.le_s
              if  ;; label = @6
                local.get 5
                local.get 1
                i32.const 159552
                i32.add
                i32.load
                call $fn_295
                local.get 3
                local.get 0
                i32.const 4
                i32.sub
                i32.store
                local.get 9
                i32.mul
                return
              end
              local.get 5
              local.get 2
              call $fn_295
              local.get 3
              local.get 0
              i32.const 5
              i32.sub
              i32.store
              local.get 9
              i32.mul
              return
            end
            local.get 1
            local.get 12
            i32.add
            local.tee 0
            i32.const 5
            i32.gt_s
            if  ;; label = @5
              local.get 9
              i32.const 2147483647
              i32.mul
              return
            end
            i32.const 0
            local.set 4
            local.get 0
            i32.const -5
            i32.lt_s
            br_if 0 (;@4;)
            local.get 0
            i32.const 0
            i32.ge_s
            if (result i32)  ;; label = @5
              local.get 11
              local.get 1
              i32.sub
            else
              local.get 5
              i32.const 159568
              local.get 0
              i32.const 2
              i32.shl
              i32.sub
              i32.load
              i32.div_s
              local.set 5
              local.get 11
              local.get 12
              i32.add
            end
            local.set 7
            local.get 5
            i32.const 10
            i32.div_s
            local.get 5
            local.get 7
            i32.const 10
            i32.eq
            local.tee 1
            select
            local.set 0
            i32.const 9
            local.get 7
            local.get 1
            select
            local.tee 1
            i32.const 0
            i32.gt_s
            if  ;; label = @5
              local.get 1
              i32.const 2
              i32.shl
              i32.const 159568
              i32.add
              i32.load
              local.tee 1
              local.get 0
              i32.const 15
              i32.shr_s
              i32.le_s
              br_if 1 (;@4;)
              local.get 0
              local.get 1
              call $fn_295
              local.get 9
              i32.mul
              return
            end
            i32.const 2147483647
            i32.const 159568
            local.get 1
            i32.const 2
            i32.shl
            i32.sub
            i32.load
            local.get 0
            i32.mul
            local.tee 0
            i32.const 16
            i32.shl
            local.get 0
            i32.const 32767
            i32.gt_s
            select
            local.set 4
          end
          local.get 4
          local.get 9
          i32.mul
          return
        end
        local.get 7
        local.set 8
        local.get 4
        local.set 0
        br 0 (;@2;)
      end
      unreachable
    end
    unreachable)
  ;; Function 2603
  ;; Public source: SkPathBuilder::SkPathBuilder(SkPathFillType) | src/core/SkPathBuilder.cpp | match: exact
  (func $fn_2603 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.const 0
    i32.store8 offset=406
    local.get 0
    i32.const 0
    i32.store16 offset=404
    local.get 0
    i32.const -1
    i32.store offset=400
    local.get 0
    i32.const 0
    i32.store8 offset=389
    local.get 0
    i64.const 137438953472
    i64.store offset=380 align=4
    local.get 0
    i64.const 274877906944
    i64.store offset=304 align=4
    local.get 0
    i64.const 274877906944
    i64.store offset=260 align=4
    local.get 0
    i64.const 4
    i64.store offset=392 align=4
    local.get 0
    local.get 1
    i32.store8 offset=388
    local.get 0
    local.get 0
    i32.const 312
    i32.add
    i32.store offset=376
    local.get 0
    local.get 0
    i32.const 268
    i32.add
    i32.store offset=300
    local.get 0
    local.get 0
    i32.store offset=256
    local.get 0)
  ;; Function 2604
  ;; Public source: cff_index_access_element | third_party/externals/freetype/src/cff/cff.c | match: exact
  (func $fn_2604 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    i32.const 6
    local.set 7
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 8
      local.get 1
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 11
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=28
                local.tee 5
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  local.get 0
                  i32.load offset=8
                  local.get 0
                  i32.load offset=4
                  i32.add
                  local.get 1
                  local.get 0
                  i32.load8_u offset=16
                  i32.mul
                  i32.add
                  call $fn_312
                  local.tee 7
                  br_if 6 (;@1;)
                  local.get 0
                  i32.load
                  local.get 10
                  i32.const 8
                  i32.add
                  local.get 0
                  i32.load8_u offset=16
                  call $fn_760
                  local.tee 7
                  br_if 6 (;@1;)
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=16
                    local.tee 9
                    if  ;; label = @9
                      i32.const 0
                      local.set 5
                      local.get 9
                      i32.const 4
                      i32.ge_u
                      if  ;; label = @10
                        local.get 9
                        i32.const 252
                        i32.and
                        local.set 6
                        i32.const 0
                        local.set 7
                        loop  ;; label = @11
                          local.get 4
                          local.tee 8
                          i32.const 4
                          i32.add
                          local.set 4
                          local.get 7
                          i32.const 4
                          i32.add
                          local.tee 7
                          local.get 6
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 10
                        i32.const 8
                        i32.add
                        local.get 8
                        i32.add
                        local.tee 8
                        i32.load8_u
                        i32.const 16
                        i32.shl
                        local.get 8
                        i32.load8_u offset=1
                        i32.const 8
                        i32.shl
                        i32.or
                        local.get 8
                        i32.load8_u offset=2
                        i32.or
                        i32.const 8
                        i32.shl
                        local.get 8
                        i32.load8_u offset=3
                        i32.or
                        local.set 6
                      end
                      local.get 9
                      i32.const 3
                      i32.and
                      local.tee 8
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 10
                          i32.const 8
                          i32.add
                          local.get 4
                          i32.add
                          i32.load8_u
                          local.get 6
                          i32.const 8
                          i32.shl
                          i32.or
                          local.set 6
                          local.get 4
                          i32.const 1
                          i32.add
                          local.set 4
                          local.get 5
                          i32.const 1
                          i32.add
                          local.tee 5
                          local.get 8
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 6
                      br_if 1 (;@8;)
                    end
                    i32.const 0
                    local.set 6
                    i32.const 0
                    local.set 7
                    br 3 (;@5;)
                  end
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load
                      local.get 10
                      i32.const 12
                      i32.add
                      local.get 0
                      i32.load8_u offset=16
                      call $fn_760
                      local.tee 7
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load8_u offset=16
                      local.tee 12
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 0
                      local.set 9
                      i32.const 0
                      local.set 5
                      i32.const 0
                      local.set 4
                      local.get 12
                      i32.const 4
                      i32.ge_u
                      if  ;; label = @10
                        local.get 12
                        i32.const 252
                        i32.and
                        local.set 13
                        loop  ;; label = @11
                          local.get 5
                          local.tee 8
                          i32.const 4
                          i32.add
                          local.set 5
                          local.get 4
                          i32.const 4
                          i32.add
                          local.tee 4
                          local.get 13
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 10
                        i32.const 12
                        i32.add
                        local.get 8
                        i32.add
                        local.tee 4
                        i32.load8_u
                        i32.const 16
                        i32.shl
                        local.get 4
                        i32.load8_u offset=1
                        i32.const 8
                        i32.shl
                        i32.or
                        local.get 4
                        i32.load8_u offset=2
                        i32.or
                        i32.const 8
                        i32.shl
                        local.get 4
                        i32.load8_u offset=3
                        i32.or
                        local.set 4
                      end
                      local.get 12
                      i32.const 3
                      i32.and
                      local.tee 8
                      if  ;; label = @10
                        loop  ;; label = @11
                          local.get 10
                          i32.const 12
                          i32.add
                          local.get 5
                          i32.add
                          i32.load8_u
                          local.get 4
                          i32.const 8
                          i32.shl
                          i32.or
                          local.set 4
                          local.get 5
                          i32.const 1
                          i32.add
                          local.set 5
                          local.get 9
                          i32.const 1
                          i32.add
                          local.tee 9
                          local.get 8
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 4
                      br_if 3 (;@6;)
                    end
                    local.get 1
                    i32.const 1
                    i32.add
                    local.tee 1
                    local.get 0
                    i32.load offset=12
                    i32.lt_u
                    br_if 0 (;@8;)
                  end
                  br 2 (;@5;)
                end
                i32.const 0
                local.set 7
                local.get 5
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 6
                i32.eqz
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 5
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 4
                  br_if 1 (;@6;)
                  local.get 1
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              i32.const 0
              local.set 7
              local.get 4
              local.get 11
              i32.load offset=4
              local.tee 1
              i32.const 1
              i32.add
              local.tee 5
              i32.le_u
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=20
              local.set 9
              br 2 (;@3;)
            end
            local.get 11
            i32.load offset=4
            local.set 1
            i32.const 0
            local.set 4
          end
          local.get 0
          i32.load offset=20
          local.tee 9
          local.get 1
          i32.const 1
          i32.add
          local.tee 5
          local.get 4
          i32.sub
          i32.le_u
          br_if 1 (;@2;)
        end
        local.get 5
        local.get 9
        i32.sub
        local.set 4
      end
      block  ;; label = @2
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 6
        i32.le_u
        br_if 0 (;@2;)
        local.get 3
        local.get 4
        local.get 6
        i32.sub
        local.tee 1
        i32.store
        local.get 0
        i32.load offset=32
        local.tee 3
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 6
          i32.add
          i32.const 1
          i32.sub
          i32.store
          br 2 (;@1;)
        end
        local.get 11
        local.get 6
        local.get 0
        i32.load offset=20
        i32.add
        i32.const 1
        i32.sub
        call $fn_312
        local.tee 7
        br_if 1 (;@1;)
        local.get 11
        local.get 1
        local.get 2
        call $fn_726
        local.set 7
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.store
      local.get 3
      i32.const 0
      i32.store
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0
    local.get 7)
  ;; Function 2605
  ;; Public source: cff_index_get_sid_string | third_party/externals/freetype/src/cff/cff.c | match: exact
  (func $fn_2605 (type 3) (param i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      local.get 1
      i32.const 65535
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      i32.const 391
      i32.ge_u
      if  ;; label = @2
        local.get 1
        i32.const 391
        i32.sub
        local.tee 1
        local.get 0
        i32.load offset=1356
        i32.ge_u
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=1360
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        return
      end
      local.get 0
      i32.load offset=3080
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=20
      call_indirect (type 1)
      local.set 2
    end
    local.get 2)
  ;; Function 2606
  ;; Initial table slot: 1569
  (func $fn_2606 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block (result i32)  ;; label = @1
      local.get 0
      i32.load offset=808
      local.tee 7
      local.get 1
      i32.gt_u
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=812
        local.set 5
        block (result i32)  ;; label = @3
          local.get 0
          i32.load16_u offset=210
          if  ;; label = @4
            local.get 5
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.tee 4
            i32.load align=1
            local.tee 3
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
            local.set 3
            local.get 3
            local.get 4
            i32.const 8
            i32.add
            local.get 5
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            i32.gt_u
            br_if 1 (;@3;)
            drop
            local.get 4
            i32.load offset=4 align=1
            local.tee 4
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
            br 1 (;@3;)
          end
          local.get 5
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          local.tee 6
          i32.load8_u
          i32.const 8
          i32.shl
          local.get 6
          i32.load8_u offset=1
          i32.or
          local.tee 3
          local.set 4
          local.get 3
          i32.const 1
          i32.shl
          local.set 3
          local.get 6
          i32.const 4
          i32.add
          local.get 5
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          i32.le_u
          if (result i32)  ;; label = @4
            local.get 6
            i32.load8_u offset=3
            local.get 6
            i32.load8_u offset=2
            i32.const 8
            i32.shl
            i32.or
          else
            local.get 4
          end
          i32.const 1
          i32.shl
        end
        local.set 4
        i32.const 0
        local.set 5
        local.get 0
        i32.load offset=764
        local.tee 6
        local.get 3
        i32.lt_u
        if  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
          i32.const 0
          return
        end
        local.get 4
        local.get 6
        i32.gt_u
        if  ;; label = @3
          local.get 6
          local.set 4
          i32.const 0
          local.get 1
          local.get 7
          i32.const 2
          i32.sub
          i32.ne
          br_if 2 (;@1;)
          drop
        end
        local.get 6
        local.get 4
        local.get 3
        local.get 4
        i32.gt_u
        select
      else
        i32.const 0
      end
      local.get 3
      i32.sub
      local.set 5
      local.get 3
    end
    local.get 2
    local.get 5
    i32.store)
  ;; Function 2607
  ;; Public source: ft_var_readpackedpoints | third_party/externals/freetype/src/truetype/truetype.c | match: close
  (func $fn_2607 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    local.get 0
    i32.load offset=28
    local.set 12
    local.get 1
    i32.const 0
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      local.tee 5
      local.get 0
      i32.load offset=36
      i32.lt_u
      if (result i32)  ;; label = @2
        local.get 0
        local.get 5
        i32.const 1
        i32.add
        i32.store offset=32
        local.get 5
        i32.load8_u
      else
        i32.const 0
      end
      local.tee 9
      i32.eqz
      if  ;; label = @2
        i32.const -1
        local.set 3
        br 1 (;@1;)
      end
      local.get 9
      i32.extend8_s
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 0
        i32.load offset=32
        local.tee 5
        local.get 0
        i32.load offset=36
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 0
          local.get 5
          i32.const 1
          i32.add
          i32.store offset=32
          local.get 5
          i32.load8_u
        else
          i32.const 0
        end
        local.get 9
        i32.const 8
        i32.shl
        i32.const 32512
        i32.and
        i32.or
        local.set 9
      end
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 2
          local.set 5
          local.get 3
          local.get 9
          i32.ge_u
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 3
        local.get 12
        i32.const 2
        i32.const 0
        local.get 9
        i32.const 0
        local.get 11
        i32.const 12
        i32.add
        call $fn_276
        local.set 5
        local.get 11
        i32.load offset=12
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=32
      local.set 6
      block  ;; label = @2
        local.get 9
        if  ;; label = @3
          local.get 5
          i32.const 6
          i32.add
          local.set 15
          local.get 5
          i32.const 4
          i32.add
          local.set 16
          local.get 5
          i32.const 2
          i32.add
          local.set 14
          local.get 0
          i32.load offset=36
          local.set 13
          loop  ;; label = @4
            local.get 6
            local.get 13
            i32.ge_u
            br_if 2 (;@2;)
            local.get 6
            i32.load8_s
            local.tee 7
            i32.const 127
            i32.and
            local.tee 3
            i32.const 1
            i32.add
            local.get 9
            local.get 8
            i32.sub
            local.tee 4
            local.get 3
            local.get 4
            i32.lt_u
            select
            local.set 4
            local.get 6
            i32.const 1
            i32.add
            local.set 3
            block  ;; label = @5
              local.get 7
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 13
                local.get 3
                i32.sub
                local.get 4
                i32.const 1
                i32.shl
                i32.lt_u
                br_if 4 (;@2;)
                local.get 4
                i32.eqz
                br_if 1 (;@5;)
                local.get 4
                i32.const 1
                i32.and
                if (result i32)  ;; label = @7
                  local.get 5
                  local.get 8
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 6
                  i32.load16_u offset=1 align=1
                  local.tee 3
                  i32.const 8
                  i32.shl
                  local.get 3
                  i32.const 8
                  i32.shr_u
                  i32.or
                  local.get 10
                  i32.add
                  local.tee 10
                  i32.store16
                  local.get 6
                  i32.const 3
                  i32.add
                  local.set 3
                  local.get 8
                  i32.const 1
                  i32.add
                else
                  local.get 8
                end
                local.set 7
                local.get 4
                local.get 8
                i32.add
                local.set 8
                local.get 4
                i32.const 1
                i32.eq
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 5
                  local.get 7
                  i32.const 1
                  i32.shl
                  local.tee 6
                  i32.add
                  local.get 3
                  i32.load16_u align=1
                  local.tee 4
                  i32.const 8
                  i32.shl
                  local.get 4
                  i32.const 8
                  i32.shr_u
                  i32.or
                  local.get 10
                  i32.add
                  local.tee 4
                  i32.store16
                  local.get 6
                  local.get 14
                  i32.add
                  local.get 4
                  local.get 3
                  i32.load16_u offset=2 align=1
                  local.tee 6
                  i32.const 8
                  i32.shl
                  local.get 6
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.add
                  local.tee 10
                  i32.store16
                  local.get 3
                  i32.const 4
                  i32.add
                  local.set 3
                  local.get 7
                  i32.const 2
                  i32.add
                  local.tee 7
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 4
              local.get 13
              local.get 3
              i32.sub
              i32.gt_u
              br_if 3 (;@2;)
              local.get 4
              i32.eqz
              br_if 0 (;@5;)
              i32.const 0
              local.set 6
              local.get 8
              local.set 7
              local.get 4
              i32.const 3
              i32.and
              local.tee 17
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 5
                  local.get 7
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 10
                  local.get 3
                  i32.load8_u
                  i32.add
                  local.tee 10
                  i32.store16
                  local.get 7
                  i32.const 1
                  i32.add
                  local.set 7
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  local.get 17
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 4
              local.get 8
              i32.add
              local.set 8
              local.get 4
              i32.const 4
              i32.lt_u
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 5
                local.get 7
                i32.const 1
                i32.shl
                local.tee 6
                i32.add
                local.get 10
                local.get 3
                i32.load8_u
                i32.add
                local.tee 4
                i32.store16
                local.get 6
                local.get 14
                i32.add
                local.get 4
                local.get 3
                i32.load8_u offset=1
                i32.add
                local.tee 4
                i32.store16
                local.get 6
                local.get 16
                i32.add
                local.get 4
                local.get 3
                i32.load8_u offset=2
                i32.add
                local.tee 4
                i32.store16
                local.get 6
                local.get 15
                i32.add
                local.get 4
                local.get 3
                i32.load8_u offset=3
                i32.add
                local.tee 10
                i32.store16
                local.get 3
                i32.const 4
                i32.add
                local.set 3
                local.get 7
                i32.const 4
                i32.add
                local.tee 7
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 3
            local.set 6
            local.get 8
            local.get 9
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 6
        i32.store offset=32
        local.get 1
        local.get 9
        i32.store
        local.get 5
        local.set 3
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
      local.get 2
      local.get 5
      i32.eq
      br_if 0 (;@1;)
      local.get 5
      if  ;; label = @2
        local.get 12
        local.get 5
        local.get 12
        i32.load offset=8
        call_indirect (type 2)
      end
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 2608
  ;; Public source: tt_var_load_item_variation_store | third_party/externals/freetype/src/truetype/truetype.c | match: close
  ;; Initial table slot: 1559
  (func $fn_2608 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=104
    local.tee 7
    i32.load offset=28
    local.set 13
    local.get 0
    i32.load offset=776
    local.set 10
    local.get 4
    local.get 7
    local.get 1
    call $fn_312
    local.tee 3
    i32.store offset=12
    i32.const 0
    local.set 0
    block  ;; label = @1
      local.get 3
      br_if 0 (;@1;)
      local.get 7
      local.get 4
      i32.const 12
      i32.add
      call $fn_332
      local.get 4
      i32.load offset=12
      br_if 0 (;@1;)
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 4
        i32.const 8
        i32.store offset=12
        br 1 (;@1;)
      end
      local.get 7
      local.get 4
      i32.const 12
      i32.add
      local.tee 3
      call $fn_496
      local.set 12
      local.get 4
      i32.load offset=12
      br_if 0 (;@1;)
      local.get 7
      local.get 3
      call $fn_332
      local.set 8
      local.get 4
      i32.load offset=12
      br_if 0 (;@1;)
      local.get 8
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 8
        i32.store offset=12
        br 1 (;@1;)
      end
      local.get 13
      i32.const 4
      i32.const 0
      local.get 8
      i32.const 0
      local.get 4
      i32.const 12
      i32.add
      call $fn_276
      local.set 0
      local.get 4
      i32.load offset=12
      br_if 0 (;@1;)
      local.get 4
      local.get 7
      local.get 8
      i32.const 2
      i32.shl
      call $fn_453
      local.tee 3
      i32.store offset=12
      local.get 3
      br_if 0 (;@1;)
      local.get 7
      i32.load offset=32
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          local.get 8
          i32.const 4
          i32.lt_u
          if  ;; label = @4
            local.get 3
            local.set 5
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 0
            local.get 3
            local.get 8
            i32.const 2
            i32.shl
            local.tee 5
            i32.add
            i32.ge_u
            br_if 0 (;@4;)
            local.get 3
            local.get 0
            local.get 5
            i32.add
            i32.ge_u
            br_if 0 (;@4;)
            local.get 3
            local.set 5
            br 1 (;@3;)
          end
          local.get 3
          local.get 8
          i32.const 65532
          i32.and
          local.tee 6
          i32.const 2
          i32.shl
          i32.add
          local.set 5
          loop  ;; label = @4
            local.get 0
            local.get 9
            i32.const 2
            i32.shl
            local.tee 11
            i32.add
            local.get 3
            local.get 11
            i32.add
            v128.load align=1
            local.tee 19
            local.get 19
            i8x16.shuffle 1 5 9 13 0 0 0 0 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i32x4.extend_low_i16x8_u
            i32.const 16
            i32x4.shl
            local.get 19
            i32.const 24
            i32x4.shl
            v128.or
            local.get 19
            local.get 19
            i8x16.shuffle 2 6 10 14 0 0 0 0 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i32x4.extend_low_i16x8_u
            i32.const 8
            i32x4.shl
            v128.or
            local.get 19
            local.get 19
            i8x16.shuffle 3 7 11 15 0 0 0 0 0 0 0 0 0 0 0 0
            i16x8.extend_low_i8x16_u
            i32x4.extend_low_i16x8_u
            v128.or
            v128.store align=4
            local.get 9
            i32.const 4
            i32.add
            local.tee 9
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 6
          local.get 8
          i32.eq
          br_if 1 (;@2;)
        end
        local.get 8
        i32.const 1
        i32.and
        if (result i32)  ;; label = @3
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          local.get 5
          i32.load align=1
          local.tee 3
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
          i32.store
          local.get 5
          i32.const 4
          i32.add
          local.set 5
          local.get 6
          i32.const 1
          i32.or
        else
          local.get 6
        end
        local.set 3
        local.get 6
        local.get 8
        i32.const 1
        i32.sub
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.const 4
        i32.add
        local.set 9
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.const 2
          i32.shl
          local.tee 11
          i32.add
          local.get 5
          i32.load align=1
          local.tee 6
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
          i32.store
          local.get 9
          local.get 11
          i32.add
          local.get 5
          i32.load offset=4 align=1
          local.tee 6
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
          i32.store
          local.get 5
          i32.const 8
          i32.add
          local.set 5
          local.get 3
          i32.const 2
          i32.add
          local.tee 3
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      call $fn_379
      local.get 4
      local.get 7
      local.get 1
      local.get 12
      i32.add
      call $fn_312
      local.tee 3
      i32.store offset=12
      local.get 3
      br_if 0 (;@1;)
      local.get 7
      local.get 4
      i32.const 12
      i32.add
      local.tee 3
      call $fn_332
      local.set 15
      local.get 4
      i32.load offset=12
      br_if 0 (;@1;)
      local.get 7
      local.get 3
      call $fn_332
      local.set 12
      local.get 4
      i32.load offset=12
      br_if 0 (;@1;)
      local.get 15
      local.get 10
      i32.load
      i32.ne
      if  ;; label = @2
        local.get 4
        i32.const 8
        i32.store offset=12
        br 1 (;@1;)
      end
      local.get 2
      local.get 15
      i32.store16 offset=8
      local.get 12
      i32.extend16_s
      local.tee 3
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 4
        i32.const 8
        i32.store offset=12
        br 1 (;@1;)
      end
      local.get 2
      local.get 13
      i32.const 4
      i32.const 0
      local.get 12
      i32.const 0
      local.get 4
      i32.const 12
      i32.add
      call $fn_365
      i32.store offset=16
      local.get 4
      i32.load offset=12
      br_if 0 (;@1;)
      local.get 2
      local.get 12
      i32.store offset=12
      local.get 12
      local.get 15
      i32.mul
      local.tee 5
      i32.const 715827883
      i32.ge_u
      if  ;; label = @2
        local.get 4
        i32.const 8
        i32.store offset=12
        br 1 (;@1;)
      end
      local.get 4
      local.get 7
      local.get 5
      i32.const 6
      i32.mul
      call $fn_453
      local.tee 5
      i32.store offset=12
      local.get 5
      if  ;; label = @2
        local.get 4
        i32.const 8
        i32.store offset=12
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 7
          i32.load offset=32
          local.set 3
          loop  ;; label = @4
            local.get 13
            i32.const 12
            i32.const 0
            local.get 15
            i32.const 0
            local.get 4
            i32.const 12
            i32.add
            call $fn_365
            local.set 11
            local.get 2
            i32.load offset=16
            local.get 16
            i32.const 2
            i32.shl
            i32.add
            local.get 11
            i32.store
            local.get 4
            i32.load offset=12
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 2
              i32.load16_u offset=8
              local.tee 10
              i32.eqz
              br_if 0 (;@5;)
              i32.const 0
              local.set 9
              block  ;; label = @6
                local.get 10
                i32.const 4
                i32.lt_u
                br_if 0 (;@6;)
                local.get 3
                local.get 10
                i32.const 6
                i32.mul
                i32.add
                local.get 11
                i32.gt_u
                if  ;; label = @7
                  local.get 3
                  local.get 11
                  local.get 10
                  i32.const 12
                  i32.mul
                  i32.add
                  i32.lt_u
                  br_if 1 (;@6;)
                end
                local.get 3
                local.get 10
                i32.const 65532
                i32.and
                local.tee 9
                i32.const 6
                i32.mul
                i32.add
                i32.const 0
                local.set 5
                loop  ;; label = @7
                  local.get 11
                  local.get 5
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 14
                  local.get 3
                  local.get 5
                  i32.const 6
                  i32.mul
                  i32.add
                  local.tee 17
                  v128.load align=1
                  local.tee 19
                  local.get 17
                  v128.load64_zero offset=16 align=1
                  local.tee 20
                  i8x16.shuffle 0 0 6 0 12 0 18 0 0 0 0 0 0 0 0 0
                  i32.const 8
                  i16x8.shl
                  local.tee 23
                  local.get 19
                  local.get 20
                  i8x16.shuffle 1 7 13 19 0 0 0 0 0 0 0 0 0 0 0 0
                  i16x8.extend_low_i8x16_u
                  v128.or
                  local.tee 24
                  i32x4.extend_low_i16x8_s
                  i32.const 2
                  i32x4.shl
                  local.tee 21
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  local.get 19
                  local.get 20
                  i8x16.shuffle 2 0 8 0 14 0 20 0 0 0 0 0 0 0 0 0
                  i32.const 8
                  i16x8.shl
                  local.get 19
                  local.get 20
                  i8x16.shuffle 3 9 15 21 0 0 0 0 0 0 0 0 0 0 0 0
                  i16x8.extend_low_i8x16_u
                  v128.or
                  local.tee 22
                  i32x4.extend_low_i16x8_s
                  i32.const 2
                  i32x4.shl
                  local.get 23
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  i16x8.lt_s
                  local.get 19
                  local.get 20
                  i8x16.shuffle 4 0 10 0 16 0 22 0 0 0 0 0 0 0 0 0
                  i32.const 8
                  i16x8.shl
                  local.get 19
                  local.get 20
                  i8x16.shuffle 5 11 17 23 0 0 0 0 0 0 0 0 0 0 0 0
                  i16x8.extend_low_i8x16_u
                  v128.or
                  local.tee 19
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  i16x8.gt_s
                  v128.and
                  local.get 24
                  local.get 22
                  i16x8.gt_s
                  v128.or
                  local.get 22
                  local.get 19
                  i16x8.gt_s
                  v128.or
                  i32x4.extend_low_i16x8_s
                  v128.bitselect
                  local.tee 20
                  i8x16.shuffle 0 1 2 3 12 13 14 15 28 29 30 31 0 1 2 3
                  local.get 19
                  i32x4.extend_low_i16x8_s
                  i32.const 2
                  i32x4.shl
                  local.tee 19
                  i8x16.shuffle 24 25 26 27 4 5 6 7 8 9 10 11 28 29 30 31
                  v128.store offset=32 align=4
                  local.get 14
                  local.get 21
                  local.get 20
                  i8x16.shuffle 20 21 22 23 0 1 2 3 8 9 10 11 24 25 26 27
                  local.get 19
                  i8x16.shuffle 0 1 2 3 20 21 22 23 8 9 10 11 12 13 14 15
                  v128.store offset=16 align=4
                  local.get 14
                  local.get 21
                  local.get 20
                  i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 4 5 6 7
                  local.get 19
                  i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 12 13 14 15
                  v128.store align=4
                  local.get 5
                  i32.const 4
                  i32.add
                  local.tee 5
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.set 3
                local.get 9
                local.get 10
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                local.get 3
                i32.load16_u offset=2 align=1
                local.set 5
                local.get 3
                i32.load16_u offset=4 align=1
                local.set 6
                local.get 11
                local.get 9
                i32.const 12
                i32.mul
                i32.add
                local.tee 14
                local.get 3
                i32.load8_u
                i32.const 8
                i32.shl
                local.tee 17
                local.get 3
                i32.load8_u offset=1
                i32.or
                i32.extend16_s
                local.tee 18
                i32.const 2
                i32.shl
                i32.store
                local.get 14
                local.get 6
                i32.const 8
                i32.shl
                local.get 6
                i32.const 65280
                i32.and
                i32.const 8
                i32.shr_u
                i32.or
                i32.extend16_s
                local.tee 6
                i32.const 2
                i32.shl
                i32.store offset=8
                local.get 14
                local.get 5
                i32.const 8
                i32.shl
                local.get 5
                i32.const 65280
                i32.and
                i32.const 8
                i32.shr_u
                i32.or
                i32.extend16_s
                local.tee 5
                i32.const 2
                i32.shl
                i32.const 0
                local.get 5
                local.get 6
                i32.le_s
                select
                i32.const 0
                local.get 5
                local.get 18
                i32.ge_s
                select
                local.tee 5
                i32.const 0
                local.get 6
                i32.const 0
                i32.le_s
                select
                local.get 5
                local.get 17
                i32.extend16_s
                i32.const 0
                i32.lt_s
                select
                i32.store offset=4
                local.get 3
                i32.const 6
                i32.add
                local.set 3
                local.get 9
                i32.const 1
                i32.add
                local.tee 9
                local.get 10
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 16
            i32.const 1
            i32.add
            local.tee 16
            local.get 12
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 7
        call $fn_379
        local.get 2
        local.get 13
        i32.const 20
        i32.const 0
        local.get 8
        i32.const 0
        local.get 4
        i32.const 12
        i32.add
        call $fn_365
        i32.store offset=4
        local.get 4
        i32.load offset=12
        br_if 1 (;@1;)
        local.get 2
        local.get 8
        i32.store
        i32.const 1
        local.get 8
        local.get 8
        i32.const 1
        i32.le_u
        select
        local.set 11
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 2
          i32.load offset=4
          local.get 4
          local.get 7
          local.get 0
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 1
          i32.add
          call $fn_312
          local.tee 3
          i32.store offset=12
          local.get 3
          br_if 2 (;@1;)
          local.get 7
          local.get 4
          i32.const 12
          i32.add
          local.tee 3
          call $fn_332
          local.set 10
          local.get 4
          i32.load offset=12
          br_if 2 (;@1;)
          local.get 7
          local.get 3
          call $fn_332
          local.set 9
          local.get 4
          i32.load offset=12
          br_if 2 (;@1;)
          local.get 7
          local.get 3
          call $fn_332
          local.set 8
          local.get 4
          i32.load offset=12
          br_if 2 (;@1;)
          local.get 8
          local.get 9
          i32.const 32767
          i32.and
          local.tee 12
          i32.lt_u
          if  ;; label = @4
            local.get 4
            i32.const 8
            i32.store offset=12
            br 3 (;@1;)
          end
          local.get 8
          local.get 2
          i32.load offset=12
          i32.gt_u
          if  ;; label = @4
            local.get 4
            i32.const 8
            i32.store offset=12
            br 3 (;@1;)
          end
          local.get 6
          i32.const 20
          i32.mul
          i32.add
          local.tee 5
          local.get 13
          i32.const 4
          i32.const 0
          local.get 8
          i32.const 0
          local.get 4
          i32.const 12
          i32.add
          call $fn_365
          i32.store offset=8
          local.get 4
          i32.load offset=12
          br_if 2 (;@1;)
          local.get 5
          local.get 9
          i32.const 15
          i32.shr_u
          local.tee 15
          i32.store8 offset=18
          local.get 5
          local.get 12
          i32.store16 offset=16
          local.get 5
          local.get 8
          i32.store offset=4
          local.get 4
          local.get 7
          local.get 8
          i32.const 1
          i32.shl
          call $fn_453
          local.tee 3
          i32.store offset=12
          local.get 3
          if  ;; label = @4
            local.get 4
            i32.const 8
            i32.store offset=12
            br 3 (;@1;)
          end
          local.get 5
          i32.load offset=4
          if  ;; label = @4
            local.get 5
            i32.load offset=8
            local.set 16
            local.get 7
            i32.load offset=32
            local.set 3
            i32.const 0
            local.set 9
            loop  ;; label = @5
              local.get 16
              local.get 9
              i32.const 2
              i32.shl
              i32.add
              local.get 3
              i32.load8_u offset=1
              local.get 3
              i32.load8_u
              i32.const 8
              i32.shl
              i32.or
              local.tee 14
              i32.store
              local.get 2
              i32.load offset=12
              local.get 14
              i32.le_u
              if  ;; label = @6
                local.get 7
                call $fn_379
                local.get 4
                i32.const 8
                i32.store offset=12
                br 5 (;@1;)
              end
              local.get 3
              i32.const 2
              i32.add
              local.set 3
              local.get 9
              i32.const 1
              i32.add
              local.tee 9
              local.get 5
              i32.load offset=4
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 7
          call $fn_379
          local.get 5
          local.get 13
          local.get 8
          local.get 12
          i32.add
          local.get 15
          i32.shl
          local.tee 3
          i32.const 0
          local.get 10
          i32.const 0
          local.get 4
          i32.const 12
          i32.add
          call $fn_276
          local.tee 8
          i32.store offset=12
          local.get 4
          i32.load offset=12
          br_if 2 (;@1;)
          local.get 4
          local.get 7
          local.get 8
          local.get 3
          local.get 10
          i32.mul
          call $fn_760
          local.tee 3
          i32.store offset=12
          local.get 3
          if  ;; label = @4
            local.get 4
            i32.const 8
            i32.store offset=12
            br 3 (;@1;)
          end
          local.get 5
          local.get 10
          i32.store
          local.get 6
          i32.const 1
          i32.add
          local.tee 6
          local.get 11
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 7
      call $fn_379
    end
    local.get 0
    if  ;; label = @1
      local.get 13
      local.get 0
      local.get 13
      i32.load offset=8
      call_indirect (type 2)
    end
    local.get 4
    i32.load offset=12
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2609
  ;; Public source: tt_set_mm_blend | third_party/externals/freetype/src/truetype/truetype.c | match: close
  (func $fn_2609 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.load offset=100
    local.set 20
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                block (result i32)  ;; label = @7
                  local.get 0
                  i32.load offset=776
                  local.tee 11
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.const 0
                    i32.store8 offset=773
                    local.get 1
                    i32.eqz
                    br_if 6 (;@2;)
                    loop  ;; label = @9
                      local.get 2
                      local.get 8
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        local.get 8
                        i32.const 1
                        i32.add
                        local.tee 8
                        i32.ne
                        br_if 1 (;@9;)
                        br 8 (;@2;)
                      end
                    end
                    local.get 0
                    i32.const 1
                    i32.store8 offset=773
                    local.get 5
                    local.get 0
                    i32.const 0
                    call $fn_1549
                    local.tee 6
                    i32.store offset=12
                    local.get 6
                    br_if 6 (;@2;)
                    local.get 0
                    i32.load offset=776
                    local.set 11
                  end
                  block  ;; label = @8
                    local.get 1
                    local.get 11
                    i32.load offset=12
                    local.tee 16
                    i32.load
                    local.tee 6
                    local.get 1
                    local.get 6
                    i32.lt_u
                    select
                    local.tee 8
                    i32.eqz
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 2
                      local.get 4
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      i32.const 65537
                      i32.sub
                      i32.const -131073
                      i32.ge_u
                      if  ;; label = @10
                        local.get 8
                        local.get 4
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.ne
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                    end
                    i32.const 6
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.load8_u offset=772
                  br_if 4 (;@3;)
                  local.get 11
                  i32.load offset=80
                  br_if 4 (;@3;)
                  local.get 0
                  i32.load offset=104
                  local.tee 9
                  i32.load offset=28
                  local.set 13
                  local.get 5
                  local.get 0
                  i32.const 1196835154
                  i32.const 1735811442
                  local.get 0
                  i32.load8_u offset=304
                  select
                  local.get 9
                  local.get 5
                  i32.const 40
                  i32.add
                  local.tee 1
                  local.get 0
                  i32.load offset=556
                  call_indirect (type 8)
                  local.tee 4
                  i32.store offset=44
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      i32.const 255
                      i32.and
                      i32.const 142
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        i32.load8_u offset=304
                        br_if 5 (;@5;)
                        local.get 5
                        local.get 0
                        i32.const 1196835154
                        local.get 9
                        local.get 1
                        local.get 0
                        i32.load offset=556
                        call_indirect (type 8)
                        local.tee 4
                        i32.store offset=44
                        local.get 4
                        br_if 6 (;@4;)
                        br 1 (;@9;)
                      end
                      local.get 4
                      br_if 5 (;@4;)
                      local.get 0
                      i32.load8_u offset=304
                      br_if 0 (;@9;)
                      i32.const 20
                      local.set 6
                      i32.const 1
                      local.set 7
                      i32.const 0
                      br 1 (;@8;)
                    end
                    i32.const 21
                    local.set 6
                    i32.const 1
                  end
                  local.set 10
                  block  ;; label = @8
                    local.get 5
                    i32.load offset=40
                    local.get 6
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 9
                    i32.load offset=8
                    local.set 15
                    local.get 5
                    local.get 9
                    i32.const 157504
                    local.get 5
                    i32.const 16
                    i32.add
                    call $fn_609
                    local.tee 4
                    i32.store offset=44
                    local.get 4
                    br_if 4 (;@4;)
                    block  ;; label = @9
                      local.get 7
                      i32.eqz
                      if  ;; label = @10
                        local.get 5
                        local.get 9
                        local.get 5
                        i32.const 44
                        i32.add
                        call $fn_5701
                        i32.store offset=28
                        local.get 5
                        i32.load offset=44
                        local.tee 4
                        i32.eqz
                        br_if 1 (;@9;)
                        br 6 (;@4;)
                      end
                      local.get 9
                      local.get 5
                      i32.const 44
                      i32.add
                      call $fn_332
                      local.set 1
                      local.get 5
                      i32.load offset=44
                      local.tee 4
                      br_if 5 (;@4;)
                      local.get 5
                      local.get 1
                      i32.store offset=28
                    end
                    local.get 5
                    local.get 9
                    local.get 5
                    i32.const 44
                    i32.add
                    local.tee 1
                    call $fn_332
                    i32.store16 offset=32
                    local.get 5
                    i32.load offset=44
                    local.tee 4
                    br_if 4 (;@4;)
                    local.get 5
                    local.get 9
                    local.get 1
                    call $fn_496
                    local.tee 7
                    i32.store offset=36
                    local.get 5
                    i32.load offset=44
                    local.tee 4
                    br_if 4 (;@4;)
                    local.get 5
                    i32.load offset=16
                    i32.const 65536
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 11
                    local.get 10
                    i32.store8 offset=76
                    local.get 5
                    i32.load16_u offset=20
                    local.tee 4
                    local.get 11
                    i32.load16_u
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load16_u offset=22
                    local.get 4
                    i32.mul
                    local.get 5
                    i32.load offset=40
                    local.tee 4
                    i32.const 1
                    i32.shr_u
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=28
                    i32.const 1
                    i32.add
                    i32.const 2
                    i32.const 1
                    local.get 5
                    i32.load8_u offset=32
                    i32.const 1
                    i32.and
                    select
                    i32.shl
                    local.tee 10
                    local.get 4
                    local.get 6
                    i32.sub
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 11
                    local.get 4
                    i32.store offset=84
                    local.get 5
                    local.get 9
                    local.get 10
                    call $fn_453
                    local.tee 4
                    i32.store offset=44
                    local.get 4
                    br_if 4 (;@4;)
                    local.get 9
                    i32.load offset=32
                    local.set 4
                    local.get 11
                    local.get 13
                    i32.const 4
                    i32.const 0
                    local.get 5
                    i32.load offset=28
                    i32.const 1
                    i32.add
                    i32.const 0
                    local.get 1
                    call $fn_276
                    local.tee 12
                    i32.store offset=80
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        i32.load offset=44
                        br_if 0 (;@10;)
                        local.get 7
                        local.get 15
                        i32.add
                        local.set 14
                        local.get 5
                        i32.load offset=40
                        local.get 15
                        i32.add
                        local.set 6
                        local.get 9
                        i32.load offset=36
                        local.get 9
                        i32.load offset=32
                        i32.sub
                        local.set 7
                        local.get 5
                        i32.load offset=28
                        local.set 1
                        block  ;; label = @11
                          local.get 5
                          i32.load8_u offset=32
                          i32.const 1
                          i32.and
                          if  ;; label = @12
                            local.get 1
                            i32.const 2
                            i32.shl
                            local.get 7
                            i32.le_u
                            if  ;; label = @13
                              i32.const 1
                              local.get 1
                              i32.const 1
                              i32.add
                              local.tee 1
                              local.get 1
                              i32.const 1
                              i32.le_u
                              select
                              local.set 17
                              i32.const 0
                              local.set 7
                              i32.const 0
                              local.set 10
                              loop  ;; label = @14
                                local.get 12
                                local.get 10
                                i32.const 2
                                i32.shl
                                i32.add
                                local.get 6
                                local.get 7
                                local.get 4
                                i32.load align=1
                                local.tee 1
                                i32.const 24
                                i32.shl
                                local.get 1
                                i32.const 65280
                                i32.and
                                i32.const 8
                                i32.shl
                                i32.or
                                local.get 1
                                i32.const 8
                                i32.shr_u
                                i32.const 65280
                                i32.and
                                local.get 1
                                i32.const 24
                                i32.shr_u
                                i32.or
                                i32.or
                                local.get 14
                                i32.add
                                local.tee 1
                                local.get 1
                                local.get 7
                                i32.lt_u
                                select
                                local.tee 7
                                local.get 6
                                local.get 7
                                i32.lt_u
                                select
                                i32.store
                                local.get 4
                                i32.const 4
                                i32.add
                                local.set 4
                                local.get 10
                                i32.const 1
                                i32.add
                                local.tee 10
                                local.get 17
                                i32.ne
                                br_if 0 (;@14;)
                              end
                              br 2 (;@11;)
                            end
                            local.get 5
                            i32.const 8
                            i32.store offset=44
                            br 6 (;@6;)
                          end
                          local.get 7
                          local.get 1
                          i32.const 1
                          i32.shl
                          i32.lt_u
                          br_if 2 (;@9;)
                          i32.const 1
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 1
                          local.get 1
                          i32.const 1
                          i32.le_u
                          select
                          local.tee 10
                          i32.const 1
                          i32.and
                          i32.const 0
                          local.set 7
                          block  ;; label = @12
                            local.get 1
                            i32.const 2
                            i32.lt_u
                            if  ;; label = @13
                              i32.const 0
                              local.set 1
                              br 1 (;@12;)
                            end
                            local.get 12
                            i32.const 4
                            i32.add
                            local.set 18
                            local.get 10
                            i32.const -2
                            i32.and
                            local.set 21
                            i32.const 0
                            local.set 1
                            i32.const 0
                            local.set 10
                            loop  ;; label = @13
                              local.get 12
                              local.get 1
                              i32.const 2
                              i32.shl
                              local.tee 19
                              i32.add
                              local.get 6
                              local.get 7
                              local.get 4
                              i32.load8_u offset=1
                              i32.const 1
                              i32.shl
                              local.get 4
                              i32.load8_u
                              i32.const 9
                              i32.shl
                              i32.or
                              local.get 14
                              i32.add
                              local.tee 22
                              local.get 7
                              local.get 22
                              i32.gt_u
                              select
                              local.tee 7
                              local.get 6
                              local.get 7
                              i32.lt_u
                              select
                              i32.store
                              local.get 18
                              local.get 19
                              i32.add
                              local.get 6
                              local.get 7
                              local.get 4
                              i32.load8_u offset=3
                              i32.const 1
                              i32.shl
                              local.get 4
                              i32.load8_u offset=2
                              i32.const 9
                              i32.shl
                              i32.or
                              local.get 14
                              i32.add
                              local.tee 19
                              local.get 7
                              local.get 19
                              i32.gt_u
                              select
                              local.tee 7
                              local.get 6
                              local.get 7
                              i32.lt_u
                              select
                              i32.store
                              local.get 1
                              i32.const 2
                              i32.add
                              local.set 1
                              local.get 4
                              i32.const 4
                              i32.add
                              local.set 4
                              local.get 10
                              i32.const 2
                              i32.add
                              local.tee 10
                              local.get 21
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 12
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.add
                          local.get 6
                          local.get 7
                          local.get 4
                          i32.load8_u offset=1
                          i32.const 1
                          i32.shl
                          local.get 4
                          i32.load8_u
                          i32.const 9
                          i32.shl
                          i32.or
                          local.get 14
                          i32.add
                          local.tee 1
                          local.get 1
                          local.get 7
                          i32.lt_u
                          select
                          local.tee 1
                          local.get 1
                          local.get 6
                          i32.gt_u
                          select
                          i32.store
                        end
                        local.get 11
                        local.get 5
                        i32.load offset=28
                        i32.store offset=72
                        local.get 9
                        call $fn_379
                        local.get 5
                        i32.load16_u offset=22
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 5
                        local.get 9
                        local.get 5
                        i32.load offset=24
                        local.get 15
                        i32.add
                        call $fn_312
                        local.tee 1
                        i32.store offset=44
                        local.get 1
                        br_if 4 (;@6;)
                        local.get 5
                        local.get 9
                        local.get 5
                        i32.load16_u offset=22
                        local.get 5
                        i32.load16_u offset=20
                        i32.mul
                        i32.const 1
                        i32.shl
                        call $fn_453
                        local.tee 1
                        i32.store offset=44
                        local.get 1
                        br_if 4 (;@6;)
                        local.get 9
                        i32.load offset=32
                        local.set 4
                        local.get 11
                        local.get 13
                        i32.const 4
                        i32.const 0
                        local.get 5
                        i32.load16_u offset=22
                        local.get 5
                        i32.load16_u offset=20
                        i32.mul
                        i32.const 0
                        local.get 5
                        i32.const 44
                        i32.add
                        call $fn_276
                        local.tee 15
                        i32.store offset=64
                        local.get 5
                        i32.load offset=44
                        br_if 0 (;@10;)
                        block  ;; label = @11
                          local.get 5
                          i32.load16_u offset=22
                          local.tee 17
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 5
                          i32.load16_u offset=20
                          local.tee 12
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 12
                          i32.const 1
                          i32.sub
                          local.set 21
                          local.get 12
                          i32.const 1
                          i32.and
                          local.set 19
                          local.get 12
                          i32.const 1
                          i32.shl
                          local.set 22
                          local.get 12
                          i32.const 65532
                          i32.and
                          local.tee 10
                          i32.const 1
                          i32.shl
                          local.set 23
                          local.get 15
                          local.get 12
                          local.get 17
                          i32.mul
                          i32.const 2
                          i32.shl
                          i32.add
                          local.set 24
                          i32.const 0
                          local.set 18
                          local.get 12
                          i32.const 4
                          i32.lt_u
                          local.set 25
                          loop  ;; label = @12
                            local.get 15
                            local.get 12
                            local.get 18
                            i32.mul
                            i32.const 2
                            i32.shl
                            i32.add
                            local.set 14
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 25
                                  br_if 0 (;@15;)
                                  local.get 4
                                  local.get 24
                                  i32.lt_u
                                  local.get 4
                                  local.get 22
                                  i32.add
                                  local.get 15
                                  i32.gt_u
                                  i32.and
                                  br_if 0 (;@15;)
                                  local.get 4
                                  local.get 23
                                  i32.add
                                  local.set 1
                                  i32.const 0
                                  local.set 6
                                  loop  ;; label = @16
                                    local.get 14
                                    local.get 6
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    local.get 4
                                    local.get 6
                                    i32.const 1
                                    i32.shl
                                    i32.add
                                    v128.load64_zero align=1
                                    local.tee 27
                                    i32.const 8
                                    i16x8.shl
                                    local.get 27
                                    local.get 27
                                    i8x16.shuffle 1 3 5 7 0 0 0 0 0 0 0 0 0 0 0 0
                                    i16x8.extend_low_i8x16_u
                                    v128.or
                                    i32x4.extend_low_i16x8_s
                                    i32.const 2
                                    i32x4.shl
                                    v128.store align=4
                                    local.get 6
                                    i32.const 4
                                    i32.add
                                    local.tee 6
                                    local.get 10
                                    i32.ne
                                    br_if 0 (;@16;)
                                  end
                                  local.get 1
                                  local.set 4
                                  local.get 10
                                  local.tee 7
                                  local.get 12
                                  i32.eq
                                  br_if 2 (;@13;)
                                  br 1 (;@14;)
                                end
                                i32.const 0
                                local.set 7
                                local.get 4
                                local.set 1
                              end
                              block (result i32)  ;; label = @14
                                local.get 19
                                i32.eqz
                                if  ;; label = @15
                                  local.get 7
                                  local.set 6
                                  local.get 1
                                  br 1 (;@14;)
                                end
                                local.get 14
                                local.get 7
                                i32.const 2
                                i32.shl
                                i32.add
                                local.get 1
                                i32.load16_u align=1
                                local.tee 4
                                i32.const 8
                                i32.shl
                                local.get 4
                                i32.const 8
                                i32.shr_u
                                i32.or
                                i32.extend16_s
                                i32.const 2
                                i32.shl
                                i32.store
                                local.get 7
                                i32.const 1
                                i32.or
                                local.set 6
                                local.get 1
                                i32.const 2
                                i32.add
                              end
                              local.set 4
                              local.get 7
                              local.get 21
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 14
                              i32.const 4
                              i32.add
                              local.set 1
                              loop  ;; label = @14
                                local.get 14
                                local.get 6
                                i32.const 2
                                i32.shl
                                local.tee 7
                                i32.add
                                local.get 4
                                i32.load16_u align=1
                                local.tee 26
                                i32.const 8
                                i32.shl
                                local.get 26
                                i32.const 8
                                i32.shr_u
                                i32.or
                                i32.extend16_s
                                i32.const 2
                                i32.shl
                                i32.store
                                local.get 1
                                local.get 7
                                i32.add
                                local.get 4
                                i32.load16_u offset=2 align=1
                                local.tee 7
                                i32.const 8
                                i32.shl
                                local.get 7
                                i32.const 8
                                i32.shr_u
                                i32.or
                                i32.extend16_s
                                i32.const 2
                                i32.shl
                                i32.store
                                local.get 4
                                i32.const 4
                                i32.add
                                local.set 4
                                local.get 6
                                i32.const 2
                                i32.add
                                local.tee 6
                                local.get 12
                                i32.ne
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 18
                            i32.const 1
                            i32.add
                            local.tee 18
                            local.get 17
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 11
                        local.get 13
                        i32.const 4
                        i32.const 0
                        local.get 17
                        i32.const 0
                        local.get 5
                        i32.const 44
                        i32.add
                        call $fn_365
                        i32.store offset=68
                        local.get 5
                        i32.load offset=44
                        br_if 0 (;@10;)
                        local.get 11
                        i32.const 4096
                        local.get 5
                        i32.load16_u offset=22
                        local.tee 1
                        local.get 1
                        i32.const 4096
                        i32.ge_u
                        select
                        i32.store offset=60
                        local.get 9
                        call $fn_379
                        br 5 (;@5;)
                      end
                      local.get 9
                      call $fn_379
                      br 3 (;@6;)
                    end
                    local.get 5
                    i32.const 8
                    i32.store offset=44
                    br 2 (;@6;)
                  end
                  i32.const 8
                end
                i32.store offset=12
                br 4 (;@2;)
              end
              local.get 11
              i32.load offset=80
              local.tee 1
              if  ;; label = @6
                local.get 13
                local.get 1
                local.get 13
                i32.load offset=8
                call_indirect (type 2)
              end
              local.get 11
              i32.const 0
              i32.store offset=72
              local.get 11
              i32.const 0
              i32.store offset=80
            end
            local.get 5
            i32.load offset=44
            local.set 4
          end
          local.get 5
          local.get 4
          i32.store offset=12
          local.get 4
          i32.const 142
          i32.ne
          i32.const 0
          local.get 4
          select
          br_if 1 (;@2;)
          local.get 5
          i32.const 0
          i32.store offset=12
        end
        local.get 11
        i32.load offset=4
        local.tee 17
        i32.eqz
        if  ;; label = @3
          local.get 11
          local.get 20
          i32.const 4
          i32.const 0
          local.get 16
          i32.load
          i32.const 0
          local.get 5
          i32.const 12
          i32.add
          call $fn_365
          i32.store offset=4
          local.get 5
          i32.load offset=12
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 11
                  i32.load offset=8
                  local.tee 12
                  if  ;; label = @8
                    local.get 8
                    if  ;; label = @9
                      i32.const 0
                      local.set 4
                      loop  ;; label = @10
                        i32.const 2
                        local.set 10
                        local.get 12
                        local.get 4
                        i32.const 2
                        i32.shl
                        local.tee 1
                        i32.add
                        i32.load
                        local.get 1
                        local.get 2
                        i32.add
                        i32.load
                        i32.ne
                        br_if 6 (;@4;)
                        local.get 4
                        i32.const 1
                        i32.add
                        local.tee 4
                        local.get 8
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 16
                    i32.load
                    local.set 13
                    local.get 0
                    i32.load offset=4
                    local.tee 1
                    i32.const 2147418112
                    i32.and
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 8
                    local.get 13
                    i32.lt_u
                    br_if 1 (;@7;)
                    i32.const -1
                    br 7 (;@1;)
                  end
                  local.get 11
                  local.get 20
                  i32.const 4
                  i32.const 0
                  local.get 16
                  i32.load
                  i32.const 0
                  local.get 5
                  i32.const 12
                  i32.add
                  call $fn_365
                  local.tee 12
                  i32.store offset=8
                  local.get 5
                  i32.load offset=12
                  br_if 5 (;@2;)
                  local.get 16
                  i32.load
                  local.set 1
                  i32.const 1
                  local.set 10
                  br 4 (;@3;)
                end
                local.get 8
                i32.const 2
                i32.shl
                local.tee 4
                local.get 11
                i32.load offset=20
                local.get 13
                local.get 1
                i32.const 16
                i32.shr_u
                i32.const 1
                i32.sub
                i32.mul
                i32.const 2
                i32.shl
                i32.add
                i32.add
                local.set 10
                local.get 4
                local.get 12
                i32.add
                local.set 9
                i32.const 0
                local.set 1
                block  ;; label = @7
                  local.get 13
                  local.get 8
                  i32.sub
                  local.tee 15
                  i32.const 4
                  i32.lt_u
                  if  ;; label = @8
                    local.get 10
                    local.set 4
                    local.get 9
                    local.set 6
                    local.get 8
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 8
                  local.get 15
                  i32.const -4
                  i32.and
                  local.tee 14
                  i32.add
                  local.set 7
                  local.get 9
                  local.get 14
                  i32.const 2
                  i32.shl
                  local.tee 1
                  i32.add
                  local.set 6
                  local.get 1
                  local.get 10
                  i32.add
                  local.set 4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  local.set 27
                  i32.const 0
                  local.set 1
                  loop  ;; label = @8
                    local.get 27
                    local.get 9
                    local.get 1
                    i32.const 2
                    i32.shl
                    local.tee 18
                    i32.add
                    v128.load align=4
                    local.get 10
                    local.get 18
                    i32.add
                    v128.load align=4
                    i32x4.ne
                    v128.or
                    local.set 27
                    local.get 1
                    i32.const 4
                    i32.add
                    local.tee 1
                    local.get 14
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 27
                  i32.const 31
                  i32x4.shl
                  i32.const 31
                  i32x4.shr_s
                  v128.any_true
                  local.set 1
                  local.get 14
                  local.get 15
                  i32.eq
                  br_if 2 (;@5;)
                end
                loop  ;; label = @7
                  i32.const 1
                  local.get 1
                  local.get 6
                  i32.load
                  local.get 4
                  i32.load
                  i32.ne
                  select
                  local.set 1
                  local.get 6
                  i32.const 4
                  i32.add
                  local.set 6
                  local.get 4
                  i32.const 4
                  i32.add
                  local.set 4
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  local.get 13
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              i32.const -1
              local.get 8
              local.get 13
              i32.ge_u
              br_if 4 (;@1;)
              drop
              local.get 12
              local.get 8
              i32.const 2
              i32.shl
              i32.add
              local.set 7
              i32.const 0
              local.set 1
              block  ;; label = @6
                local.get 13
                local.get 8
                i32.sub
                local.tee 9
                i32.const 4
                i32.lt_u
                if  ;; label = @7
                  local.get 7
                  local.set 4
                  local.get 8
                  local.set 6
                  br 1 (;@6;)
                end
                local.get 8
                local.get 9
                i32.const -4
                i32.and
                local.tee 10
                i32.add
                local.set 6
                local.get 7
                local.get 10
                i32.const 2
                i32.shl
                i32.add
                local.set 4
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.set 27
                loop  ;; label = @7
                  local.get 27
                  local.get 7
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  v128.load align=4
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  i32x4.ne
                  v128.or
                  local.set 27
                  local.get 1
                  i32.const 4
                  i32.add
                  local.tee 1
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 27
                i32.const 31
                i32x4.shl
                i32.const 31
                i32x4.shr_s
                v128.any_true
                local.set 1
                local.get 9
                local.get 10
                i32.eq
                br_if 1 (;@5;)
              end
              loop  ;; label = @6
                i32.const 1
                local.get 1
                local.get 4
                i32.load
                select
                local.set 1
                local.get 4
                i32.const 4
                i32.add
                local.set 4
                local.get 6
                i32.const 1
                i32.add
                local.tee 6
                local.get 13
                i32.ne
                br_if 0 (;@6;)
              end
            end
            i32.const 0
            local.set 10
            local.get 8
            local.set 4
            local.get 1
            i32.const 255
            i32.and
            br_if 0 (;@4;)
            i32.const -1
            br 3 (;@1;)
          end
          local.get 4
          local.get 16
          i32.load
          local.tee 1
          i32.ge_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 12
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          i32.const 2
          local.set 10
        end
        local.get 11
        local.get 1
        i32.store
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.const 2
          i32.shl
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 12
          local.get 2
          local.get 1
          memory.copy
        end
        block  ;; label = @3
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 11
          i32.load offset=4
          local.set 7
          local.get 17
          i32.eqz
          if  ;; label = @4
            local.get 11
            i32.load
            local.set 8
          end
          block  ;; label = @4
            local.get 8
            local.get 0
            i32.load offset=776
            local.tee 9
            i32.load
            local.tee 13
            local.get 8
            local.get 13
            i32.lt_u
            select
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 11
            i32.load offset=8
            local.set 2
            i32.const 0
            local.set 12
            i32.const 0
            local.set 6
            block  ;; label = @5
              local.get 1
              i32.const 4
              i32.lt_u
              br_if 0 (;@5;)
              local.get 7
              local.get 2
              i32.sub
              i32.const 16
              i32.lt_u
              br_if 0 (;@5;)
              local.get 1
              i32.const -4
              i32.and
              local.set 6
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 7
                local.get 4
                i32.const 2
                i32.shl
                local.tee 3
                i32.add
                local.get 2
                local.get 3
                i32.add
                v128.load align=4
                v128.store align=4
                local.get 4
                i32.const 4
                i32.add
                local.tee 4
                local.get 6
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 1
              local.get 6
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 6
            local.set 4
            local.get 1
            i32.const 3
            i32.and
            local.tee 3
            if  ;; label = @5
              loop  ;; label = @6
                local.get 7
                local.get 4
                i32.const 2
                i32.shl
                local.tee 16
                i32.add
                local.get 2
                local.get 16
                i32.add
                i32.load
                i32.store
                local.get 4
                i32.const 1
                i32.add
                local.set 4
                local.get 12
                i32.const 1
                i32.add
                local.tee 12
                local.get 3
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 6
            local.get 1
            i32.sub
            i32.const -3
            i32.ge_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 7
              local.get 4
              i32.const 2
              i32.shl
              local.tee 3
              i32.add
              local.get 2
              local.get 3
              i32.add
              i32.load
              i32.store
              local.get 7
              local.get 3
              i32.const 4
              i32.add
              local.tee 6
              i32.add
              local.get 2
              local.get 6
              i32.add
              i32.load
              i32.store
              local.get 7
              local.get 3
              i32.const 8
              i32.add
              local.tee 6
              i32.add
              local.get 2
              local.get 6
              i32.add
              i32.load
              i32.store
              local.get 7
              local.get 3
              i32.const 12
              i32.add
              local.tee 3
              i32.add
              local.get 2
              local.get 3
              i32.add
              i32.load
              i32.store
              local.get 4
              i32.const 4
              i32.add
              local.tee 4
              local.get 1
              i32.ne
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            local.get 8
            local.get 13
            i32.le_u
            br_if 0 (;@4;)
            local.get 8
            local.get 1
            i32.sub
            i32.const 2
            i32.shl
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.const 0
            local.get 2
            memory.fill
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 9
              i32.load offset=28
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 2
              i32.load
              local.tee 2
              i32.eqz
              br_if 0 (;@5;)
              i32.const 0
              local.set 3
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.load16_u
                  local.tee 12
                  i32.const 2
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  local.tee 13
                  i32.load
                  local.set 6
                  local.get 2
                  i32.load offset=4
                  local.set 8
                  i32.const 1
                  local.set 4
                  loop  ;; label = @8
                    local.get 8
                    local.get 4
                    i32.const 3
                    i32.shl
                    local.tee 16
                    i32.add
                    local.tee 14
                    i32.load offset=4
                    local.tee 15
                    local.get 6
                    i32.gt_s
                    if  ;; label = @9
                      local.get 13
                      local.get 6
                      local.get 8
                      local.get 16
                      i32.const 8
                      i32.sub
                      local.tee 4
                      i32.add
                      local.tee 6
                      i32.load offset=4
                      local.tee 8
                      i32.sub
                      local.get 14
                      i32.load
                      local.get 6
                      i32.load
                      i32.sub
                      local.get 15
                      local.get 8
                      i32.sub
                      call $fn_400
                      local.get 2
                      i32.load offset=4
                      local.get 4
                      i32.add
                      i32.load
                      i32.add
                      i32.store
                      br 2 (;@7;)
                    end
                    local.get 4
                    i32.const 1
                    i32.add
                    local.tee 4
                    local.get 12
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 2
                i32.const 8
                i32.add
                local.set 2
                local.get 3
                i32.const 1
                i32.add
                local.tee 3
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 9
          i32.load offset=12
          i32.load offset=12
          local.set 4
          i32.const 0
          local.set 8
          loop  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 7
              local.get 8
              i32.const 2
              i32.shl
              i32.add
              local.tee 6
              i32.load
              local.tee 2
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 4
                i32.load offset=8
                local.tee 3
                local.get 3
                local.get 4
                i32.load offset=4
                i32.sub
                i64.extend_i32_s
                local.get 2
                i64.extend_i32_s
                i64.mul
                local.tee 28
                local.get 28
                i64.const 63
                i64.shr_s
                i64.add
                i64.const 32768
                i64.add
                i64.const 16
                i64.shr_u
                i32.wrap_i64
                i32.add
                br 1 (;@5;)
              end
              local.get 4
              i32.load offset=8
              local.tee 3
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 3
              local.get 4
              i32.load offset=12
              local.get 3
              i32.sub
              i64.extend_i32_s
              local.get 2
              i64.extend_i32_u
              i64.mul
              local.tee 28
              local.get 28
              i64.const 63
              i64.shr_s
              i64.add
              i64.const 32768
              i64.add
              i64.const 16
              i64.shr_u
              i32.wrap_i64
              i32.add
            end
            local.set 2
            local.get 6
            local.get 2
            i32.store
            local.get 4
            i32.const 24
            i32.add
            local.set 4
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        i32.const 0
        local.set 4
        local.get 0
        i32.const 0
        i32.store8 offset=773
        block  ;; label = @3
          local.get 11
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 11
          i32.load offset=8
          local.set 2
          loop  ;; label = @4
            local.get 2
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              i32.ne
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 0
          i32.const 1
          i32.store8 offset=773
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=748
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 10
                i32.const 1
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 3 (;@3;)
              end
              local.get 1
              if  ;; label = @6
                local.get 20
                local.get 1
                local.get 20
                i32.load offset=8
                call_indirect (type 2)
              end
              local.get 0
              i32.const 0
              i32.store offset=748
              local.get 0
              local.get 0
              i32.load offset=104
              call $fn_5674
              br 1 (;@4;)
            end
            local.get 0
            local.get 0
            i32.load offset=104
            call $fn_5664
          end
          i32.store offset=12
        end
        local.get 11
        i32.load offset=60
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 11
        i32.load offset=68
        local.set 1
        i32.const 0
        local.set 4
        local.get 0
        i32.const 4
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.const -4
          i32.and
          local.set 4
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 1
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            v128.const i32x4 0xfffe0000 0xfffe0000 0xfffe0000 0xfffe0000
            v128.store align=4
            local.get 2
            i32.const 4
            i32.add
            local.tee 2
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          local.get 4
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.const -131072
          i32.store
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.load offset=12
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 2610
  ;; Public source: af_cjk_compute_stem_width | third_party/externals/freetype/src/autofit/autofit.c | match: exact
  (func $fn_2610 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 4
    i32.and
    if (result i32)  ;; label = @1
      local.get 1
      local.get 2
      i32.const 452
      i32.mul
      i32.add
      i32.const 48
      i32.add
      local.set 5
      local.get 3
      local.get 3
      i32.const 31
      i32.shr_s
      local.tee 1
      i32.xor
      local.get 1
      i32.sub
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 0
              i32.const 2
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 0
            i32.const 1
            i32.and
            br_if 1 (;@3;)
          end
          block  ;; label = @4
            local.get 5
            i32.load offset=8
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 5
            i32.load offset=16
            local.tee 0
            i32.sub
            local.tee 2
            local.get 2
            i32.const 31
            i32.shr_s
            local.tee 2
            i32.xor
            local.get 2
            i32.sub
            i32.const 39
            i32.gt_u
            br_if 0 (;@4;)
            i32.const 48
            local.get 0
            local.get 0
            i32.const 48
            i32.le_s
            select
            local.set 1
            br 2 (;@2;)
          end
          local.get 1
          i32.const 53
          i32.le_u
          if  ;; label = @4
            i32.const 54
            local.get 1
            i32.sub
            i32.const 1
            i32.shr_u
            local.get 1
            i32.add
            local.set 1
            br 2 (;@2;)
          end
          local.get 1
          i32.const 191
          i32.gt_u
          br_if 1 (;@2;)
          local.get 1
          i32.const 63
          i32.and
          local.tee 0
          i32.const 10
          i32.lt_u
          br_if 1 (;@2;)
          local.get 1
          i32.const 192
          i32.and
          local.set 2
          local.get 0
          i32.const 21
          i32.le_u
          if  ;; label = @4
            local.get 2
            i32.const 10
            i32.or
            local.set 1
            br 2 (;@2;)
          end
          local.get 2
          i32.const 54
          i32.or
          local.get 1
          local.get 0
          i32.const 42
          i32.sub
          i32.const 12
          i32.lt_u
          select
          local.set 1
          br 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.load offset=8
                  local.tee 4
                  if  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.and
                    local.set 12
                    local.get 5
                    i32.const 16
                    i32.add
                    local.set 9
                    local.get 4
                    i32.const 1
                    i32.ne
                    br_if 1 (;@7;)
                    i32.const 98
                    local.set 4
                    local.get 1
                    local.set 5
                    i32.const 0
                    br 2 (;@6;)
                  end
                  local.get 1
                  i32.const 32
                  i32.add
                  i32.const 2147483584
                  i32.and
                  local.set 4
                  local.get 1
                  local.set 5
                  br 2 (;@5;)
                end
                local.get 9
                i32.const 12
                i32.add
                local.set 13
                local.get 4
                i32.const -2
                i32.and
                local.set 14
                i32.const 98
                local.set 4
                local.get 1
                local.set 5
                loop  ;; label = @7
                  local.get 1
                  local.get 13
                  local.get 6
                  i32.const 12
                  i32.mul
                  local.tee 10
                  i32.add
                  i32.load
                  local.tee 15
                  i32.sub
                  local.tee 7
                  local.get 7
                  i32.const 31
                  i32.shr_s
                  local.tee 7
                  i32.xor
                  local.get 7
                  i32.sub
                  local.tee 7
                  local.get 1
                  local.get 9
                  local.get 10
                  i32.add
                  i32.load
                  local.tee 10
                  i32.sub
                  local.tee 8
                  local.get 8
                  i32.const 31
                  i32.shr_s
                  local.tee 8
                  i32.xor
                  local.get 8
                  i32.sub
                  local.tee 8
                  local.get 4
                  local.get 4
                  local.get 8
                  i32.gt_u
                  local.tee 8
                  select
                  local.tee 4
                  local.get 4
                  local.get 7
                  i32.gt_u
                  local.tee 7
                  select
                  local.set 4
                  local.get 15
                  local.get 10
                  local.get 5
                  local.get 8
                  select
                  local.get 7
                  select
                  local.set 5
                  local.get 6
                  i32.const 2
                  i32.add
                  local.set 6
                  local.get 11
                  i32.const 2
                  i32.add
                  local.tee 11
                  local.get 14
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 6
                i32.const 12
                i32.mul
              end
              local.set 6
              local.get 12
              if  ;; label = @6
                local.get 6
                local.get 9
                i32.add
                i32.load
                local.tee 6
                local.get 5
                local.get 1
                local.get 6
                i32.sub
                local.tee 5
                local.get 5
                i32.const 31
                i32.shr_s
                local.tee 5
                i32.xor
                local.get 5
                i32.sub
                local.get 4
                i32.lt_u
                select
                local.set 5
              end
              local.get 5
              i32.const 32
              i32.add
              i32.const -64
              i32.and
              local.set 4
              local.get 1
              local.get 5
              i32.lt_s
              br_if 1 (;@4;)
            end
            local.get 5
            local.get 1
            local.get 1
            local.get 4
            i32.const 48
            i32.or
            i32.lt_s
            select
            br 1 (;@3;)
          end
          local.get 5
          local.get 1
          local.get 1
          local.get 4
          i32.const 48
          i32.sub
          i32.gt_s
          select
        end
        local.set 4
        local.get 2
        if  ;; label = @3
          i32.const 64
          local.set 1
          local.get 4
          i32.const 64
          i32.lt_s
          br_if 1 (;@2;)
          local.get 4
          i32.const 16
          i32.add
          i32.const 2147483584
          i32.and
          local.set 1
          br 1 (;@2;)
        end
        local.get 0
        i32.const 8
        i32.and
        if  ;; label = @3
          i32.const 64
          local.set 1
          local.get 4
          i32.const 64
          i32.lt_s
          br_if 1 (;@2;)
          local.get 4
          i32.const 32
          i32.add
          i32.const 2147483584
          i32.and
          local.set 1
          br 1 (;@2;)
        end
        local.get 4
        i32.const 47
        i32.le_s
        if  ;; label = @3
          local.get 4
          i32.const -64
          i32.sub
          i32.const 1
          i32.shr_s
          local.set 1
          br 1 (;@2;)
        end
        local.get 4
        i32.const 127
        i32.le_u
        if  ;; label = @3
          local.get 4
          i32.const 22
          i32.add
          i32.const 192
          i32.and
          local.set 1
          br 1 (;@2;)
        end
        local.get 4
        i32.const 32
        i32.add
        i32.const 2147483584
        i32.and
        local.set 1
      end
      i32.const 0
      local.get 1
      i32.sub
      local.get 1
      local.get 3
      i32.const 0
      i32.lt_s
      select
    else
      local.get 3
    end)
  ;; Function 2611
  ;; Public source: af_face_globals_new | third_party/externals/freetype/src/autofit/autofit.c | match: likely
  (func $fn_2611 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 0
    i32.load offset=100
    local.get 0
    i32.load offset=16
    i32.const 1
    i32.shl
    i32.const 392
    i32.add
    local.get 8
    i32.const 4
    i32.add
    call $fn_565
    local.set 4
    local.get 8
    i32.load offset=4
    local.tee 3
    i32.eqz
    if  ;; label = @1
      local.get 4
      i32.const 16
      i32.add
      i32.const 0
      i32.const 348
      memory.fill
      local.get 4
      local.get 0
      i32.store
      local.get 0
      i32.load offset=16
      local.set 6
      local.get 4
      local.get 2
      i32.store offset=388
      local.get 4
      local.get 4
      i32.const 392
      i32.add
      local.tee 5
      i32.store offset=8
      local.get 4
      local.get 6
      i32.store offset=4
      local.get 4
      i32.const 0
      i32.store16 offset=364
      local.get 4
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=368 align=4
      local.get 4
      i32.const 0
      i32.store offset=384
      local.get 0
      i32.load offset=92
      local.set 11
      block  ;; label = @2
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 3
        local.get 6
        i32.const 8
        i32.ge_u
        if  ;; label = @3
          local.get 6
          i32.const -8
          i32.and
          local.set 3
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 5
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            v128.const i32x4 0x1fff1fff 0x1fff1fff 0x1fff1fff 0x1fff1fff
            v128.store align=2
            local.get 2
            i32.const 8
            i32.add
            local.tee 2
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 6
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 5
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.const 8191
          i32.store16
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 0
        i32.const 1970170211
        call $fn_2094
        br_if 0 (;@2;)
        i32.const 143640
        local.set 3
        loop  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.load offset=8
            i32.const 2
            i32.shl
            i32.const 918080
            i32.add
            i32.load
            local.tee 10
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=16
            i32.const 10
            i32.ne
            br_if 0 (;@4;)
            local.get 2
            i32.load
            local.tee 3
            if  ;; label = @5
              local.get 9
              i32.const 8192
              i32.or
              local.set 7
              loop  ;; label = @6
                local.get 2
                local.set 6
                local.get 8
                local.get 0
                local.get 3
                call $fn_696
                local.tee 2
                i32.store offset=12
                block  ;; label = @7
                  local.get 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 4
                  i32.load offset=4
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 2
                  i32.const 1
                  i32.shl
                  i32.add
                  local.tee 2
                  i32.load16_u
                  i32.const 8191
                  i32.and
                  i32.const 8191
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 2
                  local.get 7
                  i32.store16
                end
                local.get 0
                local.get 3
                local.get 8
                i32.const 12
                i32.add
                call $fn_2093
                local.set 3
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 8
                    i32.load offset=12
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 6
                    i32.load offset=4
                    i32.gt_u
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 2
                      local.get 4
                      i32.load offset=4
                      i32.ge_u
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 2
                      i32.const 1
                      i32.shl
                      i32.add
                      local.tee 2
                      i32.load16_u
                      i32.const 8191
                      i32.and
                      i32.const 8191
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 2
                      local.get 7
                      i32.store16
                    end
                    local.get 0
                    local.get 3
                    local.get 8
                    i32.const 12
                    i32.add
                    call $fn_2093
                    local.set 3
                    br 1 (;@7;)
                  end
                end
                local.get 6
                i32.const 8
                i32.add
                local.set 2
                local.get 6
                i32.load offset=8
                local.tee 3
                br_if 0 (;@6;)
              end
            end
            local.get 10
            i32.load offset=8
            local.tee 2
            i32.load
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 2
              local.set 6
              local.get 8
              local.get 0
              local.get 3
              call $fn_696
              local.tee 2
              i32.store offset=8
              block  ;; label = @6
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                local.get 4
                i32.load offset=4
                i32.ge_u
                br_if 0 (;@6;)
                local.get 9
                local.get 5
                local.get 2
                i32.const 1
                i32.shl
                i32.add
                local.tee 2
                i32.load16_u
                local.tee 7
                i32.const 8191
                i32.and
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                local.get 7
                i32.const 16384
                i32.or
                i32.store16
              end
              local.get 0
              local.get 3
              local.get 8
              i32.const 8
              i32.add
              call $fn_2093
              local.set 3
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  i32.load offset=8
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  local.get 6
                  i32.load offset=4
                  i32.gt_u
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 2
                    local.get 4
                    i32.load offset=4
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 9
                    local.get 5
                    local.get 2
                    i32.const 1
                    i32.shl
                    i32.add
                    local.tee 2
                    i32.load16_u
                    local.tee 7
                    i32.const 8191
                    i32.and
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 7
                    i32.const 16384
                    i32.or
                    i32.store16
                  end
                  local.get 0
                  local.get 3
                  local.get 8
                  i32.const 8
                  i32.add
                  call $fn_2093
                  local.set 3
                  br 1 (;@6;)
                end
              end
              local.get 6
              i32.const 8
              i32.add
              local.set 2
              local.get 6
              i32.load offset=8
              local.tee 3
              br_if 0 (;@5;)
            end
          end
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          i32.const 2
          i32.shl
          i32.const 918336
          i32.add
          i32.load
          local.set 3
          local.get 9
          i32.const 87
          i32.ne
          br_if 0 (;@3;)
        end
        block  ;; label = @3
          local.get 0
          i32.const 48
          call $fn_696
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.load offset=4
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.tee 2
          local.get 2
          i32.load16_u
          i32.const 32768
          i32.or
          i32.store16
        end
        block  ;; label = @3
          local.get 0
          i32.const 49
          call $fn_696
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.load offset=4
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.tee 2
          local.get 2
          i32.load16_u
          i32.const 32768
          i32.or
          i32.store16
        end
        block  ;; label = @3
          local.get 0
          i32.const 50
          call $fn_696
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.load offset=4
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.tee 2
          local.get 2
          i32.load16_u
          i32.const 32768
          i32.or
          i32.store16
        end
        block  ;; label = @3
          local.get 0
          i32.const 51
          call $fn_696
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.load offset=4
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.tee 2
          local.get 2
          i32.load16_u
          i32.const 32768
          i32.or
          i32.store16
        end
        block  ;; label = @3
          local.get 0
          i32.const 52
          call $fn_696
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.load offset=4
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.tee 2
          local.get 2
          i32.load16_u
          i32.const 32768
          i32.or
          i32.store16
        end
        block  ;; label = @3
          local.get 0
          i32.const 53
          call $fn_696
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.load offset=4
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.tee 2
          local.get 2
          i32.load16_u
          i32.const 32768
          i32.or
          i32.store16
        end
        block  ;; label = @3
          local.get 0
          i32.const 54
          call $fn_696
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.load offset=4
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.tee 2
          local.get 2
          i32.load16_u
          i32.const 32768
          i32.or
          i32.store16
        end
        block  ;; label = @3
          local.get 0
          i32.const 55
          call $fn_696
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.load offset=4
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.tee 2
          local.get 2
          i32.load16_u
          i32.const 32768
          i32.or
          i32.store16
        end
        block  ;; label = @3
          local.get 0
          i32.const 56
          call $fn_696
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 4
          i32.load offset=4
          i32.ge_u
          br_if 0 (;@3;)
          local.get 5
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.tee 2
          local.get 2
          i32.load16_u
          i32.const 32768
          i32.or
          i32.store16
        end
        local.get 0
        i32.const 57
        call $fn_696
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 4
        i32.load offset=4
        i32.ge_u
        br_if 0 (;@2;)
        local.get 5
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        local.tee 2
        local.get 2
        i32.load16_u
        i32.const 32768
        i32.or
        i32.store16
      end
      block  ;; label = @2
        local.get 4
        i32.load offset=388
        i32.load offset=12
        local.tee 2
        i32.const 8191
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        i32.load offset=4
        local.tee 9
        i32.eqz
        br_if 0 (;@2;)
        i32.const 0
        local.set 3
        local.get 9
        i32.const 8
        i32.ge_u
        if  ;; label = @3
          local.get 5
          i32.const 14
          i32.add
          local.set 10
          local.get 5
          i32.const 12
          i32.add
          local.set 12
          local.get 5
          i32.const 10
          i32.add
          local.set 13
          local.get 5
          i32.const 8
          i32.add
          local.set 14
          local.get 5
          i32.const 6
          i32.add
          local.set 15
          local.get 5
          i32.const 4
          i32.add
          local.set 16
          local.get 5
          i32.const 2
          i32.add
          local.set 17
          local.get 9
          i32.const -8
          i32.and
          local.set 3
          i32.const 0
          local.set 7
          loop  ;; label = @4
            local.get 5
            local.get 7
            i32.const 1
            i32.shl
            local.tee 6
            i32.add
            local.tee 18
            v128.load align=2
            local.tee 19
            v128.const i32x4 0x1fff1fff 0x1fff1fff 0x1fff1fff 0x1fff1fff
            v128.and
            v128.const i32x4 0x1fff1fff 0x1fff1fff 0x1fff1fff 0x1fff1fff
            i16x8.eq
            local.tee 20
            i16x8.extract_lane_u 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 18
              local.get 19
              i16x8.extract_lane_u 0
              i32.const 57344
              i32.and
              local.get 2
              i32.or
              i32.store16
            end
            local.get 20
            i16x8.extract_lane_u 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 6
              local.get 17
              i32.add
              local.get 19
              i16x8.extract_lane_u 1
              i32.const 57344
              i32.and
              local.get 2
              i32.or
              i32.store16
            end
            local.get 20
            i16x8.extract_lane_u 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 6
              local.get 16
              i32.add
              local.get 19
              i16x8.extract_lane_u 2
              i32.const 57344
              i32.and
              local.get 2
              i32.or
              i32.store16
            end
            local.get 20
            i16x8.extract_lane_u 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 6
              local.get 15
              i32.add
              local.get 19
              i16x8.extract_lane_u 3
              i32.const 57344
              i32.and
              local.get 2
              i32.or
              i32.store16
            end
            local.get 20
            i16x8.extract_lane_u 4
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 6
              local.get 14
              i32.add
              local.get 19
              i16x8.extract_lane_u 4
              i32.const 57344
              i32.and
              local.get 2
              i32.or
              i32.store16
            end
            local.get 20
            i16x8.extract_lane_u 5
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 6
              local.get 13
              i32.add
              local.get 19
              i16x8.extract_lane_u 5
              i32.const 57344
              i32.and
              local.get 2
              i32.or
              i32.store16
            end
            local.get 20
            i16x8.extract_lane_u 6
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 6
              local.get 12
              i32.add
              local.get 19
              i16x8.extract_lane_u 6
              i32.const 57344
              i32.and
              local.get 2
              i32.or
              i32.store16
            end
            local.get 20
            i16x8.extract_lane_u 7
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 6
              local.get 10
              i32.add
              local.get 19
              i16x8.extract_lane_u 7
              i32.const 57344
              i32.and
              local.get 2
              i32.or
              i32.store16
            end
            local.get 7
            i32.const 8
            i32.add
            local.tee 7
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 3
          local.get 9
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 5
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 6
          i32.load16_u
          local.tee 7
          i32.const 8191
          i32.and
          i32.const 8191
          i32.eq
          if  ;; label = @4
            local.get 6
            local.get 7
            i32.const 57344
            i32.and
            local.get 2
            i32.or
            i32.store16
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 11
      i32.store offset=92
      local.get 4
      i32.const 0
      i32.store offset=12
      i32.const 0
      local.set 3
    end
    local.get 1
    local.get 4
    i32.store
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
  ;; Function 2612
  ;; Public source: af_sort_and_quantize_widths | third_party/externals/freetype/src/autofit/autofit.c | match: exact
  (func $fn_2612 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.set 6
    i32.const 1
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load
          br_table 1 (;@2;) 2 (;@1;) 0 (;@3;)
        end
        loop  ;; label = @3
          local.get 3
          local.set 4
          loop  ;; label = @4
            local.get 1
            local.get 4
            i32.const 12
            i32.mul
            i32.add
            local.tee 7
            i32.load
            local.get 7
            i32.const 12
            i32.sub
            local.tee 5
            i32.load
            i32.lt_s
            if  ;; label = @5
              local.get 6
              local.get 7
              i32.load offset=8
              i32.store offset=8
              local.get 6
              local.get 7
              i64.load align=4
              i64.store
              local.get 7
              local.get 5
              i32.load offset=8
              i32.store offset=8
              local.get 7
              local.get 5
              i64.load align=4
              i64.store align=4
              local.get 5
              local.get 6
              i32.load offset=8
              i32.store offset=8
              local.get 5
              local.get 6
              i64.load
              i64.store align=4
              local.get 4
              i32.const 1
              i32.sub
              local.tee 4
              br_if 1 (;@4;)
            end
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 0
          i32.load
          local.tee 9
          i32.lt_u
          br_if 0 (;@3;)
        end
        i32.const 1
        local.set 3
        local.get 9
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 36
        i32.add
        local.set 13
        local.get 1
        i32.const 24
        i32.add
        local.set 14
        local.get 1
        i32.const 12
        i32.add
        local.set 15
        local.get 9
        i32.const 1
        i32.sub
        local.set 11
        local.get 1
        i32.load
        local.set 12
        i32.const 0
        local.set 7
        i32.const 1
        local.set 4
        loop  ;; label = @3
          local.get 1
          local.get 4
          i32.const 12
          i32.mul
          i32.add
          i32.load
          local.get 12
          i32.sub
          local.set 6
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              local.get 11
              i32.eq
              local.tee 5
              br_if 0 (;@5;)
              local.get 2
              local.get 6
              i32.lt_s
              br_if 0 (;@5;)
              local.get 4
              local.set 6
              br 1 (;@4;)
            end
            i32.const 0
            local.set 8
            local.get 7
            local.tee 3
            local.get 4
            local.get 5
            local.get 2
            local.get 6
            i32.ge_s
            i32.and
            local.tee 10
            i32.add
            local.tee 6
            i32.lt_u
            if  ;; label = @5
              local.get 3
              local.set 5
              local.get 4
              local.get 10
              i32.add
              local.get 3
              i32.sub
              local.tee 4
              i32.const 5
              i32.ge_u
              if  ;; label = @6
                local.get 3
                local.get 4
                local.get 4
                i32.const 3
                i32.and
                local.tee 4
                i32.const 4
                local.get 4
                select
                i32.sub
                local.tee 8
                i32.add
                local.set 5
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.set 18
                i32.const 0
                local.set 4
                loop  ;; label = @7
                  local.get 13
                  local.get 4
                  local.get 7
                  i32.add
                  i32.const 12
                  i32.mul
                  local.tee 3
                  i32.add
                  local.tee 10
                  local.get 3
                  local.get 14
                  i32.add
                  local.tee 16
                  local.get 3
                  local.get 15
                  i32.add
                  local.tee 17
                  local.get 1
                  local.get 3
                  i32.add
                  local.tee 3
                  v128.load32_zero
                  v128.load32_lane 1
                  v128.load32_lane 2
                  v128.load32_lane 3
                  local.get 3
                  i32.const 0
                  i32.store
                  local.get 17
                  i32.const 0
                  i32.store
                  local.get 16
                  i32.const 0
                  i32.store
                  local.get 10
                  i32.const 0
                  i32.store
                  local.get 18
                  i32x4.add
                  local.set 18
                  local.get 4
                  i32.const 4
                  i32.add
                  local.tee 4
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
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
                local.set 8
              end
              loop  ;; label = @6
                local.get 1
                local.get 5
                i32.const 12
                i32.mul
                i32.add
                local.tee 4
                i32.load
                local.get 4
                i32.const 0
                i32.store
                local.get 8
                i32.add
                local.set 8
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 6
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 6
              local.set 3
            end
            local.get 1
            local.get 7
            i32.const 12
            i32.mul
            i32.add
            local.get 8
            local.get 3
            i32.div_s
            i32.store
            local.get 6
            local.get 11
            i32.ge_u
            br_if 0 (;@4;)
            local.get 1
            local.get 6
            i32.const 1
            i32.add
            local.tee 7
            i32.const 12
            i32.mul
            i32.add
            i32.load
            local.set 12
          end
          i32.const 1
          local.set 3
          local.get 6
          i32.const 1
          i32.add
          local.tee 4
          local.get 9
          i32.lt_u
          br_if 0 (;@3;)
        end
        i32.const 1
        local.set 5
        loop  ;; label = @3
          local.get 1
          local.get 5
          i32.const 12
          i32.mul
          i32.add
          local.tee 2
          i32.load
          if  ;; label = @4
            local.get 1
            local.get 3
            i32.const 12
            i32.mul
            i32.add
            local.tee 4
            local.get 2
            i64.load align=4
            i64.store align=4
            local.get 4
            local.get 2
            i32.load offset=8
            i32.store offset=8
            local.get 0
            i32.load
            local.set 9
            local.get 3
            i32.const 1
            i32.add
            local.set 3
          end
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 9
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 3
      i32.store
    end)
  ;; Function 2613
  ;; Public source: af_glyph_hints_align_weak_points | third_party/externals/freetype/src/autofit/autofit.c | match: exact
  (func $fn_2613 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128 v128 i64 i64)
    local.get 0
    i32.load offset=36
    local.set 2
    local.get 0
    i32.load offset=40
    local.set 19
    local.get 0
    i32.load offset=28
    local.tee 16
    local.get 0
    i32.load offset=24
    local.tee 20
    i32.const 40
    i32.mul
    i32.add
    local.set 21
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        i32.const 8
        local.set 22
        local.get 20
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 16
        local.set 0
        loop  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=20
          i32.store offset=24
          local.get 0
          local.get 0
          i32.load offset=8
          i32.store offset=28
          local.get 0
          i32.const 40
          i32.add
          local.tee 0
          local.get 21
          i32.lt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 4
      local.set 22
      local.get 20
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 16
      local.set 0
      loop  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=16
        i32.store offset=24
        local.get 0
        local.get 0
        i32.load offset=4
        i32.store offset=28
        local.get 0
        i32.const 40
        i32.add
        local.tee 0
        local.get 21
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 19
      local.get 2
      i32.const 2
      i32.shl
      i32.add
      local.set 23
      loop  ;; label = @2
        i32.const 0
        local.set 15
        local.get 19
        i32.load
        local.tee 8
        local.set 5
        block  ;; label = @3
          local.get 8
          local.get 8
          i32.load offset=36
          local.tee 17
          i32.gt_u
          br_if 0 (;@3;)
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 22
                local.get 5
                i32.load16_u
                i32.and
                if  ;; label = @7
                  local.get 5
                  local.set 3
                  loop  ;; label = @8
                    i32.const 0
                    local.set 2
                    local.get 3
                    local.set 9
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        local.set 6
                        local.get 3
                        local.tee 7
                        local.get 17
                        i32.ge_u
                        local.tee 4
                        br_if 0 (;@10;)
                        local.get 2
                        i32.const 1
                        i32.add
                        local.set 2
                        local.get 3
                        i32.const 40
                        i32.add
                        local.set 3
                        local.get 22
                        local.get 7
                        i32.load16_u offset=40
                        i32.and
                        br_if 1 (;@9;)
                      end
                    end
                    i32.const 40
                    local.set 2
                    i32.const 0
                    local.set 10
                    local.get 7
                    i32.const 40
                    i32.add
                    local.tee 0
                    local.set 3
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 0
                        local.get 17
                        i32.gt_u
                        local.tee 11
                        i32.eqz
                        if  ;; label = @11
                          loop  ;; label = @12
                            local.get 22
                            local.get 3
                            i32.load16_u
                            i32.and
                            br_if 2 (;@10;)
                            local.get 10
                            i32.const 1
                            i32.add
                            local.set 10
                            local.get 7
                            local.get 2
                            i32.const 40
                            i32.add
                            local.tee 2
                            i32.add
                            local.tee 3
                            local.get 17
                            i32.le_u
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 5
                        local.get 7
                        i32.ne
                        br_if 1 (;@9;)
                        local.get 5
                        i32.load offset=24
                        local.tee 2
                        local.get 5
                        i32.load offset=28
                        local.tee 0
                        i32.eq
                        br_if 7 (;@3;)
                        local.get 2
                        local.get 0
                        i32.sub
                        local.set 0
                        local.get 5
                        local.get 8
                        i32.gt_u
                        br_if 4 (;@6;)
                        br 6 (;@4;)
                      end
                      local.get 2
                      i32.const 80
                      i32.lt_u
                      br_if 1 (;@8;)
                      local.get 2
                      local.get 7
                      i32.add
                      i32.const 40
                      i32.sub
                      local.set 13
                      local.get 7
                      local.get 3
                      local.get 7
                      i32.load offset=28
                      local.get 3
                      i32.load offset=28
                      i32.gt_s
                      local.tee 11
                      select
                      local.tee 2
                      i32.load offset=24
                      local.tee 4
                      local.get 2
                      i32.load offset=28
                      local.tee 14
                      i32.sub
                      local.set 12
                      local.get 3
                      local.get 7
                      local.get 11
                      select
                      local.tee 2
                      i32.load offset=24
                      local.tee 11
                      local.get 2
                      i32.load offset=28
                      local.tee 18
                      i32.sub
                      local.set 7
                      local.get 4
                      local.get 11
                      i32.ne
                      local.get 14
                      local.get 18
                      i32.ne
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        block  ;; label = @11
                          i32.const 2
                          i32.const 1
                          local.get 6
                          i32.const -40
                          i32.mul
                          local.get 9
                          i32.sub
                          local.get 9
                          local.get 6
                          i32.const 40
                          i32.mul
                          i32.add
                          local.tee 2
                          i32.const 80
                          i32.add
                          local.tee 6
                          local.get 2
                          local.get 10
                          i32.const 40
                          i32.mul
                          i32.add
                          i32.const 1
                          i32.add
                          local.tee 2
                          local.get 2
                          local.get 6
                          i32.lt_u
                          select
                          i32.add
                          i32.const 80
                          i32.sub
                          local.tee 2
                          select
                          local.get 2
                          local.get 2
                          i32.const 0
                          i32.ne
                          i32.sub
                          i32.const 40
                          i32.div_u
                          i32.add
                          local.tee 9
                          i32.const 4
                          i32.lt_u
                          if  ;; label = @12
                            local.get 0
                            local.set 2
                            br 1 (;@11;)
                          end
                          local.get 0
                          local.get 9
                          i32.const 268435452
                          i32.and
                          local.tee 6
                          i32.const 40
                          i32.mul
                          i32.add
                          local.set 2
                          local.get 11
                          i32x4.splat
                          local.set 26
                          local.get 12
                          i32x4.splat
                          local.set 27
                          local.get 14
                          i32x4.splat
                          local.set 28
                          local.get 7
                          i32x4.splat
                          local.set 29
                          local.get 18
                          i32x4.splat
                          local.set 24
                          i32.const 0
                          local.set 10
                          loop  ;; label = @12
                            local.get 0
                            local.get 10
                            i32.const 40
                            i32.mul
                            i32.add
                            local.tee 4
                            i32.const 144
                            i32.add
                            local.get 26
                            local.get 4
                            i32.const 148
                            i32.add
                            local.get 4
                            i32.const 108
                            i32.add
                            local.get 4
                            i32.const 68
                            i32.add
                            local.get 4
                            v128.load32_zero offset=28
                            v128.load32_lane 1
                            v128.load32_lane 2
                            v128.load32_lane 3
                            local.tee 25
                            local.get 27
                            i32x4.add
                            local.get 25
                            local.get 28
                            i32x4.lt_s
                            v128.bitselect
                            local.get 25
                            local.get 29
                            i32x4.add
                            local.get 25
                            local.get 24
                            i32x4.gt_s
                            v128.bitselect
                            local.tee 25
                            v128.store32_lane 3
                            local.get 4
                            i32.const 104
                            i32.add
                            local.get 25
                            v128.store32_lane 2
                            local.get 4
                            i32.const -64
                            i32.sub
                            local.get 25
                            v128.store32_lane 1
                            local.get 4
                            local.get 25
                            v128.store32_lane offset=24 0
                            local.get 10
                            i32.const 4
                            i32.add
                            local.tee 10
                            local.get 6
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 6
                          local.get 9
                          i32.eq
                          br_if 3 (;@8;)
                        end
                        loop  ;; label = @11
                          local.get 2
                          local.get 11
                          local.get 2
                          i32.load offset=28
                          local.tee 0
                          local.get 12
                          i32.add
                          local.get 0
                          local.get 14
                          i32.lt_s
                          select
                          local.get 0
                          local.get 7
                          i32.add
                          local.get 0
                          local.get 18
                          i32.gt_s
                          select
                          i32.store offset=24
                          local.get 2
                          i32.const 40
                          i32.add
                          local.tee 2
                          local.get 13
                          i32.le_u
                          br_if 0 (;@11;)
                        end
                        br 2 (;@8;)
                      end
                      local.get 4
                      local.get 11
                      i32.sub
                      local.get 14
                      local.get 18
                      i32.sub
                      call $fn_295
                      i64.extend_i32_s
                      local.set 33
                      block  ;; label = @10
                        i32.const 2
                        i32.const 1
                        local.get 6
                        i32.const -40
                        i32.mul
                        local.get 9
                        i32.sub
                        local.get 9
                        local.get 6
                        i32.const 40
                        i32.mul
                        i32.add
                        local.tee 2
                        i32.const 80
                        i32.add
                        local.tee 6
                        local.get 2
                        local.get 10
                        i32.const 40
                        i32.mul
                        i32.add
                        i32.const 1
                        i32.add
                        local.tee 2
                        local.get 2
                        local.get 6
                        i32.lt_u
                        select
                        i32.add
                        i32.const 80
                        i32.sub
                        local.tee 2
                        select
                        local.get 2
                        local.get 2
                        i32.const 0
                        i32.ne
                        i32.sub
                        i32.const 40
                        i32.div_u
                        i32.add
                        local.tee 9
                        i32.const 4
                        i32.lt_u
                        if  ;; label = @11
                          local.get 0
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 0
                        local.get 9
                        i32.const 268435452
                        i32.and
                        local.tee 6
                        i32.const 40
                        i32.mul
                        i32.add
                        local.set 2
                        local.get 33
                        i64x2.splat
                        local.set 31
                        local.get 11
                        i32x4.splat
                        local.set 25
                        local.get 12
                        i32x4.splat
                        local.set 26
                        local.get 14
                        i32x4.splat
                        local.set 27
                        local.get 7
                        i32x4.splat
                        local.set 28
                        local.get 18
                        i32x4.splat
                        local.set 32
                        i32.const 0
                        local.set 10
                        loop  ;; label = @11
                          local.get 0
                          local.get 10
                          i32.const 40
                          i32.mul
                          i32.add
                          local.tee 4
                          i32.const 144
                          i32.add
                          local.get 25
                          local.get 31
                          local.get 4
                          i32.load offset=28
                          i32x4.splat
                          local.get 4
                          i32.load offset=68
                          i32x4.replace_lane 1
                          local.get 4
                          i32.load offset=108
                          i32x4.replace_lane 2
                          local.get 4
                          i32.load offset=148
                          i32x4.replace_lane 3
                          local.tee 30
                          local.get 32
                          i32x4.sub
                          local.tee 29
                          i64x2.extend_low_i32x4_s
                          i64x2.mul
                          local.tee 24
                          local.get 24
                          i32.const 63
                          i64x2.shr_s
                          i64x2.add
                          v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                          i64x2.add
                          i32.const 16
                          i64x2.shr_u
                          local.get 31
                          local.get 29
                          i64x2.extend_high_i32x4_s
                          i64x2.mul
                          local.tee 24
                          local.get 24
                          i32.const 63
                          i64x2.shr_s
                          i64x2.add
                          v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                          i64x2.add
                          i32.const 16
                          i64x2.shr_u
                          i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                          i32x4.add
                          local.get 30
                          local.get 26
                          local.get 28
                          local.get 30
                          local.get 32
                          i32x4.gt_s
                          local.tee 24
                          v128.bitselect
                          i32x4.add
                          local.get 24
                          local.get 30
                          local.get 27
                          i32x4.lt_s
                          v128.and
                          v128.bitselect
                          local.tee 24
                          v128.store32_lane 3
                          local.get 4
                          i32.const 104
                          i32.add
                          local.get 24
                          v128.store32_lane 2
                          local.get 4
                          i32.const -64
                          i32.sub
                          local.get 24
                          v128.store32_lane 1
                          local.get 4
                          local.get 24
                          v128.store32_lane offset=24 0
                          local.get 10
                          i32.const 4
                          i32.add
                          local.tee 10
                          local.get 6
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 6
                        local.get 9
                        i32.eq
                        br_if 2 (;@8;)
                      end
                      loop  ;; label = @10
                        local.get 2
                        block (result i32)  ;; label = @11
                          local.get 18
                          local.get 2
                          i32.load offset=28
                          local.tee 0
                          i32.ge_s
                          if  ;; label = @12
                            local.get 0
                            local.get 7
                            i32.add
                            br 1 (;@11;)
                          end
                          local.get 0
                          local.get 12
                          i32.add
                          local.get 0
                          local.get 14
                          i32.ge_s
                          br_if 0 (;@11;)
                          drop
                          local.get 11
                          local.get 0
                          local.get 18
                          i32.sub
                          i64.extend_i32_s
                          local.get 33
                          i64.mul
                          local.tee 34
                          local.get 34
                          i64.const 63
                          i64.shr_s
                          i64.add
                          i64.const 32768
                          i64.add
                          i64.const 16
                          i64.shr_u
                          i32.wrap_i64
                          i32.add
                        end
                        i32.store offset=24
                        local.get 13
                        local.get 2
                        i32.const 40
                        i32.add
                        local.tee 2
                        i32.ge_u
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                  end
                  block  ;; label = @8
                    local.get 4
                    br_if 0 (;@8;)
                    local.get 11
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 5
                    local.get 7
                    i32.load offset=28
                    local.get 5
                    i32.load offset=28
                    i32.gt_s
                    local.tee 3
                    select
                    local.tee 2
                    i32.load offset=24
                    local.tee 6
                    local.get 2
                    i32.load offset=28
                    local.tee 13
                    i32.sub
                    local.set 11
                    local.get 5
                    local.get 7
                    local.get 3
                    select
                    local.tee 2
                    i32.load offset=24
                    local.tee 4
                    local.get 2
                    i32.load offset=28
                    local.tee 14
                    i32.sub
                    local.set 9
                    local.get 4
                    local.get 6
                    i32.ne
                    local.get 13
                    local.get 14
                    i32.ne
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      block  ;; label = @10
                        i32.const 2
                        i32.const 1
                        local.get 0
                        i32.const 40
                        i32.add
                        local.tee 3
                        local.get 17
                        i32.const 1
                        i32.add
                        local.tee 2
                        local.get 2
                        local.get 3
                        i32.lt_u
                        select
                        i32.const 40
                        i32.sub
                        local.tee 3
                        local.get 0
                        i32.ne
                        local.tee 2
                        select
                        local.get 3
                        local.get 0
                        i32.sub
                        local.get 2
                        i32.sub
                        i32.const 40
                        i32.div_u
                        i32.add
                        local.tee 6
                        i32.const 4
                        i32.lt_u
                        if  ;; label = @11
                          local.get 0
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 0
                        local.get 6
                        i32.const 268435452
                        i32.and
                        local.tee 3
                        i32.const 40
                        i32.mul
                        i32.add
                        local.set 2
                        local.get 4
                        i32x4.splat
                        local.set 26
                        local.get 11
                        i32x4.splat
                        local.set 27
                        local.get 13
                        i32x4.splat
                        local.set 28
                        local.get 9
                        i32x4.splat
                        local.set 29
                        local.get 14
                        i32x4.splat
                        local.set 24
                        i32.const 0
                        local.set 10
                        loop  ;; label = @11
                          local.get 0
                          local.get 10
                          i32.const 40
                          i32.mul
                          i32.add
                          local.tee 12
                          i32.const 144
                          i32.add
                          local.get 26
                          local.get 12
                          i32.const 148
                          i32.add
                          local.get 12
                          i32.const 108
                          i32.add
                          local.get 12
                          i32.const 68
                          i32.add
                          local.get 12
                          v128.load32_zero offset=28
                          v128.load32_lane 1
                          v128.load32_lane 2
                          v128.load32_lane 3
                          local.tee 25
                          local.get 27
                          i32x4.add
                          local.get 25
                          local.get 28
                          i32x4.lt_s
                          v128.bitselect
                          local.get 25
                          local.get 29
                          i32x4.add
                          local.get 25
                          local.get 24
                          i32x4.gt_s
                          v128.bitselect
                          local.tee 25
                          v128.store32_lane 3
                          local.get 12
                          i32.const 104
                          i32.add
                          local.get 25
                          v128.store32_lane 2
                          local.get 12
                          i32.const -64
                          i32.sub
                          local.get 25
                          v128.store32_lane 1
                          local.get 12
                          local.get 25
                          v128.store32_lane offset=24 0
                          local.get 10
                          i32.const 4
                          i32.add
                          local.tee 10
                          local.get 3
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 3
                        local.get 6
                        i32.eq
                        br_if 2 (;@8;)
                      end
                      loop  ;; label = @10
                        local.get 2
                        local.get 4
                        local.get 2
                        i32.load offset=28
                        local.tee 0
                        local.get 11
                        i32.add
                        local.get 0
                        local.get 13
                        i32.lt_s
                        select
                        local.get 0
                        local.get 9
                        i32.add
                        local.get 0
                        local.get 14
                        i32.gt_s
                        select
                        i32.store offset=24
                        local.get 2
                        i32.const 40
                        i32.add
                        local.tee 2
                        local.get 17
                        i32.le_u
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 6
                    local.get 4
                    i32.sub
                    local.get 13
                    local.get 14
                    i32.sub
                    call $fn_295
                    i64.extend_i32_s
                    local.set 33
                    block  ;; label = @9
                      i32.const 2
                      i32.const 1
                      local.get 0
                      i32.const 40
                      i32.add
                      local.tee 3
                      local.get 17
                      i32.const 1
                      i32.add
                      local.tee 2
                      local.get 2
                      local.get 3
                      i32.lt_u
                      select
                      i32.const 40
                      i32.sub
                      local.tee 3
                      local.get 0
                      i32.ne
                      local.tee 2
                      select
                      local.get 3
                      local.get 0
                      i32.sub
                      local.get 2
                      i32.sub
                      i32.const 40
                      i32.div_u
                      i32.add
                      local.tee 6
                      i32.const 4
                      i32.lt_u
                      if  ;; label = @10
                        local.get 0
                        local.set 2
                        br 1 (;@9;)
                      end
                      local.get 0
                      local.get 6
                      i32.const 268435452
                      i32.and
                      local.tee 3
                      i32.const 40
                      i32.mul
                      i32.add
                      local.set 2
                      local.get 33
                      i64x2.splat
                      local.set 31
                      local.get 4
                      i32x4.splat
                      local.set 25
                      local.get 11
                      i32x4.splat
                      local.set 26
                      local.get 13
                      i32x4.splat
                      local.set 27
                      local.get 9
                      i32x4.splat
                      local.set 28
                      local.get 14
                      i32x4.splat
                      local.set 32
                      i32.const 0
                      local.set 10
                      loop  ;; label = @10
                        local.get 0
                        local.get 10
                        i32.const 40
                        i32.mul
                        i32.add
                        local.tee 12
                        i32.const 144
                        i32.add
                        local.get 25
                        local.get 31
                        local.get 12
                        i32.load offset=28
                        i32x4.splat
                        local.get 12
                        i32.load offset=68
                        i32x4.replace_lane 1
                        local.get 12
                        i32.load offset=108
                        i32x4.replace_lane 2
                        local.get 12
                        i32.load offset=148
                        i32x4.replace_lane 3
                        local.tee 30
                        local.get 32
                        i32x4.sub
                        local.tee 29
                        i64x2.extend_low_i32x4_s
                        i64x2.mul
                        local.tee 24
                        local.get 24
                        i32.const 63
                        i64x2.shr_s
                        i64x2.add
                        v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                        i64x2.add
                        i32.const 16
                        i64x2.shr_u
                        local.get 31
                        local.get 29
                        i64x2.extend_high_i32x4_s
                        i64x2.mul
                        local.tee 24
                        local.get 24
                        i32.const 63
                        i64x2.shr_s
                        i64x2.add
                        v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                        i64x2.add
                        i32.const 16
                        i64x2.shr_u
                        i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                        i32x4.add
                        local.get 30
                        local.get 26
                        local.get 28
                        local.get 30
                        local.get 32
                        i32x4.gt_s
                        local.tee 24
                        v128.bitselect
                        i32x4.add
                        local.get 24
                        local.get 30
                        local.get 27
                        i32x4.lt_s
                        v128.and
                        v128.bitselect
                        local.tee 24
                        v128.store32_lane 3
                        local.get 12
                        i32.const 104
                        i32.add
                        local.get 24
                        v128.store32_lane 2
                        local.get 12
                        i32.const -64
                        i32.sub
                        local.get 24
                        v128.store32_lane 1
                        local.get 12
                        local.get 24
                        v128.store32_lane offset=24 0
                        local.get 10
                        i32.const 4
                        i32.add
                        local.tee 10
                        local.get 3
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 3
                      local.get 6
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 2
                      block (result i32)  ;; label = @10
                        local.get 14
                        local.get 2
                        i32.load offset=28
                        local.tee 0
                        i32.ge_s
                        if  ;; label = @11
                          local.get 0
                          local.get 9
                          i32.add
                          br 1 (;@10;)
                        end
                        local.get 0
                        local.get 11
                        i32.add
                        local.get 0
                        local.get 13
                        i32.ge_s
                        br_if 0 (;@10;)
                        drop
                        local.get 4
                        local.get 0
                        local.get 14
                        i32.sub
                        i64.extend_i32_s
                        local.get 33
                        i64.mul
                        local.tee 34
                        local.get 34
                        i64.const 63
                        i64.shr_s
                        i64.add
                        i64.const 32768
                        i64.add
                        i64.const 16
                        i64.shr_u
                        i32.wrap_i64
                        i32.add
                      end
                      i32.store offset=24
                      local.get 2
                      i32.const 40
                      i32.add
                      local.tee 2
                      local.get 17
                      i32.le_u
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 5
                  local.get 16
                  i32.le_u
                  br_if 4 (;@3;)
                  local.get 8
                  local.get 5
                  i32.const 40
                  i32.sub
                  local.tee 6
                  i32.gt_u
                  br_if 4 (;@3;)
                  local.get 7
                  local.get 5
                  local.get 7
                  i32.load offset=28
                  local.get 5
                  i32.load offset=28
                  i32.gt_s
                  local.tee 2
                  select
                  local.tee 0
                  i32.load offset=24
                  local.tee 3
                  local.get 0
                  i32.load offset=28
                  local.tee 4
                  i32.sub
                  local.set 11
                  local.get 5
                  local.get 7
                  local.get 2
                  select
                  local.tee 0
                  i32.load offset=24
                  local.tee 7
                  local.get 0
                  i32.load offset=28
                  local.tee 13
                  i32.sub
                  local.set 9
                  local.get 3
                  local.get 7
                  i32.ne
                  local.get 4
                  local.get 13
                  i32.ne
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      i32.const 2
                      i32.const 1
                      local.get 8
                      local.get 15
                      i32.const 40
                      i32.mul
                      i32.add
                      i32.const 39
                      i32.sub
                      local.tee 2
                      local.get 8
                      i32.const 40
                      i32.add
                      local.tee 0
                      local.get 0
                      local.get 2
                      i32.lt_u
                      select
                      local.get 8
                      i32.sub
                      local.tee 2
                      i32.const 40
                      i32.ne
                      local.tee 0
                      select
                      local.get 2
                      local.get 0
                      i32.sub
                      i32.const 40
                      i32.sub
                      i32.const 40
                      i32.div_u
                      i32.add
                      local.tee 2
                      i32.const 4
                      i32.lt_u
                      if  ;; label = @10
                        local.get 8
                        local.set 5
                        br 1 (;@9;)
                      end
                      local.get 8
                      local.get 2
                      i32.const 268435452
                      i32.and
                      local.tee 0
                      i32.const 40
                      i32.mul
                      i32.add
                      local.set 5
                      local.get 7
                      i32x4.splat
                      local.set 26
                      local.get 11
                      i32x4.splat
                      local.set 27
                      local.get 4
                      i32x4.splat
                      local.set 28
                      local.get 9
                      i32x4.splat
                      local.set 29
                      local.get 13
                      i32x4.splat
                      local.set 24
                      i32.const 0
                      local.set 15
                      loop  ;; label = @10
                        local.get 8
                        local.get 15
                        i32.const 40
                        i32.mul
                        i32.add
                        local.tee 3
                        i32.const 144
                        i32.add
                        local.get 26
                        local.get 3
                        i32.const 148
                        i32.add
                        local.get 3
                        i32.const 108
                        i32.add
                        local.get 3
                        i32.const 68
                        i32.add
                        local.get 3
                        v128.load32_zero offset=28
                        v128.load32_lane 1
                        v128.load32_lane 2
                        v128.load32_lane 3
                        local.tee 25
                        local.get 27
                        i32x4.add
                        local.get 25
                        local.get 28
                        i32x4.lt_s
                        v128.bitselect
                        local.get 25
                        local.get 29
                        i32x4.add
                        local.get 25
                        local.get 24
                        i32x4.gt_s
                        v128.bitselect
                        local.tee 25
                        v128.store32_lane 3
                        local.get 3
                        i32.const 104
                        i32.add
                        local.get 25
                        v128.store32_lane 2
                        local.get 3
                        i32.const -64
                        i32.sub
                        local.get 25
                        v128.store32_lane 1
                        local.get 3
                        local.get 25
                        v128.store32_lane offset=24 0
                        local.get 15
                        i32.const 4
                        i32.add
                        local.tee 15
                        local.get 0
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 0
                      local.get 2
                      i32.eq
                      br_if 6 (;@3;)
                    end
                    loop  ;; label = @9
                      local.get 5
                      local.get 7
                      local.get 5
                      i32.load offset=28
                      local.tee 0
                      local.get 11
                      i32.add
                      local.get 0
                      local.get 4
                      i32.lt_s
                      select
                      local.get 0
                      local.get 9
                      i32.add
                      local.get 0
                      local.get 13
                      i32.gt_s
                      select
                      i32.store offset=24
                      local.get 5
                      i32.const 40
                      i32.add
                      local.tee 5
                      local.get 6
                      i32.le_u
                      br_if 0 (;@9;)
                    end
                    br 5 (;@3;)
                  end
                  local.get 3
                  local.get 7
                  i32.sub
                  local.get 4
                  local.get 13
                  i32.sub
                  call $fn_295
                  i64.extend_i32_s
                  local.set 33
                  block  ;; label = @8
                    i32.const 2
                    i32.const 1
                    local.get 8
                    local.get 15
                    i32.const 40
                    i32.mul
                    i32.add
                    i32.const 39
                    i32.sub
                    local.tee 2
                    local.get 8
                    i32.const 40
                    i32.add
                    local.tee 0
                    local.get 0
                    local.get 2
                    i32.lt_u
                    select
                    local.get 8
                    i32.sub
                    local.tee 2
                    i32.const 40
                    i32.ne
                    local.tee 0
                    select
                    local.get 2
                    local.get 0
                    i32.sub
                    i32.const 40
                    i32.sub
                    i32.const 40
                    i32.div_u
                    i32.add
                    local.tee 2
                    i32.const 4
                    i32.lt_u
                    if  ;; label = @9
                      local.get 8
                      local.set 5
                      br 1 (;@8;)
                    end
                    local.get 8
                    local.get 2
                    i32.const 268435452
                    i32.and
                    local.tee 0
                    i32.const 40
                    i32.mul
                    i32.add
                    local.set 5
                    local.get 33
                    i64x2.splat
                    local.set 31
                    local.get 7
                    i32x4.splat
                    local.set 25
                    local.get 11
                    i32x4.splat
                    local.set 26
                    local.get 4
                    i32x4.splat
                    local.set 27
                    local.get 9
                    i32x4.splat
                    local.set 28
                    local.get 13
                    i32x4.splat
                    local.set 32
                    i32.const 0
                    local.set 15
                    loop  ;; label = @9
                      local.get 8
                      local.get 15
                      i32.const 40
                      i32.mul
                      i32.add
                      local.tee 3
                      i32.const 144
                      i32.add
                      local.get 25
                      local.get 31
                      local.get 3
                      i32.load offset=28
                      i32x4.splat
                      local.get 3
                      i32.load offset=68
                      i32x4.replace_lane 1
                      local.get 3
                      i32.load offset=108
                      i32x4.replace_lane 2
                      local.get 3
                      i32.load offset=148
                      i32x4.replace_lane 3
                      local.tee 30
                      local.get 32
                      i32x4.sub
                      local.tee 29
                      i64x2.extend_low_i32x4_s
                      i64x2.mul
                      local.tee 24
                      local.get 24
                      i32.const 63
                      i64x2.shr_s
                      i64x2.add
                      v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                      i64x2.add
                      i32.const 16
                      i64x2.shr_u
                      local.get 31
                      local.get 29
                      i64x2.extend_high_i32x4_s
                      i64x2.mul
                      local.tee 24
                      local.get 24
                      i32.const 63
                      i64x2.shr_s
                      i64x2.add
                      v128.const i32x4 0x00008000 0x00000000 0x00008000 0x00000000
                      i64x2.add
                      i32.const 16
                      i64x2.shr_u
                      i8x16.shuffle 0 1 2 3 8 9 10 11 16 17 18 19 24 25 26 27
                      i32x4.add
                      local.get 30
                      local.get 26
                      local.get 28
                      local.get 30
                      local.get 32
                      i32x4.gt_s
                      local.tee 24
                      v128.bitselect
                      i32x4.add
                      local.get 24
                      local.get 30
                      local.get 27
                      i32x4.lt_s
                      v128.and
                      v128.bitselect
                      local.tee 24
                      v128.store32_lane 3
                      local.get 3
                      i32.const 104
                      i32.add
                      local.get 24
                      v128.store32_lane 2
                      local.get 3
                      i32.const -64
                      i32.sub
                      local.get 24
                      v128.store32_lane 1
                      local.get 3
                      local.get 24
                      v128.store32_lane offset=24 0
                      local.get 15
                      i32.const 4
                      i32.add
                      local.tee 15
                      local.get 0
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 0
                    local.get 2
                    i32.eq
                    br_if 5 (;@3;)
                  end
                  loop  ;; label = @8
                    local.get 5
                    block (result i32)  ;; label = @9
                      local.get 13
                      local.get 5
                      i32.load offset=28
                      local.tee 0
                      i32.ge_s
                      if  ;; label = @10
                        local.get 0
                        local.get 9
                        i32.add
                        br 1 (;@9;)
                      end
                      local.get 0
                      local.get 11
                      i32.add
                      local.get 0
                      local.get 4
                      i32.ge_s
                      br_if 0 (;@9;)
                      drop
                      local.get 7
                      local.get 0
                      local.get 13
                      i32.sub
                      i64.extend_i32_s
                      local.get 33
                      i64.mul
                      local.tee 34
                      local.get 34
                      i64.const 63
                      i64.shr_s
                      i64.add
                      i64.const 32768
                      i64.add
                      i64.const 16
                      i64.shr_u
                      i32.wrap_i64
                      i32.add
                    end
                    i32.store offset=24
                    local.get 5
                    i32.const 40
                    i32.add
                    local.tee 5
                    local.get 6
                    i32.le_u
                    br_if 0 (;@8;)
                  end
                  br 4 (;@3;)
                end
                local.get 15
                i32.const 1
                i32.add
                local.set 15
                local.get 5
                i32.const 40
                i32.add
                local.tee 5
                local.get 17
                i32.le_u
                br_if 1 (;@5;)
                br 3 (;@3;)
              end
            end
            loop  ;; label = @5
              local.get 8
              local.get 8
              i32.load offset=28
              local.get 0
              i32.add
              i32.store offset=24
              local.get 8
              i32.const 40
              i32.add
              local.tee 8
              local.get 5
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 5
          i32.const 40
          i32.add
          local.tee 3
          local.get 17
          i32.gt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 5
            local.get 5
            i32.load offset=68
            local.get 0
            i32.add
            i32.store offset=64
            local.get 3
            local.tee 5
            i32.const 40
            i32.add
            local.tee 3
            local.get 17
            i32.le_u
            br_if 0 (;@4;)
          end
        end
        local.get 19
        i32.const 4
        i32.add
        local.tee 19
        local.get 23
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 20
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 16
          local.get 16
          i32.load offset=24
          i32.store offset=20
          local.get 16
          i32.const 40
          i32.add
          local.tee 16
          local.get 21
          i32.lt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 20
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 16
        local.get 16
        i32.load offset=24
        i32.store offset=16
        local.get 16
        i32.const 40
        i32.add
        local.tee 16
        local.get 21
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 2614
  ;; Public source: af_glyph_hints_align_strong_points | third_party/externals/freetype/src/autofit/autofit.c | match: close
  (func $fn_2614 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.const 1348
      i32.mul
      i32.add
      local.tee 3
      i32.load offset=72
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=64
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 0
      local.get 2
      i32.const 40
      i32.mul
      i32.add
      local.set 10
      i32.const 20
      i32.const 16
      local.get 1
      select
      local.set 11
      i32.const 14
      i32.const 12
      local.get 1
      select
      local.set 12
      i32.const 8
      i32.const 4
      local.get 1
      select
      local.tee 9
      i32.const 16
      i32.or
      local.set 13
      local.get 4
      local.get 3
      i32.const 44
      i32.mul
      i32.add
      local.tee 8
      i32.const 40
      i32.sub
      local.set 14
      local.get 8
      i32.const 36
      i32.sub
      local.set 15
      local.get 8
      i32.const 44
      i32.sub
      local.set 16
      local.get 3
      i32.const 9
      i32.lt_u
      local.set 17
      local.get 3
      i32.const 0
      i32.le_s
      local.set 18
      local.get 3
      i32.const 2
      i32.eq
      local.set 19
      local.get 3
      i32.const 3
      i32.eq
      local.set 20
      local.get 3
      i32.const 5
      i32.eq
      local.set 21
      local.get 3
      i32.const 6
      i32.eq
      local.set 22
      local.get 3
      i32.const 7
      i32.eq
      local.set 23
      loop  ;; label = @2
        local.get 13
        local.get 0
        i32.load16_u
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 9
          i32.add
          i32.load
          local.set 1
          local.get 0
          local.get 11
          i32.add
          block (result i32)  ;; label = @4
            local.get 4
            i32.load16_s
            local.tee 2
            local.get 0
            local.get 12
            i32.add
            i32.load16_s
            local.tee 5
            i32.ge_s
            if  ;; label = @5
              local.get 4
              i32.load offset=8
              local.get 1
              i32.add
              local.get 4
              i32.load offset=4
              i32.sub
              br 1 (;@4;)
            end
            local.get 16
            i32.load16_s
            local.get 5
            i32.le_s
            if  ;; label = @5
              local.get 15
              i32.load
              local.get 1
              i32.add
              local.get 14
              i32.load
              i32.sub
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 17
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 1
                local.get 3
                local.set 2
                local.get 3
                i32.const 0
                i32.le_s
                br_if 1 (;@5;)
                loop  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 4
                      local.get 1
                      local.get 2
                      i32.add
                      i32.const 1
                      i32.shr_s
                      local.tee 7
                      i32.const 44
                      i32.mul
                      i32.add
                      local.tee 24
                      i32.load16_s
                      local.tee 6
                      local.get 5
                      i32.gt_s
                      if  ;; label = @10
                        local.get 7
                        local.set 2
                        br 1 (;@9;)
                      end
                      local.get 5
                      local.get 6
                      i32.le_s
                      br_if 1 (;@8;)
                      local.get 7
                      i32.const 1
                      i32.add
                      local.set 1
                    end
                    local.get 1
                    local.get 2
                    i32.lt_s
                    br_if 1 (;@7;)
                    br 3 (;@5;)
                  end
                end
                local.get 24
                i32.load offset=8
                br 2 (;@4;)
              end
              i32.const 0
              local.set 1
              block  ;; label = @6
                local.get 18
                br_if 0 (;@6;)
                local.get 4
                i32.load16_s
                local.tee 2
                local.get 5
                i32.ge_s
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 3
                  i32.const 1
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 4
                  i32.load16_s offset=44
                  local.tee 2
                  i32.le_s
                  if  ;; label = @8
                    i32.const 1
                    local.set 1
                    br 2 (;@6;)
                  end
                  local.get 19
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 4
                  i32.load16_s offset=88
                  local.tee 2
                  i32.le_s
                  if  ;; label = @8
                    i32.const 2
                    local.set 1
                    br 2 (;@6;)
                  end
                  local.get 20
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 4
                  i32.load16_s offset=132
                  local.tee 2
                  i32.le_s
                  if  ;; label = @8
                    i32.const 3
                    local.set 1
                    br 2 (;@6;)
                  end
                  local.get 3
                  i32.const 4
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 4
                  i32.load16_s offset=176
                  local.tee 2
                  i32.le_s
                  if  ;; label = @8
                    i32.const 4
                    local.set 1
                    br 2 (;@6;)
                  end
                  local.get 21
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 4
                  i32.load16_s offset=220
                  local.tee 2
                  i32.le_s
                  if  ;; label = @8
                    i32.const 5
                    local.set 1
                    br 2 (;@6;)
                  end
                  local.get 22
                  br_if 0 (;@7;)
                  local.get 5
                  local.get 4
                  i32.load16_s offset=264
                  local.tee 2
                  i32.le_s
                  if  ;; label = @8
                    i32.const 6
                    local.set 1
                    br 2 (;@6;)
                  end
                  local.get 23
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load16_s offset=308
                  local.tee 2
                  local.get 5
                  i32.lt_s
                  br_if 0 (;@7;)
                  i32.const 7
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 8
                i32.load16_u
                local.set 2
                local.get 3
                local.set 1
              end
              local.get 2
              i32.const 65535
              i32.and
              local.get 5
              i32.const 65535
              i32.and
              i32.ne
              br_if 0 (;@5;)
              local.get 4
              local.get 1
              i32.const 44
              i32.mul
              i32.add
              i32.load offset=8
              br 1 (;@4;)
            end
            local.get 4
            local.get 1
            i32.const 44
            i32.mul
            i32.add
            local.tee 6
            i32.const 44
            i32.sub
            local.set 7
            local.get 6
            i32.const 28
            i32.sub
            local.tee 1
            i32.load
            local.tee 2
            i32.eqz
            if  ;; label = @5
              local.get 1
              local.get 6
              i32.load offset=8
              local.get 6
              i32.const 36
              i32.sub
              i32.load
              i32.sub
              local.get 6
              i32.load16_s
              local.get 7
              i32.load16_s
              i32.sub
              call $fn_295
              local.tee 2
              i32.store
            end
            local.get 6
            i32.const 36
            i32.sub
            i32.load
            local.get 2
            i64.extend_i32_s
            local.get 5
            i64.extend_i32_s
            local.get 7
            i64.load16_s
            i64.sub
            i64.mul
            local.tee 25
            local.get 25
            i64.const 63
            i64.shr_s
            i64.add
            i64.const 32768
            i64.add
            i64.const 16
            i64.shr_u
            i32.wrap_i64
            i32.add
          end
          i32.store
          local.get 0
          local.get 0
          i32.load16_u
          local.get 9
          i32.or
          i32.store16
        end
        local.get 0
        i32.const 40
        i32.add
        local.tee 0
        local.get 10
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 2615
  (func $fn_2615 (type 5) (param i32 i32 i32) (result i32)
    (local i32 f32 f32)
    block  ;; label = @1
      local.get 1
      f32.load
      local.tee 4
      local.get 0
      f32.load
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=4
      local.tee 5
      local.get 0
      f32.load offset=4
      f32.ne
      br_if 0 (;@1;)
      local.get 4
      local.get 2
      f32.load
      f32.eq
      local.get 5
      local.get 2
      f32.load offset=4
      f32.eq
      i32.and
      return
    end
    i32.const 0)
  ;; Function 2616
  ;; Public source: FT_Get_Color_Glyph_Paint | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2616 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=8
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=580
      i32.load offset=144
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 5
      call_indirect (type 8)
      local.set 4
    end
    local.get 4)
  ;; Function 2617
  ;; Public source: FT_Done_Library | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2617 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      return
    end
    local.get 0
    i32.load offset=204
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 1
      i32.sub
      i32.store offset=204
      return
    end
    local.get 0
    i32.load
    local.set 10
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 20
      i32.add
      local.set 9
      loop  ;; label = @2
        block  ;; label = @3
          local.get 9
          local.get 7
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 8
          i32.load
          local.tee 2
          i32.load offset=8
          i32.const 106211
          call $fn_235
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=16
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=8
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=96
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=128
              local.tee 1
              i32.load offset=64
              local.tee 4
              if  ;; label = @6
                local.get 1
                local.get 4
                i32.const 1
                i32.sub
                i32.store offset=64
                br 1 (;@5;)
              end
              local.get 3
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=8
              local.set 4
              loop  ;; label = @6
                local.get 5
                local.get 1
                i32.load offset=8
                i32.ne
                if  ;; label = @7
                  local.get 1
                  i32.load offset=4
                  local.tee 1
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
              end
              local.get 1
              i32.load offset=4
              local.set 2
              block  ;; label = @6
                local.get 1
                i32.load
                local.tee 6
                if  ;; label = @7
                  local.get 6
                  local.get 2
                  i32.store offset=4
                  br 1 (;@6;)
                end
                local.get 3
                local.get 2
                i32.store offset=16
              end
              block  ;; label = @6
                local.get 2
                if  ;; label = @7
                  local.get 2
                  local.get 6
                  i32.store
                  br 1 (;@6;)
                end
                local.get 3
                local.get 6
                i32.store offset=20
              end
              local.get 4
              local.get 1
              local.get 4
              i32.load offset=8
              call_indirect (type 2)
              local.get 4
              local.get 5
              local.get 3
              call $fn_1794
              local.get 8
              i32.load offset=16
              local.set 2
            end
            local.get 2
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load offset=16
          local.set 1
        end
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 7
      loop  ;; label = @2
        block  ;; label = @3
          local.get 9
          local.get 7
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 8
          i32.load
          i32.load8_u
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 8
          i32.load offset=16
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          loop  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=8
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=96
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=128
              local.tee 1
              i32.load offset=64
              local.tee 4
              if  ;; label = @6
                local.get 1
                local.get 4
                i32.const 1
                i32.sub
                i32.store offset=64
                br 1 (;@5;)
              end
              local.get 3
              i32.load offset=16
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=8
              local.set 4
              loop  ;; label = @6
                local.get 5
                local.get 1
                i32.load offset=8
                i32.ne
                if  ;; label = @7
                  local.get 1
                  i32.load offset=4
                  local.tee 1
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
              end
              local.get 1
              i32.load offset=4
              local.set 2
              block  ;; label = @6
                local.get 1
                i32.load
                local.tee 6
                if  ;; label = @7
                  local.get 6
                  local.get 2
                  i32.store offset=4
                  br 1 (;@6;)
                end
                local.get 3
                local.get 2
                i32.store offset=16
              end
              block  ;; label = @6
                local.get 2
                if  ;; label = @7
                  local.get 2
                  local.get 6
                  i32.store
                  br 1 (;@6;)
                end
                local.get 3
                local.get 6
                i32.store offset=20
              end
              local.get 4
              local.get 1
              local.get 4
              i32.load offset=8
              call_indirect (type 2)
              local.get 4
              local.get 5
              local.get 3
              call $fn_1794
              local.get 8
              i32.load offset=16
              local.set 2
            end
            local.get 2
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load offset=16
          local.set 1
        end
        local.get 7
        i32.const 1
        i32.add
        local.tee 7
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.const 2
        i32.shl
        local.get 9
        i32.add
        i32.const 4
        i32.sub
        i32.load
        call $fn_5708
        local.get 0
        i32.load offset=16
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    local.get 10
    local.get 0
    local.get 10
    i32.load offset=8
    call_indirect (type 2))
  ;; Function 2618
  ;; Public source: FT_Get_Color_Glyph_Layer | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2618 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load offset=16
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=8
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=580
      i32.load offset=140
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 6
      call_indirect (type 10)
      local.set 5
    end
    local.get 5)
  ;; Function 2619
  ;; Public source: FT_Load_Sfnt_Table | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2619 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    i32.const 35
    local.set 5
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=8
      i32.const 8
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      i32.const 7
      local.set 5
      local.get 0
      i32.load offset=96
      local.tee 6
      i32.load
      i32.load offset=32
      local.tee 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.const 61321
      local.get 7
      call_indirect (type 3)
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 4
      local.get 6
      i32.load
      call_indirect (type 10)
      local.set 5
    end
    local.get 5)
  ;; Function 2620
  ;; Public source: FT_CMap_New | third_party/externals/freetype/src/base/ftbase.c | match: exact
  ;; Initial table slot: 1819
  (func $fn_2620 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    i32.const 6
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.load offset=100
        local.set 6
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load
            local.tee 5
            i32.const 0
            i32.le_s
            if  ;; label = @5
              local.get 5
              i32.eqz
              br_if 1 (;@4;)
              i32.const 6
              local.set 5
              br 2 (;@3;)
            end
            local.get 6
            local.get 5
            local.get 6
            i32.load offset=4
            call_indirect (type 3)
            local.tee 4
            i32.eqz
            if  ;; label = @5
              i32.const 64
              local.set 5
              i32.const 0
              local.set 4
              br 2 (;@3;)
            end
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 4
            i32.const 0
            local.get 5
            memory.fill
          end
          local.get 4
          local.get 2
          i64.load align=4
          i64.store align=4
          local.get 4
          local.get 2
          i32.load offset=8
          i32.store offset=8
          local.get 4
          local.get 0
          i32.store offset=12
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              local.tee 0
              if  ;; label = @6
                local.get 4
                local.get 1
                local.get 0
                call_indirect (type 3)
                local.tee 5
                br_if 1 (;@5;)
              end
              local.get 7
              i32.load offset=40
              local.set 2
              block (result i32)  ;; label = @6
                i32.const 6
                local.get 7
                i32.load offset=36
                local.tee 0
                i32.const 1
                i32.add
                local.tee 1
                local.get 0
                i32.or
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                drop
                local.get 1
                i32.eqz
                br_if 5 (;@1;)
                i32.const 10
                local.get 0
                i32.const 536870910
                i32.gt_s
                br_if 0 (;@6;)
                drop
                block  ;; label = @7
                  local.get 0
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.const 4
                    local.get 6
                    i32.load offset=4
                    call_indirect (type 3)
                    local.tee 0
                    br_if 4 (;@4;)
                    i32.const 0
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 6
                  local.get 0
                  i32.const 2
                  i32.shl
                  local.get 1
                  i32.const 2
                  i32.shl
                  local.get 2
                  local.get 6
                  i32.load offset=12
                  call_indirect (type 8)
                  local.tee 0
                  br_if 3 (;@4;)
                end
                i32.const 64
              end
              local.set 5
              local.get 7
              local.get 2
              i32.store offset=40
            end
            local.get 4
            i32.load
            i32.load offset=100
            local.set 0
            local.get 4
            i32.load offset=12
            i32.load offset=8
            local.tee 1
            if  ;; label = @5
              local.get 4
              local.get 1
              call_indirect (type 0)
            end
            local.get 0
            local.get 4
            local.get 0
            i32.load offset=8
            call_indirect (type 2)
            i32.const 0
            local.set 4
            br 1 (;@3;)
          end
          local.get 7
          local.get 0
          i32.store offset=40
          local.get 7
          local.get 7
          i32.load offset=36
          local.tee 1
          i32.const 1
          i32.add
          i32.store offset=36
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          local.get 4
          i32.store
          i32.const 0
          local.set 5
        end
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 4
        i32.store
      end
      local.get 5
      return
    end
    local.get 6
    local.get 2
    local.get 6
    i32.load offset=8
    call_indirect (type 2)
    unreachable)
  ;; Function 2621
  ;; Public source: FT_Select_Metrics | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2621 (type 2) (param i32 i32)
    (local i32 i32 i32 i64 i64 i64)
    local.get 0
    i32.load offset=88
    local.tee 2
    local.get 0
    i32.load offset=32
    local.get 1
    i32.const 4
    i32.shl
    i32.add
    local.tee 4
    i32.load offset=8
    local.tee 3
    i32.const 32
    i32.add
    i32.const 6
    i32.shr_u
    i32.store16 offset=12
    local.get 2
    local.get 4
    i32.load offset=12
    local.tee 1
    i32.const 32
    i32.add
    i32.const 6
    i32.shr_u
    i32.store16 offset=14
    local.get 0
    i32.load8_u offset=8
    i32.const 1
    i32.and
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i64.load16_u offset=68
        local.tee 5
        i64.eqz
        if  ;; label = @3
          i32.const 2147483647
          local.set 4
          i32.const -2147483647
          i32.const 2147483647
          local.get 3
          i32.const 0
          i32.lt_s
          select
          local.set 3
          br 1 (;@2;)
        end
        i32.const 0
        local.get 5
        i64.const 1
        i64.shr_u
        local.tee 6
        i64.const 0
        local.get 3
        i64.extend_i32_s
        local.tee 7
        i64.sub
        local.get 7
        local.get 3
        i32.const 0
        i32.lt_s
        local.tee 3
        select
        i64.const 16
        i64.shl
        i64.or
        local.get 5
        i64.div_u
        i32.wrap_i64
        local.tee 4
        i32.sub
        local.get 4
        local.get 3
        select
        local.set 3
        local.get 6
        i64.const 0
        local.get 1
        i64.extend_i32_s
        local.tee 7
        i64.sub
        local.get 7
        local.get 1
        i32.const 0
        i32.lt_s
        select
        i64.const 16
        i64.shl
        i64.or
        local.get 5
        i64.div_u
        i32.wrap_i64
        local.set 4
      end
      local.get 1
      i32.const 31
      i32.shr_u
      local.set 1
      local.get 2
      local.get 3
      i32.store offset=16
      local.get 2
      i32.const 0
      local.get 4
      i32.sub
      local.get 4
      local.get 1
      select
      local.tee 1
      i32.store offset=20
      local.get 2
      local.get 1
      i64.extend_i32_s
      local.tee 5
      local.get 0
      i64.load16_s offset=70
      i64.mul
      local.tee 6
      local.get 6
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      i32.const 63
      i32.add
      i32.const -64
      i32.and
      i32.store offset=24
      local.get 2
      local.get 0
      i64.load16_s offset=72
      local.get 5
      i64.mul
      local.tee 6
      local.get 6
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      i32.const -64
      i32.and
      i32.store offset=28
      local.get 2
      local.get 0
      i64.load16_s offset=74
      local.get 5
      i64.mul
      local.tee 5
      local.get 5
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      i32.const 32
      i32.add
      i32.const -64
      i32.and
      i32.store offset=32
      local.get 2
      local.get 0
      i64.load16_s offset=76
      local.get 3
      i64.extend_i32_s
      i64.mul
      local.tee 5
      local.get 5
      i64.const 63
      i64.shr_s
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      i32.const 32
      i32.add
      i32.const -64
      i32.and
      i32.store offset=36
      return
    end
    local.get 2
    v128.const i32x4 0x00010000 0x00010000 0x00000000 0x00000000
    local.get 1
    i32x4.replace_lane 2
    v128.store offset=16 align=4
    local.get 2
    local.get 4
    i32.load16_s
    i32.const 6
    i32.shl
    i32.store offset=32
    local.get 2
    local.get 3
    i32.store offset=36)
  ;; Function 2622
  ;; Public source: FT_Done_Size | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2622 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.eqz
      if  ;; label = @2
        return
      end
      local.get 1
      i32.load offset=96
      local.tee 6
      i32.eqz
      if  ;; label = @2
        return
      end
      local.get 1
      i32.load offset=108
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.load offset=8
      local.set 3
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.load offset=8
        i32.ne
        if  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 2
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 2
      i32.load offset=4
      local.set 4
      block  ;; label = @2
        local.get 2
        i32.load
        local.tee 5
        if  ;; label = @3
          local.get 5
          local.get 4
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 1
        local.get 4
        i32.store offset=108
      end
      block  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 4
          local.get 5
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        local.get 5
        i32.store offset=112
      end
      local.get 3
      local.get 2
      local.get 3
      i32.load offset=8
      call_indirect (type 2)
      block  ;; label = @2
        local.get 1
        i32.load offset=88
        local.get 0
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        i32.store offset=88
        local.get 1
        i32.load offset=108
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.load offset=8
        i32.store offset=88
      end
      local.get 6
      i32.load offset=12
      i32.load offset=60
      local.tee 1
      if  ;; label = @2
        local.get 0
        local.get 1
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=8
      local.tee 1
      if  ;; label = @2
        local.get 0
        local.get 1
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=40
      local.tee 1
      if  ;; label = @2
        local.get 3
        local.get 1
        local.get 3
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=40
      local.get 3
      local.get 0
      local.get 3
      i32.load offset=8
      call_indirect (type 2)
    end)
  ;; Function 2623
  ;; Public source: SkPath::isOval(SkRect*) const | src/core/SkPath.cpp | match: exact
  ;; Direct callers in the API: pencil_path_is_oval
  (func $fn_2623 (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 8
    i32.add
    local.get 0
    i32.load
    call $fn_5812
    local.get 2
    i32.load8_u offset=28
    local.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      v128.load offset=8 align=4
      v128.store align=4
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0
    local.get 0
    i32.const 1
    i32.and)
  ;; Function 2624
  ;; Public source: FT_New_Size | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2624 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      i32.const 35
      return
    end
    i32.const 6
    local.set 4
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=96
      local.tee 2
      i32.eqz
      if  ;; label = @2
        i32.const 34
        return
      end
      local.get 1
      i32.const 0
      i32.store
      local.get 0
      i32.load offset=100
      local.set 3
      block  ;; label = @2
        local.get 2
        i32.load offset=12
        local.tee 6
        i32.load offset=40
        local.tee 2
        i32.const 0
        i32.le_s
        if  ;; label = @3
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 3
        local.get 2
        local.get 3
        i32.load offset=4
        call_indirect (type 3)
        local.tee 5
        i32.eqz
        if  ;; label = @3
          i32.const 64
          return
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const 0
        local.get 2
        memory.fill
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 12
          local.get 3
          i32.load offset=4
          call_indirect (type 3)
          local.tee 2
          if  ;; label = @4
            local.get 5
            local.get 0
            i32.store
            local.get 3
            i32.const 36
            local.get 3
            i32.load offset=4
            call_indirect (type 3)
            local.tee 4
            i32.eqz
            if  ;; label = @5
              i32.const 64
              local.set 4
              br 2 (;@3;)
            end
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store align=1
            local.get 4
            i32.const 0
            i32.store offset=32 align=1
            local.get 4
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=1
            local.get 5
            local.get 4
            i32.store offset=40
            local.get 6
            i32.load offset=56
            local.tee 4
            if  ;; label = @5
              local.get 5
              local.get 4
              call_indirect (type 1)
              local.tee 4
              br_if 2 (;@3;)
            end
            local.get 1
            local.get 5
            i32.store
            local.get 2
            local.get 5
            i32.store offset=8
            local.get 2
            local.get 0
            i32.load offset=112
            local.tee 1
            i32.store
            local.get 2
            i32.const 0
            i32.store offset=4
            block  ;; label = @5
              local.get 1
              if  ;; label = @6
                local.get 1
                local.get 2
                i32.store offset=4
                br 1 (;@5;)
              end
              local.get 0
              local.get 2
              i32.store offset=108
            end
            local.get 0
            local.get 2
            i32.store offset=112
            i32.const 0
            return
          end
          i32.const 64
          local.set 4
          local.get 5
          i32.eqz
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 3
        local.get 2
        local.get 3
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 5
      i32.load offset=40
      local.tee 0
      if  ;; label = @2
        local.get 3
        local.get 0
        local.get 3
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 5
      i32.const 0
      i32.store offset=40
      local.get 3
      local.get 5
      local.get 3
      i32.load offset=8
      call_indirect (type 2)
    end
    local.get 4)
  ;; Function 2625
  ;; Public source: FT_Set_Transform | third_party/externals/freetype/src/base/ftbase.c | match: close
  (func $fn_2625 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 v128 v128)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=128
      local.tee 0
      i32.const 0
      i32.store offset=24
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=12
                local.tee 5
                local.get 5
                i32.const 31
                i32.shr_s
                local.tee 4
                i32.xor
                local.get 4
                i32.sub
                local.get 1
                i32.load offset=8
                local.tee 4
                local.get 4
                i32.const 31
                i32.shr_s
                local.tee 6
                i32.xor
                local.get 6
                i32.sub
                local.get 1
                v128.load64_zero align=4
                local.tee 8
                i32x4.abs
                local.tee 9
                i32x4.extract_lane 1
                local.get 9
                i32x4.extract_lane 0
                i32.or
                i32.or
                i32.or
                local.tee 3
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 8
                i32x4.extract_lane 1
                local.set 6
                local.get 8
                i32x4.extract_lane 0
                local.set 7
                local.get 3
                i32.const 32768
                i32.ge_u
                if  ;; label = @7
                  local.get 5
                  i32.const 17
                  local.get 3
                  i32.clz
                  i32.sub
                  local.tee 3
                  i32.shr_s
                  local.set 5
                  local.get 6
                  local.get 3
                  i32.shr_s
                  local.set 6
                  local.get 7
                  local.get 3
                  i32.shr_s
                  local.set 7
                  local.get 4
                  local.get 3
                  i32.shr_s
                  local.set 4
                end
                local.get 5
                local.get 7
                i32.mul
                local.get 4
                local.get 6
                i32.mul
                i32.sub
                local.tee 3
                local.get 3
                i32.const 31
                i32.shr_s
                local.tee 3
                i32.xor
                local.get 3
                i32.sub
                local.get 4
                local.get 4
                i32.mul
                local.get 5
                local.get 5
                i32.mul
                i32.add
                local.get 6
                local.get 6
                i32.mul
                i32.add
                local.get 7
                local.get 7
                i32.mul
                i32.add
                i32.const 5
                i32.shr_u
                i32.gt_u
                br_if 1 (;@5;)
              end
              local.get 0
              v128.const i32x4 0x00010000 0x00000000 0x00000000 0x00010000
              v128.store align=4
              local.get 0
              local.set 1
              br 1 (;@4;)
            end
            local.get 0
            local.get 1
            v128.load align=4
            v128.store align=4
            local.get 1
            i32.load offset=8
            local.get 1
            i32.load offset=4
            i32.or
            br_if 1 (;@3;)
          end
          local.get 1
          i32.load
          i32.const 65536
          i32.ne
          br_if 0 (;@3;)
          i32.const 2
          local.get 1
          i32.load offset=12
          i32.const 65536
          i32.eq
          br_if 1 (;@2;)
          drop
        end
        local.get 0
        i32.const 1
        i32.store offset=24
        i32.const 3
      end
      local.set 5
      local.get 0
      i32.const 16
      i32.add
      local.set 1
      block (result i32)  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 0
          i64.const 0
          i64.store offset=16 align=4
          i32.const 0
          br 1 (;@2;)
        end
        local.get 0
        local.get 2
        i64.load align=4
        i64.store offset=16 align=4
        local.get 2
        local.tee 1
        i32.load
      end
      local.get 1
      i32.load offset=4
      i32.or
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 5
      i32.store offset=24
    end)
  ;; Function 2626
  ;; Public source: ft_glyphslot_done | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2626 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 1
    i32.load offset=96
    local.tee 2
    i32.load offset=8
    local.set 4
    local.get 2
    i32.load offset=12
    local.get 1
    i32.load8_u offset=10
    i32.const 1
    i32.and
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=156
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4
        local.tee 3
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=152
        local.tee 6
        i32.load
        local.tee 7
        if  ;; label = @3
          local.get 4
          local.get 7
          local.get 4
          i32.load offset=8
          call_indirect (type 2)
          local.get 0
          i32.load offset=156
          local.tee 1
          i32.load offset=4
          local.set 3
        end
        local.get 6
        i32.const 0
        i32.store
        local.get 1
        local.get 3
        i32.const -3
        i32.and
        i32.store offset=4
      end
      local.get 0
      i32.load offset=152
      local.tee 1
      if  ;; label = @2
        local.get 4
        local.get 1
        local.get 4
        i32.load offset=8
        call_indirect (type 2)
      end
      local.get 0
      i32.const 0
      i32.store offset=152
    end
    i32.load offset=68
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=156
    local.tee 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=88
      return
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 3
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 0
        i32.load offset=88
        local.tee 5
        if  ;; label = @3
          local.get 0
          i32.load offset=4
          i32.load offset=100
          local.tee 1
          local.get 5
          local.get 1
          i32.load offset=8
          call_indirect (type 2)
          local.get 0
          i32.load offset=156
          local.tee 1
          i32.load offset=4
          local.set 3
        end
        local.get 0
        i32.const 0
        i32.store offset=88
        local.get 1
        local.get 3
        i32.const -2
        i32.and
        i32.store offset=4
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store offset=88
    end
    local.get 2
    i32.load
    i32.load8_u offset=1
    i32.const 2
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 1
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.load
        local.set 1
        local.get 2
        i32.load offset=24
        local.tee 3
        if  ;; label = @3
          local.get 1
          local.get 3
          local.get 1
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 2
        i32.const 0
        i32.store offset=24
        local.get 2
        i32.load offset=28
        local.tee 3
        if  ;; label = @3
          local.get 1
          local.get 3
          local.get 1
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 2
        i32.const 0
        i32.store offset=28
        local.get 2
        i32.load offset=32
        local.tee 3
        if  ;; label = @3
          local.get 1
          local.get 3
          local.get 1
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 2
        i32.const 0
        i32.store offset=32
        local.get 2
        i32.load offset=40
        local.tee 3
        if  ;; label = @3
          local.get 1
          local.get 3
          local.get 1
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 2
        i32.const 0
        i32.store offset=40
        local.get 2
        i32.load offset=52
        local.tee 3
        if  ;; label = @3
          local.get 1
          local.get 3
          local.get 1
          i32.load offset=8
          call_indirect (type 2)
        end
        local.get 2
        i32.const 0
        i32.store offset=20
        local.get 2
        i64.const 0
        i64.store offset=48 align=4
        local.get 2
        i32.const 0
        i32.store offset=36
        local.get 2
        i32.const 0
        i32.store offset=44
        local.get 2
        i32.const 0
        i32.store offset=12
        local.get 2
        i64.const 0
        i64.store offset=4 align=4
        local.get 2
        i32.const 0
        i32.store offset=88
        local.get 2
        local.get 2
        i64.load offset=20 align=4
        i64.store offset=56 align=4
        local.get 2
        i32.const -64
        i32.sub
        local.get 2
        i64.load offset=28 align=4
        i64.store align=4
        local.get 2
        local.get 2
        v128.load offset=36 align=4
        v128.store offset=72 align=4
        local.get 1
        local.get 2
        local.get 1
        i32.load offset=8
        call_indirect (type 2)
        local.get 0
        i32.load offset=156
        local.set 1
      end
      local.get 1
      i32.const 0
      i32.store
    end
    local.get 4
    local.get 1
    local.get 4
    i32.load offset=8
    call_indirect (type 2)
    local.get 0
    i32.const 0
    i32.store offset=156)
  ;; Function 2627
  ;; Public source: ft_hash_num_lookup | third_party/externals/freetype/src/base/ftbase.c | match: likely
  (func $fn_2627 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.store offset=8
    block  ;; label = @1
      local.get 1
      i32.load offset=20
      local.tee 3
      local.get 2
      i32.const 8
      i32.add
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      local.get 1
      i32.load offset=4
      i32.rem_u
      i32.const 2
      i32.shl
      i32.add
      local.tee 0
      i32.load
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 4
      i32.sub
      local.set 5
      loop  ;; label = @2
        local.get 4
        local.get 2
        i32.const 8
        i32.add
        local.get 1
        i32.load offset=16
        call_indirect (type 3)
        br_if 1 (;@1;)
        local.get 3
        local.get 0
        i32.const 4
        i32.sub
        local.tee 0
        i32.gt_u
        if  ;; label = @3
          local.get 5
          local.get 1
          i32.load offset=4
          i32.const 2
          i32.shl
          i32.add
          local.set 0
        end
        local.get 0
        i32.load
        local.tee 4
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load
    local.set 0
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    i32.const 4
    i32.add
    i32.const 0
    local.get 0
    select)
  ;; Function 2628
  ;; Public source: FT_GlyphLoader_Add | third_party/externals/freetype/src/base/ftbase.c | match: exact
  (func $fn_2628 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.load16_u offset=56
      if  ;; label = @2
        local.get 0
        i32.load offset=68
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          local.tee 1
          local.get 1
          i32.load16_u
          local.get 0
          i32.load16_u offset=22
          i32.add
          i32.store16
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 0
          i32.load16_u offset=56
          local.tee 4
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.load offset=84
      local.set 3
      local.get 0
      i32.const 0
      i32.store offset=84
      local.get 0
      i32.load16_u offset=58
      local.set 1
      local.get 0
      i32.const 0
      i32.store offset=56
      local.get 0
      local.get 1
      local.get 0
      i32.load16_u offset=22
      i32.add
      local.tee 2
      i32.store16 offset=22
      local.get 0
      local.get 0
      i32.load16_u offset=20
      local.get 4
      i32.add
      local.tee 4
      i32.store16 offset=20
      local.get 0
      local.get 3
      local.get 0
      i32.load offset=48
      i32.add
      local.tee 3
      i32.store offset=48
      local.get 0
      local.get 0
      i32.load offset=28
      local.tee 1
      local.get 2
      i32.const 65535
      i32.and
      local.tee 2
      i32.add
      i32.const 0
      local.get 1
      select
      i32.store offset=64
      local.get 0
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 2
      i32.const 3
      i32.shl
      local.tee 2
      i32.add
      i32.const 0
      local.get 1
      select
      i32.store offset=60
      local.get 0
      local.get 0
      i32.load offset=32
      local.tee 1
      local.get 4
      i32.const 65535
      i32.and
      i32.const 1
      i32.shl
      i32.add
      i32.const 0
      local.get 1
      select
      i32.store offset=68
      local.get 0
      i32.load8_u offset=16
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.load offset=40
        local.get 2
        i32.add
        i32.store offset=76
        local.get 0
        local.get 0
        i32.load offset=44
        local.get 2
        i32.add
        i32.store offset=80
      end
      local.get 0
      local.get 0
      i32.load offset=52
      local.tee 0
      local.get 3
      i32.const 5
      i32.shl
      i32.add
      i32.const 0
      local.get 0
      select
      i32.store offset=88
    end)
  ;; Function 2629
  ;; Initial table slot: 1458, 1459, 9022, 9023
  (func $fn_2629 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end)
  ;; Function 2630
  (func $fn_2630 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      i32.const 1853460
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853460
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 8
      call $allocate_or_abort_207
      local.tee 1
      i64.const 4294967296
      i64.store
      local.get 1
      i32.const 916564
      i32.store
      i32.const 1853456
      local.get 1
      i32.store
      i32.const 1853460
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853456
    i32.load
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
  ;; Function 2631
  ;; Public source: SkFontDescriptor::SkFontStyleWidthForWidthAxisValue(float) | src/core/SkFontDescriptor.cpp | match: exact
  (func $fn_2631 (type 63) (param f32) (result i32)
    local.get 0
    i32.const 135844
    i32.const 135904
    i32.const 9
    call $fn_5745
    f64.promote_f32
    f64.const 0x1p-1 (;=0.5;)
    f64.add
    f64.floor
    f32.demote_f64
    local.tee 0
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    local.get 0
    f32.const 0x1.fffffep+30 (;=2.14748e+09;)
    f32.lt
    select
    local.tee 0
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    local.get 0
    f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
    f32.gt
    select
    i32.trunc_sat_f32_s)
  ;; Function 2632
  (func $fn_2632 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=48
      local.tee 3
      local.get 0
      i32.load offset=44
      local.tee 1
      i32.sub
      local.tee 5
      local.get 3
      i32.const 2
      i32.shr_s
      local.tee 2
      local.get 2
      local.get 5
      i32.lt_s
      select
      i32.const 0
      local.get 1
      local.get 3
      i32.lt_s
      select
      local.tee 12
      local.get 0
      i32.load offset=40
      local.tee 1
      local.get 0
      i32.load offset=36
      i32.sub
      local.tee 2
      i32.const 0
      local.get 1
      local.get 2
      i32.ge_u
      select
      local.tee 5
      local.get 1
      i32.const 2
      i32.shr_u
      local.tee 2
      local.get 2
      local.get 5
      i32.lt_u
      select
      i32.const 0
      local.get 5
      select
      local.tee 13
      i32.or
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=20
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 24
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 9
        local.get 12
        i32.ge_s
        local.get 10
        local.get 13
        i32.ge_u
        i32.and
        br_if 1 (;@1;)
        local.get 1
        i32.load offset=300
        local.set 5
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 1
            i32.load offset=304
            local.tee 3
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 4
              local.get 5
              br 1 (;@4;)
            end
            local.get 3
            local.get 3
            i32.load
            i32.load offset=8
            call_indirect (type 1)
            i32.eqz
            br_if 1 (;@3;)
            i32.const -1
            i32.const 0
            local.get 1
            i32.load offset=304
            select
            local.set 4
            local.get 1
            i32.load offset=300
          end
          local.set 6
          local.get 1
          i32.load offset=308
          local.set 3
          local.get 0
          local.get 0
          i32.load offset=48
          i32.const 1
          i32.sub
          i32.store offset=48
          local.get 0
          local.get 0
          i32.load offset=52
          local.get 4
          i32.add
          i32.store offset=52
          local.get 0
          local.get 0
          i32.load offset=40
          local.get 3
          i32.sub
          i32.store offset=40
          local.get 1
          i32.load offset=296
          local.set 4
          block  ;; label = @4
            local.get 6
            if  ;; label = @5
              local.get 6
              local.get 4
              i32.store offset=296
              br 1 (;@4;)
            end
            local.get 0
            local.get 4
            i32.store offset=16
          end
          block  ;; label = @4
            local.get 4
            if  ;; label = @5
              local.get 4
              local.get 6
              i32.store offset=300
              br 1 (;@4;)
            end
            local.get 0
            local.get 6
            i32.store offset=20
          end
          local.get 9
          i32.const 1
          i32.add
          local.set 9
          local.get 3
          local.get 10
          i32.add
          local.set 10
          local.get 1
          i32.const 1
          i32.store8 offset=312
          local.get 1
          i64.const 0
          i64.store offset=296 align=4
          local.get 1
          i32.load offset=96
          local.set 11
          i32.const 0
          local.set 6
          block  ;; label = @4
            local.get 2
            i32.load offset=4
            local.tee 8
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 1
            local.get 11
            i32.load
            local.tee 1
            local.get 1
            i32.const 1
            i32.le_u
            select
            local.tee 4
            local.get 8
            i32.const 1
            i32.sub
            i32.and
            local.set 7
            block  ;; label = @5
              loop  ;; label = @6
                local.get 2
                i32.load offset=8
                local.get 7
                i32.const 3
                i32.shl
                i32.add
                local.tee 3
                i32.load
                local.tee 1
                i32.eqz
                br_if 2 (;@4;)
                block  ;; label = @7
                  local.get 1
                  local.get 4
                  i32.eq
                  if  ;; label = @8
                    local.get 11
                    local.get 3
                    i32.load offset=4
                    i32.load offset=96
                    call $fn_981
                    br_if 1 (;@7;)
                    local.get 2
                    i32.load offset=4
                    local.set 8
                  end
                  local.get 7
                  local.get 8
                  i32.const 0
                  local.get 7
                  i32.const 0
                  i32.le_s
                  select
                  i32.add
                  i32.const 1
                  i32.sub
                  local.set 7
                  local.get 6
                  i32.const 1
                  i32.add
                  local.tee 6
                  local.get 8
                  i32.lt_s
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
              end
              local.get 2
              local.get 7
              call $fn_5729
              local.get 2
              i32.load offset=4
              local.tee 1
              i32.const 5
              i32.ge_s
              if  ;; label = @6
                local.get 2
                i32.load
                i32.const 2
                i32.shl
                local.get 1
                i32.gt_s
                br_if 1 (;@5;)
                local.get 2
                local.get 1
                i32.const 1
                i32.shr_u
                call $fn_5730
              end
            end
          end
        end
        local.get 5
        local.tee 1
        br_if 0 (;@2;)
      end
    end)
  ;; Function 2633
  (func $fn_2633 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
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
            i32.load8_u offset=4
            local.tee 1
            i32.const 1
            i32.sub
            br_table 1 (;@3;) 0 (;@4;) 3 (;@1;)
          end
          local.get 0
          i32.load
          local.set 4
          local.get 0
          i32.const 0
          i32.store
          call $fn_979
          local.set 1
          local.get 4
          i32.load
          local.set 5
          local.get 1
          i32.const 4
          i32.add
          local.set 3
          local.get 1
          i32.const 1
          i32.atomic.rmw.sub offset=4
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 3
            call $fn_253
          end
          local.get 2
          i32.const 8
          i32.add
          local.get 1
          local.get 5
          call $fn_5731
          local.get 1
          call $fn_2632
          local.get 1
          i32.const 1
          i32.atomic.rmw.add offset=4
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 3
            i32.const 1
            call $fn_255
          end
          block  ;; label = @4
            local.get 0
            i32.load8_u offset=4
            local.tee 1
            i32.const 255
            i32.ne
            if  ;; label = @5
              local.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.load offset=8
                local.set 3
                local.get 2
                i32.const 0
                i32.store offset=8
                local.get 0
                i32.load
                local.set 1
                local.get 0
                local.get 3
                i32.store
                local.get 1
                i32.eqz
                br_if 2 (;@4;)
                local.get 1
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 2
                i32.load offset=8
                local.tee 1
                i32.eqz
                br_if 2 (;@4;)
                local.get 1
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 2 (;@4;)
                local.get 1
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 0)
                br 2 (;@4;)
              end
              local.get 2
              i32.const 14
              i32.add
              local.get 0
              local.get 1
              i32.const 2
              i32.shl
              i32.const 916408
              i32.add
              i32.load
              call_indirect (type 2)
            end
            local.get 2
            i32.load offset=8
            local.set 1
            local.get 0
            i32.const 0
            i32.store8 offset=4
            local.get 0
            local.get 1
            i32.store
          end
          local.get 4
          call $fn_1559
          call $free
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.set 4
        local.get 0
        i32.const 0
        i32.store
        local.get 2
        i32.const 4
        i32.add
        call $fn_979
        local.get 4
        call $fn_1238
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=4
          local.tee 1
          i32.const 255
          i32.ne
          if  ;; label = @4
            local.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.load offset=4
              local.set 3
              local.get 2
              i32.const 0
              i32.store offset=4
              local.get 0
              i32.load
              local.set 1
              local.get 0
              local.get 3
              i32.store
              local.get 1
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 1
                local.get 1
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 2
              i32.load offset=4
              local.tee 1
              i32.eqz
              br_if 2 (;@3;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 2 (;@3;)
              local.get 1
              local.get 1
              i32.load
              i32.load offset=8
              call_indirect (type 0)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 15
            i32.add
            local.get 0
            local.get 1
            i32.const 2
            i32.shl
            i32.const 916408
            i32.add
            i32.load
            call_indirect (type 2)
          end
          local.get 2
          i32.load offset=4
          local.set 1
          local.get 0
          i32.const 0
          i32.store8 offset=4
          local.get 0
          local.get 1
          i32.store
        end
        local.get 4
        call $fn_422
        call $free
      end
      local.get 0
      i32.load8_u offset=4
      local.set 1
    end
    local.get 1
    if  ;; label = @1
      call $fn_237
      unreachable
    end
    local.get 0
    i32.load
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2634
  ;; Public source: skcpu::DrawTreatAAStrokeAsHairline(float, SkMatrix const&, float*) | src/core/SkDraw.cpp | match: exact
  (func $fn_2634 (type 137) (param f32 i32 i32) (result i32)
    (local i32 i32 i32 v128 v128)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=36
    local.tee 4
    i32.const 192
    i32.and
    i32.const 128
    i32.eq
    if  ;; label = @1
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
      local.tee 4
      i32.store offset=36
    end
    block  ;; label = @1
      local.get 4
      i32.const 8
      i32.and
      br_if 0 (;@1;)
      local.get 3
      i32.const 2
      i32.store offset=28
      local.get 3
      i32.const 2
      i32.store offset=20
      local.get 3
      local.get 0
      f32.store offset=60
      local.get 3
      i64.const 0
      i64.store offset=52 align=4
      local.get 3
      local.get 0
      f32.store offset=48
      local.get 3
      local.get 3
      i32.const 32
      i32.add
      i32.store offset=24
      local.get 3
      local.get 3
      i64.load offset=24 align=4
      i64.store offset=8
      local.get 3
      local.get 3
      i32.const 48
      i32.add
      i32.store offset=16
      local.get 3
      local.get 3
      i64.load offset=16 align=4
      i64.store
      local.get 1
      local.get 3
      i32.const 8
      i32.add
      local.get 3
      call $via_picture_recorder_finish_587
      local.get 3
      v128.load offset=32
      local.tee 6
      local.get 6
      i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
      f32x4.abs
      local.tee 7
      local.get 6
      local.get 6
      i8x16.shuffle 4 5 6 7 12 13 14 15 0 1 2 3 0 1 2 3
      f32x4.abs
      local.tee 6
      f32x4.pmax
      local.get 6
      local.get 7
      f32x4.pmin
      v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
      f32x4.mul
      f32x4.add
      local.tee 6
      v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
      f32x4.le
      local.tee 7
      i64x2.extract_lane 0
      local.get 7
      i64x2.extend_low_i32x4_s
      i64x2.extract_lane 1
      i64.and
      i32.wrap_i64
      local.set 5
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 6
      f32x4.extract_lane 0
      f64.promote_f32
      local.get 6
      f32x4.extract_lane 1
      f64.promote_f32
      f64.add
      f64.const 0x1p-1 (;=0.5;)
      f64.mul
      f32.demote_f64
      f32.store
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0
    local.get 5
    i32.const 1
    i32.and)
  ;; Function 2635
  ;; Public source: SkString::SkString(std::__2::basic_string_view<char, std::__2::char_traits<char>>) | src/core/SkString.cpp | match: close
  (func $fn_2635 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store
    local.get 1
    i32.load offset=4
    local.tee 2
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 1853300
      i32.store
      local.get 0
      return
    end
    block  ;; label = @1
      local.get 2
      i32.const -10
      i32.gt_u
      br_if 0 (;@1;)
      local.get 2
      i32.const 12
      i32.add
      local.tee 3
      local.get 2
      i32.const 9
      i32.add
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load
      local.set 4
      local.get 3
      i32.const -4
      i32.and
      call $allocate_or_abort_207
      local.tee 1
      i32.const 0
      i32.store8 offset=8
      local.get 1
      i32.const 1
      i32.store offset=4
      local.get 1
      local.get 2
      i32.store
      local.get 1
      i32.const 8
      i32.add
      local.set 3
      block  ;; label = @2
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 4
        local.get 2
        memory.copy
      end
      local.get 2
      local.get 3
      i32.add
      i32.const 0
      i32.store8
      local.get 0
      i32.load
      local.set 2
      local.get 0
      local.get 1
      i32.store
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        call $free
      end
      local.get 0
      return
    end
    call $fn_1138
    unreachable)
  ;; Function 2636
  ;; Public source: skcpu::Draw::drawDevicePoints(SkCanvas::PointMode, SkSpan<SkPoint const, 4294967295ul>, SkPaint const&, SkDevice*) const | src/core/SkDraw.cpp | match: likely
  (func $fn_2636 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 v128)
    global.get 0
    i32.const 256
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    i32.load offset=4
    local.set 9
    local.get 1
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 2
      local.get 9
      i32.const -2
      i32.and
      local.tee 9
      i32.store offset=4
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 9
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=40
        i32.load8_u offset=41
        br_if 0 (;@2;)
        i32.const 1
        local.set 6
        local.get 2
        i32.load
        local.tee 7
        f32.load
        local.tee 16
        local.get 16
        f32.sub
        local.set 16
        local.get 9
        i32.const 1
        i32.shl
        local.tee 8
        i32.const 2
        i32.ge_s
        if  ;; label = @3
          local.get 8
          i32.const 1
          i32.sub
          local.set 10
          local.get 8
          i32.const 2
          i32.sub
          i32.const 3
          i32.ge_u
          if  ;; label = @4
            local.get 7
            i32.const 12
            i32.add
            local.set 11
            local.get 7
            i32.const 8
            i32.add
            local.set 12
            local.get 7
            i32.const 4
            i32.add
            local.set 13
            local.get 10
            i32.const -4
            i32.and
            local.set 14
            loop  ;; label = @5
              local.get 16
              local.get 7
              local.get 6
              i32.const 2
              i32.shl
              local.tee 8
              i32.add
              f32.load
              f32.mul
              local.get 8
              local.get 13
              i32.add
              f32.load
              f32.mul
              local.get 8
              local.get 12
              i32.add
              f32.load
              f32.mul
              local.get 8
              local.get 11
              i32.add
              f32.load
              f32.mul
              local.set 16
              local.get 6
              i32.const 4
              i32.add
              local.set 6
              local.get 15
              i32.const 4
              i32.add
              local.tee 15
              local.get 14
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 10
          i32.const 3
          i32.and
          local.set 10
          i32.const 0
          local.set 8
          loop  ;; label = @4
            local.get 16
            local.get 7
            local.get 6
            i32.const 2
            i32.shl
            i32.add
            f32.load
            f32.mul
            local.set 16
            local.get 6
            i32.const 1
            i32.add
            local.set 6
            local.get 8
            i32.const 1
            i32.add
            local.tee 8
            local.get 10
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 16
        local.get 16
        f32.ne
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 3 (;@2;)
            end
            local.get 5
            i32.const 180
            i32.add
            local.get 3
            call $fn_286
            local.tee 1
            local.get 1
            i32.load offset=48
            i32.const -193
            i32.and
            i32.store offset=48
            local.get 1
            f32.load offset=40
            local.tee 17
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.set 16
            block  ;; label = @5
              local.get 1
              i32.load offset=48
              i32.const 12
              i32.and
              i32.const 4
              i32.eq
              if  ;; label = @6
                local.get 4
                if  ;; label = @7
                  local.get 7
                  local.get 9
                  i32.const 3
                  i32.shl
                  i32.add
                  local.set 0
                  loop  ;; label = @8
                    local.get 7
                    f32.load
                    local.set 17
                    local.get 5
                    local.get 16
                    local.get 7
                    f32.load offset=4
                    local.tee 18
                    f32.add
                    f32.store offset=92
                    local.get 5
                    local.get 16
                    local.get 17
                    f32.add
                    f32.store offset=88
                    local.get 5
                    local.get 18
                    local.get 16
                    f32.sub
                    f32.store offset=84
                    local.get 5
                    local.get 17
                    local.get 16
                    f32.sub
                    f32.store offset=80
                    local.get 4
                    local.get 5
                    i32.const 80
                    i32.add
                    local.get 1
                    local.get 4
                    i32.load
                    i32.load offset=140
                    call_indirect (type 4)
                    local.get 7
                    i32.const 8
                    i32.add
                    local.tee 7
                    local.get 0
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  br 2 (;@5;)
                end
                local.get 5
                i32.const 240
                i32.add
                f32.const 0x0p+0 (;=0;)
                f32.const 0x0p+0 (;=0;)
                local.get 16
                i32.const 0
                call $via_path_make_circle_5683
                local.get 5
                i64.const 69784829952
                i64.store offset=112
                local.get 5
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=96
                local.get 5
                v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                v128.store offset=80
                local.get 7
                local.get 9
                i32.const 3
                i32.shl
                i32.add
                local.set 2
                loop  ;; label = @7
                  local.get 5
                  i32.const 80
                  i32.add
                  local.tee 3
                  local.get 7
                  f32.load
                  local.get 7
                  f32.load offset=4
                  call $fn_292
                  local.get 0
                  local.get 5
                  i32.const 240
                  i32.add
                  local.tee 4
                  local.get 1
                  local.get 3
                  i32.const 0
                  call $fn_832
                  local.get 7
                  i32.const 8
                  i32.add
                  local.tee 7
                  local.get 2
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 4
                call $fn_217
                drop
                local.get 1
                call $fn_249
                drop
                br 4 (;@2;)
              end
              local.get 5
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=80 align=8
              local.get 7
              local.get 9
              i32.const 3
              i32.shl
              i32.add
              local.set 2
              local.get 4
              i32.eqz
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 5
                  local.get 7
                  f32.load
                  local.get 16
                  f32.sub
                  local.tee 18
                  f32.store offset=80
                  local.get 7
                  f32.load offset=4
                  local.set 19
                  local.get 5
                  local.get 17
                  local.get 18
                  f32.add
                  f32.store offset=88
                  local.get 5
                  local.get 19
                  local.get 16
                  f32.sub
                  local.tee 18
                  f32.store offset=84
                  local.get 5
                  local.get 17
                  local.get 18
                  f32.add
                  f32.store offset=92
                  local.get 0
                  local.get 5
                  i32.const 80
                  i32.add
                  local.get 1
                  i32.const 0
                  i32.const 0
                  call $fn_1383
                  local.get 7
                  i32.const 8
                  i32.add
                  local.tee 7
                  local.get 2
                  i32.ne
                  br_if 0 (;@7;)
                  br 2 (;@5;)
                end
                unreachable
              end
              loop  ;; label = @6
                local.get 5
                local.get 7
                f32.load
                local.get 16
                f32.sub
                local.tee 18
                f32.store offset=80
                local.get 7
                f32.load offset=4
                local.set 19
                local.get 5
                local.get 17
                local.get 18
                f32.add
                f32.store offset=88
                local.get 5
                local.get 19
                local.get 16
                f32.sub
                local.tee 18
                f32.store offset=84
                local.get 5
                local.get 17
                local.get 18
                f32.add
                f32.store offset=92
                local.get 4
                local.get 5
                i32.const 80
                i32.add
                local.get 1
                local.get 4
                i32.load
                i32.load offset=132
                call_indirect (type 4)
                local.get 7
                i32.const 8
                i32.add
                local.tee 7
                local.get 2
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 1
            call $fn_249
            drop
            br 2 (;@2;)
          end
          local.get 9
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 5
          i32.const 240
          i32.add
          local.get 3
          f32.const 0x1p+0 (;=1;)
          call $via_path_make_stroked_791
          local.set 10
          local.get 5
          i32.const 180
          i32.add
          local.tee 6
          i32.const 0
          i32.store offset=8
          local.get 6
          i64.const 0
          i64.store align=4
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=20 align=4
          local.get 6
          i32.const 36
          i32.add
          i32.const 0
          call $fn_524
          drop
          local.get 6
          i32.const 44
          i32.add
          i32.const 0
          call $fn_524
          drop
          local.get 6
          i32.const 52
          i32.add
          i32.const 0
          call $fn_524
          drop
          local.get 6
          i64.const 4575657222473777152
          i64.store offset=12 align=4
          local.get 6
          local.set 8
          local.get 7
          v128.load align=4
          local.set 20
          local.get 5
          i32.const 2
          i32.store offset=148
          local.get 5
          local.get 20
          v128.store offset=80
          local.get 5
          local.get 5
          i32.const 80
          i32.add
          local.tee 6
          i32.store offset=144
          local.get 5
          local.get 5
          i64.load offset=144 align=4
          i64.store offset=32
          local.get 5
          i32.const 172
          i32.add
          local.tee 7
          local.get 5
          i32.const 32
          i32.add
          i32.const 0
          call $fn_1239
          local.get 5
          local.get 0
          i32.load offset=40
          local.tee 11
          i32.const 0
          i32.const 20
          local.get 11
          i32.load8_u offset=40
          select
          i32.add
          v128.load align=4
          f32x4.convert_i32x4_s
          v128.store offset=144
          local.get 3
          i32.load
          local.tee 11
          local.get 8
          local.get 7
          local.get 10
          local.get 0
          i32.load offset=36
          local.get 5
          i32.const 144
          i32.add
          local.get 11
          i32.load
          i32.load offset=36
          call_indirect (type 12)
          if  ;; label = @4
            local.get 6
            local.get 3
            call $fn_286
            local.set 1
            local.get 5
            i32.const 0
            i32.store offset=76
            local.get 1
            local.get 5
            i32.const 76
            i32.add
            call $fn_626
            block  ;; label = @5
              local.get 5
              i32.load offset=76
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
            local.get 1
            local.get 1
            i32.load offset=48
            i32.const -193
            i32.and
            i32.store offset=48
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 8
                  i32.const 44
                  i32.add
                  local.tee 2
                  i32.load
                  i32.load offset=56
                  if  ;; label = @8
                    local.get 4
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 4
                    local.get 2
                    local.get 1
                    local.get 4
                    i32.load
                    i32.load offset=156
                    call_indirect (type 4)
                  end
                  local.get 8
                  i32.const 52
                  i32.add
                  local.tee 6
                  i32.load
                  i32.load offset=56
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 4
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 4
                  local.get 6
                  local.get 1
                  local.get 4
                  i32.load
                  i32.load offset=156
                  call_indirect (type 4)
                  br 2 (;@5;)
                end
                local.get 0
                local.get 2
                local.get 1
                i32.const 0
                i32.const 0
                call $fn_832
                local.get 8
                i32.const 52
                i32.add
                local.tee 6
                i32.load
                i32.load offset=56
                i32.eqz
                br_if 1 (;@5;)
              end
              local.get 0
              local.get 6
              local.get 1
              i32.const 0
              i32.const 0
              call $fn_832
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 8
                f32.load offset=12
                local.get 8
                f32.load offset=16
                f32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load offset=48
                  i32.const -13
                  i32.and
                  local.get 8
                  i32.load offset=4
                  i32.const 1
                  i32.and
                  i32.const 2
                  i32.shl
                  i32.or
                  i32.store offset=48
                  local.get 8
                  i32.load offset=8
                  local.set 2
                  local.get 8
                  i32.load
                  local.set 3
                  local.get 4
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 5
                  local.get 2
                  i32.store offset=72
                  local.get 5
                  local.get 3
                  i32.store offset=68
                  local.get 4
                  i32.load
                  i32.load offset=128
                  local.set 0
                  local.get 5
                  local.get 5
                  i64.load offset=68 align=4
                  i64.store offset=24
                  local.get 4
                  i32.const 0
                  local.get 5
                  i32.const 24
                  i32.add
                  local.get 1
                  local.get 0
                  call_indirect (type 6)
                  br 2 (;@5;)
                end
                local.get 5
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=40 align=8
                local.get 8
                i32.load offset=8
                local.tee 2
                i32.eqz
                br_if 1 (;@5;)
                local.get 8
                i32.load
                local.tee 6
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                local.set 2
                local.get 4
                i32.eqz
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 8
                    f32.load offset=12
                    local.set 16
                    local.get 6
                    f32.load
                    local.set 17
                    local.get 5
                    local.get 6
                    f32.load offset=4
                    local.tee 18
                    local.get 8
                    f32.load offset=16
                    local.tee 19
                    f32.add
                    f32.store offset=52
                    local.get 5
                    local.get 17
                    local.get 16
                    f32.add
                    f32.store offset=48
                    local.get 5
                    local.get 18
                    local.get 19
                    f32.sub
                    f32.store offset=44
                    local.get 5
                    local.get 17
                    local.get 16
                    f32.sub
                    f32.store offset=40
                    local.get 0
                    local.get 5
                    i32.const 40
                    i32.add
                    local.get 1
                    i32.const 0
                    i32.const 0
                    call $fn_1383
                    local.get 6
                    i32.const 8
                    i32.add
                    local.tee 6
                    local.get 2
                    i32.ne
                    br_if 0 (;@8;)
                    br 3 (;@5;)
                  end
                  unreachable
                end
                loop  ;; label = @7
                  local.get 8
                  f32.load offset=12
                  local.set 16
                  local.get 6
                  f32.load
                  local.set 17
                  local.get 5
                  local.get 6
                  f32.load offset=4
                  local.tee 18
                  local.get 8
                  f32.load offset=16
                  local.tee 19
                  f32.add
                  f32.store offset=52
                  local.get 5
                  local.get 17
                  local.get 16
                  f32.add
                  f32.store offset=48
                  local.get 5
                  local.get 18
                  local.get 19
                  f32.sub
                  f32.store offset=44
                  local.get 5
                  local.get 17
                  local.get 16
                  f32.sub
                  f32.store offset=40
                  local.get 4
                  local.get 5
                  i32.const 40
                  i32.add
                  local.get 1
                  local.get 4
                  i32.load
                  i32.load offset=132
                  call_indirect (type 4)
                  local.get 6
                  i32.const 8
                  i32.add
                  local.tee 6
                  local.get 2
                  i32.ne
                  br_if 0 (;@7;)
                end
                br 1 (;@5;)
              end
              local.get 5
              local.get 2
              i32.store offset=64
              local.get 5
              local.get 3
              i32.store offset=60
              local.get 5
              local.get 5
              i64.load offset=60 align=4
              i64.store offset=16
              local.get 0
              i32.const 0
              local.get 5
              i32.const 16
              i32.add
              local.get 1
              i32.const 0
              call $fn_2636
            end
            local.get 1
            call $fn_249
            drop
            local.get 5
            i32.const 172
            i32.add
            call $fn_217
            drop
            local.get 8
            call $fn_5752
            br 2 (;@2;)
          end
          local.get 5
          i32.const 172
          i32.add
          call $fn_217
          drop
          local.get 8
          call $fn_5752
        end
        local.get 5
        i32.const 180
        i32.add
        local.get 3
        call $fn_286
        local.tee 3
        local.get 3
        i32.load offset=48
        i32.const -193
        i32.and
        i32.const 64
        i32.or
        i32.store offset=48
        local.get 9
        i32.const 1
        i32.sub
        local.tee 7
        if  ;; label = @3
          i32.const 2
          i32.const 1
          local.get 1
          i32.const 1
          i32.eq
          select
          local.set 1
          local.get 2
          i32.load
          local.set 2
          i32.const 0
          local.set 6
          loop  ;; label = @4
            local.get 6
            local.get 9
            i32.ge_u
            br_if 3 (;@1;)
            local.get 6
            local.get 7
            i32.ge_u
            br_if 3 (;@1;)
            local.get 2
            local.get 6
            i32.const 3
            i32.shl
            i32.add
            v128.load align=4
            local.set 20
            local.get 5
            i32.const 2
            i32.store offset=244
            local.get 5
            local.get 20
            v128.store offset=80
            local.get 5
            local.get 5
            i32.const 80
            i32.add
            i32.store offset=240
            local.get 5
            local.get 5
            i64.load offset=240 align=4
            i64.store offset=8
            local.get 5
            i32.const 144
            i32.add
            local.tee 8
            local.get 5
            i32.const 8
            i32.add
            i32.const 0
            call $fn_1239
            block  ;; label = @5
              local.get 4
              if  ;; label = @6
                local.get 4
                local.get 8
                local.get 3
                local.get 4
                i32.load
                i32.load offset=156
                call_indirect (type 4)
                br 1 (;@5;)
              end
              local.get 0
              local.get 5
              i32.const 144
              i32.add
              local.get 3
              i32.const 0
              i32.const 0
              call $fn_832
            end
            local.get 5
            i32.const 144
            i32.add
            call $fn_217
            drop
            local.get 1
            local.get 6
            i32.add
            local.tee 6
            local.get 7
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 3
        call $fn_249
        drop
      end
      local.get 5
      i32.const 256
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 2637
  ;; Public source: SkBulkGlyphMetricsAndPaths::glyphs(SkSpan<unsigned short const, 4294967295ul>) | src/core/SkStrikeSpec.cpp | match: exact
  (func $fn_2637 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load
    local.set 3
    local.get 2
    i32.load offset=4
    local.tee 5
    local.get 1
    i32.load offset=88
    i32.ne
    if  ;; label = @1
      local.get 1
      i32.const 4
      i32.add
      local.tee 6
      local.get 3
      i32.ne
      if  ;; label = @2
        local.get 3
        call $free_if_nonzero_208
      end
      block (result i32)  ;; label = @2
        local.get 5
        i32.const 22
        i32.ge_s
        if  ;; label = @3
          local.get 5
          i32.const 4
          call $fn_277
          br 1 (;@2;)
        end
        local.get 6
        i32.const 0
        local.get 5
        i32.const 0
        i32.gt_s
        select
      end
      local.set 3
      local.get 1
      local.get 5
      i32.store offset=88
      local.get 1
      local.get 3
      i32.store
    end
    local.get 1
    i32.load offset=92
    local.set 1
    local.get 4
    local.get 2
    i64.load align=4
    local.tee 7
    i64.store
    local.get 4
    local.get 7
    i64.store offset=8
    local.get 0
    local.get 1
    local.get 4
    local.get 3
    call $fn_5733
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2638
  ;; Public source: operator==(SkPath const&, SkPath const&) | src/core/SkPath.cpp | match: exact
  ;; Direct call path from pencil_path_equals
  ;; Direct callers in the API: pencil_path_equals
  (func $via_path_equals_2638 (type 3) (param i32 i32) (result i32)
    (local i64 i64 i64 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.load8_u offset=4
    local.get 1
    i32.load8_u offset=4
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    block (result i32)  ;; label = @1
      i32.const 1
      local.get 0
      i32.load
      local.tee 5
      local.get 1
      i32.load
      local.tee 6
      i32.eq
      br_if 0 (;@1;)
      drop
      block  ;; label = @2
        local.get 5
        i64.load offset=36 align=4
        local.tee 2
        i64.const 32
        i64.shr_u
        local.tee 3
        local.get 6
        i64.load offset=36 align=4
        local.tee 4
        i64.const 32
        i64.shr_u
        i64.ne
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i64.const 4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 2
          i32.wrap_i64
          local.tee 0
          local.get 4
          i32.wrap_i64
          local.tee 1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 3
          i32.wrap_i64
          i32.const 3
          i32.shl
          i32.add
          local.set 7
          loop  ;; label = @4
            local.get 0
            f32.load
            local.get 1
            f32.load
            f32.ne
            br_if 2 (;@2;)
            local.get 0
            f32.load offset=4
            local.get 1
            f32.load offset=4
            f32.ne
            br_if 2 (;@2;)
            local.get 1
            i32.const 8
            i32.add
            local.set 1
            local.get 0
            i32.const 8
            i32.add
            local.tee 0
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        i64.load offset=44 align=4
        local.tee 2
        i64.const 32
        i64.shr_u
        local.tee 3
        local.get 6
        i64.load offset=44 align=4
        local.tee 4
        i64.const 32
        i64.shr_u
        i64.ne
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i64.const 4294967296
          i64.lt_u
          br_if 0 (;@3;)
          local.get 2
          i32.wrap_i64
          local.tee 0
          local.get 4
          i32.wrap_i64
          local.tee 1
          i32.eq
          br_if 0 (;@3;)
          local.get 0
          local.get 3
          i32.wrap_i64
          i32.const 2
          i32.shl
          i32.add
          local.set 7
          loop  ;; label = @4
            local.get 0
            f32.load
            local.get 1
            f32.load
            f32.ne
            br_if 2 (;@2;)
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            local.get 0
            i32.const 4
            i32.add
            local.tee 0
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        i64.load offset=52 align=4
        local.tee 2
        i64.const 32
        i64.shr_u
        local.tee 3
        local.get 6
        i64.load offset=52 align=4
        local.tee 4
        i64.const 32
        i64.shr_u
        i64.ne
        br_if 0 (;@2;)
        i32.const 1
        local.get 2
        i64.const 4294967296
        i64.lt_u
        br_if 1 (;@1;)
        drop
        i32.const 1
        local.set 8
        local.get 2
        i32.wrap_i64
        local.tee 0
        local.get 4
        i32.wrap_i64
        local.tee 1
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        i32.wrap_i64
        i32.add
        local.set 5
        loop  ;; label = @3
          local.get 0
          i32.load8_u
          local.tee 6
          local.get 1
          i32.load8_u
          local.tee 7
          i32.eq
          local.set 8
          local.get 6
          local.get 7
          i32.ne
          br_if 1 (;@2;)
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 8
    end)
  ;; Function 2639
  ;; Public source: SkDeque::pop_back() | src/core/SkDeque.cpp | match: exact
  (func $fn_2639 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    local.get 0
    i32.load offset=24
    i32.const 1
    i32.sub
    i32.store offset=24
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 1
      i32.load offset=12
      local.tee 3
      if  ;; label = @2
        local.get 1
        local.set 2
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=4
      local.tee 2
      i32.const 0
      i32.store
      local.get 1
      call $free_if_nonzero_208
      local.get 0
      local.get 2
      i32.store offset=12
      local.get 2
      i32.load offset=12
      local.set 3
    end
    i32.const 0
    local.get 0
    i32.load offset=16
    local.tee 1
    i32.sub
    local.set 4
    local.get 3
    local.get 1
    i32.sub
    local.tee 1
    local.get 2
    i32.load offset=8
    i32.gt_u
    if  ;; label = @1
      local.get 2
      local.get 1
      i32.store offset=12
      local.get 0
      local.get 1
      local.get 4
      i32.add
      i32.store offset=4
      return
    end
    local.get 2
    i64.const 0
    i64.store offset=8 align=4
    local.get 2
    i32.load offset=4
    local.tee 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      i64.const 0
      i64.store align=4
      return
    end
    local.get 0
    local.get 1
    i32.load offset=12
    local.get 4
    i32.add
    i32.store offset=4)
  ;; Function 2640
  ;; Public source: do_anti_hairline(int, int, int, int, SkIRect const*, SkBlitter*) | src/core/SkScan_Antihair.cpp | match: close
  (func $fn_2640 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 3
      i32.const 0
      local.get 3
      i32.sub
      i32.and
      local.get 2
      i32.const 0
      local.get 2
      i32.sub
      i32.and
      i32.or
      local.tee 8
      local.get 0
      i32.const 0
      local.get 0
      i32.sub
      i32.and
      local.get 1
      i32.const 0
      local.get 1
      i32.sub
      i32.and
      i32.or
      i32.or
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.shr_s
      local.set 10
      local.get 2
      i32.const 1
      i32.shr_s
      local.set 9
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 0
          i32.sub
          local.tee 7
          local.get 7
          i32.const 31
          i32.shr_s
          local.tee 7
          i32.xor
          local.get 7
          i32.sub
          local.tee 7
          i32.const 32704
          i32.le_u
          if  ;; label = @4
            local.get 3
            local.get 1
            i32.sub
            local.tee 11
            local.get 11
            i32.const 31
            i32.shr_s
            local.tee 11
            i32.xor
            local.get 11
            i32.sub
            local.tee 11
            i32.const 32705
            i32.lt_u
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 1
          local.get 0
          i32.const 1
          i32.shr_s
          local.get 9
          i32.add
          local.tee 0
          local.get 1
          i32.const 1
          i32.shr_s
          local.get 10
          i32.add
          local.tee 1
          local.get 4
          local.get 5
          call $fn_2640
          local.get 0
          i32.const 0
          local.get 0
          i32.sub
          i32.and
          local.get 1
          i32.const 0
          local.get 1
          i32.sub
          i32.and
          i32.or
          local.get 8
          i32.or
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 6
      i32.const 0
      i32.store offset=60
      local.get 6
      i32.const 915924
      i32.store offset=56
      local.get 6
      i32.const 915948
      i32.store offset=48
      local.get 6
      i32.const 0
      i32.store offset=52
      local.get 6
      i32.const 915972
      i32.store offset=40
      local.get 6
      i32.const 0
      i32.store offset=44
      local.get 6
      i32.const 915996
      i32.store offset=32
      local.get 6
      i32.const 0
      i32.store offset=36
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 7
              local.get 11
              i32.gt_u
              if  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.le_s
                  if  ;; label = @8
                    local.get 0
                    local.set 10
                    local.get 2
                    local.set 0
                    local.get 3
                    local.set 9
                    local.get 1
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.set 10
                  local.get 1
                  local.set 9
                  local.get 3
                end
                local.set 8
                local.get 0
                local.get 10
                i32.sub
                local.set 11
                local.get 10
                i32.const 6
                i32.shr_s
                local.set 2
                local.get 0
                i32.const 63
                i32.add
                local.tee 12
                i32.const 6
                i32.shr_s
                local.set 7
                block (result i32)  ;; label = @7
                  local.get 1
                  local.get 3
                  i32.eq
                  if  ;; label = @8
                    local.get 10
                    i32.const 63
                    i32.and
                    local.set 3
                    local.get 8
                    i32.const 10
                    i32.shl
                    local.set 9
                    i32.const 0
                    local.set 1
                    local.get 6
                    i32.const 56
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 8
                  i32.const 10
                  i32.shl
                  local.get 9
                  local.get 8
                  i32.sub
                  i32.const 16
                  i32.shl
                  local.get 11
                  i32.div_s
                  local.tee 1
                  i32.const 32
                  local.get 10
                  i32.const 63
                  i32.and
                  local.tee 3
                  i32.sub
                  i32.mul
                  i32.const 32
                  i32.add
                  i32.const 6
                  i32.shr_s
                  i32.add
                  local.set 9
                  local.get 6
                  i32.const 48
                  i32.add
                end
                local.set 10
                local.get 11
                i32.const 64
                local.get 3
                i32.sub
                local.get 7
                local.get 2
                i32.sub
                i32.const 1
                i32.eq
                local.tee 3
                select
                local.set 11
                i32.const 0
                local.get 0
                i32.const 63
                i32.and
                local.get 3
                select
                local.set 8
                local.get 4
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  local.get 7
                  br 2 (;@5;)
                end
                local.get 2
                local.get 4
                i32.load offset=8
                local.tee 3
                i32.ge_s
                br_if 5 (;@1;)
                local.get 7
                local.get 4
                i32.load
                local.tee 0
                i32.le_s
                br_if 5 (;@1;)
                block  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.le_s
                  if  ;; label = @8
                    local.get 2
                    local.set 0
                    br 1 (;@7;)
                  end
                  local.get 0
                  local.get 2
                  i32.sub
                  local.get 1
                  i32.mul
                  local.get 9
                  i32.add
                  local.set 9
                  i32.const 64
                  local.set 11
                  local.get 7
                  local.get 0
                  i32.sub
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 12
                  i32.const 63
                  i32.and
                  i32.const 1
                  i32.add
                  local.set 11
                  i32.const 0
                  local.set 8
                end
                local.get 0
                local.get 7
                local.get 3
                local.get 3
                local.get 7
                i32.gt_s
                select
                local.tee 2
                i32.eq
                br_if 5 (;@1;)
                local.get 9
                local.get 2
                local.get 0
                i32.const -1
                i32.xor
                i32.add
                local.get 1
                i32.mul
                local.get 9
                i32.add
                local.tee 12
                local.get 1
                i32.const 0
                i32.ge_s
                local.tee 13
                select
                i32.const 32768
                i32.sub
                i32.const 16
                i32.shr_s
                local.tee 14
                local.get 4
                i32.load offset=12
                local.tee 15
                i32.gt_s
                br_if 5 (;@1;)
                local.get 12
                local.get 9
                local.get 13
                select
                i32.const 98303
                i32.add
                i32.const 16
                i32.shr_s
                local.tee 12
                local.get 4
                i32.load offset=4
                local.tee 13
                i32.lt_s
                br_if 5 (;@1;)
                local.get 8
                i32.const 0
                local.get 3
                local.get 7
                i32.ge_s
                select
                local.set 8
                br 3 (;@3;)
              end
              local.get 0
              local.set 10
              local.get 1
              local.set 8
              local.get 2
              local.set 9
              local.get 3
              local.set 7
              local.get 1
              local.get 3
              i32.gt_s
              if  ;; label = @6
                local.get 2
                local.set 10
                local.get 0
                local.set 9
                local.get 1
                local.set 7
                local.get 3
                local.set 8
              end
              block (result i32)  ;; label = @6
                local.get 0
                local.get 2
                i32.eq
                if  ;; label = @7
                  local.get 1
                  local.get 3
                  i32.eq
                  br_if 6 (;@1;)
                  local.get 8
                  i32.const 63
                  i32.and
                  local.set 0
                  local.get 7
                  local.get 8
                  i32.sub
                  local.set 11
                  local.get 10
                  i32.const 10
                  i32.shl
                  local.set 9
                  i32.const 0
                  local.set 1
                  local.get 6
                  i32.const 40
                  i32.add
                  br 1 (;@6;)
                end
                local.get 10
                i32.const 10
                i32.shl
                local.get 9
                local.get 10
                i32.sub
                i32.const 16
                i32.shl
                local.get 7
                local.get 8
                i32.sub
                local.tee 11
                i32.div_s
                local.tee 1
                i32.const 32
                local.get 8
                i32.const 63
                i32.and
                local.tee 0
                i32.sub
                i32.mul
                i32.const 32
                i32.add
                i32.const 6
                i32.shr_s
                i32.add
                local.set 9
                local.get 6
                i32.const 32
                i32.add
              end
              local.set 10
              local.get 11
              i32.const 64
              local.get 0
              i32.sub
              local.get 7
              i32.const 63
              i32.add
              local.tee 12
              i32.const 6
              i32.shr_s
              local.tee 3
              local.get 8
              i32.const 6
              i32.shr_s
              local.tee 2
              i32.sub
              i32.const 1
              i32.eq
              local.tee 0
              select
              local.set 11
              i32.const 0
              local.get 7
              i32.const 63
              i32.and
              local.get 0
              select
              local.set 8
              local.get 4
              br_if 1 (;@4;)
              local.get 2
              local.set 0
              local.get 3
            end
            local.set 2
            local.get 6
            i64.const 0
            i64.store offset=4 align=4
            local.get 6
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            local.get 6
            i32.const 913628
            i32.store
            br 2 (;@2;)
          end
          local.get 2
          local.get 4
          i32.load offset=12
          local.tee 7
          i32.ge_s
          br_if 2 (;@1;)
          local.get 3
          local.get 4
          i32.load offset=4
          local.tee 0
          i32.le_s
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 0
            local.get 2
            i32.le_s
            if  ;; label = @5
              local.get 2
              local.set 0
              br 1 (;@4;)
            end
            local.get 0
            local.get 2
            i32.sub
            local.get 1
            i32.mul
            local.get 9
            i32.add
            local.set 9
            i32.const 64
            local.set 11
            local.get 3
            local.get 0
            i32.sub
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 12
            i32.const 63
            i32.and
            i32.const 1
            i32.add
            local.set 11
            i32.const 0
            local.set 8
          end
          local.get 0
          local.get 3
          local.get 7
          local.get 3
          local.get 7
          i32.lt_s
          select
          local.tee 2
          i32.eq
          br_if 2 (;@1;)
          local.get 9
          local.get 2
          local.get 0
          i32.const -1
          i32.xor
          i32.add
          local.get 1
          i32.mul
          local.get 9
          i32.add
          local.tee 12
          local.get 1
          i32.const 0
          i32.ge_s
          local.tee 13
          select
          i32.const 32768
          i32.sub
          i32.const 16
          i32.shr_s
          local.tee 14
          local.get 4
          i32.load offset=8
          local.tee 15
          i32.gt_s
          br_if 2 (;@1;)
          local.get 12
          local.get 9
          local.get 13
          select
          i32.const 98303
          i32.add
          i32.const 16
          i32.shr_s
          local.tee 12
          local.get 4
          i32.load
          local.tee 13
          i32.lt_s
          br_if 2 (;@1;)
          local.get 8
          i32.const 0
          local.get 3
          local.get 7
          i32.le_s
          select
          local.set 8
        end
        block  ;; label = @3
          local.get 13
          local.get 14
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.const 0
            local.get 12
            local.get 15
            i32.ge_s
            select
            local.set 4
            local.get 6
            i64.const 0
            i64.store offset=4 align=4
            local.get 6
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=16 align=4
            local.get 6
            i32.const 913628
            i32.store
            local.get 4
            i32.eqz
            br_if 2 (;@2;)
            br 1 (;@3;)
          end
          local.get 6
          i64.const 0
          i64.store offset=4 align=4
          local.get 6
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=16 align=4
          local.get 6
          i32.const 913628
          i32.store
        end
        local.get 6
        i32.const 16
        i32.add
        local.get 6
        local.get 5
        i32.store offset=12
        local.get 4
        v128.load align=4
        v128.store align=4
        local.get 6
        local.set 5
      end
      local.get 10
      local.get 5
      i32.store offset=4
      local.get 10
      local.get 0
      local.get 9
      local.get 1
      local.get 11
      local.get 10
      i32.load
      i32.load offset=8
      call_indirect (type 10)
      local.set 4
      local.get 0
      local.get 2
      local.get 8
      i32.const 0
      i32.ne
      i32.sub
      local.tee 3
      i32.sub
      i32.const -2
      i32.le_s
      if  ;; label = @2
        local.get 10
        local.get 0
        i32.const 1
        i32.add
        local.get 3
        local.get 4
        local.get 1
        local.get 10
        i32.load
        i32.load offset=12
        call_indirect (type 10)
        local.set 4
      end
      local.get 8
      if  ;; label = @2
        local.get 10
        local.get 2
        i32.const 1
        i32.sub
        local.get 4
        local.get 1
        local.get 8
        local.get 10
        i32.load
        i32.load offset=8
        call_indirect (type 10)
        drop
      end
      local.get 6
      call $fn_410
      drop
    end
    local.get 6
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2641
  ;; Public source: SkPathEffectBase::getFlattenableType() const | src/core/SkPathEffect.cpp (shared by several files) | match: exact
  ;; Initial table slot: 1346, 2000, 2740, 5837
  (func $fn_2641 (type 1) (param i32) (result i32)
    i32.const 6)
  ;; Function 2642
  (func $fn_2642 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 v128 v128 v128 v128 v128 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 0
    f32.load offset=4
    f32.const 0x0p+0 (;=0;)
    f32.le
    local.tee 17
    i32.eqz
    if  ;; label = @1
      local.get 8
      i32.const 0
      i32.store8 offset=14
      local.get 8
      i32.const 0
      i32.store16 offset=12
      local.get 8
      i32.const 1065353216
      i32.store offset=8
      local.get 8
      i64.const 4647714816511705088
      i64.store align=4
      local.get 8
      local.get 0
      i32.load16_u offset=12
      i32.store8 offset=12
      local.get 8
      local.get 0
      i32.load8_u offset=14
      i32.store8 offset=13
      local.get 8
      local.get 0
      f32.load offset=8
      f32.store offset=4
      local.get 8
      local.get 0
      f32.load offset=4
      f32.store
      local.get 8
      local.get 0
      i32.load offset=12
      i32.const 31
      i32.shr_u
      i32.store8 offset=14
      local.get 8
      local.get 0
      f32.load
      f32.store offset=8
      local.get 1
      local.set 11
      i32.const 0
      local.set 0
      global.get 0
      i32.const 1488
      i32.sub
      local.tee 7
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            f32.load
            f32.const 0x1p-1 (;=0.5;)
            f32.mul
            local.tee 22
            f32.const 0x0p+0 (;=0;)
            f32.le
            br_if 0 (;@4;)
            local.get 7
            i32.const 1432
            i32.add
            local.get 2
            i32.const 0
            call $fn_1556
            local.get 7
            i32.load8_u offset=1484
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=96 align=8
            local.get 7
            i32.const 0
            i32.store8 offset=28
            block  ;; label = @5
              local.get 2
              local.get 7
              i32.const 96
              i32.add
              local.get 7
              i32.const 28
              i32.add
              local.get 7
              i32.const 8
              i32.add
              call $fn_1049
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.load8_u offset=28
              i32.const 1
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 7
              i32.load8_u offset=8
              local.set 1
              global.get 0
              i32.const 96
              i32.sub
              local.tee 0
              global.set 0
              local.get 11
              call $fn_1048
              block  ;; label = @6
                local.get 8
                f32.load
                f32.const 0x1p-1 (;=0.5;)
                f32.mul
                local.tee 30
                f32.const 0x0p+0 (;=0;)
                f32.le
                br_if 0 (;@6;)
                local.get 7
                f32.load offset=104
                local.tee 25
                local.get 7
                f32.load offset=96
                local.tee 26
                f32.lt
                local.tee 3
                local.get 7
                f32.load offset=108
                local.tee 24
                local.get 7
                f32.load offset=100
                local.tee 27
                f32.lt
                local.tee 4
                i32.ne
                if  ;; label = @7
                  local.get 1
                  i32.const 135672
                  i32.add
                  i32.load8_u
                  local.set 1
                end
                local.get 0
                local.get 30
                local.get 27
                local.get 24
                local.get 4
                select
                local.tee 20
                f32.add
                local.tee 21
                f32.store offset=20
                local.get 0
                local.get 30
                local.get 26
                local.get 25
                local.get 3
                select
                local.tee 22
                f32.add
                local.tee 23
                f32.store offset=16
                local.get 0
                local.get 24
                local.get 27
                local.get 4
                select
                local.tee 24
                local.get 30
                f32.sub
                local.tee 29
                f32.store offset=12
                local.get 0
                local.get 25
                local.get 26
                local.get 3
                select
                local.tee 25
                local.get 30
                f32.sub
                local.tee 26
                f32.store offset=8
                local.get 20
                local.get 24
                f32.sub
                local.set 37
                local.get 22
                local.get 25
                f32.sub
                local.set 38
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 8
                        i32.load8_u offset=13
                        local.tee 3
                        i32.const 2
                        local.get 3
                        local.get 8
                        f32.load offset=4
                        f32.const 0x1.6a09e6p+0 (;=1.41421;)
                        f32.lt
                        select
                        local.get 3
                        select
                        br_table 0 (;@10;) 2 (;@8;) 1 (;@9;) 3 (;@7;)
                      end
                      local.get 11
                      local.get 0
                      i32.const 8
                      i32.add
                      local.get 1
                      i32.const 0
                      call $fn_1045
                      drop
                      br 2 (;@7;)
                    end
                    local.get 0
                    i32.const 8
                    i32.store offset=28
                    local.get 0
                    block (result f32)  ;; label = @9
                      local.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 29
                        local.tee 27
                        local.set 33
                        local.get 23
                        local.tee 31
                        local.set 34
                        local.get 22
                        local.tee 35
                        local.set 23
                        local.get 25
                        local.tee 28
                        local.set 36
                        local.get 21
                        local.set 39
                        local.get 20
                        local.tee 40
                        local.set 29
                        local.get 26
                        local.set 41
                        local.get 24
                        local.tee 32
                        br 1 (;@9;)
                      end
                      local.get 26
                      local.tee 28
                      local.set 35
                      local.get 21
                      local.tee 32
                      local.set 40
                      local.get 20
                      local.tee 33
                      local.set 21
                      local.get 23
                      local.set 36
                      local.get 24
                      local.tee 27
                      local.set 39
                      local.get 22
                      local.tee 34
                      local.set 26
                      local.get 25
                      local.tee 31
                      local.set 41
                      local.get 29
                    end
                    f32.store offset=92
                    local.get 0
                    local.get 41
                    f32.store offset=88
                    local.get 0
                    local.get 29
                    f32.store offset=84
                    local.get 0
                    local.get 26
                    f32.store offset=80
                    local.get 0
                    local.get 39
                    f32.store offset=76
                    local.get 0
                    local.get 36
                    f32.store offset=72
                    local.get 0
                    local.get 21
                    f32.store offset=68
                    local.get 0
                    local.get 23
                    f32.store offset=64
                    local.get 0
                    local.get 40
                    f32.store offset=60
                    local.get 0
                    local.get 34
                    f32.store offset=56
                    local.get 0
                    local.get 32
                    f32.store offset=52
                    local.get 0
                    local.get 31
                    f32.store offset=48
                    local.get 0
                    local.get 33
                    f32.store offset=44
                    local.get 0
                    local.get 35
                    f32.store offset=40
                    local.get 0
                    local.get 27
                    f32.store offset=36
                    local.get 0
                    local.get 28
                    f32.store offset=32
                    local.get 0
                    local.get 0
                    i32.const 32
                    i32.add
                    i32.store offset=24
                    local.get 0
                    local.get 0
                    i64.load offset=24 align=4
                    i64.store
                    local.get 11
                    local.get 0
                    i32.const 1
                    call $fn_2593
                    br 1 (;@7;)
                  end
                  local.get 0
                  i32.const 0
                  i32.store offset=80
                  local.get 0
                  i32.const -64
                  i32.sub
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store align=8
                  local.get 0
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=48 align=8
                  local.get 0
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=32 align=8
                  local.get 0
                  i32.const 32
                  i32.add
                  local.tee 3
                  local.get 0
                  i32.const 8
                  i32.add
                  local.get 30
                  local.get 30
                  call $fn_2129
                  local.get 11
                  local.get 3
                  local.get 1
                  i32.const 7
                  i32.const 6
                  local.get 1
                  select
                  call $fn_1376
                  drop
                end
                local.get 8
                f32.load
                local.get 37
                local.get 38
                local.get 37
                local.get 38
                f32.lt
                select
                f32.lt
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.load8_u offset=14
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                local.get 0
                local.get 20
                local.get 30
                f32.sub
                f32.store offset=20
                local.get 0
                local.get 22
                local.get 30
                f32.sub
                f32.store offset=16
                local.get 0
                local.get 30
                local.get 24
                f32.add
                f32.store offset=12
                local.get 0
                local.get 30
                local.get 25
                f32.add
                f32.store offset=8
                local.get 11
                local.get 0
                i32.const 8
                i32.add
                local.get 1
                i32.const 135672
                i32.add
                i32.load8_u
                i32.const 0
                call $fn_1045
                drop
              end
              local.get 0
              i32.const 96
              i32.add
              global.set 0
              local.get 2
              i32.load8_u offset=4
              i32.const 2
              i32.and
              i32.eqz
              br_if 1 (;@4;)
              local.get 11
              local.get 11
              i32.load8_u offset=388
              i32.const 2
              i32.xor
              i32.store8 offset=388
              br 1 (;@4;)
            end
            block (result i32)  ;; label = @5
              i32.const 0
              local.get 8
              i32.load8_u offset=14
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              drop
              i32.const 0
              local.get 2
              i32.load
              local.tee 1
              i32.load8_u offset=89
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              drop
              i32.const 0
              local.get 1
              i32.load offset=56
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 1
                i32.load offset=52
                local.get 3
                i32.add
                i32.const 1
                i32.sub
                i32.load8_u
                i32.const 5
                i32.eq
              else
                i32.const 0
              end
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 2
              call $fn_1134
            end
            local.set 15
            local.get 8
            f32.load offset=4
            local.set 21
            local.get 8
            i32.load8_u offset=12
            local.set 5
            local.get 8
            i32.load8_u offset=13
            local.set 4
            local.get 8
            f32.load offset=8
            local.set 20
            global.get 0
            i32.const 16
            i32.sub
            local.tee 1
            global.set 0
            local.get 7
            i32.const 96
            i32.add
            local.tee 3
            local.get 15
            i32.store8 offset=85
            local.get 3
            local.get 20
            f32.store offset=8
            local.get 3
            local.get 22
            f32.store
            local.get 3
            i32.const 96
            i32.add
            call $fn_399
            local.get 3
            i32.const 504
            i32.add
            call $fn_399
            local.get 3
            i32.const 912
            i32.add
            call $fn_399
            drop
            local.get 3
            i32.const 0
            i32.store offset=4
            block  ;; label = @5
              local.get 4
              br_if 0 (;@5;)
              i32.const 2
              local.set 4
              local.get 21
              f32.const 0x1p+0 (;=1;)
              f32.le
              br_if 0 (;@5;)
              local.get 3
              f32.const 0x1p+0 (;=1;)
              local.get 21
              f32.div
              f32.store offset=4
              i32.const 0
              local.set 4
            end
            local.get 3
            local.get 5
            i32.const 2
            i32.shl
            i32.const 915724
            i32.add
            i32.load
            i32.store offset=88
            local.get 3
            local.get 4
            i32.const 2
            i32.shl
            i32.const 915736
            i32.add
            i32.load
            i32.store offset=92
            local.get 3
            i32.const 0
            i32.store8 offset=84
            local.get 3
            i64.const -4294967296
            i64.store offset=76 align=4
            local.get 1
            local.get 2
            i32.load
            i64.load offset=36 align=4
            i64.store offset=8 align=4
            local.get 1
            i32.load offset=12
            i32.const 3
            i32.mul
            local.tee 4
            local.get 4
            i32.const 0
            call $fn_1548
            local.get 3
            i32.const 1
            i32.store8 offset=893
            local.get 1
            local.get 2
            i32.load
            i64.load offset=36 align=4
            i64.store offset=8 align=4
            local.get 1
            i32.load offset=12
            local.tee 4
            local.get 4
            i32.const 0
            call $fn_1548
            local.get 3
            i32.const 0
            i32.store offset=1324
            local.get 3
            f32.const 0x1p+0 (;=1;)
            local.get 20
            f32.const 0x1p+2 (;=4;)
            f32.mul
            f32.div
            local.tee 21
            local.get 21
            f32.mul
            f32.store offset=16
            local.get 3
            local.get 21
            f32.store offset=12
            local.get 3
            i32.const 1
            i32.store8 offset=485
            local.get 1
            i32.const 16
            i32.add
            global.set 0
            local.get 7
            i32.const 8
            i32.add
            local.get 7
            i32.const 28
            i32.add
            local.get 2
            i32.const 0
            call $fn_651
            local.tee 16
            call $fn_392
            local.get 3
            i32.const 0
            local.get 7
            i32.load8_u offset=24
            i32.const 1
            i32.eq
            if (result i32)  ;; label = @5
              loop  ;; label = @6
                local.get 0
                local.set 1
                local.get 7
                i32.load offset=16
                local.set 4
                local.get 7
                i32.load offset=12
                local.set 5
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 7
                                i32.load8_u offset=8
                                br_table 0 (;@14;) 1 (;@13;) 2 (;@12;) 3 (;@11;) 4 (;@10;) 5 (;@9;) 7 (;@7;)
                              end
                              local.get 4
                              i32.eqz
                              br_if 10 (;@3;)
                              local.get 3
                              i32.load offset=80
                              i32.const 0
                              i32.gt_s
                              if  ;; label = @14
                                local.get 3
                                i32.const 0
                                i32.const 0
                                call $fn_3562
                              end
                              local.get 3
                              i32.const 0
                              i32.store offset=80
                              local.get 5
                              i64.load align=4
                              local.set 49
                              local.get 3
                              i32.const 0
                              i32.store8 offset=1329
                              local.get 3
                              local.get 49
                              i64.store offset=52 align=4
                              local.get 3
                              local.get 49
                              i64.store offset=60 align=4
                              br 5 (;@8;)
                            end
                            local.get 4
                            i32.const 1
                            i32.le_u
                            br_if 9 (;@3;)
                            local.get 3
                            local.get 5
                            i32.const 8
                            i32.add
                            local.get 16
                            call $fn_697
                            i32.const 1
                            local.set 0
                            br 5 (;@7;)
                          end
                          local.get 4
                          i32.const 1
                          i32.le_u
                          br_if 8 (;@3;)
                          local.get 4
                          i32.const 2
                          i32.eq
                          br_if 8 (;@3;)
                          global.get 0
                          i32.const 128
                          i32.sub
                          local.tee 0
                          global.set 0
                          local.get 0
                          local.get 3
                          i64.load offset=60 align=4
                          i64.store offset=96
                          local.get 0
                          local.get 5
                          i32.const 8
                          i32.add
                          local.tee 9
                          i64.load align=4
                          i64.store offset=104
                          local.get 0
                          local.get 5
                          i32.const 16
                          i32.add
                          local.tee 1
                          i64.load align=4
                          i64.store offset=112
                          global.get 0
                          i32.const 16
                          i32.sub
                          local.tee 6
                          global.set 0
                          i32.const 1
                          local.set 4
                          block  ;; label = @12
                            local.get 0
                            i32.const 96
                            i32.add
                            local.tee 5
                            v128.load align=4
                            local.tee 42
                            local.get 42
                            i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
                            local.get 5
                            v128.load64_zero offset=16 align=4
                            local.tee 44
                            i8x16.shuffle 16 17 18 19 4 5 6 7 0 1 2 3 0 1 2 3
                            local.get 42
                            local.get 42
                            i8x16.shuffle 8 9 10 11 0 1 2 3 0 1 2 3 0 1 2 3
                            f32x4.sub
                            local.tee 43
                            local.get 43
                            f32x4.sub
                            local.get 42
                            local.get 42
                            i8x16.shuffle 0 1 2 3 12 13 14 15 0 1 2 3 0 1 2 3
                            local.get 44
                            i8x16.shuffle 20 21 22 23 4 5 6 7 0 1 2 3 0 1 2 3
                            local.get 42
                            local.get 42
                            i8x16.shuffle 12 13 14 15 4 5 6 7 0 1 2 3 0 1 2 3
                            f32x4.sub
                            local.tee 42
                            f32x4.mul
                            local.tee 44
                            local.get 44
                            f32x4.ne
                            local.get 43
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            f32x4.eq
                            local.get 42
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            f32x4.eq
                            v128.and
                            v128.or
                            i64x2.extend_low_i32x4_s
                            local.tee 42
                            i32x4.extract_lane 0
                            local.tee 10
                            local.get 42
                            i32x4.extract_lane 2
                            local.tee 12
                            i32.and
                            i32.const 1
                            i32.and
                            if  ;; label = @13
                              i32.const 0
                              local.set 4
                              br 1 (;@12;)
                            end
                            local.get 10
                            local.get 12
                            i32.or
                            i32.const 1
                            i32.and
                            br_if 0 (;@12;)
                            local.get 5
                            call $fn_5777
                            i32.eqz
                            if  ;; label = @13
                              i32.const 2
                              local.set 4
                              br 1 (;@12;)
                            end
                            local.get 5
                            call $fn_1650
                            local.tee 21
                            f32.const 0x0p+0 (;=0;)
                            f32.eq
                            br_if 0 (;@12;)
                            local.get 21
                            f32.const 0x1p+0 (;=1;)
                            f32.eq
                            br_if 0 (;@12;)
                            local.get 6
                            i32.const 8
                            i32.add
                            local.get 5
                            local.get 21
                            call $fn_1907
                            local.get 0
                            local.get 6
                            i64.load offset=8
                            i64.store offset=88 align=4
                            i32.const 3
                            local.set 4
                          end
                          local.get 6
                          i32.const 16
                          i32.add
                          global.set 0
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 4
                                    i32.const 1
                                    i32.sub
                                    br_table 1 (;@15;) 3 (;@13;) 2 (;@14;) 0 (;@16;)
                                  end
                                  local.get 3
                                  local.get 1
                                  i32.const 0
                                  call $fn_697
                                  br 3 (;@12;)
                                end
                                local.get 3
                                local.get 1
                                i32.const 0
                                call $fn_697
                                br 2 (;@12;)
                              end
                              local.get 3
                              local.get 0
                              i32.const 88
                              i32.add
                              i32.const 0
                              call $fn_697
                              local.get 3
                              i32.load offset=92
                              local.set 4
                              local.get 3
                              i32.const 915740
                              i32.load
                              i32.store offset=92
                              local.get 3
                              local.get 1
                              i32.const 0
                              call $fn_697
                              local.get 3
                              local.get 4
                              i32.store offset=92
                              br 1 (;@12;)
                            end
                            local.get 3
                            local.get 9
                            local.get 0
                            i32.const 80
                            i32.add
                            local.get 0
                            i32.const 72
                            i32.add
                            i32.const 0
                            call $fn_2648
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              local.get 1
                              i32.const 0
                              call $fn_697
                              br 1 (;@12;)
                            end
                            local.get 3
                            i32.const 0
                            i32.store8 offset=1328
                            local.get 3
                            i64.const 1
                            i64.store offset=1320 align=4
                            local.get 0
                            i32.const 1065353216
                            i32.store offset=48
                            local.get 0
                            i64.const 4539628424389459968
                            i64.store offset=40 align=4
                            local.get 0
                            i32.const 0
                            i32.store16 offset=52
                            local.get 3
                            local.get 0
                            i32.const 96
                            i32.add
                            local.tee 4
                            local.get 0
                            call $fn_2646
                            drop
                            local.get 3
                            i32.const 0
                            i32.store8 offset=1328
                            local.get 3
                            i64.const 4294967295
                            i64.store offset=1320 align=4
                            local.get 0
                            i32.const 1065353216
                            i32.store offset=48
                            local.get 0
                            i64.const 4539628424389459968
                            i64.store offset=40 align=4
                            local.get 0
                            i32.const 0
                            i32.store16 offset=52
                            local.get 3
                            local.get 4
                            local.get 0
                            call $fn_2646
                            drop
                            local.get 3
                            f32.load
                            local.set 21
                            block (result i32)  ;; label = @13
                              local.get 0
                              i32.const 56
                              i32.add
                              local.get 3
                              f32.load offset=8
                              local.tee 20
                              local.get 0
                              f32.load offset=112
                              local.get 0
                              f32.load offset=104
                              f32.sub
                              f32.mul
                              local.get 20
                              local.get 0
                              f32.load offset=116
                              local.get 0
                              f32.load offset=108
                              f32.sub
                              f32.mul
                              call $fn_1932
                              i32.eqz
                              if  ;; label = @14
                                local.get 0
                                i32.const 80
                                i32.add
                                local.set 4
                                local.get 0
                                i32.const 72
                                i32.add
                                br 1 (;@13;)
                              end
                              local.get 0
                              f32.load offset=56
                              local.set 20
                              local.get 0
                              local.get 0
                              f32.load offset=60
                              f32.store offset=56
                              local.get 0
                              local.get 20
                              f32.neg
                              f32.store offset=60
                              local.get 0
                              i32.const 56
                              i32.add
                              local.tee 5
                              f32.load
                              local.set 20
                              local.get 0
                              i32.const -64
                              i32.sub
                              local.tee 4
                              local.get 21
                              local.get 5
                              f32.load offset=4
                              f32.mul
                              f32.store offset=4
                              local.get 4
                              local.get 21
                              local.get 20
                              f32.mul
                              f32.store
                              local.get 5
                            end
                            local.get 4
                            i64.load align=4
                            local.set 49
                            i64.load align=4
                            local.set 50
                            local.get 3
                            i32.const 1
                            i32.store8 offset=1329
                            local.get 1
                            i64.load align=4
                            local.set 51
                            local.get 3
                            local.get 50
                            i64.store offset=44 align=4
                            local.get 3
                            local.get 51
                            i64.store offset=60 align=4
                            local.get 3
                            local.get 49
                            i64.store offset=28 align=4
                            local.get 3
                            local.get 3
                            i32.load offset=80
                            i32.const 1
                            i32.add
                            i32.store offset=80
                          end
                          local.get 0
                          i32.const 128
                          i32.add
                          global.set 0
                          i32.const 2
                          local.set 0
                          br 4 (;@7;)
                        end
                        local.get 4
                        i32.const 1
                        i32.le_u
                        br_if 7 (;@3;)
                        local.get 4
                        i32.const 2
                        i32.eq
                        br_if 7 (;@3;)
                        local.get 7
                        f32.load offset=20
                        local.set 21
                        global.get 0
                        i32.const 128
                        i32.sub
                        local.tee 0
                        global.set 0
                        local.get 0
                        local.get 3
                        i64.load offset=60 align=4
                        i64.store offset=96
                        local.get 0
                        local.get 5
                        i32.const 8
                        i32.add
                        local.tee 6
                        i64.load align=4
                        i64.store offset=104
                        local.get 5
                        i32.const 16
                        i32.add
                        local.tee 1
                        i64.load align=4
                        local.set 49
                        local.get 0
                        local.get 21
                        f32.const 0x1p+0 (;=1;)
                        local.get 21
                        local.get 21
                        f32.sub
                        local.tee 20
                        local.get 20
                        f32.eq
                        select
                        f32.const 0x1p+0 (;=1;)
                        local.get 21
                        f32.const 0x0p+0 (;=0;)
                        f32.gt
                        select
                        f32.store offset=120
                        local.get 0
                        local.get 49
                        i64.store offset=112
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block (result i32)  ;; label = @16
                                    i32.const 1
                                    local.set 5
                                    i32.const 0
                                    local.get 0
                                    i32.const 96
                                    i32.add
                                    local.tee 4
                                    v128.load align=4
                                    local.tee 42
                                    local.get 42
                                    i8x16.shuffle 0 1 2 3 8 9 10 11 0 1 2 3 0 1 2 3
                                    local.get 4
                                    v128.load64_zero offset=16 align=4
                                    local.tee 44
                                    i8x16.shuffle 16 17 18 19 4 5 6 7 0 1 2 3 0 1 2 3
                                    local.get 42
                                    local.get 42
                                    i8x16.shuffle 8 9 10 11 0 1 2 3 0 1 2 3 0 1 2 3
                                    f32x4.sub
                                    local.tee 43
                                    local.get 43
                                    f32x4.sub
                                    local.get 42
                                    local.get 42
                                    i8x16.shuffle 0 1 2 3 12 13 14 15 0 1 2 3 0 1 2 3
                                    local.get 44
                                    i8x16.shuffle 20 21 22 23 4 5 6 7 0 1 2 3 0 1 2 3
                                    local.get 42
                                    local.get 42
                                    i8x16.shuffle 12 13 14 15 4 5 6 7 0 1 2 3 0 1 2 3
                                    f32x4.sub
                                    local.tee 42
                                    f32x4.mul
                                    local.tee 44
                                    local.get 44
                                    f32x4.ne
                                    local.get 43
                                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                    f32x4.eq
                                    local.get 42
                                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                                    f32x4.eq
                                    v128.and
                                    v128.or
                                    i64x2.extend_low_i32x4_s
                                    local.tee 42
                                    i32x4.extract_lane 0
                                    local.tee 9
                                    local.get 42
                                    i32x4.extract_lane 2
                                    local.tee 10
                                    i32.and
                                    i32.const 1
                                    i32.and
                                    br_if 0 (;@16;)
                                    drop
                                    local.get 0
                                    i32.const 88
                                    i32.add
                                    local.set 12
                                    block  ;; label = @17
                                      local.get 9
                                      local.get 10
                                      i32.or
                                      i32.const 1
                                      i32.and
                                      br_if 0 (;@17;)
                                      i32.const 2
                                      local.get 4
                                      call $fn_5777
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      drop
                                      local.get 4
                                      call $fn_1650
                                      local.tee 21
                                      f32.const 0x0p+0 (;=0;)
                                      f32.gt
                                      local.get 21
                                      f32.const 0x0p+0 (;=0;)
                                      f32.lt
                                      i32.or
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 4
                                      local.get 21
                                      local.get 12
                                      i32.const 0
                                      call $fn_2186
                                      i32.const 3
                                      local.set 5
                                    end
                                    local.get 5
                                  end
                                  i32.const 1
                                  i32.sub
                                  br_table 1 (;@14;) 3 (;@12;) 2 (;@13;) 0 (;@15;)
                                end
                                local.get 3
                                local.get 1
                                i32.const 0
                                call $fn_697
                                br 3 (;@11;)
                              end
                              local.get 3
                              local.get 1
                              i32.const 0
                              call $fn_697
                              br 2 (;@11;)
                            end
                            local.get 3
                            local.get 0
                            i32.const 88
                            i32.add
                            i32.const 0
                            call $fn_697
                            local.get 3
                            i32.load offset=92
                            local.set 4
                            local.get 3
                            i32.const 915740
                            i32.load
                            i32.store offset=92
                            local.get 3
                            local.get 1
                            i32.const 0
                            call $fn_697
                            local.get 3
                            local.get 4
                            i32.store offset=92
                            br 1 (;@11;)
                          end
                          local.get 3
                          local.get 6
                          local.get 0
                          i32.const 80
                          i32.add
                          local.get 0
                          i32.const 72
                          i32.add
                          i32.const 0
                          call $fn_2648
                          i32.eqz
                          if  ;; label = @12
                            local.get 3
                            local.get 1
                            i32.const 0
                            call $fn_697
                            br 1 (;@11;)
                          end
                          local.get 3
                          i32.const 0
                          i32.store8 offset=1328
                          local.get 3
                          i64.const 1
                          i64.store offset=1320 align=4
                          local.get 0
                          i32.const 1065353216
                          i32.store offset=48
                          local.get 0
                          i64.const 4539628424389459968
                          i64.store offset=40 align=4
                          local.get 0
                          i32.const 0
                          i32.store16 offset=52
                          local.get 3
                          local.get 0
                          i32.const 96
                          i32.add
                          local.tee 4
                          local.get 0
                          call $fn_2647
                          drop
                          local.get 3
                          i32.const 0
                          i32.store8 offset=1328
                          local.get 3
                          i64.const 4294967295
                          i64.store offset=1320 align=4
                          local.get 0
                          i32.const 1065353216
                          i32.store offset=48
                          local.get 0
                          i64.const 4539628424389459968
                          i64.store offset=40 align=4
                          local.get 0
                          i32.const 0
                          i32.store16 offset=52
                          local.get 3
                          local.get 4
                          local.get 0
                          call $fn_2647
                          drop
                          local.get 3
                          f32.load
                          local.set 21
                          block (result i32)  ;; label = @12
                            local.get 0
                            i32.const 56
                            i32.add
                            local.get 3
                            f32.load offset=8
                            local.tee 20
                            local.get 0
                            f32.load offset=112
                            local.get 0
                            f32.load offset=104
                            f32.sub
                            f32.mul
                            local.get 20
                            local.get 0
                            f32.load offset=116
                            local.get 0
                            f32.load offset=108
                            f32.sub
                            f32.mul
                            call $fn_1932
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.const 80
                              i32.add
                              local.set 4
                              local.get 0
                              i32.const 72
                              i32.add
                              br 1 (;@12;)
                            end
                            local.get 0
                            f32.load offset=56
                            local.set 20
                            local.get 0
                            local.get 0
                            f32.load offset=60
                            f32.store offset=56
                            local.get 0
                            local.get 20
                            f32.neg
                            f32.store offset=60
                            local.get 0
                            i32.const 56
                            i32.add
                            local.tee 5
                            f32.load
                            local.set 20
                            local.get 0
                            i32.const -64
                            i32.sub
                            local.tee 4
                            local.get 21
                            local.get 5
                            f32.load offset=4
                            f32.mul
                            f32.store offset=4
                            local.get 4
                            local.get 21
                            local.get 20
                            f32.mul
                            f32.store
                            local.get 5
                          end
                          local.get 4
                          i64.load align=4
                          local.set 49
                          i64.load align=4
                          local.set 50
                          local.get 3
                          i32.const 1
                          i32.store8 offset=1329
                          local.get 1
                          i64.load align=4
                          local.set 51
                          local.get 3
                          local.get 50
                          i64.store offset=44 align=4
                          local.get 3
                          local.get 51
                          i64.store offset=60 align=4
                          local.get 3
                          local.get 49
                          i64.store offset=28 align=4
                          local.get 3
                          local.get 3
                          i32.load offset=80
                          i32.const 1
                          i32.add
                          i32.store offset=80
                        end
                        local.get 0
                        i32.const 128
                        i32.add
                        global.set 0
                        i32.const 3
                        local.set 0
                        br 3 (;@7;)
                      end
                      local.get 4
                      i32.const 1
                      i32.le_u
                      br_if 6 (;@3;)
                      local.get 4
                      i32.const 2
                      i32.eq
                      br_if 6 (;@3;)
                      local.get 4
                      i32.const 3
                      i32.le_u
                      br_if 6 (;@3;)
                      f32.const 0x0p+0 (;=0;)
                      local.set 21
                      global.get 0
                      i32.const 176
                      i32.sub
                      local.tee 1
                      global.set 0
                      local.get 1
                      local.get 3
                      i64.load offset=60 align=4
                      i64.store offset=144
                      local.get 1
                      local.get 5
                      i64.load offset=8 align=4
                      i64.store offset=152
                      local.get 1
                      local.get 5
                      i64.load offset=16 align=4
                      i64.store offset=160
                      local.get 1
                      local.get 5
                      i32.const 24
                      i32.add
                      local.tee 5
                      i64.load align=4
                      i64.store offset=168
                      local.get 1
                      i32.const 112
                      i32.add
                      local.set 18
                      global.get 0
                      i32.const 16
                      i32.sub
                      local.tee 6
                      global.set 0
                      block (result i32)  ;; label = @10
                        i32.const 0
                        local.get 1
                        i32.const 144
                        i32.add
                        local.tee 0
                        f32.load offset=8
                        local.tee 24
                        local.get 0
                        f32.load
                        local.tee 25
                        f32.sub
                        local.tee 20
                        local.get 20
                        f32.sub
                        local.get 0
                        f32.load offset=12
                        local.tee 26
                        local.get 0
                        f32.load offset=4
                        local.tee 27
                        f32.sub
                        local.tee 31
                        f32.mul
                        local.tee 22
                        local.get 22
                        f32.ne
                        if (result i32)  ;; label = @11
                          i32.const 1
                        else
                          local.get 20
                          f32.const 0x0p+0 (;=0;)
                          f32.eq
                          local.get 31
                          f32.const 0x0p+0 (;=0;)
                          f32.eq
                          i32.and
                        end
                        local.tee 4
                        local.get 0
                        f32.load offset=16
                        local.tee 28
                        local.get 24
                        f32.sub
                        local.tee 22
                        local.get 22
                        f32.sub
                        local.get 0
                        f32.load offset=20
                        local.tee 32
                        local.get 26
                        f32.sub
                        local.tee 29
                        f32.mul
                        local.tee 23
                        local.get 23
                        f32.ne
                        local.get 22
                        f32.const 0x0p+0 (;=0;)
                        f32.eq
                        local.get 29
                        f32.const 0x0p+0 (;=0;)
                        f32.eq
                        i32.and
                        i32.or
                        local.tee 9
                        i32.and
                        local.get 0
                        f32.load offset=24
                        local.tee 33
                        local.get 28
                        f32.sub
                        local.tee 23
                        local.get 23
                        f32.sub
                        local.get 0
                        f32.load offset=28
                        local.tee 34
                        local.get 32
                        f32.sub
                        local.tee 35
                        f32.mul
                        local.tee 36
                        local.get 36
                        f32.ne
                        local.get 23
                        f32.const 0x0p+0 (;=0;)
                        f32.eq
                        local.get 35
                        f32.const 0x0p+0 (;=0;)
                        f32.eq
                        i32.and
                        i32.or
                        local.tee 10
                        i32.and
                        br_if 0 (;@10;)
                        drop
                        block  ;; label = @11
                          local.get 4
                          local.get 9
                          i32.add
                          local.get 10
                          i32.add
                          i32.const 2
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 35
                          f32.abs
                          local.tee 35
                          local.get 23
                          f32.abs
                          local.tee 23
                          local.get 23
                          local.get 35
                          f32.lt
                          select
                          local.tee 23
                          local.get 34
                          local.get 26
                          f32.sub
                          f32.abs
                          local.tee 26
                          local.get 33
                          local.get 24
                          f32.sub
                          f32.abs
                          local.tee 24
                          local.get 24
                          local.get 26
                          f32.lt
                          select
                          local.tee 24
                          local.get 29
                          f32.abs
                          local.tee 26
                          local.get 22
                          f32.abs
                          local.tee 22
                          local.get 22
                          local.get 26
                          f32.lt
                          select
                          local.tee 22
                          local.get 34
                          local.get 27
                          f32.sub
                          f32.abs
                          local.tee 26
                          local.get 33
                          local.get 25
                          f32.sub
                          f32.abs
                          local.tee 29
                          local.get 26
                          local.get 29
                          f32.gt
                          select
                          local.tee 26
                          v128.const i32x4 0xbf800000 0x00000000 0x00000000 0x00000000
                          local.get 28
                          local.get 25
                          f32.sub
                          f32.abs
                          f32x4.replace_lane 1
                          local.get 31
                          f32.abs
                          local.tee 25
                          local.get 20
                          f32.abs
                          local.tee 20
                          local.get 20
                          local.get 25
                          f32.lt
                          select
                          local.tee 20
                          f32x4.splat
                          local.get 32
                          local.get 27
                          f32.sub
                          f32.abs
                          f32x4.replace_lane 1
                          f32x4.pmax
                          local.tee 42
                          f32x4.extract_lane 1
                          local.tee 25
                          local.get 42
                          f32x4.extract_lane 0
                          local.tee 27
                          local.get 25
                          local.get 27
                          f32.gt
                          local.tee 13
                          select
                          local.tee 25
                          local.get 25
                          local.get 26
                          f32.lt
                          local.tee 14
                          select
                          local.tee 25
                          local.get 22
                          local.get 25
                          f32.gt
                          local.tee 9
                          select
                          local.tee 22
                          local.get 22
                          local.get 24
                          f32.lt
                          local.tee 10
                          select
                          local.tee 22
                          local.get 22
                          local.get 23
                          f32.lt
                          local.tee 12
                          select
                          local.tee 22
                          local.get 22
                          f32.mul
                          f32.const 0x1.4f8b58p-17 (;=1e-05;)
                          f32.mul
                          local.set 26
                          block  ;; label = @12
                            block (result f32)  ;; label = @13
                              block  ;; label = @14
                                local.get 0
                                i32.const 2
                                i32.const 3
                                i32.const 3
                                i32.const 2
                                i32.const 3
                                i32.const 2
                                local.get 20
                                f32.const -0x1p+0 (;=-1;)
                                f32.gt
                                local.get 13
                                select
                                local.get 14
                                select
                                local.get 9
                                select
                                local.get 12
                                select
                                local.get 10
                                select
                                local.tee 13
                                i32.shr_u
                                i32.const 1
                                i32.add
                                i32.const 2
                                local.get 9
                                local.get 10
                                i32.or
                                local.get 12
                                select
                                local.tee 9
                                i32.shr_u
                                local.tee 10
                                i32.const 3
                                i32.shl
                                i32.add
                                local.tee 12
                                f32.load
                                local.tee 29
                                local.get 0
                                local.get 9
                                i32.const 3
                                i32.shl
                                i32.add
                                local.tee 14
                                f32.load
                                local.tee 20
                                f32.sub
                                local.tee 27
                                local.get 0
                                local.get 13
                                i32.const 3
                                i32.shl
                                i32.add
                                local.tee 19
                                f32.load
                                local.tee 31
                                local.get 20
                                f32.sub
                                local.tee 24
                                f32.mul
                                local.get 12
                                f32.load offset=4
                                local.tee 33
                                local.get 14
                                f32.load offset=4
                                local.tee 22
                                f32.sub
                                local.tee 28
                                local.get 19
                                f32.load offset=4
                                local.tee 32
                                local.get 22
                                f32.sub
                                local.tee 25
                                f32.mul
                                f32.add
                                local.get 24
                                local.get 24
                                f32.mul
                                local.get 25
                                local.get 25
                                f32.mul
                                f32.add
                                local.tee 34
                                f32.div
                                local.tee 23
                                f32.const 0x0p+0 (;=0;)
                                f32.ge
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 23
                                f32.const 0x1p+0 (;=1;)
                                f32.le
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 31
                                local.get 23
                                f32.mul
                                local.get 20
                                f32.const 0x1p+0 (;=1;)
                                local.get 23
                                f32.sub
                                local.tee 27
                                f32.mul
                                f32.add
                                local.get 29
                                f32.sub
                                local.tee 28
                                local.get 28
                                f32.mul
                                local.get 32
                                local.get 23
                                f32.mul
                                local.get 22
                                local.get 27
                                f32.mul
                                f32.add
                                local.get 33
                                f32.sub
                                local.tee 23
                                local.get 23
                                f32.mul
                                f32.add
                                br 1 (;@13;)
                              end
                              local.get 27
                              local.get 27
                              f32.mul
                              local.get 28
                              local.get 28
                              f32.mul
                              f32.add
                            end
                            local.get 26
                            f32.le
                            if  ;; label = @13
                              block (result f32)  ;; label = @14
                                block  ;; label = @15
                                  local.get 24
                                  local.get 0
                                  local.get 9
                                  local.get 13
                                  i32.xor
                                  local.get 10
                                  i32.xor
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.tee 9
                                  f32.load
                                  local.tee 27
                                  local.get 20
                                  f32.sub
                                  local.tee 24
                                  f32.mul
                                  local.get 25
                                  local.get 9
                                  f32.load offset=4
                                  local.tee 28
                                  local.get 22
                                  f32.sub
                                  local.tee 25
                                  f32.mul
                                  f32.add
                                  local.get 34
                                  f32.div
                                  local.tee 23
                                  f32.const 0x0p+0 (;=0;)
                                  f32.ge
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 23
                                  f32.const 0x1p+0 (;=1;)
                                  f32.le
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  local.get 31
                                  local.get 23
                                  f32.mul
                                  local.get 20
                                  f32.const 0x1p+0 (;=1;)
                                  local.get 23
                                  f32.sub
                                  local.tee 20
                                  f32.mul
                                  f32.add
                                  local.get 27
                                  f32.sub
                                  local.tee 24
                                  local.get 24
                                  f32.mul
                                  local.get 32
                                  local.get 23
                                  f32.mul
                                  local.get 22
                                  local.get 20
                                  f32.mul
                                  f32.add
                                  local.get 28
                                  f32.sub
                                  local.tee 20
                                  local.get 20
                                  f32.mul
                                  f32.add
                                  br 1 (;@14;)
                                end
                                local.get 24
                                local.get 24
                                f32.mul
                                local.get 25
                                local.get 25
                                f32.mul
                                f32.add
                              end
                              local.get 26
                              f32.le
                              br_if 1 (;@12;)
                            end
                            local.get 1
                            local.get 0
                            i32.const 16
                            i32.add
                            local.get 0
                            i32.const 8
                            i32.add
                            local.get 4
                            select
                            i32.store offset=108
                            i32.const 2
                            br 2 (;@10;)
                          end
                          i32.const 0
                          local.set 9
                          local.get 0
                          local.get 6
                          i32.const 4
                          i32.add
                          call $fn_2823
                          local.tee 12
                          i32.const 0
                          i32.le_s
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 4
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 6
                              i32.const 4
                              i32.add
                              local.get 9
                              i32.const 2
                              i32.shl
                              i32.add
                              f32.load
                              local.tee 20
                              f32.const 0x0p+0 (;=0;)
                              f32.le
                              br_if 0 (;@13;)
                              local.get 20
                              f32.const 0x1p+0 (;=1;)
                              f32.ge
                              br_if 0 (;@13;)
                              local.get 0
                              local.get 20
                              local.get 18
                              local.get 4
                              i32.const 3
                              i32.shl
                              i32.add
                              local.tee 10
                              i32.const 0
                              call $fn_1290
                              local.get 10
                              f32.load offset=4
                              local.set 20
                              local.get 10
                              f32.load
                              local.tee 22
                              local.get 0
                              f32.load
                              f32.eq
                              if  ;; label = @14
                                local.get 20
                                local.get 0
                                f32.load offset=4
                                f32.eq
                                br_if 1 (;@13;)
                              end
                              local.get 4
                              local.get 22
                              local.get 0
                              f32.load offset=24
                              f32.ne
                              local.get 20
                              local.get 0
                              f32.load offset=28
                              f32.ne
                              i32.or
                              i32.add
                              local.set 4
                            end
                            local.get 9
                            i32.const 1
                            i32.add
                            local.tee 9
                            local.get 12
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 4
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const 2
                          i32.add
                          br 1 (;@10;)
                        end
                        i32.const 1
                      end
                      local.set 0
                      local.get 6
                      i32.const 16
                      i32.add
                      global.set 0
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              br_table 0 (;@13;) 1 (;@12;) 2 (;@11;)
                            end
                            local.get 3
                            local.get 5
                            i32.const 0
                            call $fn_697
                            br 2 (;@10;)
                          end
                          local.get 3
                          local.get 5
                          i32.const 0
                          call $fn_697
                          br 1 (;@10;)
                        end
                        local.get 0
                        i32.const 3
                        i32.sub
                        i32.const 2
                        i32.le_u
                        if  ;; label = @11
                          local.get 3
                          local.get 1
                          i32.const 112
                          i32.add
                          local.tee 4
                          i32.const 0
                          call $fn_697
                          local.get 3
                          i32.load offset=92
                          local.set 6
                          local.get 3
                          i32.const 915740
                          i32.load
                          i32.store offset=92
                          block  ;; label = @12
                            local.get 0
                            i32.const 4
                            i32.lt_u
                            br_if 0 (;@12;)
                            local.get 3
                            local.get 4
                            i32.const 8
                            i32.or
                            i32.const 0
                            call $fn_697
                            local.get 0
                            i32.const 5
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 3
                            local.get 1
                            i32.const 128
                            i32.add
                            i32.const 0
                            call $fn_697
                          end
                          local.get 3
                          local.get 5
                          i32.const 0
                          call $fn_697
                          local.get 3
                          local.get 6
                          i32.store offset=92
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get 1
                        i32.load offset=108
                        local.get 1
                        i32.const 100
                        i32.add
                        local.get 1
                        i32.const 92
                        i32.add
                        i32.const 0
                        call $fn_2648
                        i32.eqz
                        if  ;; label = @11
                          local.get 3
                          local.get 5
                          i32.const 0
                          call $fn_697
                          br 1 (;@10;)
                        end
                        local.get 1
                        i32.const 144
                        i32.add
                        local.tee 0
                        v128.load64_zero align=4
                        local.tee 43
                        local.get 0
                        v128.load64_zero offset=16 align=4
                        local.tee 44
                        local.get 0
                        v128.load64_zero offset=8 align=4
                        local.tee 42
                        local.get 42
                        f32x4.add
                        f32x4.sub
                        f32x4.add
                        local.get 42
                        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                        local.tee 46
                        local.get 0
                        v128.load64_zero offset=24 align=4
                        local.get 42
                        local.get 44
                        f32x4.sub
                        v128.const i32x4 0x40400000 0x40400000 0x40400000 0x40400000
                        f32x4.mul
                        f32x4.add
                        local.get 43
                        f32x4.sub
                        local.tee 44
                        f32x4.mul
                        local.tee 45
                        f32x4.extract_lane 1
                        local.get 45
                        f32x4.extract_lane 0
                        f32.sub
                        local.get 42
                        local.get 43
                        f32x4.sub
                        local.tee 42
                        local.get 44
                        local.get 42
                        i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                        f32x4.mul
                        local.tee 43
                        f32x4.extract_lane 0
                        local.get 43
                        f32x4.extract_lane 1
                        f32.sub
                        local.get 42
                        local.get 46
                        f32x4.mul
                        local.tee 42
                        f32x4.extract_lane 0
                        local.get 42
                        f32x4.extract_lane 1
                        f32.sub
                        local.get 1
                        i32.const 72
                        i32.add
                        call $fn_711
                        local.tee 4
                        i32.const 0
                        i32.ge_s
                        if  ;; label = @11
                          i32.const 0
                          local.set 0
                          loop  ;; label = @12
                            f32.const 0x1p+0 (;=1;)
                            local.set 20
                            local.get 0
                            local.get 4
                            i32.lt_s
                            if  ;; label = @13
                              local.get 1
                              i32.const 72
                              i32.add
                              local.get 0
                              i32.const 2
                              i32.shl
                              i32.add
                              f32.load
                              local.set 20
                            end
                            local.get 3
                            i32.const 0
                            i32.store8 offset=1328
                            local.get 3
                            i64.const 1
                            i64.store offset=1320 align=4
                            local.get 1
                            local.get 20
                            f32.store offset=64
                            local.get 1
                            local.get 21
                            f32.store offset=56
                            local.get 1
                            i32.const 0
                            i32.store16 offset=68
                            local.get 1
                            local.get 21
                            local.get 20
                            f32.add
                            f32.const 0x1p-1 (;=0.5;)
                            f32.mul
                            local.tee 22
                            f32.store offset=60
                            local.get 3
                            local.get 1
                            i32.const 144
                            i32.add
                            local.tee 6
                            local.get 1
                            i32.const 16
                            i32.add
                            local.tee 9
                            call $fn_2644
                            drop
                            local.get 3
                            i32.const 0
                            i32.store8 offset=1328
                            local.get 3
                            i64.const 4294967295
                            i64.store offset=1320 align=4
                            local.get 1
                            local.get 20
                            f32.store offset=64
                            local.get 1
                            local.get 22
                            f32.store offset=60
                            local.get 1
                            local.get 21
                            f32.store offset=56
                            local.get 1
                            i32.const 0
                            i32.store16 offset=68
                            local.get 3
                            local.get 6
                            local.get 9
                            call $fn_2644
                            drop
                            local.get 0
                            local.get 4
                            i32.eq
                            local.get 20
                            local.set 21
                            local.get 0
                            i32.const 1
                            i32.add
                            local.set 0
                            i32.eqz
                            br_if 0 (;@12;)
                          end
                        end
                        global.get 0
                        i32.const 16
                        i32.sub
                        local.tee 4
                        global.set 0
                        f32.const -0x1p+0 (;=-1;)
                        local.set 20
                        block  ;; label = @11
                          local.get 1
                          i32.const 144
                          i32.add
                          local.tee 6
                          local.tee 0
                          v128.load64_zero align=4
                          local.tee 43
                          local.get 0
                          v128.load64_zero offset=8 align=4
                          local.tee 44
                          f32x4.eq
                          local.tee 42
                          i64x2.extract_lane 0
                          local.get 42
                          i64x2.extend_low_i32x4_s
                          i64x2.extract_lane 1
                          i64.and
                          i32.wrap_i64
                          i32.const 1
                          i32.and
                          br_if 0 (;@11;)
                          local.get 0
                          v128.load64_zero offset=16 align=4
                          local.tee 42
                          local.get 0
                          v128.load64_zero offset=24 align=4
                          local.tee 46
                          f32x4.eq
                          local.tee 45
                          i64x2.extract_lane 0
                          local.get 45
                          i64x2.extend_low_i32x4_s
                          i64x2.extract_lane 1
                          i64.and
                          i32.wrap_i64
                          i32.const 1
                          i32.and
                          br_if 0 (;@11;)
                          local.get 43
                          local.get 42
                          f32x4.sub
                          local.get 42
                          i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                          local.get 46
                          local.get 42
                          f32x4.sub
                          local.tee 45
                          f32x4.mul
                          local.tee 48
                          f32x4.extract_lane 0
                          local.get 48
                          f32x4.extract_lane 1
                          f32.sub
                          local.get 45
                          f32x4.extract_lane 0
                          local.tee 23
                          local.get 44
                          local.get 42
                          f32x4.sub
                          local.tee 48
                          f32x4.extract_lane 1
                          f32.mul
                          local.get 48
                          f32x4.extract_lane 0
                          local.get 45
                          f32x4.extract_lane 1
                          local.tee 24
                          f32.mul
                          f32.sub
                          f32.mul
                          f32.const 0x0p+0 (;=0;)
                          f32.ge
                          br_if 0 (;@11;)
                          local.get 44
                          local.get 43
                          f32x4.sub
                          local.tee 45
                          f32x4.extract_lane 0
                          local.tee 21
                          local.get 42
                          local.get 43
                          f32x4.sub
                          local.tee 47
                          f32x4.extract_lane 1
                          f32.mul
                          local.get 47
                          f32x4.extract_lane 0
                          local.get 45
                          f32x4.extract_lane 1
                          local.tee 22
                          f32.mul
                          f32.sub
                          local.get 21
                          local.get 46
                          local.get 43
                          f32x4.sub
                          local.tee 47
                          f32x4.extract_lane 1
                          f32.mul
                          local.get 47
                          f32x4.extract_lane 0
                          local.get 22
                          f32.mul
                          f32.sub
                          f32.mul
                          f32.const 0x0p+0 (;=0;)
                          f32.ge
                          br_if 0 (;@11;)
                          local.get 0
                          local.get 4
                          i32.const 4
                          i32.add
                          call $fn_2823
                          local.tee 9
                          i32.const 0
                          i32.gt_s
                          if  ;; label = @12
                            local.get 21
                            local.get 21
                            f32.mul
                            local.get 22
                            local.get 22
                            f32.mul
                            f32.add
                            local.get 42
                            local.get 44
                            f32x4.sub
                            local.tee 47
                            local.get 47
                            f32x4.mul
                            local.tee 47
                            f32x4.extract_lane 0
                            local.get 47
                            f32x4.extract_lane 1
                            f32.add
                            f32.add
                            local.get 23
                            local.get 23
                            f32.mul
                            local.get 24
                            local.get 24
                            f32.mul
                            f32.add
                            f32.add
                            f32.const 0x1.5798eep-27 (;=1e-08;)
                            f32.mul
                            local.set 21
                            local.get 46
                            local.get 48
                            v128.const i32x4 0x40400000 0x40400000 0x40400000 0x40400000
                            f32x4.mul
                            f32x4.add
                            local.get 43
                            f32x4.sub
                            local.set 46
                            local.get 43
                            local.get 42
                            local.get 44
                            local.get 44
                            f32x4.add
                            f32x4.sub
                            f32x4.add
                            local.tee 42
                            local.get 42
                            f32x4.add
                            local.set 42
                            i32.const 0
                            local.set 0
                            loop  ;; label = @13
                              block  ;; label = @14
                                local.get 4
                                i32.const 4
                                i32.add
                                local.get 0
                                i32.const 2
                                i32.shl
                                i32.add
                                f32.load
                                local.tee 20
                                f32.const 0x0p+0 (;=0;)
                                f32.le
                                br_if 0 (;@14;)
                                local.get 20
                                f32.const 0x1p+0 (;=1;)
                                f32.ge
                                br_if 0 (;@14;)
                                local.get 45
                                local.get 20
                                f32x4.splat
                                local.tee 43
                                local.get 42
                                local.get 46
                                local.get 43
                                f32x4.mul
                                f32x4.add
                                f32x4.mul
                                f32x4.add
                                local.tee 43
                                local.get 43
                                f32x4.mul
                                local.tee 43
                                f32x4.extract_lane 0
                                local.get 43
                                f32x4.extract_lane 1
                                f32.add
                                local.get 21
                                f32.lt
                                br_if 3 (;@11;)
                              end
                              local.get 0
                              i32.const 1
                              i32.add
                              local.tee 0
                              local.get 9
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          f32.const -0x1p+0 (;=-1;)
                          local.set 20
                        end
                        local.get 4
                        i32.const 16
                        i32.add
                        global.set 0
                        local.get 20
                        f32.const 0x0p+0 (;=0;)
                        f32.gt
                        if  ;; label = @11
                          local.get 6
                          local.get 20
                          local.get 1
                          i32.const 80
                          i32.add
                          i32.const 0
                          call $fn_1290
                          local.get 3
                          f32.load
                          local.set 21
                          local.get 1
                          local.get 1
                          i64.load offset=80 align=4
                          local.tee 49
                          i64.store offset=8
                          local.get 1
                          local.get 49
                          i64.store offset=16 align=4
                          local.get 3
                          i32.const 912
                          i32.add
                          local.get 1
                          i32.const 8
                          i32.add
                          local.get 21
                          i32.const 0
                          call $fn_5597
                        end
                        local.get 1
                        f32.load offset=172
                        local.tee 23
                        local.get 1
                        f32.load offset=164
                        local.tee 24
                        f32.sub
                        local.set 21
                        local.get 1
                        f32.load offset=168
                        local.tee 25
                        local.get 1
                        f32.load offset=160
                        local.tee 26
                        f32.sub
                        local.set 20
                        i32.const 1
                        local.set 4
                        i32.const 1
                        local.set 6
                        local.get 1
                        f32.load offset=152
                        local.tee 27
                        local.get 1
                        f32.load offset=144
                        local.tee 31
                        f32.sub
                        local.tee 22
                        local.get 22
                        f32.sub
                        local.get 1
                        f32.load offset=156
                        local.tee 28
                        local.get 1
                        f32.load offset=148
                        local.tee 32
                        f32.sub
                        local.tee 29
                        f32.mul
                        local.tee 33
                        local.get 33
                        f32.eq
                        if  ;; label = @11
                          local.get 22
                          f32.const 0x0p+0 (;=0;)
                          f32.eq
                          local.get 29
                          f32.const 0x0p+0 (;=0;)
                          f32.eq
                          i32.and
                          local.set 6
                        end
                        local.get 1
                        i32.const 80
                        i32.add
                        local.set 0
                        local.get 20
                        local.get 20
                        f32.sub
                        local.get 21
                        f32.mul
                        local.tee 22
                        local.get 22
                        f32.eq
                        if  ;; label = @11
                          local.get 20
                          f32.const 0x0p+0 (;=0;)
                          f32.eq
                          local.get 21
                          f32.const 0x0p+0 (;=0;)
                          f32.eq
                          i32.and
                          local.set 4
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 4
                              local.get 6
                              i32.and
                              br_if 0 (;@13;)
                              block (result i32)  ;; label = @14
                                i32.const 0
                                local.get 6
                                i32.eqz
                                br_if 0 (;@14;)
                                drop
                                i32.const 1
                                local.get 26
                                local.get 31
                                f32.sub
                                local.tee 22
                                local.get 22
                                f32.sub
                                local.get 24
                                local.get 32
                                f32.sub
                                local.tee 24
                                f32.mul
                                local.tee 26
                                local.get 26
                                f32.ne
                                br_if 0 (;@14;)
                                drop
                                local.get 22
                                f32.const 0x0p+0 (;=0;)
                                f32.eq
                                local.get 24
                                f32.const 0x0p+0 (;=0;)
                                f32.eq
                                i32.and
                              end
                              local.get 4
                              if (result i32)  ;; label = @14
                                local.get 25
                                local.get 27
                                f32.sub
                                local.tee 20
                                local.get 20
                                f32.sub
                                local.get 23
                                local.get 28
                                f32.sub
                                local.tee 21
                                f32.mul
                                local.tee 22
                                local.get 22
                                f32.ne
                                br_if 1 (;@13;)
                                local.get 20
                                f32.const 0x0p+0 (;=0;)
                                f32.eq
                                local.get 21
                                f32.const 0x0p+0 (;=0;)
                                f32.eq
                                i32.and
                              else
                                i32.const 0
                              end
                              i32.or
                              i32.const 1
                              i32.ne
                              br_if 1 (;@12;)
                            end
                            local.get 1
                            local.get 1
                            i64.load offset=100 align=4
                            i64.store offset=16 align=4
                            local.get 0
                            local.get 1
                            i64.load offset=92 align=4
                            i64.store align=4
                            br 1 (;@11;)
                          end
                          local.get 3
                          f32.load
                          local.set 22
                          local.get 0
                          local.get 20
                          local.get 21
                          call $fn_1932
                          if  ;; label = @12
                            local.get 0
                            f32.load
                            local.set 21
                            local.get 0
                            local.get 0
                            f32.load offset=4
                            f32.store
                            local.get 0
                            local.get 21
                            f32.neg
                            f32.store offset=4
                            local.get 0
                            f32.load
                            local.set 21
                            local.get 1
                            local.get 22
                            local.get 0
                            f32.load offset=4
                            f32.mul
                            f32.store offset=20
                            local.get 1
                            local.get 22
                            local.get 21
                            f32.mul
                            f32.store offset=16
                          end
                        end
                        local.get 3
                        i32.const 1
                        i32.store8 offset=1329
                        local.get 3
                        local.get 5
                        i64.load align=4
                        i64.store offset=60 align=4
                        local.get 3
                        local.get 1
                        i64.load offset=80
                        i64.store offset=44 align=4
                        local.get 3
                        local.get 1
                        i64.load offset=16
                        i64.store offset=28 align=4
                        local.get 3
                        local.get 3
                        i32.load offset=80
                        i32.const 1
                        i32.add
                        i32.store offset=80
                      end
                      local.get 1
                      i32.const 176
                      i32.add
                      global.set 0
                      i32.const 4
                      local.set 0
                      br 2 (;@7;)
                    end
                    block  ;; label = @9
                      local.get 8
                      i32.load8_u offset=12
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load offset=80
                      i32.eqz
                      if  ;; label = @10
                        local.get 7
                        local.get 3
                        i64.load offset=52 align=4
                        i64.store
                        local.get 3
                        local.get 7
                        i32.const 0
                        call $fn_697
                        i32.const 1
                        local.set 0
                        br 3 (;@7;)
                      end
                      local.get 3
                      i32.load offset=356
                      local.tee 5
                      i32.const 2
                      i32.ge_s
                      if  ;; label = @10
                        local.get 3
                        i32.load offset=352
                        local.tee 0
                        f32.load offset=4
                        local.set 21
                        local.get 0
                        f32.load
                        local.set 20
                        i32.const 1
                        local.set 4
                        loop  ;; label = @11
                          local.get 20
                          local.get 0
                          local.get 4
                          i32.const 3
                          i32.shl
                          i32.add
                          local.tee 6
                          f32.load
                          f32.ne
                          br_if 2 (;@9;)
                          local.get 21
                          local.get 6
                          f32.load offset=4
                          f32.ne
                          br_if 2 (;@9;)
                          local.get 4
                          i32.const 1
                          i32.add
                          local.tee 4
                          local.get 5
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      i32.const 1
                      local.set 0
                      local.get 3
                      i32.load offset=764
                      local.get 3
                      i32.load offset=76
                      local.tee 4
                      i32.sub
                      local.tee 6
                      i32.const 2
                      i32.lt_s
                      br_if 2 (;@7;)
                      local.get 3
                      i32.load offset=760
                      local.get 4
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 5
                      f32.load offset=4
                      local.set 21
                      local.get 5
                      f32.load
                      local.set 20
                      i32.const 1
                      local.set 4
                      loop  ;; label = @10
                        local.get 20
                        local.get 5
                        local.get 4
                        i32.const 3
                        i32.shl
                        i32.add
                        local.tee 0
                        f32.load
                        f32.ne
                        br_if 1 (;@9;)
                        local.get 21
                        local.get 0
                        f32.load offset=4
                        f32.ne
                        br_if 1 (;@9;)
                        i32.const 1
                        local.set 0
                        local.get 6
                        local.get 4
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      br 2 (;@7;)
                    end
                    local.get 3
                    i32.const 1
                    local.get 1
                    i32.const 255
                    i32.and
                    i32.const 1
                    i32.eq
                    call $fn_3562
                  end
                  local.get 1
                  local.set 0
                end
                local.get 7
                i32.const 8
                i32.add
                local.get 16
                call $fn_392
                local.get 7
                i32.load8_u offset=24
                br_if 0 (;@6;)
              end
              local.get 0
              i32.const 255
              i32.and
              i32.const 1
              i32.eq
            else
              i32.const 0
            end
            call $fn_3562
            local.get 11
            local.get 3
            i32.const 504
            i32.add
            local.tee 0
            call $fn_3502
            local.get 0
            call $fn_1048
            block  ;; label = @5
              local.get 15
              local.get 8
              i32.load8_u offset=14
              i32.const -1
              i32.xor
              i32.or
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              local.get 7
              i32.const 1432
              i32.add
              call $fn_5857
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 11
                local.get 2
                call $fn_3468
                br 1 (;@5;)
              end
              local.get 11
              local.get 2
              i32.const 908636
              i32.const 0
              call $fn_927
            end
            local.get 2
            i32.load8_u offset=4
            i32.const 2
            i32.and
            if  ;; label = @5
              local.get 11
              local.get 11
              i32.load8_u offset=388
              i32.const 2
              i32.xor
              i32.store8 offset=388
            end
            local.get 3
            i32.const 912
            i32.add
            call $fn_345
            drop
            local.get 0
            call $fn_345
            drop
            local.get 3
            i32.const 96
            i32.add
            call $fn_345
            drop
          end
          local.get 7
          i32.const 1488
          i32.add
          global.set 0
          br 1 (;@2;)
        end
        unreachable
      end
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0
    local.get 17
    i32.eqz)
  ;; Function 2643
  ;; Public source: SkStrokeRec::setStrokeStyle(float, bool) | src/core/SkStrokeRec.cpp | match: exact
  (func $fn_2643 (type 138) (param i32 f32 i32)
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const -1082130432
      i32.store offset=4
      local.get 0
      local.get 0
      i32.load offset=12
      i32.const 2147483647
      i32.and
      i32.store offset=12
      return
    end
    local.get 0
    local.get 1
    f32.store offset=4
    local.get 0
    local.get 0
    i32.load offset=12
    i32.const 2147483647
    i32.and
    i32.const -2147483648
    i32.const 0
    local.get 2
    select
    i32.or
    i32.store offset=12)
  ;; Function 2644
  (func $fn_2644 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i64 i64 v128)
    global.get 0
    i32.const 144
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=1328
        br_if 0 (;@2;)
        local.get 2
        i32.load8_u offset=52
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          f32.load offset=40
          local.get 3
          i32.const -64
          i32.sub
          local.get 2
          local.get 2
          i32.const 24
          i32.add
          call $fn_1803
          local.get 2
          i32.const 1
          i32.store8 offset=52
        end
        local.get 2
        i32.load8_u offset=53
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          f32.load offset=48
          local.get 3
          i32.const -64
          i32.sub
          local.get 2
          i32.const 16
          i32.add
          local.get 2
          i32.const 32
          i32.add
          call $fn_1803
          local.get 2
          i32.const 1
          i32.store8 offset=53
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 2
              i32.const 1
              call $fn_2645
              i32.const 1
              i32.sub
              br_table 1 (;@4;) 2 (;@3;) 0 (;@5;)
            end
            local.get 2
            v128.load64_zero align=4
            local.get 2
            v128.load64_zero offset=16 align=4
            f32x4.sub
            local.tee 18
            local.get 18
            f32x4.mul
            local.tee 18
            f32x4.extract_lane 0
            local.get 18
            f32x4.extract_lane 1
            f32.add
            local.get 0
            f32.load offset=12
            local.tee 6
            local.get 6
            f32.mul
            f32.le
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 0
          local.get 1
          local.get 2
          f32.load offset=44
          local.get 3
          i32.const -64
          i32.sub
          local.get 3
          i32.const 136
          i32.add
          i32.const 0
          call $fn_1803
          block (result f32)  ;; label = @4
            block  ;; label = @5
              local.get 3
              f32.load offset=136
              local.tee 12
              local.get 2
              f32.load
              local.tee 7
              f32.sub
              local.tee 8
              local.get 2
              f32.load offset=16
              local.tee 13
              local.get 7
              f32.sub
              local.tee 6
              f32.mul
              local.get 3
              f32.load offset=140
              local.tee 14
              local.get 2
              f32.load offset=4
              local.tee 9
              f32.sub
              local.tee 10
              local.get 2
              f32.load offset=20
              local.tee 15
              local.get 9
              f32.sub
              local.tee 11
              f32.mul
              f32.add
              local.get 6
              local.get 6
              f32.mul
              local.get 11
              local.get 11
              f32.mul
              f32.add
              f32.div
              local.tee 6
              f32.const 0x0p+0 (;=0;)
              f32.ge
              i32.eqz
              br_if 0 (;@5;)
              local.get 6
              f32.const 0x1p+0 (;=1;)
              f32.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 13
              local.get 6
              f32.mul
              local.get 7
              f32.const 0x1p+0 (;=1;)
              local.get 6
              f32.sub
              local.tee 7
              f32.mul
              f32.add
              local.get 12
              f32.sub
              local.tee 8
              local.get 8
              f32.mul
              local.get 15
              local.get 6
              f32.mul
              local.get 9
              local.get 7
              f32.mul
              f32.add
              local.get 14
              f32.sub
              local.tee 6
              local.get 6
              f32.mul
              f32.add
              br 1 (;@4;)
            end
            local.get 8
            local.get 8
            f32.mul
            local.get 10
            local.get 10
            f32.mul
            f32.add
          end
          local.get 0
          f32.load offset=16
          f32.lt
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=1320
          local.set 1
          local.get 3
          local.get 2
          i64.load offset=16 align=4
          local.tee 16
          i64.store offset=56
          local.get 3
          local.get 16
          i64.store offset=64
          i32.const 1
          local.set 4
          local.get 0
          i32.const 504
          i32.const 96
          local.get 1
          i32.const 1
          i32.eq
          select
          i32.add
          local.get 3
          i32.const 56
          i32.add
          call $fn_325
          drop
          br 2 (;@1;)
        end
        local.get 0
        i32.const 1
        i32.store8 offset=1328
      end
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=1328
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        global.get 0
        i32.const 16
        i32.sub
        local.tee 4
        global.set 0
        local.get 2
        i32.load8_u offset=52
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          f32.load offset=40
          local.get 4
          local.get 2
          local.get 2
          i32.const 24
          i32.add
          call $fn_1803
          local.get 2
          i32.const 1
          i32.store8 offset=52
        end
        local.get 2
        i32.load8_u offset=53
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          f32.load offset=48
          local.get 4
          local.get 2
          i32.const 16
          i32.add
          local.get 2
          i32.const 32
          i32.add
          call $fn_1803
          local.get 2
          i32.const 1
          i32.store8 offset=53
        end
        local.get 0
        local.get 2
        i32.const 0
        call $fn_2645
        local.tee 5
        i32.const 2
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          f32.load offset=44
          local.get 4
          i32.const 8
          i32.or
          local.get 4
          i32.const 0
          call $fn_1803
          local.get 0
          local.get 2
          local.get 4
          local.get 2
          call $fn_3561
          local.set 5
        end
        local.get 4
        i32.const 16
        i32.add
        global.set 0
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.const 1
            i32.sub
            br_table 1 (;@3;) 0 (;@4;) 2 (;@2;)
          end
          local.get 0
          i32.load offset=1320
          local.set 1
          local.get 3
          local.get 2
          i64.load offset=8 align=4
          local.tee 16
          i64.store offset=128
          local.get 3
          local.get 2
          i64.load offset=16 align=4
          local.tee 17
          i64.store offset=120
          local.get 3
          local.get 16
          i64.store offset=40
          local.get 3
          local.get 17
          i64.store offset=32
          i32.const 1
          local.set 4
          local.get 0
          i32.const 504
          i32.const 96
          local.get 1
          i32.const 1
          i32.eq
          select
          i32.add
          local.get 3
          i32.const 40
          i32.add
          local.get 3
          i32.const 32
          i32.add
          call $fn_694
          br 2 (;@1;)
        end
        local.get 2
        i32.load8_u offset=54
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=1320
        local.set 1
        local.get 3
        local.get 2
        i64.load offset=16 align=4
        local.tee 16
        i64.store offset=48
        local.get 3
        local.get 16
        i64.store offset=64
        i32.const 1
        local.set 4
        local.get 0
        i32.const 504
        i32.const 96
        local.get 1
        i32.const 1
        i32.eq
        select
        i32.add
        local.get 3
        i32.const 48
        i32.add
        call $fn_325
        drop
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          f32.load offset=16
          local.tee 6
          local.get 6
          f32.sub
          local.get 2
          f32.load offset=20
          f32.mul
          local.tee 6
          local.get 6
          f32.ne
          br_if 0 (;@3;)
          i32.const 1
          local.set 4
          local.get 0
          local.get 0
          i32.load offset=1324
          local.tee 5
          i32.const 1
          i32.add
          i32.store offset=1324
          local.get 0
          i32.load8_u offset=1328
          i32.const 2
          i32.shl
          i32.const 135656
          i32.add
          i32.load
          local.get 5
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.load offset=1320
            local.set 1
            local.get 3
            local.get 2
            i64.load offset=16 align=4
            local.tee 16
            i64.store offset=24
            local.get 3
            local.get 16
            i64.store offset=64
            local.get 0
            i32.const 504
            i32.const 96
            local.get 1
            i32.const 1
            i32.eq
            select
            i32.add
            local.get 3
            i32.const 24
            i32.add
            call $fn_325
            drop
            local.get 0
            local.get 0
            i32.load offset=1324
            i32.const 1
            i32.sub
            i32.store offset=1324
            br 3 (;@1;)
          end
          local.get 2
          f32.load offset=40
          local.set 6
          local.get 2
          f32.load offset=44
          local.set 7
          local.get 3
          i32.const 0
          i32.store8 offset=117
          local.get 3
          local.get 7
          f32.store offset=112
          local.get 3
          local.get 6
          f32.store offset=104
          local.get 3
          local.get 6
          local.get 7
          f32.add
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.tee 8
          f32.store offset=108
          local.get 6
          local.get 8
          f32.lt
          local.get 7
          local.get 8
          f32.gt
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=1320
            local.set 1
            local.get 3
            local.get 2
            i64.load offset=16 align=4
            local.tee 16
            i64.store offset=16
            local.get 3
            local.get 16
            i64.store offset=136
            local.get 0
            i32.const 504
            i32.const 96
            local.get 1
            i32.const 1
            i32.eq
            select
            i32.add
            local.get 3
            i32.const 16
            i32.add
            call $fn_325
            drop
            br 2 (;@2;)
          end
          local.get 3
          local.get 2
          i64.load align=4
          i64.store offset=64
          local.get 2
          i64.load offset=24 align=4
          local.set 16
          local.get 3
          i32.const 1
          i32.store8 offset=116
          local.get 3
          local.get 16
          i64.store offset=88
          local.get 0
          local.get 1
          local.get 3
          i32.const -64
          i32.sub
          call $fn_2644
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=44
          local.set 6
          local.get 3
          local.get 2
          f32.load offset=48
          local.tee 7
          f32.store offset=112
          local.get 3
          local.get 6
          f32.store offset=104
          local.get 3
          i32.const 0
          i32.store16 offset=116
          local.get 3
          local.get 6
          local.get 7
          f32.add
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.tee 8
          f32.store offset=108
          local.get 6
          local.get 8
          f32.lt
          local.get 7
          local.get 8
          f32.gt
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=1320
            local.set 1
            local.get 3
            local.get 2
            i64.load offset=16 align=4
            local.tee 16
            i64.store offset=8
            local.get 3
            local.get 16
            i64.store offset=136
            local.get 0
            i32.const 504
            i32.const 96
            local.get 1
            i32.const 1
            i32.eq
            select
            i32.add
            local.get 3
            i32.const 8
            i32.add
            call $fn_325
            drop
            br 2 (;@2;)
          end
          local.get 3
          local.get 2
          i64.load offset=16 align=4
          i64.store offset=80
          local.get 2
          i64.load offset=32 align=4
          local.set 16
          local.get 3
          i32.const 1
          i32.store8 offset=117
          local.get 3
          local.get 16
          i64.store offset=96
          local.get 0
          local.get 1
          local.get 3
          i32.const -64
          i32.sub
          call $fn_2644
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 4
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load offset=1324
      i32.const 1
      i32.sub
      i32.store offset=1324
    end
    local.get 3
    i32.const 144
    i32.add
    global.set 0
    local.get 4)
  ;; Function 2645
  ;; Public source: SkPathStroker::intersectRay(SkQuadConstruct*, SkPathStroker::IntersectRayType) const | src/core/SkStroke.cpp | match: exact
  (func $fn_2645 (type 5) (param i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32)
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          f32.load offset=24
          local.tee 3
          local.get 1
          f32.load offset=36
          local.tee 5
          f32.mul
          local.get 1
          f32.load offset=28
          local.tee 7
          local.get 1
          f32.load offset=32
          local.tee 4
          f32.mul
          f32.sub
          local.tee 8
          f32.const 0x0p+0 (;=0;)
          f32.ne
          if  ;; label = @4
            local.get 8
            local.get 8
            f32.sub
            local.tee 10
            local.get 10
            f32.eq
            br_if 1 (;@3;)
          end
          br 1 (;@2;)
        end
        local.get 1
        i32.const 0
        i32.store8 offset=54
        local.get 4
        local.get 1
        f32.load offset=4
        local.tee 10
        local.get 1
        f32.load offset=20
        local.tee 12
        f32.sub
        local.tee 6
        f32.mul
        local.get 5
        local.get 1
        f32.load
        local.tee 11
        local.get 1
        f32.load offset=16
        local.tee 13
        f32.sub
        local.tee 9
        f32.mul
        f32.sub
        local.tee 14
        f32.const 0x0p+0 (;=0;)
        f32.ge
        local.get 3
        local.get 6
        f32.mul
        local.get 7
        local.get 9
        f32.mul
        f32.sub
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        i32.ne
        if  ;; label = @3
          block (result f32)  ;; label = @4
            block  ;; label = @5
              local.get 9
              local.get 4
              f32.mul
              local.get 6
              local.get 5
              f32.mul
              f32.add
              local.get 4
              local.get 4
              f32.mul
              local.get 5
              local.get 5
              f32.mul
              f32.add
              f32.div
              local.tee 8
              f32.const 0x0p+0 (;=0;)
              f32.ge
              i32.eqz
              br_if 0 (;@5;)
              local.get 8
              f32.const 0x1p+0 (;=1;)
              f32.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 13
              local.get 4
              local.get 8
              f32.mul
              f32.add
              local.get 11
              f32.sub
              local.tee 4
              local.get 4
              f32.mul
              local.get 12
              local.get 5
              local.get 8
              f32.mul
              f32.add
              local.get 10
              f32.sub
              local.tee 5
              local.get 5
              f32.mul
              f32.add
              br 1 (;@4;)
            end
            local.get 9
            local.get 9
            f32.mul
            local.get 6
            local.get 6
            f32.mul
            f32.add
          end
          local.set 5
          local.get 0
          f32.load offset=16
          block (result f32)  ;; label = @4
            block  ;; label = @5
              local.get 13
              local.get 11
              f32.sub
              local.tee 6
              local.get 3
              f32.mul
              local.get 12
              local.get 10
              f32.sub
              local.tee 9
              local.get 7
              f32.mul
              f32.add
              local.get 3
              local.get 3
              f32.mul
              local.get 7
              local.get 7
              f32.mul
              f32.add
              f32.div
              local.tee 4
              f32.const 0x0p+0 (;=0;)
              f32.ge
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              f32.const 0x1p+0 (;=1;)
              f32.le
              i32.eqz
              br_if 0 (;@5;)
              local.get 11
              local.get 3
              local.get 4
              f32.mul
              f32.add
              local.get 13
              f32.sub
              local.tee 3
              local.get 3
              f32.mul
              local.get 10
              local.get 7
              local.get 4
              f32.mul
              f32.add
              local.get 12
              f32.sub
              local.tee 3
              local.get 3
              f32.mul
              f32.add
              br 1 (;@4;)
            end
            local.get 6
            local.get 6
            f32.mul
            local.get 9
            local.get 9
            f32.mul
            f32.add
          end
          local.tee 3
          local.get 5
          local.get 3
          local.get 5
          f32.gt
          select
          f32.ge
          return
        end
        local.get 14
        local.get 8
        f32.div
        local.tee 6
        local.get 6
        f32.const -0x1p+0 (;=-1;)
        f32.add
        f32.gt
        if  ;; label = @3
          i32.const 2
          local.get 2
          br_if 2 (;@1;)
          drop
          local.get 1
          local.get 10
          local.get 6
          local.get 7
          f32.mul
          f32.add
          f32.store offset=12
          local.get 1
          local.get 11
          local.get 6
          local.get 3
          f32.mul
          f32.add
          f32.store offset=8
          i32.const 2
          return
        end
      end
      local.get 1
      local.get 3
      local.get 4
      f32.mul
      local.get 7
      local.get 5
      f32.mul
      f32.add
      f32.const 0x0p+0 (;=0;)
      f32.lt
      i32.store8 offset=54
      i32.const 1
    end)
  ;; Function 2646
  (func $fn_2646 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 f32 f32 f32 i64 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 4
    global.set 0
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load8_u offset=52
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 2
      f32.load offset=40
      local.get 3
      i32.const 24
      i32.add
      local.get 3
      call $fn_2329
      block  ;; label = @2
        local.get 3
        f32.load
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=4
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 1
        f32.load
        local.set 6
        local.get 1
        f32.load offset=16
        local.set 7
        local.get 3
        local.get 1
        f32.load offset=20
        local.get 1
        f32.load offset=4
        f32.sub
        f32.store offset=4
        local.get 3
        local.get 7
        local.get 6
        f32.sub
        f32.store
      end
      block (result f32)  ;; label = @2
        local.get 3
        local.get 0
        f32.load
        call $fn_636
        if  ;; label = @3
          local.get 3
          f32.load
          local.set 6
          local.get 3
          f32.load offset=4
          br 1 (;@2;)
        end
        local.get 0
        f32.load
        local.set 6
        local.get 3
        i32.const 0
        i32.store offset=4
        local.get 3
        local.get 6
        f32.store
        f32.const 0x0p+0 (;=0;)
      end
      local.set 7
      local.get 2
      local.get 3
      f32.load offset=24
      local.get 7
      local.get 0
      i32.load offset=1320
      f32.convert_i32_s
      local.tee 7
      f32.mul
      f32.add
      f32.store
      local.get 2
      local.get 3
      f32.load offset=28
      local.get 6
      local.get 7
      f32.mul
      f32.sub
      f32.store offset=4
      local.get 2
      local.get 3
      i64.load
      i64.store offset=24 align=4
      local.get 2
      i32.const 1
      i32.store8 offset=52
    end
    local.get 2
    i32.load8_u offset=53
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 2
      f32.load offset=48
      local.get 3
      i32.const 24
      i32.add
      local.get 3
      call $fn_2329
      block  ;; label = @2
        local.get 3
        f32.load
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=4
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 1
        f32.load
        local.set 6
        local.get 1
        f32.load offset=16
        local.set 7
        local.get 3
        local.get 1
        f32.load offset=20
        local.get 1
        f32.load offset=4
        f32.sub
        f32.store offset=4
        local.get 3
        local.get 7
        local.get 6
        f32.sub
        f32.store
      end
      block (result f32)  ;; label = @2
        local.get 3
        local.get 0
        f32.load
        call $fn_636
        if  ;; label = @3
          local.get 3
          f32.load
          local.set 6
          local.get 3
          f32.load offset=4
          br 1 (;@2;)
        end
        local.get 0
        f32.load
        local.set 6
        local.get 3
        i32.const 0
        i32.store offset=4
        local.get 3
        local.get 6
        f32.store
        f32.const 0x0p+0 (;=0;)
      end
      local.set 7
      local.get 2
      local.get 3
      f32.load offset=24
      local.get 7
      local.get 0
      i32.load offset=1320
      f32.convert_i32_s
      local.tee 7
      f32.mul
      f32.add
      f32.store offset=16
      local.get 2
      local.get 3
      f32.load offset=28
      local.get 6
      local.get 7
      f32.mul
      f32.sub
      f32.store offset=20
      local.get 2
      local.get 3
      i64.load
      i64.store offset=32 align=4
      local.get 2
      i32.const 1
      i32.store8 offset=53
    end
    local.get 0
    local.get 2
    i32.const 0
    call $fn_2645
    local.tee 5
    i32.const 2
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 2
      f32.load offset=44
      local.get 3
      i32.const 8
      i32.or
      local.get 3
      i32.const 24
      i32.add
      call $fn_2329
      block  ;; label = @2
        local.get 3
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 1
        f32.load
        local.set 6
        local.get 1
        f32.load offset=16
        local.set 7
        local.get 3
        local.get 1
        f32.load offset=20
        local.get 1
        f32.load offset=4
        f32.sub
        f32.store offset=28
        local.get 3
        local.get 7
        local.get 6
        f32.sub
        f32.store offset=24
      end
      local.get 3
      i32.const 24
      i32.add
      local.tee 5
      local.get 0
      local.get 5
      local.get 0
      f32.load
      call $fn_636
      local.tee 5
      select
      f32.load
      local.set 6
      local.get 3
      local.get 3
      f32.load offset=8
      local.get 3
      f32.load offset=28
      f32.const 0x0p+0 (;=0;)
      local.get 5
      select
      local.get 0
      i32.load offset=1320
      f32.convert_i32_s
      local.tee 7
      f32.mul
      f32.add
      f32.store
      local.get 3
      local.get 3
      f32.load offset=12
      local.get 6
      local.get 7
      f32.mul
      f32.sub
      f32.store offset=4
      local.get 0
      local.get 2
      local.get 3
      local.get 2
      call $fn_3561
      local.set 5
    end
    local.get 3
    i32.const 32
    i32.add
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.const 1
            i32.sub
            br_table 1 (;@3;) 0 (;@4;) 2 (;@2;)
          end
          local.get 0
          i32.load offset=1320
          local.set 1
          local.get 4
          local.get 2
          i64.load offset=8 align=4
          local.tee 9
          i64.store offset=112
          local.get 4
          local.get 2
          i64.load offset=16 align=4
          local.tee 10
          i64.store offset=104
          local.get 4
          local.get 9
          i64.store offset=32
          local.get 4
          local.get 10
          i64.store offset=24
          i32.const 1
          local.set 3
          local.get 0
          i32.const 504
          i32.const 96
          local.get 1
          i32.const 1
          i32.eq
          select
          i32.add
          local.get 4
          i32.const 32
          i32.add
          local.get 4
          i32.const 24
          i32.add
          call $fn_694
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=1320
        local.set 1
        local.get 4
        local.get 2
        i64.load offset=16 align=4
        local.tee 9
        i64.store offset=40
        local.get 4
        local.get 9
        i64.store offset=48
        i32.const 1
        local.set 3
        local.get 0
        i32.const 504
        i32.const 96
        local.get 1
        i32.const 1
        i32.eq
        select
        i32.add
        local.get 4
        i32.const 40
        i32.add
        call $fn_325
        drop
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          f32.load offset=16
          local.tee 6
          local.get 6
          f32.sub
          local.get 2
          f32.load offset=20
          f32.mul
          local.tee 6
          local.get 6
          f32.ne
          br_if 0 (;@3;)
          i32.const 1
          local.set 3
          local.get 0
          local.get 0
          i32.load offset=1324
          local.tee 5
          i32.const 1
          i32.add
          i32.store offset=1324
          local.get 5
          i32.const 16
          i32.ge_s
          if  ;; label = @4
            local.get 0
            i32.load offset=1320
            local.set 1
            local.get 4
            local.get 2
            i64.load offset=16 align=4
            local.tee 9
            i64.store offset=16
            local.get 4
            local.get 9
            i64.store offset=48
            local.get 0
            i32.const 504
            i32.const 96
            local.get 1
            i32.const 1
            i32.eq
            select
            i32.add
            local.get 4
            i32.const 16
            i32.add
            call $fn_325
            drop
            local.get 0
            local.get 0
            i32.load offset=1324
            i32.const 1
            i32.sub
            i32.store offset=1324
            br 3 (;@1;)
          end
          local.get 2
          f32.load offset=40
          local.set 6
          local.get 2
          f32.load offset=44
          local.set 7
          local.get 4
          i32.const 0
          i32.store8 offset=101
          local.get 4
          local.get 7
          f32.store offset=96
          local.get 4
          local.get 6
          f32.store offset=88
          local.get 4
          local.get 6
          local.get 7
          f32.add
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.tee 8
          f32.store offset=92
          local.get 6
          local.get 8
          f32.lt
          local.get 7
          local.get 8
          f32.gt
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=1320
            local.set 1
            local.get 4
            local.get 2
            i64.load offset=16 align=4
            local.tee 9
            i64.store offset=8
            local.get 4
            local.get 9
            i64.store offset=120
            local.get 0
            i32.const 504
            i32.const 96
            local.get 1
            i32.const 1
            i32.eq
            select
            i32.add
            local.get 4
            i32.const 8
            i32.add
            call $fn_325
            drop
            br 2 (;@2;)
          end
          local.get 4
          local.get 2
          i64.load align=4
          i64.store offset=48
          local.get 2
          i64.load offset=24 align=4
          local.set 9
          local.get 4
          i32.const 1
          i32.store8 offset=100
          local.get 4
          local.get 9
          i64.store offset=72
          local.get 0
          local.get 1
          local.get 4
          i32.const 48
          i32.add
          call $fn_2646
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=44
          local.set 6
          local.get 4
          local.get 2
          f32.load offset=48
          local.tee 7
          f32.store offset=96
          local.get 4
          local.get 6
          f32.store offset=88
          local.get 4
          i32.const 0
          i32.store16 offset=100
          local.get 4
          local.get 6
          local.get 7
          f32.add
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.tee 8
          f32.store offset=92
          local.get 6
          local.get 8
          f32.lt
          local.get 7
          local.get 8
          f32.gt
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=1320
            local.set 1
            local.get 4
            local.get 2
            i64.load offset=16 align=4
            local.tee 9
            i64.store
            local.get 4
            local.get 9
            i64.store offset=120
            local.get 0
            i32.const 504
            i32.const 96
            local.get 1
            i32.const 1
            i32.eq
            select
            i32.add
            local.get 4
            call $fn_325
            drop
            br 2 (;@2;)
          end
          local.get 4
          local.get 2
          i64.load offset=16 align=4
          i64.store offset=64
          local.get 2
          i64.load offset=32 align=4
          local.set 9
          local.get 4
          i32.const 1
          i32.store8 offset=101
          local.get 4
          local.get 9
          i64.store offset=80
          local.get 0
          local.get 1
          local.get 4
          i32.const 48
          i32.add
          call $fn_2646
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load offset=1324
      i32.const 1
      i32.sub
      i32.store offset=1324
    end
    local.get 4
    i32.const 128
    i32.add
    global.set 0
    local.get 3)
  ;; Function 2647
  (func $fn_2647 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 f32 f32 f32 i64 i64)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 4
    global.set 0
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 2
    i32.load8_u offset=52
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 2
      f32.load offset=40
      local.get 3
      local.get 3
      i32.const 8
      i32.add
      call $fn_2186
      block  ;; label = @2
        local.get 3
        f32.load offset=8
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=12
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 1
        f32.load
        local.set 6
        local.get 1
        f32.load offset=16
        local.set 7
        local.get 3
        local.get 1
        f32.load offset=20
        local.get 1
        f32.load offset=4
        f32.sub
        f32.store offset=12
        local.get 3
        local.get 7
        local.get 6
        f32.sub
        f32.store offset=8
      end
      block (result f32)  ;; label = @2
        local.get 3
        i32.const 8
        i32.add
        local.get 0
        f32.load
        call $fn_636
        if  ;; label = @3
          local.get 3
          f32.load offset=8
          local.set 6
          local.get 3
          f32.load offset=12
          br 1 (;@2;)
        end
        local.get 0
        f32.load
        local.set 6
        local.get 3
        i32.const 0
        i32.store offset=12
        local.get 3
        local.get 6
        f32.store offset=8
        f32.const 0x0p+0 (;=0;)
      end
      local.set 7
      local.get 2
      local.get 3
      f32.load
      local.get 7
      local.get 0
      i32.load offset=1320
      f32.convert_i32_s
      local.tee 7
      f32.mul
      f32.add
      f32.store
      local.get 2
      local.get 3
      f32.load offset=4
      local.get 6
      local.get 7
      f32.mul
      f32.sub
      f32.store offset=4
      local.get 2
      local.get 3
      i64.load offset=8
      i64.store offset=24 align=4
      local.get 2
      i32.const 1
      i32.store8 offset=52
    end
    local.get 2
    i32.load8_u offset=53
    i32.eqz
    if  ;; label = @1
      local.get 1
      local.get 2
      f32.load offset=48
      local.get 3
      local.get 3
      i32.const 8
      i32.add
      call $fn_2186
      block  ;; label = @2
        local.get 3
        f32.load offset=8
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 3
        f32.load offset=12
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 1
        f32.load
        local.set 6
        local.get 1
        f32.load offset=16
        local.set 7
        local.get 3
        local.get 1
        f32.load offset=20
        local.get 1
        f32.load offset=4
        f32.sub
        f32.store offset=12
        local.get 3
        local.get 7
        local.get 6
        f32.sub
        f32.store offset=8
      end
      block (result f32)  ;; label = @2
        local.get 3
        i32.const 8
        i32.add
        local.get 0
        f32.load
        call $fn_636
        if  ;; label = @3
          local.get 3
          f32.load offset=8
          local.set 6
          local.get 3
          f32.load offset=12
          br 1 (;@2;)
        end
        local.get 0
        f32.load
        local.set 6
        local.get 3
        i32.const 0
        i32.store offset=12
        local.get 3
        local.get 6
        f32.store offset=8
        f32.const 0x0p+0 (;=0;)
      end
      local.set 7
      local.get 2
      local.get 3
      f32.load
      local.get 7
      local.get 0
      i32.load offset=1320
      f32.convert_i32_s
      local.tee 7
      f32.mul
      f32.add
      f32.store offset=16
      local.get 2
      local.get 3
      f32.load offset=4
      local.get 6
      local.get 7
      f32.mul
      f32.sub
      f32.store offset=20
      local.get 2
      local.get 3
      i64.load offset=8
      i64.store offset=32 align=4
      local.get 2
      i32.const 1
      i32.store8 offset=53
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    local.get 2
    i32.const 0
    call $fn_2645
    local.tee 3
    i32.const 2
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 2
      f32.load offset=44
      local.get 5
      i32.const 8
      i32.or
      local.get 5
      i32.const 24
      i32.add
      call $fn_2186
      block  ;; label = @2
        local.get 5
        f32.load offset=24
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 5
        f32.load offset=28
        f32.const 0x0p+0 (;=0;)
        f32.ne
        br_if 0 (;@2;)
        local.get 1
        f32.load
        local.set 6
        local.get 1
        f32.load offset=16
        local.set 7
        local.get 5
        local.get 1
        f32.load offset=20
        local.get 1
        f32.load offset=4
        f32.sub
        f32.store offset=28
        local.get 5
        local.get 7
        local.get 6
        f32.sub
        f32.store offset=24
      end
      local.get 5
      i32.const 24
      i32.add
      local.tee 3
      local.get 0
      local.get 3
      local.get 0
      f32.load
      call $fn_636
      local.tee 3
      select
      f32.load
      local.set 6
      local.get 5
      local.get 5
      f32.load offset=8
      local.get 5
      f32.load offset=28
      f32.const 0x0p+0 (;=0;)
      local.get 3
      select
      local.get 0
      i32.load offset=1320
      f32.convert_i32_s
      local.tee 7
      f32.mul
      f32.add
      f32.store
      local.get 5
      local.get 5
      f32.load offset=12
      local.get 6
      local.get 7
      f32.mul
      f32.sub
      f32.store offset=4
      local.get 0
      local.get 2
      local.get 5
      local.get 2
      call $fn_3561
      local.set 3
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 1
            i32.sub
            br_table 1 (;@3;) 0 (;@4;) 2 (;@2;)
          end
          local.get 0
          i32.load offset=1320
          local.set 1
          local.get 4
          local.get 2
          i64.load offset=8 align=4
          local.tee 9
          i64.store offset=112
          local.get 4
          local.get 2
          i64.load offset=16 align=4
          local.tee 10
          i64.store offset=104
          local.get 4
          local.get 9
          i64.store offset=32
          local.get 4
          local.get 10
          i64.store offset=24
          i32.const 1
          local.set 3
          local.get 0
          i32.const 504
          i32.const 96
          local.get 1
          i32.const 1
          i32.eq
          select
          i32.add
          local.get 4
          i32.const 32
          i32.add
          local.get 4
          i32.const 24
          i32.add
          call $fn_694
          br 2 (;@1;)
        end
        local.get 0
        i32.load offset=1320
        local.set 1
        local.get 4
        local.get 2
        i64.load offset=16 align=4
        local.tee 9
        i64.store offset=40
        local.get 4
        local.get 9
        i64.store offset=48
        i32.const 1
        local.set 3
        local.get 0
        i32.const 504
        i32.const 96
        local.get 1
        i32.const 1
        i32.eq
        select
        i32.add
        local.get 4
        i32.const 40
        i32.add
        call $fn_325
        drop
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          f32.load offset=16
          local.tee 6
          local.get 6
          f32.sub
          local.get 2
          f32.load offset=20
          f32.mul
          local.tee 6
          local.get 6
          f32.ne
          br_if 0 (;@3;)
          i32.const 1
          local.set 3
          local.get 0
          local.get 0
          i32.load offset=1324
          local.tee 5
          i32.const 1
          i32.add
          i32.store offset=1324
          local.get 5
          i32.const 16
          i32.ge_s
          if  ;; label = @4
            local.get 0
            i32.load offset=1320
            local.set 1
            local.get 4
            local.get 2
            i64.load offset=16 align=4
            local.tee 9
            i64.store offset=16
            local.get 4
            local.get 9
            i64.store offset=48
            local.get 0
            i32.const 504
            i32.const 96
            local.get 1
            i32.const 1
            i32.eq
            select
            i32.add
            local.get 4
            i32.const 16
            i32.add
            call $fn_325
            drop
            local.get 0
            local.get 0
            i32.load offset=1324
            i32.const 1
            i32.sub
            i32.store offset=1324
            br 3 (;@1;)
          end
          local.get 2
          f32.load offset=40
          local.set 6
          local.get 2
          f32.load offset=44
          local.set 7
          local.get 4
          i32.const 0
          i32.store8 offset=101
          local.get 4
          local.get 7
          f32.store offset=96
          local.get 4
          local.get 6
          f32.store offset=88
          local.get 4
          local.get 6
          local.get 7
          f32.add
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.tee 8
          f32.store offset=92
          local.get 6
          local.get 8
          f32.lt
          local.get 7
          local.get 8
          f32.gt
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=1320
            local.set 1
            local.get 4
            local.get 2
            i64.load offset=16 align=4
            local.tee 9
            i64.store offset=8
            local.get 4
            local.get 9
            i64.store offset=120
            local.get 0
            i32.const 504
            i32.const 96
            local.get 1
            i32.const 1
            i32.eq
            select
            i32.add
            local.get 4
            i32.const 8
            i32.add
            call $fn_325
            drop
            br 2 (;@2;)
          end
          local.get 4
          local.get 2
          i64.load align=4
          i64.store offset=48
          local.get 2
          i64.load offset=24 align=4
          local.set 9
          local.get 4
          i32.const 1
          i32.store8 offset=100
          local.get 4
          local.get 9
          i64.store offset=72
          local.get 0
          local.get 1
          local.get 4
          i32.const 48
          i32.add
          call $fn_2647
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          f32.load offset=44
          local.set 6
          local.get 4
          local.get 2
          f32.load offset=48
          local.tee 7
          f32.store offset=96
          local.get 4
          local.get 6
          f32.store offset=88
          local.get 4
          i32.const 0
          i32.store16 offset=100
          local.get 4
          local.get 6
          local.get 7
          f32.add
          f32.const 0x1p-1 (;=0.5;)
          f32.mul
          local.tee 8
          f32.store offset=92
          local.get 6
          local.get 8
          f32.lt
          local.get 7
          local.get 8
          f32.gt
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=1320
            local.set 1
            local.get 4
            local.get 2
            i64.load offset=16 align=4
            local.tee 9
            i64.store
            local.get 4
            local.get 9
            i64.store offset=120
            local.get 0
            i32.const 504
            i32.const 96
            local.get 1
            i32.const 1
            i32.eq
            select
            i32.add
            local.get 4
            call $fn_325
            drop
            br 2 (;@2;)
          end
          local.get 4
          local.get 2
          i64.load offset=16 align=4
          i64.store offset=64
          local.get 2
          i64.load offset=32 align=4
          local.set 9
          local.get 4
          i32.const 1
          i32.store8 offset=101
          local.get 4
          local.get 9
          i64.store offset=80
          local.get 0
          local.get 1
          local.get 4
          i32.const 48
          i32.add
          call $fn_2647
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 3
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load offset=1324
      i32.const 1
      i32.sub
      i32.store offset=1324
    end
    local.get 4
    i32.const 128
    i32.add
    global.set 0
    local.get 3)
  ;; Function 2648
  ;; Public source: SkPathStroker::preJoinTo(SkPoint const&, SkPoint*, SkPoint*, bool) | src/core/SkStroke.cpp | match: close
  (func $fn_2648 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 0
    f32.load
    local.set 6
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 3
        local.get 0
        f32.load offset=8
        local.tee 7
        local.get 1
        f32.load
        local.get 0
        f32.load offset=60
        f32.sub
        f32.mul
        local.get 7
        local.get 1
        f32.load offset=4
        local.get 0
        f32.load offset=64
        f32.sub
        f32.mul
        call $fn_1932
        if  ;; label = @3
          local.get 3
          f32.load
          local.set 7
          local.get 3
          local.get 3
          f32.load offset=4
          f32.store
          local.get 3
          local.get 7
          f32.neg
          f32.store offset=4
          local.get 3
          f32.load
          local.set 7
          local.get 2
          local.get 6
          local.get 3
          f32.load offset=4
          f32.mul
          f32.store offset=4
          local.get 2
          local.get 6
          local.get 7
          f32.mul
          f32.store
          br 1 (;@2;)
        end
        i32.const 0
        i32.const 915724
        i32.load
        local.get 0
        i32.load offset=88
        i32.eq
        br_if 1 (;@1;)
        drop
        local.get 0
        f32.load
        local.set 6
        local.get 2
        i32.const 0
        i32.store offset=4
        local.get 2
        local.get 6
        f32.store
        local.get 3
        i64.const 1065353216
        i64.store align=4
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=80
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 2
          i64.load align=4
          i64.store offset=20 align=4
          local.get 0
          local.get 3
          i64.load align=4
          i64.store offset=36 align=4
          local.get 2
          f32.load
          local.set 6
          local.get 0
          local.get 0
          f32.load offset=64
          local.get 2
          f32.load offset=4
          f32.add
          local.tee 7
          f32.store offset=72
          local.get 0
          local.get 6
          local.get 0
          f32.load offset=60
          f32.add
          local.tee 6
          f32.store offset=68
          local.get 5
          local.get 7
          f32.store offset=28
          local.get 5
          local.get 6
          f32.store offset=24
          local.get 5
          local.get 5
          i64.load offset=24 align=4
          i64.store offset=8
          local.get 0
          i32.const 504
          i32.add
          local.get 5
          i32.const 8
          i32.add
          call $fn_463
          local.get 5
          local.get 0
          f32.load offset=60
          local.get 2
          f32.load
          f32.sub
          f32.store offset=16
          local.get 5
          local.get 0
          f32.load offset=64
          local.get 2
          f32.load offset=4
          f32.sub
          f32.store offset=20
          local.get 5
          local.get 5
          i64.load offset=16 align=4
          i64.store
          local.get 0
          i32.const 96
          i32.add
          local.get 5
          call $fn_463
          br 1 (;@2;)
        end
        local.get 0
        i32.const 504
        i32.add
        local.get 0
        i32.const 96
        i32.add
        local.get 0
        i32.const 44
        i32.add
        local.get 0
        i32.const 60
        i32.add
        local.get 3
        local.get 0
        f32.load
        local.get 0
        f32.load offset=4
        local.get 0
        i32.load8_u offset=84
        local.get 4
        local.get 0
        i32.load offset=92
        call_indirect (type 85)
      end
      local.get 0
      local.get 4
      i32.store8 offset=84
      i32.const 1
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2649
  ;; Public source: SkGlyph::mask() const | src/core/SkGlyph.cpp | match: exact
  (func $fn_2649 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=8
    local.set 6
    local.get 1
    i32.load16_u offset=2
    local.set 7
    local.get 1
    i32.load16_u
    local.set 3
    local.get 1
    i32.load16_s offset=4
    local.set 4
    local.get 1
    i32.load16_s offset=6
    local.set 5
    i32.const 1
    local.set 2
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load8_u offset=28
                local.tee 1
                br_table 0 (;@6;) 4 (;@2;) 4 (;@2;) 3 (;@3;) 1 (;@5;) 4 (;@2;) 2 (;@4;)
              end
              local.get 3
              i32.const 7
              i32.add
              i32.const 3
              i32.shr_u
              br 4 (;@1;)
            end
            i32.const 2
            local.set 2
            br 2 (;@2;)
          end
          unreachable
        end
        i32.const 4
        local.set 2
      end
      local.get 2
      local.get 3
      i32.mul
    end
    local.set 2
    local.get 0
    local.get 1
    i32.store8 offset=24
    local.get 0
    local.get 2
    i32.store offset=20
    local.get 0
    local.get 4
    i32.store offset=8
    local.get 0
    local.get 5
    i32.store offset=4
    local.get 0
    local.get 6
    i32.store
    local.get 0
    local.get 4
    local.get 7
    i32.add
    i32.store offset=16
    local.get 0
    local.get 3
    local.get 5
    i32.add
    i32.store offset=12)
  ;; Function 2650
  ;; Direct call path from pencil_picture_serialize
  ;; Initial table slot: 1272
  (func $via_picture_serialize_2650 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.const 915472
    i32.store
    local.get 0
    i32.load offset=2832
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=2828
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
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
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=2836
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=2828
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=2820
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=2816
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          call $free
        end
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=2824
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=2816
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=2808
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=2804
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
          local.tee 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          call $fn_756
          call $free_if_nonzero_208
        end
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=2812
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=2804
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=2796
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=2792
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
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
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=2800
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=2792
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=2784
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=2780
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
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
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=2788
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=2780
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=2772
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=2768
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load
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
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=2776
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=2768
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=2748
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=2748
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0
    i32.load offset=2744
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=2744
    local.get 4
    if  ;; label = @1
      local.get 4
      i32.const 4
      i32.sub
      local.tee 3
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 4
        local.get 1
        i32.const 4
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 2
          i32.const 16
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 12
            i32.sub
            call $fn_217
            drop
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.tee 2
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      call $free
    end
    local.get 0
    i32.load offset=2728
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=2724
      local.tee 2
      local.get 1
      i32.const 52
      i32.mul
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        call $fn_249
        i32.const 52
        i32.add
        local.tee 2
        local.get 1
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=2732
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=2724
      call $free_if_nonzero_208
    end
    local.get 0
    i32.const 2708
    i32.add
    call $fn_264
    drop
    local.get 0
    i32.const 2692
    i32.add
    call $fn_264
    drop
    local.get 0
    call $fn_542)
  ;; Function 2651
  (func $fn_2651 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load offset=2620
      local.tee 9
      i32.const 1
      i32.add
      i32.store offset=2620
      local.get 1
      i32.load offset=2596
      local.tee 8
      local.get 8
      i32.load offset=76
      i32.const 1
      i32.add
      i32.store offset=76
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        if  ;; label = @3
          local.get 6
          i32.const 96
          i32.add
          local.tee 8
          local.get 1
          call $fn_2021
          local.get 6
          i32.const 0
          i32.store offset=92
          local.get 6
          i64.const 0
          i64.store offset=84 align=4
          local.get 5
          local.get 8
          local.get 6
          i32.const 84
          i32.add
          local.get 5
          i32.load
          i32.load offset=20
          call_indirect (type 4)
          local.get 6
          local.get 1
          i32.load offset=2596
          local.tee 5
          v128.load offset=12 align=4
          v128.store offset=4 align=4
          local.get 6
          local.get 5
          v128.load offset=60 align=4
          v128.store offset=52 align=4
          local.get 6
          local.get 5
          v128.load offset=44 align=4
          v128.store offset=36 align=4
          local.get 6
          local.get 5
          v128.load offset=28 align=4
          v128.store offset=20 align=4
          local.get 6
          local.get 4
          i32.store offset=80
          local.get 6
          local.get 3
          i32.store offset=76
          local.get 6
          local.get 2
          i32.store offset=72
          local.get 6
          local.get 1
          i32.store offset=68
          local.get 6
          i32.load offset=88
          local.get 6
          i32.load offset=84
          local.tee 5
          i32.sub
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          loop  ;; label = @4
            local.get 0
            i32.load offset=16
            local.get 5
            local.get 7
            i32.const 2
            i32.shl
            i32.add
            i32.load
            i32.const 3
            i32.shl
            i32.add
            local.get 6
            i32.const 4
            i32.add
            call $fn_5787
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 6
            i32.load offset=88
            local.get 6
            i32.load offset=84
            local.tee 5
            i32.sub
            i32.const 2
            i32.shr_s
            i32.lt_s
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 6
        local.get 1
        i32.load offset=2596
        local.tee 5
        v128.load offset=12 align=4
        v128.store offset=4 align=4
        local.get 6
        local.get 5
        v128.load offset=60 align=4
        v128.store offset=52 align=4
        local.get 6
        local.get 5
        v128.load offset=44 align=4
        v128.store offset=36 align=4
        local.get 6
        local.get 5
        v128.load offset=28 align=4
        v128.store offset=20 align=4
        local.get 6
        local.get 4
        i32.store offset=80
        local.get 6
        local.get 3
        i32.store offset=76
        local.get 6
        local.get 2
        i32.store offset=72
        local.get 6
        local.get 1
        i32.store offset=68
        local.get 0
        i32.load offset=8
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 0
          i32.load offset=16
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          local.get 6
          i32.const 4
          i32.add
          call $fn_5787
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 0
          i32.load offset=8
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 5
      i32.store offset=88
      local.get 6
      i32.load offset=92
      drop
      local.get 5
      call $free
    end
    local.get 1
    if  ;; label = @1
      local.get 1
      local.get 9
      call $fn_578
    end
    local.get 6
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 2652
  ;; Public source: do_clip_op(SkReadBuffer*, SkCanvas*, SkRegion::Op, SkClipOp*) | src/core/SkPicturePlayback.cpp | match: exact
  (func $fn_2652 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          br_table 1 (;@2;) 1 (;@2;) 2 (;@1;) 2 (;@1;) 2 (;@1;) 0 (;@3;) 2 (;@1;)
        end
        local.get 0
        call $fn_3304
        i32.const 1
        local.set 1
      end
      local.get 2
      local.get 1
      i32.store
      i32.const 1
      local.set 3
    end
    local.get 3)
  ;; Function 2653
  ;; Public source: validate_offsetToRestore(SkReadBuffer*, unsigned long) | src/core/SkPicturePlayback.cpp | match: exact
  (func $fn_2653 (type 2) (param i32 i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 3
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.load
        local.get 0
        i32.load offset=8
        i32.sub
        i32.ge_u
        br_if 1 (;@1;)
      end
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
    end)
  ;; Function 2654
  ;; Public source: ClipParams_unpackRegionOp(SkReadBuffer*, unsigned int) | src/core/SkPicturePlayback.cpp | match: exact
  (func $fn_2654 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      local.get 1
      i32.const 15
      i32.and
      local.tee 1
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.const 5
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.load offset=24
        i32.const 1
        i32.sub
        i32.const 88
        i32.lt_u
        br_if 1 (;@1;)
      end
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
    i32.const 1
    local.get 1
    local.get 0
    i32.load8_u offset=97
    select)
  ;; Function 2655
  ;; Public source: SkBinaryWriteBuffer::SkBinaryWriteBuffer(SkSerialProcs const&) | src/core/SkWriteBuffer.cpp | match: exact
  (func $fn_2655 (type 3) (param i32 i32) (result i32)
    (local v128)
    local.get 0
    i32.const 915248
    i32.store
    local.get 0
    local.get 1
    i64.load align=4
    i64.store offset=4 align=4
    local.get 1
    v128.load offset=8 align=4
    local.set 2
    local.get 0
    i64.const 0
    i64.store offset=28 align=4
    local.get 0
    i32.const 915120
    i32.store
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=36 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=52 align=4
    local.get 0
    local.get 2
    v128.store offset=12 align=4
    local.get 0)
  ;; Function 2656
  ;; Direct call path from pencil_picture_serialize
  (func $via_picture_serialize_2656 (type 2) (param i32 i32)
    local.get 0
    local.get 1
    i32.load offset=4
    local.get 1
    i32.load offset=12
    call $fn_395)
  ;; Function 2657
  ;; Public source: SkWriter32::writeMatrix(SkMatrix const&) | src/core/SkWriter32.cpp | match: close
  (func $fn_2657 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 6
      i32.const 36
      i32.add
      local.tee 4
      local.get 0
      i32.load offset=8
      local.tee 2
      i32.le_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 0
      local.get 4
      local.get 2
      i32.const 1
      i32.shr_u
      local.get 2
      i32.add
      local.tee 2
      local.get 2
      local.get 4
      i32.lt_u
      select
      i32.const 4096
      i32.add
      local.tee 2
      i32.store offset=8
      local.get 0
      i32.load offset=16
      local.tee 7
      i32.eq
      local.set 5
      local.get 2
      if  ;; label = @2
        local.get 0
        i32.load
        local.get 0
        i32.const 0
        i32.store
        local.get 2
        call $fn_588
        local.set 3
      end
      local.get 0
      i32.load
      local.set 2
      local.get 0
      local.get 3
      i32.store
      local.get 2
      if  ;; label = @2
        local.get 2
        call $free_if_nonzero_208
        local.get 0
        i32.load
        local.set 3
      end
      local.get 0
      local.get 3
      i32.store offset=4
      local.get 7
      i32.const 0
      i32.ne
      local.get 5
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=16
      local.get 2
      memory.copy
    end
    local.get 0
    local.get 4
    i32.store offset=12
    local.get 0
    i32.load offset=4
    local.get 6
    i32.add
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load align=1
      v128.store align=1
      local.get 0
      local.get 1
      i32.load offset=32 align=1
      i32.store offset=32 align=1
      local.get 0
      local.get 1
      v128.load offset=16 align=1
      v128.store offset=16 align=1
    end)
  ;; Function 2658
  (func $fn_2658 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    i32.const 0
    i32.store offset=12
    local.get 0
    local.get 1
    i32.const 0
    local.get 6
    i32.const 12
    i32.add
    call $fn_1806
    local.set 0
    block  ;; label = @1
      local.get 6
      i32.load offset=12
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      local.get 5
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 0
    i32.const 914856
    i32.store
    local.get 0
    i32.const 56
    i32.add
    local.tee 5
    i32.const 0
    i32.store offset=8
    local.get 5
    i64.const 0
    i64.store align=4
    local.get 5
    i64.const 0
    i64.store offset=16 align=4
    local.get 5
    i32.const 0
    i32.store offset=12
    local.get 5
    i64.const 0
    i64.store offset=24 align=4
    local.get 4
    i32.load
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 0
      call $fn_468
    end
    local.get 0
    local.get 4
    i32.store offset=88
    local.get 2
    i32.load
    local.tee 4
    i32.load offset=12
    local.set 7
    local.get 2
    i32.const 0
    i32.store
    local.get 5
    local.get 1
    local.get 7
    local.get 3
    i32.const 1191
    local.get 4
    call $fn_714
    drop
    local.get 5
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 2
      i32.store8 offset=85
    end
    local.get 5
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 6
    local.get 1
    i32.store offset=8
    local.get 0
    i32.const 40
    i32.add
    local.get 6
    i32.const 8
    i32.add
    call $fn_311
    drop
    block  ;; label = @1
      local.get 6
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
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 2659
  (func $fn_2659 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 7
      if  ;; label = @2
        local.get 7
        i32.load offset=20
        local.set 8
        local.get 7
        i32.load offset=24
        local.set 9
        local.get 6
        i64.const 0
        i64.store offset=16 align=4
        local.get 6
        local.get 9
        f32.convert_i32_s
        f32.store offset=28
        local.get 6
        local.get 8
        f32.convert_i32_s
        f32.store offset=24
        br 1 (;@1;)
      end
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=8
    end
    local.get 1
    i32.const 0
    i32.store
    local.get 6
    local.get 7
    i32.store offset=12
    local.get 0
    local.get 6
    i32.const 12
    i32.add
    local.get 6
    i32.const 16
    i32.add
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    call $fn_2660
    block  ;; label = @1
      local.get 6
      i32.load offset=12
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
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 6
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2660
  (func $fn_2660 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 f32 f32 f32 f32 v128)
    block  ;; label = @1
      local.get 5
      i32.load8_u offset=4
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 5
        f32.load offset=8
        local.tee 9
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        f32.const 0x1p+0 (;=1;)
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        f32.load offset=12
        local.tee 9
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        f32.const 0x1p+0 (;=1;)
        f32.le
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load
        local.tee 8
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        f32.load
        local.tee 10
        local.get 2
        f32.load offset=8
        local.tee 11
        f32.lt
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        f32.load offset=4
        local.tee 12
        local.get 2
        f32.load offset=12
        local.tee 9
        f32.lt
        br_if 1 (;@1;)
      end
      local.get 0
      call $fn_1807
      return
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 11
        local.get 8
        i32.load offset=20
        local.tee 7
        f32.convert_i32_s
        f32.le
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 7
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 8
        i32.load offset=24
        local.tee 7
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 12
        f32.const 0x0p+0 (;=0;)
        f32.ge
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        local.get 7
        f32.convert_i32_s
        f32.le
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store
      return
    end
    i32.const 64
    call $allocate_or_abort_207
    local.set 7
    local.get 1
    i32.const 0
    i32.store
    local.get 7
    i32.const 1
    i32.store offset=4
    local.get 7
    i32.const 939912
    i32.store
    local.get 7
    local.tee 1
    local.get 8
    i32.store offset=8
    local.get 1
    i32.const 914652
    i32.store
    local.get 1
    local.get 5
    i64.load align=4
    i64.store offset=12 align=4
    local.get 1
    local.get 5
    v128.load offset=8 align=4
    v128.store offset=20 align=4
    local.get 1
    local.get 3
    i32.const 0
    local.get 8
    i32.load offset=20
    i32.const 1
    i32.ne
    select
    local.get 3
    local.get 3
    i32.const 3
    i32.ne
    select
    i32.store offset=36
    local.get 1
    local.get 4
    i32.const 0
    local.get 8
    i32.load offset=24
    i32.const 1
    i32.ne
    select
    local.get 4
    local.get 4
    i32.const 3
    i32.ne
    select
    i32.store offset=40
    local.get 2
    v128.load align=4
    local.set 13
    local.get 1
    i32.const 0
    i32.store8 offset=61
    local.get 1
    i32.const 0
    i32.store8 offset=60
    local.get 1
    local.get 13
    v128.store offset=44 align=4
    local.get 0
    local.get 1
    local.get 6
    i32.const 908636
    local.get 6
    select
    call $fn_701
    local.get 1
    i32.const -1
    i32.atomic.rmw.add offset=4
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 1
      i32.load
      i32.load offset=8
      call_indirect (type 0)
    end)
  ;; Function 2661
  ;; Public source: SkLatticeIter::next(SkIRect*, SkRect*, bool*, unsigned int*) | src/core/SkLatticeIter.cpp | match: exact
  (func $fn_2661 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32)
    local.get 0
    i32.load offset=4
    local.tee 8
    i32.const 1
    i32.sub
    local.set 13
    local.get 0
    i32.load offset=48
    local.set 16
    local.get 0
    i32.load offset=76
    local.set 5
    local.get 0
    i32.load offset=72
    local.set 6
    local.get 0
    i32.load offset=80
    local.set 14
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=52
          local.tee 15
          if  ;; label = @4
            loop  ;; label = @5
              local.get 6
              local.tee 10
              local.get 13
              local.get 5
              local.tee 11
              i32.mul
              i32.add
              local.tee 7
              local.get 14
              i32.eq
              br_if 3 (;@2;)
              local.get 0
              local.get 6
              i32.const 1
              i32.add
              local.tee 12
              i32.store offset=72
              local.get 12
              local.set 6
              local.get 10
              i32.const 2
              i32.add
              local.get 8
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.const 0
                i32.store offset=72
                local.get 0
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                i32.store offset=76
                i32.const 0
                local.set 6
              end
              local.get 7
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              local.get 7
              local.get 15
              i32.ge_s
              br_if 4 (;@1;)
              local.get 7
              local.get 16
              i32.add
              i32.load8_u
              i32.const 1
              i32.eq
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          local.get 5
          local.get 13
          i32.mul
          local.get 6
          i32.add
          local.tee 7
          local.get 14
          i32.eq
          br_if 1 (;@2;)
          local.get 0
          local.get 6
          i32.const 1
          i32.add
          local.tee 12
          i32.store offset=72
          local.get 6
          i32.const 2
          i32.add
          local.get 8
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store offset=72
            local.get 0
            local.get 5
            i32.const 1
            i32.add
            i32.store offset=76
          end
          local.get 6
          local.set 10
          local.get 5
          local.set 11
        end
        local.get 10
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 8
        local.get 10
        i32.le_s
        br_if 1 (;@1;)
        local.get 11
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 11
        local.get 0
        i32.load offset=16
        local.tee 5
        i32.ge_s
        br_if 1 (;@1;)
        local.get 8
        local.get 12
        i32.le_s
        br_if 1 (;@1;)
        local.get 11
        i32.const 1
        i32.add
        local.tee 9
        local.get 5
        i32.ge_s
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.tee 5
        local.get 10
        i32.const 2
        i32.shl
        local.tee 8
        i32.add
        i32.load
        local.set 13
        local.get 0
        i32.load offset=12
        local.tee 14
        local.get 11
        i32.const 2
        i32.shl
        local.tee 17
        i32.add
        i32.load
        local.set 6
        local.get 5
        local.get 12
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 5
        local.get 1
        local.get 14
        local.get 9
        i32.const 2
        i32.shl
        local.tee 18
        i32.add
        i32.load
        i32.store offset=12
        local.get 1
        local.get 5
        i32.store offset=8
        local.get 1
        local.get 6
        i32.store offset=4
        local.get 1
        local.get 13
        i32.store
        local.get 10
        local.get 0
        i32.load offset=28
        local.tee 5
        i32.ge_s
        br_if 1 (;@1;)
        local.get 11
        local.get 0
        i32.load offset=40
        local.tee 1
        i32.ge_s
        br_if 1 (;@1;)
        local.get 5
        local.get 12
        i32.le_u
        br_if 1 (;@1;)
        local.get 1
        local.get 9
        i32.le_u
        br_if 1 (;@1;)
        local.get 8
        local.get 0
        i32.load offset=24
        local.tee 5
        i32.add
        f32.load
        local.set 19
        local.get 17
        local.get 0
        i32.load offset=36
        local.tee 1
        i32.add
        f32.load
        local.set 20
        local.get 5
        local.get 12
        i32.const 2
        i32.shl
        i32.add
        f32.load
        local.set 21
        local.get 2
        local.get 1
        local.get 18
        i32.add
        f32.load
        f32.store offset=12
        local.get 2
        local.get 21
        f32.store offset=8
        local.get 2
        local.get 20
        f32.store offset=4
        local.get 2
        local.get 19
        f32.store
        i32.const 1
        local.set 9
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 15
        if  ;; label = @3
          local.get 7
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 7
          local.get 15
          i32.ge_s
          br_if 2 (;@1;)
          local.get 3
          local.get 7
          local.get 16
          i32.add
          i32.load8_u
          local.tee 1
          i32.const 2
          i32.eq
          i32.store8
          local.get 1
          i32.const 2
          i32.ne
          br_if 1 (;@2;)
          local.get 7
          local.get 0
          i32.load offset=64
          i32.ge_s
          br_if 2 (;@1;)
          local.get 4
          local.get 0
          i32.load offset=60
          local.get 7
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.store
          i32.const 1
          return
        end
        local.get 3
        i32.const 0
        i32.store8
      end
      local.get 9
      return
    end
    unreachable)
  ;; Function 2662
  ;; Public source: SkVertices::approximateSize() const | src/core/SkVertices.cpp | match: exact
  (func $fn_2662 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=40
    local.tee 2
    i32.const 536870912
    i32.lt_u
    local.get 0
    i32.load offset=44
    local.tee 1
    i32.const 0
    i32.ge_s
    i32.and
    local.set 4
    local.get 0
    i32.load offset=20
    local.set 5
    local.get 0
    i32.load offset=16
    local.set 3
    local.get 0
    i32.load offset=48
    i32.const 2
    i32.ne
    if (result i32)  ;; label = @1
      local.get 1
      i32.const 1
      i32.shl
    else
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
        local.get 2
        local.tee 1
        i32.const 65536
        i32.le_s
        br_if 0 (;@2;)
        i32.const 0
        return
      end
      local.get 1
      i32.const 3
      i32.lt_s
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 4
      local.get 1
      i32.const 2
      i32.sub
      i64.extend_i32_u
      i64.const 6
      i64.mul
      local.tee 7
      i64.const 32
      i64.shr_u
      i64.eqz
      i32.and
      local.set 4
      local.get 7
      i32.wrap_i64
    end
    local.get 2
    i32.const 2
    i32.shl
    i32.const 0
    local.get 5
    select
    local.tee 5
    i32.add
    local.tee 1
    local.get 2
    i32.const 3
    i32.shl
    local.tee 6
    i32.const 0
    local.get 3
    select
    local.tee 2
    i32.add
    local.tee 0
    local.get 6
    i32.add
    local.tee 3
    i32.const 52
    i32.add
    i32.const 0
    local.get 1
    local.get 5
    i32.ge_u
    select
    i32.const 0
    local.get 4
    select
    i32.const 0
    local.get 0
    local.get 2
    i32.ge_u
    select
    i32.const 0
    local.get 3
    local.get 6
    i32.ge_u
    select
    i32.const 0
    local.get 3
    i32.const -52
    i32.lt_u
    select)
  ;; Function 2663
  ;; Direct call path from pencil_vertices_make
  ;; Direct callers in the API: pencil_vertices_make
  (func $via_vertices_make_2663 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 v128 v128 v128)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    local.get 8
    local.get 6
    i32.store offset=24
    local.get 8
    local.get 2
    i32.store offset=20
    local.get 8
    local.get 1
    i32.store offset=16
    local.get 8
    local.get 5
    i32.const 0
    i32.ne
    i32.store8 offset=29
    local.get 8
    local.get 4
    i32.const 0
    i32.ne
    i32.store8 offset=28
    local.get 8
    i64.const 0
    i64.store offset=8 align=4
    local.get 8
    i32.const 8
    i32.add
    local.get 8
    i32.const 16
    i32.add
    call $via_vertices_make_3587
    block  ;; label = @1
      local.get 8
      i32.load offset=8
      local.tee 9
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.const 536870912
      i32.lt_u
      local.get 6
      i32.const 0
      i32.ge_s
      i32.and
      local.set 12
      local.get 6
      i32.const 1
      i32.shl
      local.set 11
      local.get 2
      i32.const 1
      i32.sub
      local.set 10
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 2
          i32.eq
          if  ;; label = @4
            local.get 6
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.set 6
              local.get 2
              i32.const 65536
              i32.gt_s
              br_if 2 (;@3;)
            end
            local.get 6
            i32.const 3
            i32.lt_s
            br_if 1 (;@3;)
            local.get 12
            local.get 6
            i32.const 2
            i32.sub
            i64.extend_i32_u
            i64.const 6
            i64.mul
            local.tee 19
            i64.const 32
            i64.shr_u
            i64.eqz
            i32.and
            local.set 12
            local.get 11
            local.set 15
            local.get 19
            i32.wrap_i64
            local.set 11
          end
          i32.const 0
          local.set 6
          i32.const 0
          local.get 11
          local.get 2
          i32.const 2
          i32.shl
          i32.const 0
          local.get 5
          select
          local.tee 13
          i32.add
          local.tee 16
          local.get 2
          i32.const 3
          i32.shl
          local.tee 2
          i32.const 0
          local.get 4
          select
          local.tee 14
          i32.add
          local.tee 17
          local.get 2
          i32.add
          local.tee 18
          i32.const -53
          i32.gt_u
          br_if 1 (;@2;)
          drop
          i32.const 0
          local.get 2
          local.get 18
          i32.gt_u
          br_if 1 (;@2;)
          drop
          i32.const 0
          local.get 14
          local.get 17
          i32.gt_u
          br_if 1 (;@2;)
          drop
          i32.const 0
          local.get 12
          i32.eqz
          br_if 1 (;@2;)
          drop
          i32.const 0
          local.get 13
          local.get 16
          i32.gt_u
          br_if 1 (;@2;)
          drop
          block  ;; label = @4
            local.get 2
            i32.eqz
            local.tee 6
            br_if 0 (;@4;)
            local.get 6
            br_if 0 (;@4;)
            local.get 9
            i32.load offset=8
            local.get 3
            local.get 2
            memory.copy
          end
          block  ;; label = @4
            local.get 14
            i32.eqz
            local.tee 2
            br_if 0 (;@4;)
            local.get 2
            br_if 0 (;@4;)
            local.get 9
            i32.load offset=16
            local.get 4
            local.get 14
            memory.copy
          end
          block  ;; label = @4
            local.get 13
            i32.eqz
            local.tee 2
            br_if 0 (;@4;)
            local.get 2
            br_if 0 (;@4;)
            local.get 9
            i32.load offset=20
            local.get 5
            local.get 13
            memory.copy
          end
          local.get 11
          local.set 6
          local.get 15
          br 1 (;@2;)
        end
        i32.const 0
        local.set 6
        i32.const 0
      end
      local.get 6
      local.get 1
      i32.const 2
      i32.eq
      select
      local.tee 3
      i32.const 1
      i32.shr_u
      local.set 1
      i32.const 0
      local.set 2
      local.get 3
      i32.const 16
      i32.ge_u
      if  ;; label = @2
        i32.const 0
        local.set 6
        local.get 8
        i32.load offset=12
        local.set 3
        local.get 10
        i16x8.splat
        local.tee 22
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        i8x16.shuffle 0 1 0 1 0 1 0 1 2 3 0 1 0 1 0 1
        local.set 23
        i32.const 8
        local.set 5
        loop  ;; label = @3
          local.get 5
          local.set 2
          local.get 22
          local.get 7
          local.get 6
          i32.const 1
          i32.shl
          local.tee 4
          i32.add
          v128.load align=1
          local.tee 21
          local.get 21
          i8x16.shuffle 4 5 12 13 0 1 0 1 0 1 0 1 0 1 0 1
          i16x8.min_u
          i32x4.extend_low_i16x8_u
          i64x2.extend_low_i32x4_u
          i32.const 32
          i64x2.shl
          local.get 22
          local.get 21
          local.get 21
          i8x16.shuffle 2 3 10 11 0 1 0 1 0 1 0 1 0 1 0 1
          i16x8.min_u
          i32x4.extend_low_i16x8_u
          i64x2.extend_low_i32x4_u
          i32.const 16
          i64x2.shl
          local.get 22
          local.get 21
          local.get 21
          i8x16.shuffle 0 1 8 9 0 1 0 1 0 1 0 1 0 1 0 1
          i16x8.min_u
          i32x4.extend_low_i16x8_u
          i64x2.extend_low_i32x4_u
          v128.or
          v128.or
          local.get 23
          local.get 21
          local.get 21
          i8x16.shuffle 6 7 0 1 0 1 0 1 14 15 0 1 0 1 0 1
          i16x8.min_u
          i32.const 48
          i64x2.shl
          v128.or
          local.set 21
          local.get 3
          if (result i32)  ;; label = @4
            local.get 3
          else
            local.get 9
            i32.load offset=12
          end
          local.get 4
          i32.add
          local.get 21
          v128.store align=1
          local.get 2
          local.set 6
          local.get 2
          i32.const 8
          i32.add
          local.tee 5
          local.get 1
          i32.le_u
          br_if 0 (;@3;)
        end
      end
      block  ;; label = @2
        local.get 1
        local.get 2
        i32.const 4
        i32.or
        local.tee 6
        i32.lt_u
        if  ;; label = @3
          local.get 2
          local.set 6
          br 1 (;@2;)
        end
        local.get 10
        i64.extend_i32_u
        local.tee 20
        local.get 7
        local.get 2
        i32.const 1
        i32.shl
        local.tee 3
        i32.add
        i64.load align=1
        local.tee 19
        local.get 10
        i32.const 65535
        i32.and
        local.tee 2
        local.get 19
        i32.wrap_i64
        local.tee 4
        i32.const 65535
        i32.and
        i32.lt_u
        select
        i64.const 65535
        i64.and
        local.get 20
        i64.const 48
        i64.shl
        local.get 19
        i64.const -281474976710656
        i64.and
        local.get 2
        local.get 19
        i64.const 48
        i64.shr_u
        i32.wrap_i64
        i32.lt_u
        select
        i64.or
        local.get 20
        i64.const 32
        i64.shl
        local.get 19
        local.get 2
        local.get 19
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        i32.const 65535
        i32.and
        i32.lt_u
        select
        i64.const 281470681743360
        i64.and
        i64.or
        local.get 10
        i32.const 16
        i32.shl
        i64.extend_i32_u
        local.get 19
        local.get 2
        local.get 4
        i32.const 16
        i32.shr_u
        i32.lt_u
        select
        i64.const 4294901760
        i64.and
        i64.or
        local.set 19
        local.get 8
        i32.load offset=12
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 2
        else
          local.get 9
          i32.load offset=12
        end
        local.get 3
        i32.add
        local.get 19
        i64.store align=1
      end
      block  ;; label = @2
        local.get 1
        local.get 6
        i32.const 2
        i32.add
        local.tee 2
        i32.lt_u
        if  ;; label = @3
          local.get 6
          local.set 2
          br 1 (;@2;)
        end
        local.get 10
        i32.const 16
        i32.shl
        local.get 7
        local.get 6
        i32.const 1
        i32.shl
        local.tee 5
        i32.add
        i32.load align=1
        local.tee 3
        i32.const -65536
        i32.and
        local.get 10
        i32.const 65535
        i32.and
        local.tee 4
        local.get 3
        i32.const 16
        i32.shr_u
        i32.lt_u
        select
        local.get 4
        local.get 3
        local.get 4
        local.get 3
        i32.const 65535
        i32.and
        i32.lt_u
        select
        i32.const 65535
        i32.and
        i32.or
        local.set 3
        local.get 8
        i32.load offset=12
        local.tee 4
        if (result i32)  ;; label = @3
          local.get 4
        else
          local.get 9
          i32.load offset=12
        end
        local.get 5
        i32.add
        local.get 3
        i32.store align=1
      end
      local.get 1
      local.get 2
      i32.gt_u
      if  ;; label = @2
        local.get 10
        i32.const 65535
        i32.and
        local.tee 1
        local.get 7
        local.get 2
        i32.const 1
        i32.shl
        local.tee 2
        i32.add
        i32.load16_u
        local.tee 3
        local.get 1
        local.get 3
        i32.lt_u
        select
        local.set 1
        local.get 8
        i32.load offset=12
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
        else
          local.get 9
          i32.load offset=12
        end
        local.get 2
        i32.add
        local.get 1
        i32.store16
      end
      local.get 0
      local.get 8
      i32.const 8
      i32.add
      call $via_vertices_make_2664
    end
    local.get 8
    i32.load offset=12
    local.set 0
    local.get 8
    i32.const 0
    i32.store offset=12
    local.get 0
    if  ;; label = @1
      local.get 0
      call $free
    end
    block  ;; label = @1
      local.get 8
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
      call $free
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2664
  ;; Direct call path from pencil_vertices_make
  (func $via_vertices_make_2664 (type 2) (param i32 i32)
    (local v128 v128 v128 v128 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 11
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 7
      i32.eqz
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 7
      i32.load offset=8
      local.set 9
      local.get 11
      local.get 7
      i32.load offset=40
      i32.store offset=40
      local.get 11
      local.get 9
      i32.store offset=36
      local.get 11
      local.get 11
      i64.load offset=36 align=4
      i64.store offset=8
      local.get 11
      i32.const 44
      i32.add
      local.get 11
      i32.const 8
      i32.add
      call $fn_458
      block  ;; label = @2
        local.get 11
        i32.load8_u offset=60
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 11
          local.get 11
          v128.load offset=44 align=4
          v128.store offset=16 align=8
          br 1 (;@2;)
        end
        local.get 11
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=16 align=8
      end
      local.get 1
      i32.load
      local.get 11
      v128.load offset=16 align=8
      v128.store offset=24 align=4
      local.get 1
      i32.load
      local.tee 13
      i32.load offset=48
      i32.const 2
      i32.eq
      if  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=4
          local.tee 10
          if  ;; label = @4
            block  ;; label = @5
              local.get 13
              i32.load offset=44
              local.tee 12
              i32.const 3
              i32.lt_s
              br_if 0 (;@5;)
              local.get 10
              i32.const 4
              i32.add
              local.set 14
              local.get 13
              i32.load offset=12
              local.set 8
              i32.const 0
              local.set 9
              block  ;; label = @6
                local.get 12
                i32.const 2
                i32.sub
                local.tee 15
                i32.const 16
                i32.lt_u
                br_if 0 (;@6;)
                local.get 10
                i32.const 2
                i32.add
                local.tee 24
                local.tee 7
                local.get 8
                local.get 12
                i32.const 6
                i32.mul
                i32.add
                i32.const 12
                i32.sub
                local.tee 6
                i32.lt_u
                local.get 8
                local.get 10
                local.get 12
                i32.const 1
                i32.shl
                i32.add
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
                local.get 7
                local.get 8
                i32.gt_u
                local.get 6
                local.get 10
                i32.gt_u
                i32.and
                br_if 0 (;@6;)
                local.get 15
                i32.const -8
                i32.and
                local.set 9
                local.get 10
                i32.load16_u
                local.set 6
                v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
                local.set 3
                v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
                local.set 4
                i32.const 0
                local.set 7
                loop  ;; label = @7
                  local.get 8
                  local.get 4
                  v128.const i32x4 0x00000006 0x00000006 0x00000006 0x00000006
                  i32x4.mul
                  local.tee 2
                  i32x4.extract_lane 0
                  i32.add
                  local.tee 16
                  local.get 6
                  i32.store16
                  local.get 8
                  local.get 2
                  i32x4.extract_lane 1
                  i32.add
                  local.tee 17
                  local.get 6
                  i32.store16
                  local.get 8
                  local.get 2
                  i32x4.extract_lane 2
                  i32.add
                  local.tee 18
                  local.get 6
                  i32.store16
                  local.get 8
                  local.get 2
                  i32x4.extract_lane 3
                  i32.add
                  local.tee 19
                  local.get 6
                  i32.store16
                  local.get 8
                  local.get 3
                  v128.const i32x4 0x00000006 0x00000006 0x00000006 0x00000006
                  i32x4.mul
                  local.tee 2
                  i32x4.extract_lane 0
                  i32.add
                  local.tee 20
                  local.get 6
                  i32.store16
                  local.get 8
                  local.get 2
                  i32x4.extract_lane 1
                  i32.add
                  local.tee 21
                  local.get 6
                  i32.store16
                  local.get 8
                  local.get 2
                  i32x4.extract_lane 2
                  i32.add
                  local.tee 22
                  local.get 6
                  i32.store16
                  local.get 8
                  local.get 2
                  i32x4.extract_lane 3
                  i32.add
                  local.tee 23
                  local.get 6
                  i32.store16
                  local.get 16
                  local.get 24
                  local.get 7
                  i32.const 1
                  i32.shl
                  local.tee 25
                  i32.add
                  v128.load align=2
                  local.tee 2
                  v128.store16_lane offset=2 0
                  local.get 17
                  local.get 2
                  v128.store16_lane offset=2 1
                  local.get 18
                  local.get 2
                  v128.store16_lane offset=2 2
                  local.get 19
                  local.get 2
                  v128.store16_lane offset=2 3
                  local.get 20
                  local.get 2
                  v128.store16_lane offset=2 4
                  local.get 21
                  local.get 2
                  v128.store16_lane offset=2 5
                  local.get 22
                  local.get 2
                  v128.store16_lane offset=2 6
                  local.get 23
                  local.get 2
                  v128.store16_lane offset=2 7
                  local.get 16
                  local.get 14
                  local.get 25
                  i32.add
                  v128.load align=2
                  local.tee 2
                  v128.store16_lane offset=4 0
                  local.get 17
                  local.get 2
                  v128.store16_lane offset=4 1
                  local.get 18
                  local.get 2
                  v128.store16_lane offset=4 2
                  local.get 19
                  local.get 2
                  v128.store16_lane offset=4 3
                  local.get 20
                  local.get 2
                  v128.store16_lane offset=4 4
                  local.get 21
                  local.get 2
                  v128.store16_lane offset=4 5
                  local.get 22
                  local.get 2
                  v128.store16_lane offset=4 6
                  local.get 23
                  local.get 2
                  v128.store16_lane offset=4 7
                  local.get 4
                  v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                  i32x4.add
                  local.set 4
                  local.get 3
                  v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                  i32x4.add
                  local.set 3
                  local.get 7
                  i32.const 8
                  i32.add
                  local.tee 7
                  local.get 9
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 9
                local.get 15
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 9
              local.set 7
              local.get 12
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 8
                local.get 7
                i32.const 6
                i32.mul
                i32.add
                local.tee 6
                local.get 10
                i32.load16_u
                i32.store16
                local.get 6
                local.get 10
                local.get 7
                i32.const 1
                i32.or
                local.tee 7
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                i32.store16 offset=2
                local.get 6
                local.get 14
                local.get 9
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                i32.store16 offset=4
              end
              local.get 12
              i32.const 3
              i32.sub
              local.get 9
              i32.eq
              br_if 0 (;@5;)
              local.get 12
              i32.const 4
              i32.sub
              local.set 15
              loop  ;; label = @6
                local.get 8
                local.get 7
                i32.const 6
                i32.mul
                i32.add
                local.tee 6
                local.get 10
                i32.load16_u
                i32.store16
                local.get 6
                local.get 10
                local.get 7
                i32.const 1
                i32.shl
                local.tee 9
                i32.const 2
                i32.add
                local.tee 16
                i32.add
                i32.load16_u
                i32.store16 offset=2
                local.get 6
                local.get 9
                local.get 14
                i32.add
                i32.load16_u
                i32.store16 offset=4
                local.get 6
                local.get 10
                i32.load16_u
                i32.store16 offset=6
                local.get 6
                local.get 10
                local.get 7
                i32.const 2
                i32.add
                local.tee 9
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                i32.store16 offset=8
                local.get 6
                local.get 14
                local.get 16
                i32.add
                i32.load16_u
                i32.store16 offset=10
                local.get 7
                local.get 15
                i32.eq
                local.get 9
                local.set 7
                i32.eqz
                br_if 0 (;@6;)
              end
            end
            local.get 13
            local.get 12
            i32.const 3
            i32.mul
            i32.const 6
            i32.sub
            i32.store offset=44
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 13
            i32.load offset=40
            local.tee 10
            i32.const 3
            i32.lt_s
            br_if 0 (;@4;)
            local.get 13
            i32.load offset=12
            local.set 8
            i32.const 0
            local.set 7
            local.get 10
            i32.const 2
            i32.sub
            local.tee 9
            i32.const 8
            i32.ge_u
            if  ;; label = @5
              local.get 9
              i32.const -8
              i32.and
              local.set 7
              v128.const i32x4 0x00000004 0x00000005 0x00000006 0x00000007
              local.set 3
              v128.const i32x4 0x00000000 0x00000001 0x00000002 0x00000003
              local.set 4
              v128.const i32x4 0x00010000 0x00030002 0x00050004 0x00070006
              local.set 5
              loop  ;; label = @6
                local.get 8
                local.get 4
                v128.const i32x4 0x00000006 0x00000006 0x00000006 0x00000006
                i32x4.mul
                local.tee 2
                i32x4.extract_lane 0
                i32.add
                local.tee 12
                i32.const 0
                i32.store16
                local.get 8
                local.get 2
                i32x4.extract_lane 1
                i32.add
                local.tee 14
                i32.const 0
                i32.store16
                local.get 8
                local.get 2
                i32x4.extract_lane 2
                i32.add
                local.tee 15
                i32.const 0
                i32.store16
                local.get 8
                local.get 2
                i32x4.extract_lane 3
                i32.add
                local.tee 16
                i32.const 0
                i32.store16
                local.get 8
                local.get 3
                v128.const i32x4 0x00000006 0x00000006 0x00000006 0x00000006
                i32x4.mul
                local.tee 2
                i32x4.extract_lane 0
                i32.add
                local.tee 17
                i32.const 0
                i32.store16
                local.get 8
                local.get 2
                i32x4.extract_lane 1
                i32.add
                local.tee 18
                i32.const 0
                i32.store16
                local.get 8
                local.get 2
                i32x4.extract_lane 2
                i32.add
                local.tee 19
                i32.const 0
                i32.store16
                local.get 8
                local.get 2
                i32x4.extract_lane 3
                i32.add
                local.tee 20
                i32.const 0
                i32.store16
                local.get 12
                local.get 4
                v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
                v128.and
                local.get 3
                v128.const i32x4 0x0000ffff 0x0000ffff 0x0000ffff 0x0000ffff
                v128.and
                i16x8.narrow_i32x4_u
                v128.const i32x4 0x00010001 0x00010001 0x00010001 0x00010001
                i16x8.add
                local.tee 2
                v128.store16_lane offset=2 0
                local.get 14
                local.get 2
                v128.store16_lane offset=2 1
                local.get 15
                local.get 2
                v128.store16_lane offset=2 2
                local.get 16
                local.get 2
                v128.store16_lane offset=2 3
                local.get 17
                local.get 2
                v128.store16_lane offset=2 4
                local.get 18
                local.get 2
                v128.store16_lane offset=2 5
                local.get 19
                local.get 2
                v128.store16_lane offset=2 6
                local.get 20
                local.get 2
                v128.store16_lane offset=2 7
                local.get 12
                local.get 5
                v128.const i32x4 0x00020002 0x00020002 0x00020002 0x00020002
                i16x8.add
                local.tee 2
                v128.store16_lane offset=4 0
                local.get 14
                local.get 2
                v128.store16_lane offset=4 1
                local.get 15
                local.get 2
                v128.store16_lane offset=4 2
                local.get 16
                local.get 2
                v128.store16_lane offset=4 3
                local.get 17
                local.get 2
                v128.store16_lane offset=4 4
                local.get 18
                local.get 2
                v128.store16_lane offset=4 5
                local.get 19
                local.get 2
                v128.store16_lane offset=4 6
                local.get 20
                local.get 2
                v128.store16_lane offset=4 7
                local.get 4
                v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                i32x4.add
                local.set 4
                local.get 5
                v128.const i32x4 0x00080008 0x00080008 0x00080008 0x00080008
                i16x8.add
                local.set 5
                local.get 3
                v128.const i32x4 0x00000008 0x00000008 0x00000008 0x00000008
                i32x4.add
                local.set 3
                local.get 6
                i32.const 8
                i32.add
                local.tee 6
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 7
              local.get 9
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 10
            i32.const 3
            i32.sub
            local.set 12
            loop  ;; label = @5
              local.get 8
              local.get 7
              i32.const 6
              i32.mul
              i32.add
              local.tee 6
              local.get 7
              i32.const 2
              i32.add
              i32.store16 offset=4
              local.get 6
              local.get 7
              i32.const 1
              i32.add
              local.tee 9
              i32.store16 offset=2
              local.get 6
              i32.const 0
              i32.store16
              local.get 7
              local.get 12
              i32.eq
              local.get 9
              local.set 7
              i32.eqz
              br_if 0 (;@5;)
            end
          end
          local.get 13
          local.get 10
          i32.const 3
          i32.mul
          i32.const 6
          i32.sub
          i32.store offset=44
        end
        local.get 13
        i32.const 0
        i32.store offset=48
      end
      loop  ;; label = @2
        i32.const 914568
        i32.const 1
        i32.atomic.rmw.add
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
      end
      local.get 13
      local.get 7
      i32.store offset=4
      local.get 1
      i32.const 0
      i32.store
    end
    local.get 0
    local.get 13
    i32.store
    local.get 11
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2665
  (func $fn_2665 (type 19) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 0
    global.set 0
    block  ;; label = @1
      i32.const 1853316
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853316
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store8 offset=80
      local.get 0
      local.get 0
      i32.load offset=80
      i32.store offset=24
      local.get 0
      i32.const 0
      i32.store8 offset=64
      local.get 0
      i32.const 0
      i32.store8 offset=60
      local.get 0
      i32.const 0
      i32.store8 offset=56
      local.get 0
      i64.const 0
      i64.store offset=100 align=4
      local.get 0
      i64.const 0
      i64.store offset=92 align=4
      local.get 0
      i64.const 0
      i64.store offset=84 align=4
      local.get 0
      i64.const 0
      i64.store offset=48
      local.get 0
      i64.const 0
      i64.store offset=40
      local.get 0
      i64.const 0
      i64.store offset=32
      local.get 0
      local.get 0
      v128.load offset=64 align=4
      v128.store offset=8 align=8
      local.get 0
      local.get 0
      i64.load offset=56 align=4
      i64.store
      local.get 0
      i32.const 108
      i32.add
      local.tee 1
      local.get 0
      i32.const 48
      i32.add
      local.get 0
      i32.const 40
      i32.add
      local.get 0
      i32.const 32
      i32.add
      local.get 0
      i32.const 8
      i32.add
      local.get 0
      call $fn_2122
      local.get 0
      i32.load offset=108
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=108
      local.get 1
      call $fn_217
      drop
      i32.const 1853312
      local.get 2
      i32.store
      i32.const 1853316
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1853312
    i32.load
    local.get 0
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 2666
  ;; Public source: SkAAClip::op(SkAAClip const&, SkClipOp) | src/core/SkAAClip.cpp | match: close
  (func $fn_2666 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      v128.load align=4
      v128.store offset=48 align=8
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;)
          end
          local.get 1
          i32.load offset=16
          i32.eqz
          br_if 2 (;@1;)
          local.get 3
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=8
          local.get 3
          local.get 0
          local.get 1
          call $fn_248
          i32.eqz
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 1
          i32.load offset=16
          if  ;; label = @4
            local.get 3
            i32.const 48
            i32.add
            local.tee 4
            local.get 4
            local.get 1
            call $fn_248
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=16
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 4
          i32.const 1
          i32.atomic.rmw.sub
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          call $free_if_nonzero_208
        end
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 0
        i32.const 0
        i32.store offset=16
        br 1 (;@1;)
      end
      local.get 3
      local.get 3
      v128.load offset=48 align=8
      v128.store align=8
      local.get 3
      i32.const 16
      i32.add
      local.tee 30
      i32.const 0
      i32.store offset=12
      local.get 30
      i64.const 0
      i64.store offset=4 align=4
      local.get 30
      i32.const 12
      i32.store
      local.get 3
      i64.const -4294967296
      i64.store offset=32
      local.get 3
      local.get 3
      i32.load offset=52
      i32.store offset=44
      local.get 3
      local.get 3
      i32.load offset=56
      local.get 3
      i32.load offset=48
      i32.sub
      i32.store offset=40
      local.get 1
      local.set 31
      local.get 2
      local.set 6
      i32.const 1
      local.set 17
      i32.const 2147483647
      local.set 2
      i32.const 2147483647
      local.set 1
      i32.const 2147483647
      local.set 4
      i32.const 1
      local.set 11
      local.get 0
      i32.load offset=16
      local.tee 5
      if  ;; label = @2
        local.get 5
        i32.const 12
        i32.add
        local.tee 12
        local.get 5
        i32.load offset=4
        i32.const 3
        i32.shl
        i32.add
        local.tee 38
        local.get 5
        i32.load offset=16
        i32.add
        local.set 18
        i32.const 0
        local.set 11
        local.get 0
        i32.load offset=4
        local.tee 1
        local.get 5
        i32.load offset=12
        i32.add
        i32.const 1
        i32.add
        local.set 4
      end
      i32.const 2147483647
      local.set 13
      i32.const 1120
      i32.const 1121
      local.get 6
      select
      local.set 39
      local.get 31
      i32.load offset=16
      local.tee 5
      if  ;; label = @2
        i32.const 0
        local.set 17
        local.get 5
        i32.const 12
        i32.add
        local.tee 14
        local.get 5
        i32.load offset=4
        i32.const 3
        i32.shl
        i32.add
        local.tee 40
        local.get 5
        i32.load offset=16
        i32.add
        local.set 19
        local.get 31
        i32.load offset=4
        local.tee 2
        local.get 5
        i32.load offset=12
        i32.add
        i32.const 1
        i32.add
        local.set 13
      end
      local.get 13
      local.set 5
      local.get 4
      local.set 26
      loop  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 1
          local.get 2
          i32.lt_s
          if  ;; label = @4
            local.get 4
            local.get 2
            local.get 2
            local.get 4
            i32.gt_s
            select
            local.set 7
            local.get 2
            local.get 1
            local.get 2
            local.get 4
            i32.lt_s
            select
            local.set 27
            local.get 2
            local.set 32
            local.get 18
            local.set 8
            i32.const 0
            br 1 (;@3;)
          end
          local.get 1
          local.get 2
          i32.gt_s
          if  ;; label = @4
            local.get 5
            local.get 1
            local.get 1
            local.get 5
            i32.gt_s
            select
            local.set 7
            local.get 1
            local.get 2
            local.get 1
            local.get 5
            i32.lt_s
            select
            local.set 32
            i32.const 0
            local.set 8
            local.get 1
            local.set 27
            local.get 2
            local.set 1
            local.get 19
            br 1 (;@3;)
          end
          local.get 5
          local.get 4
          local.get 4
          local.get 5
          i32.gt_s
          select
          local.tee 27
          local.set 32
          local.get 18
          local.set 8
          local.get 27
          local.set 7
          local.get 19
        end
        local.set 10
        local.get 3
        i32.load offset=12
        local.tee 2
        local.get 1
        i32.gt_s
        if  ;; label = @3
          local.get 7
          local.get 2
          local.get 2
          local.get 7
          i32.gt_s
          select
          local.set 28
          block  ;; label = @4
            local.get 8
            local.get 10
            i32.or
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.get 3
              i32.load
              local.tee 1
              local.get 28
              i32.const 1
              i32.sub
              i32.const 0
              local.get 3
              i32.load offset=8
              local.get 1
              i32.sub
              call $fn_874
              br 1 (;@4;)
            end
            local.get 1
            local.get 3
            i32.load offset=4
            i32.lt_s
            br_if 0 (;@4;)
            block (result i32)  ;; label = @5
              local.get 8
              if  ;; label = @6
                local.get 8
                i32.load8_u offset=1
                local.set 20
                local.get 0
                local.tee 1
                i32.load
                local.tee 21
                local.get 8
                i32.load8_u
                i32.add
                br 1 (;@5;)
              end
              local.get 3
              i32.load
              local.set 21
              i32.const 0
              local.set 20
              local.get 3
              local.set 1
              i32.const 2147483647
            end
            local.set 6
            block (result i32)  ;; label = @5
              local.get 10
              if  ;; label = @6
                local.get 3
                i32.load
                local.set 15
                local.get 10
                i32.load8_u offset=1
                local.set 22
                local.get 31
                local.tee 2
                i32.load
                local.tee 23
                local.get 10
                i32.load8_u
                i32.add
                br 1 (;@5;)
              end
              i32.const 0
              local.set 22
              local.get 3
              local.tee 2
              i32.load
              local.tee 15
              local.set 23
              i32.const 2147483647
            end
            local.set 9
            local.get 1
            i32.load offset=8
            local.set 35
            local.get 8
            i32.eqz
            local.set 24
            local.get 28
            i32.const 1
            i32.sub
            local.set 36
            local.get 2
            i32.load offset=8
            local.set 37
            local.get 10
            i32.eqz
            local.set 25
            local.get 21
            local.set 1
            local.get 6
            local.set 7
            local.get 23
            local.set 2
            block  ;; label = @5
              loop  ;; label = @6
                local.get 6
                local.set 16
                block (result i32)  ;; label = @7
                  local.get 1
                  local.get 2
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    local.get 2
                    local.get 2
                    local.get 7
                    i32.gt_s
                    select
                    local.set 6
                    local.get 2
                    local.get 1
                    local.get 2
                    local.get 7
                    i32.lt_s
                    select
                    local.set 29
                    local.get 2
                    local.set 33
                    local.get 20
                    local.set 34
                    i32.const 0
                    br 1 (;@7;)
                  end
                  local.get 1
                  local.get 2
                  i32.gt_s
                  if  ;; label = @8
                    local.get 9
                    local.get 1
                    local.get 1
                    local.get 9
                    i32.gt_s
                    select
                    local.set 6
                    local.get 1
                    local.get 2
                    local.get 1
                    local.get 9
                    i32.lt_s
                    select
                    local.set 33
                    i32.const 0
                    local.set 34
                    local.get 1
                    local.set 29
                    local.get 2
                    local.set 1
                    local.get 22
                    br 1 (;@7;)
                  end
                  local.get 9
                  local.get 7
                  local.get 7
                  local.get 9
                  i32.gt_s
                  select
                  local.tee 29
                  local.set 33
                  local.get 20
                  local.set 34
                  local.get 29
                  local.set 6
                  local.get 22
                end
                local.set 41
                local.get 1
                local.get 3
                i32.load offset=8
                local.tee 2
                i32.ge_s
                br_if 1 (;@5;)
                local.get 6
                local.get 2
                local.get 2
                local.get 6
                i32.gt_s
                select
                local.set 2
                local.get 3
                i32.load
                local.get 1
                i32.le_s
                if  ;; label = @7
                  local.get 3
                  local.get 1
                  local.get 36
                  local.get 34
                  i32.const 255
                  i32.and
                  local.get 41
                  i32.const 255
                  i32.and
                  local.get 39
                  call_indirect (type 3)
                  local.get 2
                  local.get 1
                  i32.sub
                  call $fn_874
                  local.get 2
                  local.set 15
                end
                block  ;; label = @7
                  local.get 2
                  local.get 7
                  i32.ne
                  if  ;; label = @8
                    local.get 16
                    local.set 6
                    local.get 29
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 24
                  if  ;; label = @8
                    i32.const 1
                    local.set 24
                    local.get 21
                    local.set 1
                    local.get 16
                    local.tee 6
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 16
                  local.get 35
                  i32.eq
                  if  ;; label = @8
                    i32.const 2147483647
                    local.set 6
                    i32.const 0
                    local.set 20
                    i32.const 1
                    local.set 24
                    local.get 35
                    local.tee 21
                    local.set 1
                    i32.const 2147483647
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 8
                  i32.load8_u offset=2
                  local.get 8
                  i32.load8_u offset=3
                  local.set 20
                  i32.const 0
                  local.set 24
                  local.get 8
                  i32.const 2
                  i32.add
                  local.set 8
                  local.get 16
                  local.tee 21
                  local.tee 1
                  i32.add
                  local.tee 6
                  local.set 7
                end
                block  ;; label = @7
                  local.get 2
                  local.get 9
                  i32.ne
                  if  ;; label = @8
                    local.get 33
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 25
                  if  ;; label = @8
                    i32.const 1
                    local.set 25
                    local.get 23
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 9
                  local.get 37
                  i32.eq
                  if  ;; label = @8
                    i32.const 2147483647
                    local.set 9
                    i32.const 0
                    local.set 22
                    i32.const 1
                    local.set 25
                    local.get 37
                    local.tee 23
                    local.set 2
                    br 1 (;@7;)
                  end
                  local.get 10
                  i32.load8_u offset=2
                  local.get 10
                  i32.load8_u offset=3
                  local.set 22
                  i32.const 0
                  local.set 25
                  local.get 10
                  i32.const 2
                  i32.add
                  local.set 10
                  local.get 9
                  local.tee 23
                  local.tee 2
                  i32.add
                  local.set 9
                end
                local.get 24
                local.get 25
                i32.and
                i32.eqz
                br_if 0 (;@6;)
              end
              local.get 3
              i32.load offset=8
              local.set 2
            end
            local.get 2
            local.get 15
            i32.le_s
            br_if 0 (;@4;)
            local.get 3
            local.get 15
            local.get 36
            i32.const 0
            local.get 2
            local.get 15
            i32.sub
            call $fn_874
          end
          block  ;; label = @4
            local.get 4
            local.get 28
            i32.ne
            if  ;; label = @5
              local.get 27
              local.set 1
              br 1 (;@4;)
            end
            local.get 11
            if  ;; label = @5
              local.get 4
              local.set 1
              local.get 26
              local.set 4
              i32.const 1
              local.set 11
              br 1 (;@4;)
            end
            local.get 38
            local.get 12
            i32.const 8
            i32.add
            local.tee 1
            i32.le_u
            if  ;; label = @5
              i32.const 2147483647
              local.set 26
              i32.const 0
              local.set 18
              local.get 4
              local.set 1
              i32.const 2147483647
              local.set 4
              i32.const 1
              local.set 11
              br 1 (;@4;)
            end
            local.get 18
            local.get 12
            i32.load offset=12
            local.get 12
            i32.load offset=4
            i32.sub
            i32.add
            local.set 18
            local.get 12
            i32.load offset=8
            local.get 12
            i32.load
            local.set 6
            i32.const 0
            local.set 11
            local.get 1
            local.set 12
            local.get 4
            local.set 1
            local.get 26
            i32.add
            local.get 6
            i32.sub
            local.tee 26
            local.set 4
          end
          block  ;; label = @4
            local.get 5
            local.get 28
            i32.ne
            if  ;; label = @5
              local.get 32
              local.set 2
              br 1 (;@4;)
            end
            local.get 17
            if (result i32)  ;; label = @5
              i32.const 1
            else
              local.get 40
              local.get 14
              i32.const 8
              i32.add
              local.tee 2
              i32.le_u
              if  ;; label = @6
                i32.const 0
                local.set 19
                i32.const 2147483647
                local.set 13
                i32.const 1
                local.set 17
                local.get 5
                local.set 2
                i32.const 2147483647
                local.set 5
                br 2 (;@4;)
              end
              local.get 19
              local.get 14
              i32.load offset=12
              local.get 14
              i32.load offset=4
              i32.sub
              i32.add
              local.set 19
              local.get 14
              i32.load offset=8
              local.get 13
              i32.add
              local.get 14
              i32.load
              i32.sub
              local.set 13
              local.get 2
              local.set 14
              i32.const 0
            end
            local.set 17
            local.get 5
            local.set 2
            local.get 13
            local.set 5
          end
          local.get 11
          i32.eqz
          br_if 1 (;@2;)
          local.get 17
          i32.eqz
          br_if 1 (;@2;)
        end
      end
      local.get 3
      local.get 0
      call $fn_5846
      local.get 3
      i32.load offset=28
      local.tee 1
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 3
        i32.load offset=20
        local.tee 0
        local.get 1
        i32.const 12
        i32.mul
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 2
          if  ;; label = @4
            local.get 2
            call $fn_264
            call $free
          end
          local.get 0
          i32.const 12
          i32.add
          local.tee 0
          local.get 1
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 30
      call $fn_264
      drop
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2667
  ;; Public source: SkAAClip::setPath(SkPath const&, SkIRect const&, bool) | src/core/SkAAClip.cpp | match: close
  (func $fn_2667 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 f32 f32 f32 f32 i64 i64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i64.load32_s offset=8
          local.get 2
          i64.load32_s
          i64.sub
          local.tee 13
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 2
          i64.load32_s offset=12
          local.get 2
          i64.load32_s offset=4
          i64.sub
          local.tee 14
          i64.const 0
          i64.le_s
          br_if 0 (;@3;)
          local.get 13
          local.get 14
          i64.or
          i64.const 2147483648
          i64.lt_u
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.atomic.rmw.sub
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          call $free_if_nonzero_208
        end
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 0
        i32.const 0
        i32.store offset=16
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=4
        i32.const 2
        i32.and
        if  ;; label = @3
          local.get 4
          local.get 2
          v128.load align=4
          v128.store offset=48 align=8
          br 1 (;@2;)
        end
        local.get 1
        i32.load
        local.tee 5
        i32.const 60
        i32.add
        f32.load offset=8
        local.set 9
        local.get 5
        f32.load offset=60
        local.set 10
        local.get 5
        f32.load offset=64
        local.set 11
        local.get 4
        local.get 5
        f32.load offset=72
        f32.ceil
        local.tee 12
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 12
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 12
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 12
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        local.tee 5
        i32.store offset=60
        local.get 4
        local.get 11
        f32.floor
        local.tee 11
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 11
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 11
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 11
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        local.tee 6
        i32.store offset=52
        local.get 4
        local.get 10
        f32.floor
        local.tee 10
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 10
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 10
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 10
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        local.tee 7
        i32.store offset=48
        local.get 4
        local.get 9
        f32.ceil
        local.tee 9
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        local.get 9
        f32.const 0x1.fffffep+30 (;=2.14748e+09;)
        f32.lt
        select
        local.tee 9
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        local.get 9
        f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
        f32.gt
        select
        i32.trunc_sat_f32_s
        local.tee 8
        i32.store offset=56
        block  ;; label = @3
          local.get 7
          local.get 8
          i32.ge_s
          br_if 0 (;@3;)
          local.get 5
          local.get 6
          i32.le_s
          br_if 0 (;@3;)
          local.get 4
          i32.const 48
          i32.add
          local.tee 5
          local.get 5
          local.get 2
          call $fn_248
          br_if 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.atomic.rmw.sub
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          call $free_if_nonzero_208
        end
        local.get 0
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 0
        i32.const 0
        i32.store offset=16
        br 1 (;@1;)
      end
      local.get 4
      local.get 4
      v128.load offset=48 align=8
      v128.store align=8
      local.get 4
      i32.const 16
      i32.add
      local.tee 5
      i32.const 0
      i32.store offset=12
      local.get 5
      i64.const 0
      i64.store offset=4 align=4
      local.get 5
      i32.const 12
      i32.store
      local.get 4
      i64.const -4294967296
      i64.store offset=32
      local.get 4
      local.get 4
      i32.load offset=52
      i32.store offset=44
      local.get 4
      local.get 4
      i32.load offset=56
      local.get 4
      i32.load offset=48
      i32.sub
      i32.store offset=40
      global.get 0
      i32.const 224
      i32.sub
      local.tee 2
      global.set 0
      local.get 2
      local.get 4
      i32.store offset=208
      local.get 2
      i64.const 0
      i64.store offset=196 align=4
      local.get 2
      i32.const 914356
      i32.store offset=192
      local.get 2
      local.get 4
      i32.load
      i32.store offset=212
      local.get 4
      i32.load offset=8
      local.set 6
      local.get 2
      i32.const 2147483647
      i32.store offset=220
      local.get 2
      local.get 6
      i32.store offset=216
      local.get 2
      i32.const -2147483647
      i32.store offset=204
      local.get 2
      i32.const 172
      i32.add
      local.get 4
      call $fn_1126
      local.set 6
      local.get 2
      i32.const -64
      i32.sub
      local.tee 7
      local.get 1
      i32.const 1
      call $fn_1556
      local.get 1
      i32.load8_u offset=4
      local.set 1
      local.get 2
      i64.const 0
      i64.store offset=40
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=24 align=8
      local.get 2
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=8 align=8
      local.get 2
      i32.const 0
      i32.store8 offset=56
      local.get 2
      i32.const 2
      i32.store offset=52
      local.get 2
      local.get 1
      i32.store8 offset=48
      local.get 2
      local.get 7
      local.get 2
      i32.const 8
      i32.add
      local.get 2
      i32.load8_u offset=116
      select
      local.tee 1
      v128.load offset=16 align=4
      v128.store offset=136 align=8
      local.get 2
      local.get 1
      v128.load offset=32 align=4
      v128.store offset=152 align=8
      local.get 2
      local.get 1
      i32.load offset=48
      i32.store offset=168
      local.get 2
      local.get 1
      v128.load align=4
      v128.store offset=120 align=8
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 2
          i32.const 120
          i32.add
          local.get 6
          local.get 2
          i32.const 192
          i32.add
          i32.const 1
          call $fn_3597
          br 1 (;@2;)
        end
        local.get 2
        i32.const 120
        i32.add
        local.get 6
        local.get 2
        i32.const 192
        i32.add
        call $fn_2123
      end
      local.get 2
      i32.load offset=220
      local.tee 1
      i32.const 2147483647
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.load offset=208
        local.get 1
        i32.store offset=44
      end
      local.get 4
      local.get 0
      call $fn_5846
      local.get 6
      call $via_picture_recorder_finish_368
      local.get 2
      i32.const 192
      i32.add
      call $fn_410
      drop
      local.get 2
      i32.const 224
      i32.add
      global.set 0
      local.get 4
      i32.load offset=28
      local.tee 0
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 4
        i32.load offset=20
        local.tee 2
        local.get 0
        i32.const 12
        i32.mul
        i32.add
        local.set 0
        loop  ;; label = @3
          local.get 2
          i32.load offset=8
          local.tee 1
          if  ;; label = @4
            local.get 1
            call $fn_264
            call $free
          end
          local.get 2
          i32.const 12
          i32.add
          local.tee 2
          local.get 0
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $fn_264
      drop
    end
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2668
  ;; Public source: SkAAClip::~SkAAClip() | src/core/SkAAClip.cpp | match: likely
  (func $fn_2668 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.atomic.rmw.sub
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end)
  ;; Function 2669
  ;; Public source: SkPathPriv::ComputeConvexity(SkSpan<SkPoint const, 4294967295ul>, SkSpan<SkPathVerb const, 4294967295ul>, SkSpan<float const, 4294967295ul>) | src/core/SkPathPriv.cpp | match: exact
  (func $fn_2669 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 v128 v128 v128 v128 v128 v128 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.load
    local.set 7
    local.get 1
    i32.load offset=4
    local.tee 8
    local.set 5
    loop  ;; label = @1
      local.get 5
      local.tee 3
      if  ;; label = @2
        local.get 7
        local.get 3
        i32.const 1
        i32.sub
        local.tee 5
        i32.add
        i32.load8_u
        i32.eqz
        br_if 1 (;@1;)
      end
    end
    block  ;; label = @1
      local.get 3
      local.get 8
      i32.eq
      if  ;; label = @2
        local.get 8
        local.set 3
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load offset=4
      local.get 3
      local.get 8
      i32.sub
      i32.add
      i32.store offset=4
      local.get 1
      local.get 3
      i32.store offset=4
      local.get 1
      local.get 7
      i32.store
    end
    block  ;; label = @1
      local.get 3
      i32.eqz
      if  ;; label = @2
        i32.const 2
        local.set 3
        br 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        local.get 0
        i32.load
        local.set 5
        i32.const 0
        local.set 7
        block  ;; label = @3
          local.get 0
          i32.load offset=4
          local.tee 3
          i32.const 4
          i32.lt_s
          br_if 0 (;@3;)
          local.get 5
          i32.const 8
          i32.add
          local.set 8
          local.get 5
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.set 3
          v128.const i32x4 0x00000002 0x00000002 0x00000002 0x00000002
          local.set 27
          local.get 5
          v128.load64_zero align=4
          local.tee 28
          local.set 23
          loop  ;; label = @4
            local.get 8
            v128.load64_zero align=4
            local.tee 24
            local.get 23
            f32x4.sub
            local.tee 25
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            f32x4.eq
            local.tee 23
            i64x2.extract_lane 0
            local.get 23
            i64x2.extend_low_i32x4_s
            i64x2.extract_lane 1
            i64.and
            i32.wrap_i64
            i32.const 1
            i32.and
            i32.eqz
            if  ;; label = @5
              i32.const 1
              local.get 25
              local.get 25
              f32x4.sub
              f32x4.extract_lane 0
              local.get 25
              f32x4.extract_lane 1
              f32.mul
              local.tee 15
              local.get 15
              f32.ne
              br_if 3 (;@2;)
              drop
              i32.const 1
              local.set 7
              local.get 26
              local.get 27
              local.get 25
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              f32x4.lt
              v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
              v128.and
              local.tee 27
              i32x4.ne
              i32x4.sub
              local.tee 26
              v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
              i32x4.lt_s
              local.tee 23
              i64x2.extract_lane 0
              local.get 23
              i64x2.extend_low_i32x4_s
              i64x2.extract_lane 1
              i64.and
              i32.wrap_i64
              i32.const 1
              i32.and
              i32.eqz
              br_if 2 (;@3;)
            end
            local.get 24
            local.set 23
            local.get 8
            i32.const 8
            i32.add
            local.tee 8
            local.get 3
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 1
          local.set 7
          local.get 28
          local.get 23
          f32x4.sub
          local.tee 23
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          f32x4.eq
          local.tee 24
          i64x2.extract_lane 0
          local.get 24
          i64x2.extend_low_i32x4_s
          i64x2.extract_lane 1
          i64.and
          i32.wrap_i64
          i32.const 1
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 23
            local.get 23
            f32x4.sub
            f32x4.extract_lane 0
            local.get 23
            f32x4.extract_lane 1
            f32.mul
            local.tee 15
            local.get 15
            f32.ne
            br_if 1 (;@3;)
            local.get 26
            local.get 27
            local.get 23
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            f32x4.lt
            v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
            v128.and
            i32x4.ne
            i32x4.sub
            v128.const i32x4 0x00000004 0x00000004 0x00000004 0x00000004
            i32x4.lt_s
            local.tee 24
            i64x2.extract_lane 0
            local.get 24
            i64x2.extend_low_i32x4_s
            i64x2.extract_lane 1
            i64.and
            i32.wrap_i64
            i32.const 1
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 7
        end
        local.get 7
      end
      if  ;; label = @2
        i32.const 3
        local.set 3
        br 1 (;@1;)
      end
      local.get 0
      i64.load align=4
      local.set 30
      local.get 1
      i64.load align=4
      local.set 29
      local.get 4
      local.get 2
      i64.load align=4
      i64.store offset=56 align=4
      local.get 4
      local.get 29
      i64.store offset=48 align=4
      local.get 4
      local.get 30
      i64.store offset=40 align=4
      local.get 4
      i32.const 0
      i32.store offset=36
      local.get 4
      i64.const 0
      i64.store offset=28 align=4
      block  ;; label = @2
        local.get 29
        i64.const 4294967296
        i64.lt_u
        br_if 0 (;@2;)
        local.get 29
        i32.wrap_i64
        local.tee 1
        local.get 29
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 0
        i32.add
        i32.const 1
        i32.sub
        i32.load8_u
        br_if 0 (;@2;)
        local.get 4
        local.get 1
        i32.store offset=48
        local.get 4
        local.get 0
        i32.const 1
        i32.sub
        i32.store offset=52
      end
      local.get 4
      i32.const 8
      i32.add
      local.get 4
      i32.const 28
      i32.add
      call $fn_782
      local.get 4
      i32.load8_u offset=24
      i32.eqz
      if  ;; label = @2
        i32.const 2
        local.set 3
        br 1 (;@1;)
      end
      i32.const 0
      local.set 5
      i32.const 0
      local.set 1
      i32.const 5
      local.set 0
      i32.const 2
      local.set 8
      loop  ;; label = @2
        local.get 4
        i32.load offset=12
        local.set 3
        local.get 4
        i32.load offset=8
        local.set 9
        local.get 4
        i32.load8_u offset=20
        local.set 7
        local.get 1
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      br_table 0 (;@9;) 1 (;@8;) 2 (;@7;)
                    end
                    i32.const 1
                    local.set 2
                    local.get 7
                    br_if 0 (;@8;)
                    local.get 3
                    i32.eqz
                    br_if 3 (;@5;)
                    i32.const 0
                    local.set 5
                    i32.const 5
                    local.set 0
                    local.get 9
                    f32.load offset=4
                    local.tee 17
                    local.set 11
                    local.get 9
                    f32.load
                    local.tee 18
                    local.set 13
                    br 5 (;@3;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 7
                      br_table 0 (;@9;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 0 (;@9;) 1 (;@8;)
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 13
                        local.get 18
                        f32.ne
                        br_if 0 (;@10;)
                        local.get 11
                        local.get 17
                        f32.ne
                        br_if 0 (;@10;)
                        local.get 14
                        local.set 15
                        local.get 12
                        local.set 16
                        br 1 (;@9;)
                      end
                      local.get 14
                      local.get 17
                      local.get 11
                      f32.sub
                      local.tee 16
                      f32.mul
                      local.get 12
                      local.get 18
                      local.get 13
                      f32.sub
                      local.tee 15
                      f32.mul
                      f32.sub
                      local.tee 11
                      local.get 11
                      f32.sub
                      local.tee 13
                      local.get 13
                      f32.ne
                      br_if 3 (;@6;)
                      block (result f32)  ;; label = @10
                        block  ;; label = @11
                          local.get 11
                          f32.const 0x0p+0 (;=0;)
                          f32.eq
                          if  ;; label = @12
                            local.get 12
                            local.get 16
                            f32.mul
                            local.get 14
                            local.get 15
                            f32.mul
                            f32.add
                            f32.const 0x0p+0 (;=0;)
                            f32.lt
                            br_if 1 (;@11;)
                            local.get 14
                            local.set 15
                            local.get 12
                            local.set 16
                            local.get 17
                            br 2 (;@10;)
                          end
                          i32.const 2
                          i32.const 1
                          local.get 11
                          f32.const 0x0p+0 (;=0;)
                          f32.gt
                          local.tee 2
                          select
                          local.set 1
                          local.get 0
                          i32.const 5
                          i32.eq
                          if  ;; label = @12
                            local.get 2
                            i32.eqz
                            local.set 8
                            local.get 1
                            local.set 0
                            local.get 17
                            br 2 (;@10;)
                          end
                          local.get 17
                          local.set 11
                          local.get 18
                          local.set 13
                          local.get 0
                          local.get 1
                          i32.eq
                          br_if 2 (;@9;)
                          br 5 (;@6;)
                        end
                        local.get 6
                        i32.const 1
                        i32.gt_s
                        br_if 4 (;@6;)
                        local.get 6
                        i32.const 1
                        i32.add
                        local.set 6
                        local.get 17
                      end
                      local.set 11
                      local.get 18
                      local.set 13
                    end
                    local.get 20
                    local.get 15
                    f32.mul
                    local.get 19
                    local.get 16
                    f32.mul
                    f32.sub
                    local.tee 12
                    local.get 12
                    f32.sub
                    local.tee 14
                    local.get 14
                    f32.ne
                    br_if 2 (;@6;)
                    block  ;; label = @9
                      local.get 12
                      f32.const 0x0p+0 (;=0;)
                      f32.eq
                      if  ;; label = @10
                        i32.const 0
                        local.set 1
                        i32.const 2
                        local.set 5
                        local.get 19
                        local.get 15
                        f32.mul
                        local.get 20
                        local.get 16
                        f32.mul
                        f32.add
                        f32.const 0x0p+0 (;=0;)
                        f32.lt
                        br_if 1 (;@9;)
                        local.get 15
                        local.set 14
                        local.get 16
                        local.set 12
                        br 7 (;@3;)
                      end
                      i32.const 2
                      i32.const 1
                      local.get 12
                      f32.const 0x0p+0 (;=0;)
                      f32.gt
                      local.tee 1
                      select
                      local.set 2
                      local.get 0
                      i32.const 5
                      i32.eq
                      if  ;; label = @10
                        local.get 1
                        i32.eqz
                        local.set 8
                        i32.const 2
                        local.set 5
                        i32.const 0
                        local.set 1
                        local.get 19
                        local.set 14
                        local.get 2
                        local.set 0
                        br 6 (;@4;)
                      end
                      local.get 0
                      local.get 2
                      i32.ne
                      br_if 3 (;@6;)
                      i32.const 2
                      local.set 5
                      i32.const 0
                      local.set 1
                      local.get 19
                      local.set 14
                      br 5 (;@4;)
                    end
                    local.get 6
                    i32.const 2
                    i32.ge_s
                    br_if 2 (;@6;)
                    local.get 6
                    i32.const 1
                    i32.add
                    local.set 6
                    local.get 19
                    local.set 14
                    br 4 (;@4;)
                  end
                  local.get 7
                  i32.const 126514
                  i32.add
                  i32.load8_u
                  local.tee 10
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1
                    local.set 5
                    local.get 2
                    local.set 1
                    br 5 (;@3;)
                  end
                  i32.const 1
                  local.set 1
                  i32.const 1
                  local.get 3
                  local.get 3
                  i32.const 1
                  i32.le_u
                  select
                  local.set 7
                  loop  ;; label = @8
                    local.get 1
                    local.tee 3
                    local.get 7
                    i32.eq
                    br_if 3 (;@5;)
                    local.get 9
                    local.get 1
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 1
                    f32.load offset=4
                    local.set 16
                    block  ;; label = @9
                      local.get 1
                      f32.load
                      local.tee 15
                      local.get 13
                      f32.eq
                      local.get 11
                      local.get 16
                      f32.eq
                      i32.and
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        local.get 13
                        local.get 18
                        f32.ne
                        br_if 0 (;@10;)
                        local.get 11
                        local.get 17
                        f32.ne
                        br_if 0 (;@10;)
                        local.get 0
                        i32.const 5
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 14
                        f32.const 0x0p+0 (;=0;)
                        f32.ne
                        br_if 0 (;@10;)
                        local.get 12
                        f32.const 0x0p+0 (;=0;)
                        f32.ne
                        br_if 0 (;@10;)
                        local.get 16
                        local.get 11
                        f32.sub
                        local.set 12
                        local.get 15
                        local.get 13
                        f32.sub
                        local.set 14
                        i32.const 5
                        local.set 0
                        local.get 16
                        local.set 11
                        local.get 15
                        local.set 13
                        local.get 12
                        local.set 20
                        local.get 14
                        local.set 19
                        br 1 (;@9;)
                      end
                      local.get 14
                      local.get 16
                      local.get 11
                      f32.sub
                      local.tee 21
                      f32.mul
                      local.get 12
                      local.get 15
                      local.get 13
                      f32.sub
                      local.tee 13
                      f32.mul
                      f32.sub
                      local.tee 22
                      local.get 22
                      f32.sub
                      local.tee 11
                      local.get 11
                      f32.ne
                      br_if 3 (;@6;)
                      block  ;; label = @10
                        block (result f32)  ;; label = @11
                          block  ;; label = @12
                            local.get 22
                            f32.const 0x0p+0 (;=0;)
                            f32.eq
                            if  ;; label = @13
                              local.get 14
                              local.get 13
                              f32.mul
                              local.get 12
                              local.get 21
                              f32.mul
                              f32.add
                              f32.const 0x0p+0 (;=0;)
                              f32.lt
                              br_if 1 (;@12;)
                              local.get 16
                              local.set 11
                              br 3 (;@10;)
                            end
                            i32.const 2
                            i32.const 1
                            local.get 22
                            f32.const 0x0p+0 (;=0;)
                            f32.gt
                            local.tee 5
                            select
                            local.set 1
                            local.get 0
                            i32.const 5
                            i32.eq
                            if  ;; label = @13
                              local.get 5
                              i32.eqz
                              local.set 8
                              local.get 13
                              local.set 14
                              local.get 1
                              local.set 0
                              local.get 16
                              br 2 (;@11;)
                            end
                            local.get 13
                            local.set 14
                            local.get 16
                            local.set 11
                            local.get 21
                            local.set 12
                            local.get 15
                            local.set 13
                            local.get 0
                            local.get 1
                            i32.eq
                            br_if 3 (;@9;)
                            br 6 (;@6;)
                          end
                          local.get 6
                          i32.const 1
                          i32.gt_s
                          br_if 5 (;@6;)
                          local.get 6
                          i32.const 1
                          i32.add
                          local.set 6
                          local.get 13
                          local.set 14
                          local.get 16
                        end
                        local.set 11
                        local.get 21
                        local.set 12
                      end
                      local.get 15
                      local.set 13
                    end
                    i32.const 1
                    local.set 5
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 1
                    local.get 3
                    local.get 10
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 2
                  local.set 1
                  br 4 (;@3;)
                end
                local.get 7
                i32.eqz
                br_if 3 (;@3;)
              end
              i32.const 3
              local.set 3
              br 4 (;@1;)
            end
            unreachable
          end
          local.get 20
          local.set 12
        end
        local.get 4
        i32.const 8
        i32.add
        local.get 4
        i32.const 28
        i32.add
        call $fn_782
        local.get 4
        i32.load8_u offset=24
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 1
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 13
            local.get 18
            f32.eq
            local.get 11
            local.get 17
            f32.eq
            i32.and
            br_if 0 (;@4;)
            i32.const 3
            local.set 3
            local.get 14
            local.get 17
            local.get 11
            f32.sub
            local.tee 15
            f32.mul
            local.get 12
            local.get 18
            local.get 13
            f32.sub
            local.tee 11
            f32.mul
            f32.sub
            local.tee 16
            local.get 16
            f32.sub
            local.tee 13
            local.get 13
            f32.ne
            br_if 3 (;@1;)
            local.get 16
            f32.const 0x0p+0 (;=0;)
            f32.eq
            if  ;; label = @5
              local.get 12
              local.get 15
              f32.mul
              local.get 14
              local.get 11
              f32.mul
              f32.add
              f32.const 0x0p+0 (;=0;)
              f32.lt
              i32.eqz
              br_if 1 (;@4;)
              local.get 6
              i32.const 1
              i32.gt_s
              br_if 4 (;@1;)
              local.get 6
              i32.const 1
              i32.add
              local.set 6
              br 2 (;@3;)
            end
            i32.const 2
            i32.const 1
            local.get 16
            f32.const 0x0p+0 (;=0;)
            f32.gt
            local.tee 2
            select
            local.set 1
            local.get 0
            i32.const 5
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.eqz
              local.set 8
              local.get 1
              local.set 0
              br 2 (;@3;)
            end
            local.get 0
            local.get 1
            i32.ne
            br_if 3 (;@1;)
            br 1 (;@3;)
          end
          local.get 14
          local.set 11
          local.get 12
          local.set 15
        end
        i32.const 3
        local.set 3
        local.get 20
        local.get 11
        f32.mul
        local.get 19
        local.get 15
        f32.mul
        f32.sub
        local.tee 12
        local.get 12
        f32.sub
        local.tee 14
        local.get 14
        f32.ne
        br_if 1 (;@1;)
        local.get 12
        f32.const 0x0p+0 (;=0;)
        f32.eq
        if  ;; label = @3
          local.get 19
          local.get 11
          f32.mul
          local.get 20
          local.get 15
          f32.mul
          f32.add
          f32.const 0x0p+0 (;=0;)
          f32.lt
          i32.eqz
          br_if 1 (;@2;)
          local.get 6
          i32.const 1
          i32.gt_s
          br_if 2 (;@1;)
          local.get 6
          i32.const 1
          i32.add
          local.set 6
          br 1 (;@2;)
        end
        local.get 0
        i32.const 5
        i32.eq
        if  ;; label = @3
          local.get 12
          f32.const 0x0p+0 (;=0;)
          f32.gt
          i32.eqz
          local.set 3
          br 2 (;@1;)
        end
        i32.const 2
        i32.const 1
        local.get 12
        f32.const 0x0p+0 (;=0;)
        f32.gt
        select
        local.get 0
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 8
      local.tee 3
      i32.const 2
      i32.ne
      br_if 0 (;@1;)
      i32.const 3
      i32.const 2
      local.get 6
      i32.const 2
      i32.gt_s
      select
      local.set 3
    end
    local.get 4
    i32.const 80
    i32.add
    global.set 0
    local.get 3)
  ;; Function 2670
  ;; Public source: SkPathPriv::IsRectContour(SkSpan<SkPoint const, 4294967295ul>, SkSpan<SkPathVerb const, 4294967295ul>, unsigned int, bool) | src/core/SkPathPriv.cpp | match: exact
  (func $fn_2670 (type 9) (param i32 i32 i32 i32 i32)
    (local f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 f32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.set 18
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4
        local.tee 3
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=4
        local.tee 30
        i32.const 3
        i32.gt_u
        br_if 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store8 offset=28
      local.get 0
      i32.const 0
      i32.store8
      return
    end
    local.get 2
    i32.load
    local.set 24
    local.get 1
    i32.load
    local.set 17
    block  ;; label = @1
      local.get 3
      i32.const 4
      i32.ne
      br_if 0 (;@1;)
      local.get 30
      i32.const 5
      i32.ne
      br_if 0 (;@1;)
      local.get 24
      i32.load8_u
      br_if 0 (;@1;)
      local.get 24
      i32.load8_u offset=1
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 24
      i32.load8_u offset=2
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 24
      i32.load8_u offset=3
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 24
      i32.load8_u offset=4
      i32.const 5
      i32.ne
      br_if 0 (;@1;)
      local.get 17
      f32.load offset=24
      local.tee 7
      local.get 17
      f32.load offset=16
      local.tee 8
      f32.sub
      f32.const 0x0p+0 (;=0;)
      f32.eq
      local.tee 1
      local.get 17
      f32.load
      local.tee 5
      local.get 7
      f32.sub
      f32.const 0x0p+0 (;=0;)
      f32.eq
      i32.eq
      br_if 0 (;@1;)
      local.get 17
      f32.load offset=28
      local.tee 9
      local.get 17
      f32.load offset=20
      local.tee 6
      f32.sub
      f32.const 0x0p+0 (;=0;)
      f32.eq
      local.tee 2
      local.get 17
      f32.load offset=4
      local.tee 7
      local.get 9
      f32.sub
      f32.const 0x0p+0 (;=0;)
      f32.eq
      i32.xor
      i32.eqz
      br_if 0 (;@1;)
      local.get 17
      f32.load offset=8
      local.tee 9
      local.get 5
      f32.sub
      local.tee 10
      f32.const 0x0p+0 (;=0;)
      f32.eq
      local.tee 3
      local.get 17
      f32.load offset=12
      local.tee 11
      local.get 7
      f32.sub
      local.tee 12
      f32.const 0x0p+0 (;=0;)
      f32.eq
      local.tee 19
      i32.xor
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 8
      local.get 9
      f32.sub
      local.tee 9
      f32.const 0x0p+0 (;=0;)
      f32.eq
      local.tee 20
      i32.xor
      i32.eqz
      br_if 0 (;@1;)
      local.get 19
      local.get 6
      local.get 11
      f32.sub
      local.tee 11
      f32.const 0x0p+0 (;=0;)
      f32.eq
      local.tee 3
      i32.xor
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 20
      i32.xor
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.xor
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=28
      local.get 0
      i64.const 21474836484
      i64.store offset=20 align=4
      local.get 0
      i32.const 1
      i32.store8 offset=16
      local.get 0
      local.get 6
      local.get 7
      local.get 6
      local.get 7
      f32.gt
      select
      f32.store offset=12
      local.get 0
      local.get 8
      local.get 5
      local.get 5
      local.get 8
      f32.lt
      select
      f32.store offset=8
      local.get 0
      local.get 6
      local.get 7
      local.get 6
      local.get 7
      f32.lt
      select
      f32.store offset=4
      local.get 0
      local.get 8
      local.get 5
      local.get 5
      local.get 8
      f32.gt
      select
      f32.store
      local.get 0
      local.get 10
      local.get 11
      f32.mul
      local.get 12
      local.get 9
      f32.mul
      f32.gt
      i32.eqz
      i32.store8 offset=17
      return
    end
    local.get 0
    i32.const 0
    i32.store8 offset=28
    local.get 0
    i32.const 0
    i32.store8
    local.get 18
    i32.const 255
    i32.store8 offset=12
    local.get 18
    i32.const -1
    i32.store offset=8
    i32.const 0
    local.set 2
    local.get 17
    local.set 1
    f32.const 0x0p+0 (;=0;)
    local.set 9
    f32.const 0x0p+0 (;=0;)
    local.set 10
    i32.const 255
    local.set 27
    block  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    i32.const 1
                    local.set 3
                    local.get 1
                    local.tee 19
                    local.set 20
                    i32.const 0
                    local.set 2
                    local.get 26
                    local.set 22
                    br 1 (;@7;)
                  end
                  i32.const 1
                  local.set 3
                  i32.const 0
                  local.set 2
                  local.get 1
                  local.tee 19
                  local.set 20
                  local.get 26
                  local.set 22
                  local.get 7
                  local.set 5
                  local.get 8
                  local.set 6
                  block  ;; label = @8
                    local.get 24
                    local.get 28
                    i32.add
                    i32.load8_u
                    br_table 2 (;@6;) 0 (;@8;) 7 (;@1;) 7 (;@1;) 7 (;@1;) 1 (;@7;) 5 (;@3;)
                  end
                  local.get 1
                  i32.const 8
                  i32.add
                  local.set 19
                  i32.const 1
                  local.set 2
                  local.get 21
                  local.set 3
                  local.get 23
                  local.set 20
                  local.get 1
                  local.tee 29
                  local.set 22
                end
                local.get 3
                local.set 21
                local.get 22
                f32.load
                local.tee 12
                local.get 10
                f32.sub
                local.tee 5
                f32.const 0x0p+0 (;=0;)
                f32.ne
                local.get 22
                f32.load offset=4
                local.tee 11
                local.get 9
                f32.sub
                local.tee 6
                f32.const 0x0p+0 (;=0;)
                f32.ne
                i32.and
                br_if 5 (;@1;)
                local.get 5
                local.get 5
                f32.sub
                local.get 6
                f32.mul
                local.tee 15
                local.get 15
                f32.ne
                br_if 5 (;@1;)
                block  ;; label = @7
                  local.get 10
                  local.get 12
                  f32.ne
                  br_if 0 (;@7;)
                  local.get 9
                  local.get 11
                  f32.ne
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 2
                  i32.const 1
                  local.set 3
                  local.get 7
                  local.set 5
                  local.get 8
                  local.set 6
                  local.get 19
                  local.set 1
                  local.get 20
                  local.set 23
                  br 4 (;@3;)
                end
                local.get 5
                f32.const 0x0p+0 (;=0;)
                f32.ne
                i32.const 2
                i32.const 2
                i32.const 0
                local.get 6
                f32.const 0x0p+0 (;=0;)
                f32.gt
                select
                local.get 5
                f32.const 0x0p+0 (;=0;)
                f32.gt
                select
                i32.or
                local.set 1
                local.get 16
                i32.eqz
                if  ;; label = @7
                  local.get 18
                  local.get 1
                  i32.store8 offset=8
                  i32.const 0
                  local.set 25
                  i32.const 1
                  local.set 3
                  local.get 1
                  local.set 27
                  local.get 7
                  local.set 5
                  local.get 8
                  local.set 6
                  local.get 12
                  local.set 10
                  local.get 11
                  local.set 9
                  local.get 19
                  local.set 1
                  local.get 20
                  local.set 23
                  i32.const 0
                  local.set 2
                  i32.const 1
                  local.set 16
                  br 4 (;@3;)
                end
                local.get 25
                i32.const 1
                i32.and
                br_if 5 (;@1;)
                i32.const 1
                local.set 3
                i32.const 0
                local.set 25
                local.get 1
                local.get 27
                i32.extend8_s
                i32.eq
                local.get 21
                i32.and
                if  ;; label = @7
                  local.get 7
                  local.set 5
                  local.get 8
                  local.set 6
                  local.get 19
                  local.set 1
                  local.get 20
                  local.set 23
                  i32.const 1
                  local.set 21
                  i32.const 0
                  local.set 2
                  br 4 (;@3;)
                end
                local.get 16
                local.get 18
                i32.add
                i32.load8_s offset=7
                local.get 1
                i32.eq
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.xor
                  local.get 16
                  i32.const 3
                  i32.ne
                  i32.or
                  br_if 3 (;@4;)
                  i32.const 3
                  local.set 16
                  br 2 (;@5;)
                end
                local.get 18
                i32.const 8
                i32.add
                local.get 16
                i32.add
                local.get 1
                i32.store8
                local.get 16
                i32.const 1
                i32.sub
                local.set 22
                local.get 16
                local.set 3
                local.get 10
                local.set 5
                local.get 9
                local.set 6
                local.get 12
                local.set 10
                local.get 11
                local.set 9
                local.get 19
                local.set 1
                local.get 20
                local.set 23
                local.get 21
                local.set 25
                i32.const 0
                local.set 2
                i32.const 2
                local.set 16
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 22
                    br_table 5 (;@3;) 0 (;@8;) 1 (;@7;) 7 (;@1;)
                  end
                  local.get 18
                  i32.load8_u offset=10
                  local.get 27
                  i32.const 255
                  i32.and
                  i32.xor
                  i32.const 2
                  i32.ne
                  br_if 6 (;@1;)
                  i32.const 3
                  local.set 16
                  i32.const 1
                  local.set 3
                  br 2 (;@5;)
                end
                local.get 18
                i32.load8_u offset=11
                local.get 18
                i32.load8_u offset=9
                i32.xor
                i32.const 2
                i32.ne
                br_if 5 (;@1;)
                i32.const 4
                local.set 16
                i32.const 1
                local.set 3
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 21
                i32.const 1
                i32.xor
                i32.const 1
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 27
                i32.extend8_s
                i32.const 0
                i32.lt_s
                br_if 0 (;@6;)
                i32.const -1
                local.set 3
                i32.const 1
                local.set 2
                br 3 (;@3;)
              end
              local.get 1
              local.set 22
              local.get 16
              if  ;; label = @6
                local.get 26
                local.tee 22
                v128.load64_zero align=4
                local.get 29
                v128.load64_zero align=4
                f32x4.sub
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                f32x4.ne
                local.tee 31
                i64x2.extract_lane 0
                local.get 31
                i64x2.extend_low_i32x4_s
                i64x2.extract_lane 1
                i64.and
                i32.wrap_i64
                i32.const 1
                i32.and
                br_if 5 (;@1;)
              end
              local.get 1
              f32.load offset=4
              local.set 9
              local.get 1
              f32.load
              local.set 10
              local.get 7
              local.set 5
              local.get 8
              local.set 6
              local.get 22
              local.set 26
              local.get 1
              i32.const 8
              i32.add
              local.set 1
              i32.const 1
              local.set 25
              br 2 (;@3;)
            end
            local.get 12
            local.set 13
            local.get 11
            local.set 14
          end
          local.get 7
          local.set 5
          local.get 8
          local.set 6
          local.get 12
          local.set 10
          local.get 11
          local.set 9
          local.get 19
          local.set 1
          local.get 20
          local.set 23
          local.get 21
          local.set 25
          i32.const 0
          local.set 2
        end
        local.get 30
        local.get 3
        local.get 28
        i32.add
        local.tee 28
        i32.gt_u
        if  ;; label = @3
          local.get 6
          local.set 8
          local.get 5
          local.set 7
          local.get 4
          local.get 21
          i32.and
          i32.eqz
          br_if 1 (;@2;)
        end
      end
      local.get 16
      i32.const 5
      i32.sub
      i32.const -3
      i32.le_u
      br_if 0 (;@1;)
      local.get 26
      v128.load64_zero align=4
      local.get 29
      v128.load64_zero align=4
      f32x4.sub
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      f32x4.ne
      local.tee 31
      i64x2.extract_lane 0
      local.get 31
      i64x2.extend_low_i32x4_s
      i64x2.extract_lane 1
      i64.and
      i32.wrap_i64
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 18
      i32.load8_u offset=9
      local.set 1
      local.get 0
      local.get 28
      i32.store offset=24
      local.get 0
      local.get 21
      i32.const 1
      i32.and
      i32.store8 offset=16
      local.get 0
      local.get 14
      local.get 6
      local.get 6
      local.get 14
      f32.lt
      select
      f32.store offset=12
      local.get 0
      local.get 13
      local.get 5
      local.get 5
      local.get 13
      f32.lt
      select
      f32.store offset=8
      local.get 0
      local.get 14
      local.get 6
      local.get 6
      local.get 14
      f32.gt
      select
      f32.store offset=4
      local.get 0
      local.get 13
      local.get 5
      local.get 5
      local.get 13
      f32.gt
      select
      f32.store
      local.get 0
      local.get 23
      local.get 17
      i32.sub
      i32.const 3
      i32.shr_s
      i32.const 0
      local.get 23
      select
      i32.store offset=20
      local.get 0
      local.get 27
      i32.const 255
      i32.and
      local.get 1
      i32.const 1
      i32.add
      i32.const 3
      i32.and
      i32.ne
      i32.store8 offset=17
      local.get 0
      i32.const 1
      i32.store8 offset=28
      return
    end
    local.get 0
    i32.const 0
    i32.store8
    local.get 0
    i32.const 0
    i32.store8 offset=28)
  ;; Function 2671
  ;; Public source: SkBlitter::blitRectRegion(SkIRect const&, SkRegion const&) | src/core/SkBlitter.cpp | match: exact
  (func $fn_2671 (type 4) (param i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 3
    global.set 0
    local.get 3
    local.get 2
    local.get 1
    call $fn_921
    local.tee 1
    i32.load8_u offset=60
    i32.eqz
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        local.get 1
        i32.load offset=44
        local.tee 2
        local.get 1
        i32.load offset=48
        local.tee 4
        local.get 1
        i32.load offset=52
        local.get 2
        i32.sub
        local.get 1
        i32.load offset=56
        local.get 4
        i32.sub
        local.get 0
        i32.load
        i32.load offset=20
        call_indirect (type 9)
        local.get 1
        call $fn_920
        local.get 1
        i32.load8_u offset=60
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 2672
  ;; Public source: SkBlitRow::Color32(unsigned int*, int, unsigned int) | src/core/SkBlitRow_D32.cpp | match: exact
  (func $fn_2672 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 2
    i32.const 24
    i32.shr_u
    local.tee 3
    if  ;; label = @1
      local.get 3
      i32.const 255
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 2
        local.get 1
        i32.const 909792
        i32.load
        call_indirect (type 4)
        return
      end
      local.get 0
      local.get 1
      local.get 2
      i32.const 909780
      i32.load
      call_indirect (type 4)
    end)
  ;; Function 2673
  ;; Public source: SkRasterPipelineBlitter::blitMask(SkMask const&, SkIRect const&) | src/core/SkRasterPipelineBlitter.cpp | match: exact
  ;; Initial table slot: 976
  (func $fn_2673 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load8_u offset=24
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          call $fn_1809
          br 1 (;@2;)
        end
        local.get 1
        i32.load
        local.set 5
        local.get 1
        i64.load32_s offset=20
        drop
        local.get 1
        i32.load offset=16
        drop
        local.get 1
        i32.load offset=8
        drop
        local.get 0
        local.get 1
        i32.load offset=20
        local.tee 4
        local.get 3
        i32.const 4
        i32.eq
        local.tee 3
        i32.shr_u
        i32.store offset=220
        local.get 0
        local.get 5
        local.get 4
        local.get 1
        i32.load offset=8
        i32.mul
        local.get 1
        i32.load offset=4
        local.get 3
        i32.shl
        i32.add
        i32.sub
        i32.store offset=216
        local.get 1
        i32.load8_u offset=24
        local.tee 3
        i32.const 2
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.load
          local.set 3
          local.get 1
          i64.load32_s offset=20
          local.get 1
          i32.load offset=16
          local.get 1
          i32.load offset=8
          i32.sub
          i64.extend_i32_s
          i64.mul
          local.tee 9
          i32.wrap_i64
          i32.const 0
          local.get 9
          i64.const 1
          i64.sub
          i64.const 2147483647
          i64.lt_u
          select
          local.set 5
          local.get 0
          local.get 1
          i32.load offset=20
          local.tee 4
          i32.store offset=228
          local.get 0
          local.get 3
          local.get 5
          i32.add
          local.get 1
          i32.load offset=4
          local.get 4
          local.get 1
          i32.load offset=8
          i32.mul
          i32.add
          i32.sub
          i32.store offset=224
          local.get 1
          i32.load
          local.set 3
          local.get 1
          i64.load32_s offset=20
          local.get 1
          i32.load offset=16
          local.get 1
          i32.load offset=8
          i32.sub
          i64.extend_i32_s
          i64.mul
          local.tee 9
          i32.wrap_i64
          i32.const 0
          local.get 9
          i64.const 1
          i64.sub
          i64.const 2147483647
          i64.lt_u
          select
          local.set 5
          local.get 0
          local.get 1
          i32.load offset=20
          local.tee 4
          local.get 1
          i32.load8_u offset=24
          i32.const 4
          i32.eq
          local.tee 7
          i32.shr_u
          i32.store offset=236
          local.get 0
          local.get 3
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          local.get 4
          local.get 1
          i32.load offset=8
          i32.mul
          local.get 1
          i32.load offset=4
          local.get 7
          i32.shl
          i32.add
          i32.sub
          i32.store offset=232
          local.get 1
          i32.load8_u offset=24
          local.set 3
        end
        local.get 0
        i32.const 216
        i32.add
        local.set 5
        block  ;; label = @3
          local.get 3
          i32.const 1
          i32.eq
          if  ;; label = @4
            i32.const 304
            local.set 4
            local.get 0
            i32.load offset=320
            br_if 1 (;@3;)
            local.get 6
            i32.const 32
            i32.add
            local.tee 3
            local.get 0
            i32.load offset=40
            i32.store
            local.get 3
            i64.const 17179869184
            i64.store offset=48 align=4
            local.get 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            v128.store offset=4 align=4
            local.get 3
            local.get 3
            i32.const 20
            i32.add
            i32.store offset=44
            local.get 3
            local.get 0
            i32.const 44
            i32.add
            call $fn_763
            local.get 3
            local.get 0
            i32.const 20
            i32.add
            call $fn_1816
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=160
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=156
                i32.const 0
                call $fn_2489
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const 52
                local.get 5
                call $via_image_encode_to_bytes_227
                local.get 0
                i32.load offset=164
                local.tee 4
                if  ;; label = @7
                  local.get 3
                  i32.const 55
                  local.get 4
                  call $via_image_encode_to_bytes_227
                end
                local.get 3
                local.get 0
                i32.load offset=24
                local.get 0
                i32.const 208
                i32.add
                call $fn_1055
                local.get 0
                i32.load offset=28
                i32.const 3
                i32.eq
                if  ;; label = @7
                  local.get 3
                  i32.const 7
                  i32.const 0
                  call $via_image_encode_to_bytes_227
                end
                local.get 3
                local.get 0
                i32.const 100
                i32.add
                call $fn_763
                br 1 (;@5;)
              end
              local.get 3
              local.get 0
              i32.load offset=24
              local.get 0
              i32.const 208
              i32.add
              call $fn_1055
              local.get 0
              i32.load offset=28
              i32.const 3
              i32.eq
              if  ;; label = @6
                local.get 3
                i32.const 7
                i32.const 0
                call $via_image_encode_to_bytes_227
              end
              local.get 3
              local.get 0
              i32.const 100
              i32.add
              call $fn_763
              local.get 3
              i32.const 56
              local.get 5
              call $via_image_encode_to_bytes_227
              local.get 0
              i32.load offset=164
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 59
              local.get 4
              call $via_image_encode_to_bytes_227
            end
            local.get 0
            i32.load offset=28
            i32.const 3
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.const 115
              i32.const 0
              call $via_image_encode_to_bytes_227
            end
            local.get 3
            local.get 0
            i32.load offset=24
            local.get 0
            i32.const 208
            i32.add
            call $via_image_encode_to_bytes_1252
            local.get 6
            i32.const 8
            i32.add
            local.get 3
            call $fn_1815
            local.get 0
            i32.load offset=320
            local.set 4
            local.get 0
            i32.const 0
            i32.store offset=320
            block  ;; label = @5
              local.get 4
              local.get 4
              local.get 0
              i32.const 304
              i32.add
              local.tee 7
              i32.eq
              if (result i32)  ;; label = @6
                i32.const 16
              else
                local.get 4
                i32.eqz
                br_if 1 (;@5;)
                i32.const 20
              end
              local.get 4
              i32.load
              i32.add
              i32.load
              call_indirect (type 0)
            end
            block  ;; label = @5
              local.get 6
              i32.load offset=24
              local.tee 4
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 0
                i32.store offset=320
                br 1 (;@5;)
              end
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  i32.const 8
                  i32.add
                  local.tee 8
                  local.get 4
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    i32.store offset=320
                    local.get 4
                    local.get 7
                    local.get 4
                    i32.load
                    i32.load offset=12
                    call_indirect (type 2)
                    local.get 8
                    local.get 6
                    i32.load offset=24
                    local.tee 4
                    i32.ne
                    br_if 1 (;@7;)
                    i32.const 16
                    br 2 (;@6;)
                  end
                  local.get 0
                  local.get 4
                  i32.store offset=320
                  br 2 (;@5;)
                end
                local.get 4
                i32.eqz
                br_if 1 (;@5;)
                i32.const 20
              end
              local.set 7
              local.get 4
              local.get 4
              i32.load
              local.get 7
              i32.add
              i32.load
              call_indirect (type 0)
            end
            local.get 3
            i32.load8_u offset=52
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.load offset=44
              call $free_if_nonzero_208
            end
            local.get 1
            i32.load8_u offset=24
            local.set 3
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 4
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.load offset=344
                br_if 1 (;@5;)
                local.get 6
                i32.const 32
                i32.add
                local.tee 3
                local.get 0
                i32.load offset=40
                i32.store
                local.get 3
                i64.const 17179869184
                i64.store offset=48 align=4
                local.get 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=4 align=4
                local.get 3
                local.get 3
                i32.const 20
                i32.add
                i32.store offset=44
                local.get 3
                local.get 0
                i32.const 44
                i32.add
                call $fn_763
                local.get 3
                local.get 0
                i32.const 20
                i32.add
                call $fn_1816
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=160
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=156
                    i32.const 1
                    call $fn_2489
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 0
                    i32.load offset=24
                    local.get 0
                    i32.const 208
                    i32.add
                    call $fn_1055
                    local.get 0
                    i32.load offset=28
                    i32.const 3
                    i32.eq
                    if  ;; label = @9
                      local.get 3
                      i32.const 7
                      i32.const 0
                      call $via_image_encode_to_bytes_227
                    end
                    local.get 3
                    i32.const 53
                    local.get 5
                    call $via_image_encode_to_bytes_227
                    local.get 0
                    i32.load offset=164
                    local.tee 4
                    if  ;; label = @9
                      local.get 3
                      i32.const 55
                      local.get 4
                      call $via_image_encode_to_bytes_227
                    end
                    local.get 3
                    local.get 0
                    i32.const 100
                    i32.add
                    call $fn_763
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 0
                  i32.load offset=24
                  local.get 0
                  i32.const 208
                  i32.add
                  call $fn_1055
                  local.get 0
                  i32.load offset=28
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 3
                    i32.const 7
                    i32.const 0
                    call $via_image_encode_to_bytes_227
                  end
                  local.get 3
                  local.get 0
                  i32.const 100
                  i32.add
                  call $fn_763
                  local.get 3
                  i32.const 57
                  local.get 5
                  call $via_image_encode_to_bytes_227
                  local.get 0
                  i32.load offset=164
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 59
                  local.get 4
                  call $via_image_encode_to_bytes_227
                end
                local.get 0
                i32.load offset=28
                i32.const 3
                i32.eq
                if  ;; label = @7
                  local.get 3
                  i32.const 115
                  i32.const 0
                  call $via_image_encode_to_bytes_227
                end
                local.get 3
                local.get 0
                i32.load offset=24
                local.get 0
                i32.const 208
                i32.add
                call $via_image_encode_to_bytes_1252
                local.get 6
                i32.const 8
                i32.add
                local.get 3
                call $fn_1815
                local.get 0
                i32.load offset=344
                local.set 4
                local.get 0
                i32.const 0
                i32.store offset=344
                block  ;; label = @7
                  local.get 4
                  local.get 4
                  local.get 0
                  i32.const 328
                  i32.add
                  local.tee 7
                  i32.eq
                  if (result i32)  ;; label = @8
                    i32.const 16
                  else
                    local.get 4
                    i32.eqz
                    br_if 1 (;@7;)
                    i32.const 20
                  end
                  local.get 4
                  i32.load
                  i32.add
                  i32.load
                  call_indirect (type 0)
                end
                block  ;; label = @7
                  local.get 6
                  i32.load offset=24
                  local.tee 4
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.const 0
                    i32.store offset=344
                    br 1 (;@7;)
                  end
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      i32.const 8
                      i32.add
                      local.tee 8
                      local.get 4
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        local.get 7
                        i32.store offset=344
                        local.get 4
                        local.get 7
                        local.get 4
                        i32.load
                        i32.load offset=12
                        call_indirect (type 2)
                        local.get 8
                        local.get 6
                        i32.load offset=24
                        local.tee 4
                        i32.ne
                        br_if 1 (;@9;)
                        i32.const 16
                        br 2 (;@8;)
                      end
                      local.get 0
                      local.get 4
                      i32.store offset=344
                      br 2 (;@7;)
                    end
                    local.get 4
                    i32.eqz
                    br_if 1 (;@7;)
                    i32.const 20
                  end
                  local.set 7
                  local.get 4
                  local.get 4
                  i32.load
                  local.get 7
                  i32.add
                  i32.load
                  call_indirect (type 0)
                end
                local.get 3
                i32.load8_u offset=52
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 3
                  i32.load offset=44
                  call $free_if_nonzero_208
                end
                local.get 1
                i32.load8_u offset=24
                local.set 3
              end
              local.get 3
              i32.const 2
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.load offset=368
                br_if 2 (;@4;)
                local.get 6
                i32.const 32
                i32.add
                local.tee 3
                local.get 0
                i32.load offset=40
                i32.store
                local.get 3
                i64.const 17179869184
                i64.store offset=48 align=4
                local.get 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=4 align=4
                local.get 3
                local.get 3
                i32.const 20
                i32.add
                i32.store offset=44
                local.get 3
                local.get 0
                i32.const 44
                i32.add
                call $fn_763
                local.get 3
                i32.const 98
                local.get 0
                i32.const 224
                i32.add
                call $via_image_encode_to_bytes_227
                local.get 3
                local.get 0
                i32.const 20
                i32.add
                call $fn_1816
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load8_u offset=160
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load offset=156
                    i32.const 0
                    call $fn_2489
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.const 52
                    local.get 5
                    call $via_image_encode_to_bytes_227
                    local.get 0
                    i32.load offset=164
                    local.tee 5
                    if  ;; label = @9
                      local.get 3
                      i32.const 55
                      local.get 5
                      call $via_image_encode_to_bytes_227
                    end
                    local.get 3
                    local.get 0
                    i32.load offset=24
                    local.get 0
                    i32.const 208
                    i32.add
                    call $fn_1055
                    local.get 0
                    i32.load offset=28
                    i32.const 3
                    i32.eq
                    if  ;; label = @9
                      local.get 3
                      i32.const 7
                      i32.const 0
                      call $via_image_encode_to_bytes_227
                    end
                    local.get 3
                    local.get 0
                    i32.const 100
                    i32.add
                    call $fn_763
                    br 1 (;@7;)
                  end
                  local.get 3
                  local.get 0
                  i32.load offset=24
                  local.get 0
                  i32.const 208
                  i32.add
                  call $fn_1055
                  local.get 0
                  i32.load offset=28
                  i32.const 3
                  i32.eq
                  if  ;; label = @8
                    local.get 3
                    i32.const 7
                    i32.const 0
                    call $via_image_encode_to_bytes_227
                  end
                  local.get 3
                  local.get 0
                  i32.const 100
                  i32.add
                  call $fn_763
                  local.get 3
                  i32.const 56
                  local.get 5
                  call $via_image_encode_to_bytes_227
                  local.get 0
                  i32.load offset=164
                  local.tee 5
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 59
                  local.get 5
                  call $via_image_encode_to_bytes_227
                end
                local.get 0
                i32.load offset=28
                i32.const 3
                i32.eq
                if  ;; label = @7
                  local.get 3
                  i32.const 115
                  i32.const 0
                  call $via_image_encode_to_bytes_227
                end
                local.get 3
                local.get 0
                i32.load offset=24
                local.get 0
                i32.const 208
                i32.add
                call $via_image_encode_to_bytes_1252
                local.get 6
                i32.const 8
                i32.add
                local.get 3
                call $fn_1815
                local.get 0
                i32.load offset=368
                local.set 5
                local.get 0
                i32.const 0
                i32.store offset=368
                block  ;; label = @7
                  local.get 5
                  local.get 5
                  local.get 0
                  i32.const 352
                  i32.add
                  local.tee 4
                  i32.eq
                  if (result i32)  ;; label = @8
                    i32.const 16
                  else
                    local.get 5
                    i32.eqz
                    br_if 1 (;@7;)
                    i32.const 20
                  end
                  local.get 5
                  i32.load
                  i32.add
                  i32.load
                  call_indirect (type 0)
                end
                block  ;; label = @7
                  local.get 6
                  i32.load offset=24
                  local.tee 5
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.const 0
                    i32.store offset=368
                    br 1 (;@7;)
                  end
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      local.get 6
                      i32.const 8
                      i32.add
                      local.tee 7
                      local.get 5
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        local.get 4
                        i32.store offset=368
                        local.get 5
                        local.get 4
                        local.get 5
                        i32.load
                        i32.load offset=12
                        call_indirect (type 2)
                        local.get 7
                        local.get 6
                        i32.load offset=24
                        local.tee 5
                        i32.ne
                        br_if 1 (;@9;)
                        i32.const 16
                        br 2 (;@8;)
                      end
                      local.get 0
                      local.get 5
                      i32.store offset=368
                      br 2 (;@7;)
                    end
                    local.get 5
                    i32.eqz
                    br_if 1 (;@7;)
                    i32.const 20
                  end
                  local.set 4
                  local.get 5
                  local.get 5
                  i32.load
                  local.get 4
                  i32.add
                  i32.load
                  call_indirect (type 0)
                end
                local.get 3
                i32.load8_u offset=52
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 3
                  i32.load offset=44
                  call $free_if_nonzero_208
                end
                local.get 1
                i32.load8_u offset=24
                local.set 3
              end
              i32.const 304
              local.set 4
              local.get 3
              i32.const 1
              i32.sub
              br_table 2 (;@3;) 1 (;@4;) 3 (;@2;) 0 (;@5;) 3 (;@2;)
            end
            i32.const 328
            local.set 4
            br 1 (;@3;)
          end
          i32.const 352
          local.set 4
        end
        local.get 2
        i32.load offset=12
        local.set 3
        local.get 2
        i32.load offset=8
        local.set 5
        local.get 2
        i32.load offset=4
        local.set 1
        local.get 6
        local.get 2
        i32.load
        local.tee 2
        i32.store offset=32
        local.get 6
        local.get 1
        i32.store offset=8
        local.get 6
        local.get 5
        local.get 2
        i32.sub
        i32.store offset=92
        local.get 6
        local.get 3
        local.get 1
        i32.sub
        i32.store offset=88
        local.get 0
        local.get 4
        i32.add
        i32.load offset=16
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 6
        i32.const 32
        i32.add
        local.get 6
        i32.const 8
        i32.add
        local.get 6
        i32.const 92
        i32.add
        local.get 6
        i32.const 88
        i32.add
        local.get 0
        i32.load
        i32.load offset=24
        call_indirect (type 9)
      end
      local.get 6
      i32.const 96
      i32.add
      global.set 0
      return
    end
    call $fn_237
    unreachable)
  ;; Function 2674
  ;; Public source: SkMask::getAddr(int, int) const | src/core/SkMask.cpp | match: exact
  (func $fn_2674 (type 5) (param i32 i32 i32) (result i32)
    local.get 0
    i32.load
    local.get 0
    i32.load offset=20
    local.get 2
    local.get 0
    i32.load offset=8
    i32.sub
    i32.mul
    i32.add
    local.get 1
    local.get 0
    i32.load offset=4
    i32.sub
    local.get 0
    i32.load8_u offset=24
    i32.const 2
    i32.shl
    i32.const 131328
    i32.add
    i32.load
    i32.shl
    i32.add)
  ;; Function 2675
  ;; Public source: SkMask::computeTotalImageSize() const | src/core/SkMask.cpp | match: exact
  (func $fn_2675 (type 1) (param i32) (result i32)
    (local i64 i32)
    local.get 0
    i64.load32_s offset=20
    local.get 0
    i32.load offset=16
    local.get 0
    i32.load offset=8
    i32.sub
    i64.extend_i32_s
    i64.mul
    local.tee 1
    i32.wrap_i64
    i32.const 0
    local.get 1
    i64.const 1
    i64.sub
    i64.const 2147483647
    i64.lt_u
    select
    local.set 2
    local.get 0
    i32.load8_u offset=24
    i32.const 2
    i32.eq
    if (result i32)  ;; label = @1
      local.get 2
      i64.extend_i32_s
      i64.const 3
      i64.mul
      local.tee 1
      i32.wrap_i64
      i32.const 0
      local.get 1
      i64.const 1
      i64.sub
      i64.const 2147483647
      i64.lt_u
      select
    else
      local.get 2
    end)
  ;; Function 2676
  ;; Public source: SkStrAppendS32(char*, int) | src/core/SkString.cpp | match: exact
  (func $fn_2676 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 45
      i32.store8
      i32.const 0
      local.get 1
      i32.sub
      local.set 1
      local.get 0
      i32.const 1
      i32.add
      local.set 0
    end
    global.get 0
    local.tee 3
    local.set 2
    loop  ;; label = @1
      local.get 2
      i32.const 1
      i32.sub
      local.tee 2
      local.get 1
      local.get 1
      i32.const 10
      i32.div_u
      local.tee 4
      i32.const 10
      i32.mul
      i32.sub
      i32.const 48
      i32.or
      i32.store8
      local.get 1
      i32.const 9
      i32.gt_u
      local.get 4
      local.set 1
      br_if 0 (;@1;)
    end
    local.get 3
    local.get 2
    i32.sub
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 2
      local.get 1
      memory.copy
    end
    local.get 0
    local.get 1
    i32.add)
  ;; Function 2677
  ;; Public source: SkScaleToSides::AdjustRadii(double, float*, float*, float, float) | src/core/SkRRect.cpp | match: exact
  (func $fn_2677 (type 197) (param f64 i32 i32 f32 f32)
    (local f32 f32 f32 f64 i32 i32)
    local.get 4
    local.get 3
    f32.sub
    local.tee 7
    f64.promote_f32
    local.set 8
    block  ;; label = @1
      local.get 0
      f64.const 0x1p+0 (;=1;)
      f64.lt
      i32.eqz
      if  ;; label = @2
        local.get 2
        f32.load
        local.set 5
        br 1 (;@1;)
      end
      local.get 1
      local.get 0
      local.get 1
      f32.load
      f64.promote_f32
      f64.mul
      f32.demote_f64
      f32.store
      local.get 2
      local.get 0
      local.get 2
      f32.load
      f64.promote_f32
      f64.mul
      f32.demote_f64
      local.tee 5
      f32.store
    end
    local.get 3
    local.get 4
    local.get 5
    f32.sub
    f32.gt
    if  ;; label = @1
      local.get 2
      local.get 7
      f32.const 0x0p+0 (;=0;)
      call $fn_2147
      local.tee 5
      f32.store
    end
    local.get 4
    local.get 3
    local.get 1
    f32.load
    local.tee 6
    f32.add
    f32.lt
    if  ;; label = @1
      local.get 1
      local.get 7
      f32.const 0x0p+0 (;=0;)
      call $fn_2147
      local.tee 6
      f32.store
      local.get 2
      f32.load
      local.set 5
    end
    local.get 8
    local.get 4
    f64.promote_f32
    local.get 3
    f64.promote_f32
    f64.sub
    local.tee 0
    local.get 0
    local.get 8
    f64.gt
    select
    local.tee 0
    local.get 6
    local.get 5
    f32.add
    f64.promote_f32
    f64.lt
    if  ;; label = @1
      local.get 1
      local.get 2
      local.get 5
      local.get 6
      f32.lt
      local.tee 9
      select
      block  ;; label = @2
        local.get 0
        local.get 2
        local.get 1
        local.get 9
        select
        f32.load
        local.tee 4
        f64.promote_f32
        f64.sub
        f32.demote_f64
        local.tee 3
        f32.const 0x0p+0 (;=0;)
        f32.gt
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 4
        local.get 3
        f32.add
        f64.promote_f32
        f64.lt
        i32.eqz
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 3
          f32.const 0x0p+0 (;=0;)
          call $fn_2147
          local.tee 3
          f32.const 0x0p+0 (;=0;)
          f32.gt
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          local.get 4
          local.get 3
          f32.add
          f64.promote_f32
          f64.lt
          br_if 0 (;@3;)
        end
      end
      local.get 3
      f32.store
    end)
  ;; Function 2678
  ;; Public source: SkRecorder::~SkRecorder() | src/core/SkRecorder.cpp | match: likely
  ;; Direct call path from pencil_make_webgl_gr_context
  ;; Initial table slot: 933
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_2678 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 912944
    i32.store
    local.get 0
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=4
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
          i32.load offset=8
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
    i32.load8_u offset=12
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=4
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 2679
  (func $fn_2679 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=184
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.tee 6
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 28
      i32.add
      local.set 8
      local.get 0
      i32.load offset=36
      local.set 7
      i32.const 1
      local.get 5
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
      local.get 6
      i32.const 1
      i32.sub
      i32.and
      local.set 2
      loop  ;; label = @2
        local.get 7
        local.get 2
        i32.const 20
        i32.mul
        i32.add
        local.tee 4
        i32.load
        local.tee 10
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 9
          local.get 10
          i32.eq
          if  ;; label = @4
            local.get 4
            i32.load offset=4
            local.get 5
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 2
          local.get 6
          i32.const 0
          local.get 2
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 2
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 6
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      block  ;; label = @2
        local.get 4
        i32.load offset=12
        local.tee 3
        local.get 4
        i32.load offset=8
        local.tee 2
        i32.sub
        i32.const 4
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.get 1
        i32.ne
        br_if 0 (;@2;)
        local.get 8
        local.get 5
        call $fn_5883
        br 1 (;@1;)
      end
      local.get 2
      local.get 3
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        local.get 2
        i32.load
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 2
          i32.const 4
          i32.add
          local.tee 6
          i32.sub
          local.set 5
          block  ;; label = @4
            local.get 3
            local.get 6
            i32.eq
            br_if 0 (;@4;)
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 6
            local.get 5
            memory.copy
          end
          local.get 4
          local.get 2
          local.get 5
          i32.add
          i32.store offset=12
          br 2 (;@1;)
        end
        local.get 2
        i32.const 4
        i32.add
        local.tee 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 1
    i32.load offset=88
    local.tee 2
    if (result i32)  ;; label = @1
      local.get 2
      local.get 2
      i32.load
      i32.load offset=16
      call_indirect (type 1)
    else
      i32.const 0
    end
    local.set 2
    local.get 0
    local.get 0
    i32.load offset=44
    local.get 2
    i32.sub
    i32.store offset=44
    local.get 1
    i32.load offset=192
    local.set 2
    block  ;; label = @1
      local.get 1
      i32.load offset=188
      local.tee 3
      if  ;; label = @2
        local.get 3
        local.get 2
        i32.store offset=192
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.store offset=20
    end
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 3
        i32.store offset=188
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.store offset=24
    end
    local.get 1
    i64.const 0
    i64.store offset=188 align=4
    local.get 1
    i32.const 88
    i32.const 0
    call $fn_250
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 8
      i32.add
      local.set 9
      i32.const 1
      local.get 2
      local.get 2
      i32.const 1
      i32.le_u
      select
      local.tee 5
      local.get 4
      i32.const 1
      i32.sub
      i32.and
      local.set 2
      local.get 0
      i32.load offset=16
      local.set 8
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 8
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.tee 6
        i32.load
        local.tee 7
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 5
          local.get 7
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 6
          i32.load offset=4
          i32.const 88
          call $fn_219
          br_if 0 (;@3;)
          local.get 9
          local.get 9
          i32.load
          i32.const 1
          i32.sub
          i32.store
          local.get 8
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
          local.tee 3
          i32.const 3
          i32.shl
          i32.add
          local.set 7
          loop  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.load
              local.tee 10
              if  ;; label = @6
                local.get 2
                local.set 5
                local.get 4
                i32.const 1
                i32.sub
                local.set 11
                local.get 3
                local.set 2
                loop  ;; label = @7
                  local.get 5
                  local.get 10
                  local.get 11
                  i32.and
                  local.tee 3
                  i32.gt_s
                  local.get 2
                  local.get 3
                  i32.le_s
                  local.tee 12
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    local.get 5
                    i32.le_s
                    br_if 3 (;@5;)
                    local.get 3
                    local.get 5
                    i32.lt_s
                    local.get 12
                    i32.or
                    i32.eqz
                    br_if 3 (;@5;)
                  end
                  local.get 8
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
                  local.tee 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 7
                  i32.load
                  local.tee 10
                  br_if 0 (;@7;)
                end
              end
              local.get 6
              i32.load
              if  ;; label = @6
                local.get 6
                i32.const 0
                i32.store
              end
              local.get 4
              i32.const 5
              i32.lt_s
              br_if 4 (;@1;)
              local.get 9
              i32.load
              i32.const 2
              i32.shl
              local.get 4
              i32.gt_s
              br_if 4 (;@1;)
              local.get 9
              local.get 4
              i32.const 1
              i32.shr_u
              call $fn_5886
              br 4 (;@1;)
            end
            local.get 2
            local.get 5
            i32.ne
            if  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.load
                if  ;; label = @7
                  local.get 6
                  local.get 7
                  i32.load offset=4
                  i32.store offset=4
                  local.get 0
                  i32.load offset=16
                  local.set 8
                  br 1 (;@6;)
                end
                local.get 6
                local.get 7
                i32.load offset=4
                i32.store offset=4
              end
              local.get 6
              local.get 10
              i32.store
              local.get 0
              i32.load offset=12
              local.set 4
            end
            local.get 8
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.set 6
            local.get 8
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
            local.tee 3
            i32.const 3
            i32.shl
            i32.add
            local.set 7
            br 0 (;@4;)
          end
          unreachable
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
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=164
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
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=88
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
      i32.load offset=8
      call_indirect (type 0)
    end
    local.get 1
    call $free)
  ;; Function 2680
  ;; Public source: SkM44::normalizePerspective() | src/core/SkM44.cpp | match: exact
  (func $fn_2680 (type 0) (param i32)
    (local f32 f32 f32 f32)
    block  ;; label = @1
      local.get 0
      f32.load offset=60
      local.tee 1
      f32.const 0x1p+0 (;=1;)
      f32.eq
      br_if 0 (;@1;)
      local.get 1
      f32.const 0x0p+0 (;=0;)
      f32.eq
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=12
      local.tee 2
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=28
      local.tee 3
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=44
      local.tee 4
      f32.const 0x0p+0 (;=0;)
      f32.ne
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      f32.const 0x1p+0 (;=1;)
      local.get 1
      f32.div
      local.tee 1
      f32.mul
      f32.store offset=12
      local.get 0
      local.get 1
      local.get 0
      f32.load offset=8
      f32.mul
      f32.store offset=8
      local.get 0
      local.get 1
      local.get 0
      f32.load offset=4
      f32.mul
      f32.store offset=4
      local.get 0
      local.get 1
      local.get 0
      f32.load
      f32.mul
      f32.store
      local.get 0
      local.get 1
      local.get 0
      f32.load offset=16
      f32.mul
      f32.store offset=16
      local.get 0
      local.get 1
      local.get 0
      f32.load offset=20
      f32.mul
      f32.store offset=20
      local.get 0
      local.get 1
      local.get 0
      f32.load offset=24
      f32.mul
      f32.store offset=24
      local.get 0
      local.get 1
      local.get 3
      f32.mul
      f32.store offset=28
      local.get 0
      local.get 1
      local.get 4
      f32.mul
      f32.store offset=44
      local.get 0
      local.get 1
      local.get 0
      f32.load offset=40
      f32.mul
      f32.store offset=40
      local.get 0
      local.get 1
      local.get 0
      f32.load offset=36
      f32.mul
      f32.store offset=36
      local.get 0
      local.get 1
      local.get 0
      f32.load offset=32
      f32.mul
      f32.store offset=32
      local.get 0
      f32.load offset=48
      local.set 2
      local.get 0
      f32.load offset=52
      local.set 3
      local.get 0
      f32.load offset=56
      local.set 4
      local.get 0
      i32.const 1065353216
      i32.store offset=60
      local.get 0
      local.get 1
      local.get 4
      f32.mul
      f32.store offset=56
      local.get 0
      local.get 1
      local.get 3
      f32.mul
      f32.store offset=52
      local.get 0
      local.get 1
      local.get 2
      f32.mul
      f32.store offset=48
    end)
  ;; Function 2681
  ;; Initial table slot: 889, 3251, 3305, 3319
  (func $fn_2681 (type 1) (param i32) (result i32)
    (local i32)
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
  ;; Function 2682
  ;; Public source: SkCoordClampShader::isOpaque() const | src/shaders/SkCoordClampShader.cpp | match: exact
  ;; Initial table slot: 884, 894, 3057, 3256
  (func $fn_2682 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=8
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=28
    call_indirect (type 1))
  ;; Function 2683
  (func $fn_2683 (type 5) (param i32 i32 i32) (result i32)
    (local f32 f32 f32 f32 f32 v128 v128 i64 i32 i32 i32)
    local.get 0
    i32.load offset=16
    local.set 11
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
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
                                                          local.get 0
                                                          i32.load offset=12
                                                          local.tee 13
                                                          i32.const 1
                                                          i32.sub
                                                          br_table 2 (;@25;) 6 (;@21;) 7 (;@20;) 15 (;@12;) 12 (;@15;) 13 (;@14;) 19 (;@8;) 19 (;@8;) 17 (;@10;) 18 (;@9;) 25 (;@2;) 25 (;@2;) 20 (;@7;) 0 (;@27;) 23 (;@4;) 23 (;@4;) 22 (;@5;) 24 (;@3;) 8 (;@19;) 4 (;@23;) 5 (;@22;) 11 (;@16;) 3 (;@24;) 9 (;@18;) 10 (;@17;) 21 (;@6;) 16 (;@11;) 1 (;@26;) 14 (;@13;) 25 (;@2;)
                                                        end
                                                        local.get 0
                                                        i32.load
                                                        local.get 0
                                                        i32.load offset=4
                                                        local.get 2
                                                        i32.mul
                                                        i32.add
                                                        local.get 1
                                                        i32.add
                                                        i32.load8_u
                                                        i32.const 65793
                                                        i32.mul
                                                        i32.const -16777216
                                                        i32.or
                                                        return
                                                      end
                                                      local.get 0
                                                      i32.load
                                                      local.get 0
                                                      i32.load offset=4
                                                      local.get 2
                                                      i32.mul
                                                      i32.add
                                                      local.get 1
                                                      i32.add
                                                      i32.load8_u
                                                      i32.const 16
                                                      i32.shl
                                                      i32.const -16777216
                                                      i32.or
                                                      return
                                                    end
                                                    local.get 0
                                                    i32.load
                                                    local.get 0
                                                    i32.load offset=4
                                                    local.get 2
                                                    i32.mul
                                                    i32.add
                                                    local.get 1
                                                    i32.add
                                                    i32.load8_u
                                                    i32.const 24
                                                    i32.shl
                                                    return
                                                  end
                                                  local.get 0
                                                  i32.load
                                                  local.get 0
                                                  i32.load offset=4
                                                  local.get 2
                                                  i32.mul
                                                  i32.add
                                                  local.get 1
                                                  i32.const 1
                                                  i32.shl
                                                  i32.add
                                                  i32.load16_u
                                                  f32.convert_i32_u
                                                  f32.const 0x1.fe01fep-9 (;=0.00389105;)
                                                  f32.mul
                                                  i32.trunc_sat_f32_u
                                                  i32.const 24
                                                  i32.shl
                                                  return
                                                end
                                                local.get 0
                                                i32.load
                                                local.get 0
                                                i32.load offset=4
                                                local.get 2
                                                i32.mul
                                                i32.add
                                                local.get 1
                                                i32.const 1
                                                i32.shl
                                                i32.add
                                                i32.load16_u
                                                call $fn_1017
                                                f32.const 0x1.fep+7 (;=255;)
                                                f32.mul
                                                i32.trunc_sat_f32_u
                                                i32.const 24
                                                i32.shl
                                                return
                                              end
                                              local.get 0
                                              i32.load
                                              local.get 0
                                              i32.load offset=4
                                              local.get 2
                                              i32.mul
                                              i32.add
                                              local.get 1
                                              i32.const 1
                                              i32.shl
                                              i32.add
                                              i32.load16_u
                                              call $fn_1017
                                              f32.const 0x1.fep+7 (;=255;)
                                              f32.mul
                                              i32.trunc_sat_f32_u
                                              i32.const 16
                                              i32.shl
                                              i32.const -16777216
                                              i32.or
                                              return
                                            end
                                            local.get 0
                                            i32.load
                                            local.get 0
                                            i32.load offset=4
                                            local.get 2
                                            i32.mul
                                            i32.add
                                            local.get 1
                                            i32.const 1
                                            i32.shl
                                            i32.add
                                            i32.load16_u
                                            local.tee 0
                                            i32.const 8
                                            i32.shr_u
                                            i32.const 248
                                            i32.and
                                            local.get 0
                                            i32.const 13
                                            i32.shr_u
                                            i32.or
                                            i32.const 16
                                            i32.shl
                                            local.get 0
                                            i32.const 5
                                            i32.shl
                                            i32.const 64512
                                            i32.and
                                            local.get 0
                                            i32.const 1
                                            i32.shr_u
                                            i32.const 768
                                            i32.and
                                            i32.or
                                            i32.or
                                            local.get 0
                                            i32.const 31
                                            i32.and
                                            local.tee 0
                                            i32.const 3
                                            i32.shl
                                            local.get 0
                                            i32.const 2
                                            i32.shr_u
                                            i32.or
                                            i32.or
                                            i32.const -16777216
                                            i32.or
                                            return
                                          end
                                          local.get 0
                                          i32.load
                                          local.get 0
                                          i32.load offset=4
                                          local.get 2
                                          i32.mul
                                          i32.add
                                          local.get 1
                                          i32.const 1
                                          i32.shl
                                          i32.add
                                          i32.load16_u
                                          local.tee 0
                                          i32.const 3840
                                          i32.and
                                          local.get 0
                                          i32.const 12
                                          i32.shr_u
                                          i32.or
                                          local.get 0
                                          i32.const 24
                                          i32.shl
                                          i32.const 251658240
                                          i32.and
                                          i32.or
                                          local.get 0
                                          i32.const 12
                                          i32.shl
                                          i32.const 983040
                                          i32.and
                                          i32.or
                                          local.tee 1
                                          i32.const 17
                                          i32.mul
                                          local.set 0
                                          local.get 11
                                          i32.const 2
                                          i32.eq
                                          if  ;; label = @20
                                            local.get 0
                                            call $fn_2132
                                            return
                                          end
                                          local.get 0
                                          i32.const 16
                                          i32.shr_u
                                          i32.const 255
                                          i32.and
                                          local.get 1
                                          i32.const 1114112
                                          i32.mul
                                          i32.const 16711680
                                          i32.and
                                          local.get 0
                                          i32.const -16711936
                                          i32.and
                                          i32.or
                                          i32.or
                                          return
                                        end
                                        local.get 0
                                        i32.load
                                        local.get 0
                                        i32.load offset=4
                                        local.get 2
                                        i32.mul
                                        i32.add
                                        local.get 1
                                        i32.const 1
                                        i32.shl
                                        i32.add
                                        i32.load16_u
                                        local.tee 0
                                        i32.const 16
                                        i32.shl
                                        local.get 0
                                        i32.const 65280
                                        i32.and
                                        i32.or
                                        i32.const -16777216
                                        i32.or
                                        return
                                      end
                                      local.get 0
                                      i32.load
                                      local.get 0
                                      i32.load offset=4
                                      local.get 2
                                      i32.mul
                                      i32.add
                                      local.get 1
                                      i32.const 1
                                      i32.shl
                                      i32.add
                                      i32.load16_u
                                      f32.convert_i32_u
                                      f32.const 0x1.fe01fep-9 (;=0.00389105;)
                                      f32.mul
                                      i32.trunc_sat_f32_u
                                      i32.const 16
                                      i32.shl
                                      i32.const -16777216
                                      i32.or
                                      return
                                    end
                                    local.get 0
                                    i32.load
                                    local.get 0
                                    i32.load offset=4
                                    local.get 2
                                    i32.mul
                                    i32.add
                                    local.get 1
                                    i32.const 2
                                    i32.shl
                                    i32.add
                                    i32.load
                                    local.tee 0
                                    i32.const 65535
                                    i32.and
                                    f32.convert_i32_u
                                    f32.const 0x1.fe01fep-9 (;=0.00389105;)
                                    f32.mul
                                    i32.trunc_sat_f32_u
                                    i32.const 16
                                    i32.shl
                                    local.get 0
                                    i32.const 16
                                    i32.shr_u
                                    f32.convert_i32_u
                                    f32.const 0x1.fe01fep-9 (;=0.00389105;)
                                    f32.mul
                                    i32.trunc_sat_f32_u
                                    i32.const 8
                                    i32.shl
                                    i32.or
                                    i32.const -16777216
                                    i32.or
                                    return
                                  end
                                  local.get 0
                                  i32.load
                                  local.get 0
                                  i32.load offset=4
                                  local.get 2
                                  i32.mul
                                  i32.add
                                  local.get 1
                                  i32.const 2
                                  i32.shl
                                  i32.add
                                  i32.load
                                  local.tee 0
                                  i32.const 65535
                                  i32.and
                                  call $fn_1017
                                  local.set 3
                                  local.get 0
                                  i32.const 16
                                  i32.shr_u
                                  call $fn_1017
                                  f32.const 0x1.fep+7 (;=255;)
                                  f32.mul
                                  i32.trunc_sat_f32_u
                                  i32.const 8
                                  i32.shl
                                  local.get 3
                                  f32.const 0x1.fep+7 (;=255;)
                                  f32.mul
                                  i32.trunc_sat_f32_u
                                  i32.const 16
                                  i32.shl
                                  i32.or
                                  i32.const -16777216
                                  i32.or
                                  return
                                end
                                local.get 0
                                i32.load
                                local.get 0
                                i32.load offset=4
                                local.get 2
                                i32.mul
                                i32.add
                                local.get 1
                                i32.const 2
                                i32.shl
                                i32.add
                                i32.load
                                local.tee 0
                                i32.const -16777216
                                i32.or
                                local.set 1
                                local.get 11
                                i32.const 2
                                i32.eq
                                if  ;; label = @15
                                  local.get 1
                                  call $fn_2132
                                  return
                                end
                                local.get 0
                                i32.const 16
                                i32.shr_u
                                i32.const 255
                                i32.and
                                local.get 1
                                i32.const -16711936
                                i32.and
                                local.get 0
                                i32.const 16
                                i32.shl
                                i32.or
                                i32.or
                                return
                              end
                              local.get 0
                              i32.load
                              local.get 0
                              i32.load offset=4
                              local.get 2
                              i32.mul
                              i32.add
                              local.get 1
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.load
                              local.tee 0
                              i32.const -16711936
                              i32.and
                              local.set 1
                              local.get 0
                              i32.const 16
                              i32.shr_u
                              i32.const 255
                              i32.and
                              local.set 2
                              local.get 11
                              i32.const 2
                              i32.eq
                              if  ;; label = @14
                                local.get 1
                                local.get 0
                                i32.const 16
                                i32.shl
                                i32.const 16711680
                                i32.and
                                i32.or
                                local.get 2
                                i32.or
                                call $fn_2132
                                return
                              end
                              br 12 (;@1;)
                            end
                            local.get 0
                            i32.load
                            local.get 0
                            i32.load offset=4
                            local.get 2
                            i32.mul
                            i32.add
                            local.get 1
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.load
                            local.tee 0
                            i32.const 65280
                            i32.and
                            i32.const -16777216
                            i32.or
                            local.set 1
                            local.get 0
                            i32.const 16
                            i32.shr_u
                            i32.const 255
                            i32.and
                            local.set 2
                            local.get 11
                            i32.const 2
                            i32.eq
                            if  ;; label = @13
                              local.get 2
                              local.get 0
                              i32.const 16
                              i32.shl
                              i32.or
                              local.get 1
                              i32.or
                              call $fn_2132
                              return
                            end
                            br 11 (;@1;)
                          end
                          local.get 0
                          i32.load
                          local.get 0
                          i32.load offset=4
                          local.get 2
                          i32.mul
                          i32.add
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.set 0
                          local.get 11
                          i32.const 2
                          i32.eq
                          if  ;; label = @12
                            local.get 0
                            call $fn_2132
                            return
                          end
                          local.get 0
                          i32.const 16
                          i32.shr_u
                          i32.const 255
                          i32.and
                          local.get 0
                          i32.const 16
                          i32.shl
                          i32.const 16711680
                          i32.and
                          local.get 0
                          i32.const -16711936
                          i32.and
                          i32.or
                          i32.or
                          return
                        end
                        local.get 0
                        i32.load
                        local.get 0
                        i32.load offset=4
                        local.get 2
                        i32.mul
                        i32.add
                        local.get 1
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.tee 0
                        i32.const 16
                        i32.shr_u
                        i32.const 255
                        i32.and
                        f32.convert_i32_u
                        local.get 0
                        i32.const 8
                        i32.shr_u
                        i32.const 255
                        i32.and
                        f32.convert_i32_u
                        f32.const 0x1.010102p-8 (;=0.00392157;)
                        f32.mul
                        local.set 5
                        block (result f32)  ;; label = @11
                          local.get 0
                          i32.const 255
                          i32.and
                          f32.convert_i32_u
                          f32.const 0x1.010102p-8 (;=0.00392157;)
                          f32.mul
                          local.tee 3
                          f32.const 0x1.4b5dccp-5 (;=0.04045;)
                          f32.le
                          if  ;; label = @12
                            local.get 3
                            f32.const 0x1.3d0722p-4 (;=0.0773994;)
                            f32.mul
                            br 1 (;@11;)
                          end
                          local.get 3
                          f32.const 0x1.e54edep-1 (;=0.947867;)
                          f32.mul
                          f32.const 0x1.ab1234p-5 (;=0.0521327;)
                          f32.add
                          f32.const 0x1.333334p+1 (;=2.4;)
                          call $fn_1148
                        end
                        local.set 3
                        local.get 0
                        i32.const 24
                        i32.shr_u
                        local.set 0
                        f32.const 0x1.010102p-8 (;=0.00392157;)
                        f32.mul
                        local.set 4
                        local.get 5
                        f32.const 0x1.4b5dccp-5 (;=0.04045;)
                        f32.le
                        if (result f32)  ;; label = @11
                          local.get 5
                          f32.const 0x1.3d0722p-4 (;=0.0773994;)
                          f32.mul
                        else
                          local.get 5
                          f32.const 0x1.e54edep-1 (;=0.947867;)
                          f32.mul
                          f32.const 0x1.ab1234p-5 (;=0.0521327;)
                          f32.add
                          f32.const 0x1.333334p+1 (;=2.4;)
                          call $fn_1148
                        end
                        local.set 5
                        local.get 0
                        f32.convert_i32_u
                        local.get 4
                        f32.const 0x1.4b5dccp-5 (;=0.04045;)
                        f32.le
                        if (result f32)  ;; label = @11
                          local.get 4
                          f32.const 0x1.3d0722p-4 (;=0.0773994;)
                          f32.mul
                        else
                          local.get 4
                          f32.const 0x1.e54edep-1 (;=0.947867;)
                          f32.mul
                          f32.const 0x1.ab1234p-5 (;=0.0521327;)
                          f32.add
                          f32.const 0x1.333334p+1 (;=2.4;)
                          call $fn_1148
                        end
                        local.set 4
                        f32.const 0x1.010102p-8 (;=0.00392157;)
                        f32.mul
                        local.set 6
                        block  ;; label = @11
                          local.get 11
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 6
                          f32.const 0x0p+0 (;=0;)
                          f32.eq
                          br_if 0 (;@11;)
                          f32.const 0x1p+0 (;=1;)
                          local.get 4
                          local.get 6
                          f32.div
                          local.tee 4
                          local.get 4
                          f32.const 0x1p+0 (;=1;)
                          f32.gt
                          select
                          local.tee 4
                          f32.const 0x0p+0 (;=0;)
                          local.get 4
                          f32.const 0x0p+0 (;=0;)
                          f32.gt
                          select
                          local.set 4
                          f32.const 0x1p+0 (;=1;)
                          local.get 5
                          local.get 6
                          f32.div
                          local.tee 5
                          local.get 5
                          f32.const 0x1p+0 (;=1;)
                          f32.gt
                          select
                          local.tee 5
                          f32.const 0x0p+0 (;=0;)
                          local.get 5
                          f32.const 0x0p+0 (;=0;)
                          f32.gt
                          select
                          local.set 5
                          f32.const 0x1p+0 (;=1;)
                          local.get 3
                          local.get 6
                          f32.div
                          local.tee 3
                          local.get 3
                          f32.const 0x1p+0 (;=1;)
                          f32.gt
                          select
                          local.tee 3
                          f32.const 0x0p+0 (;=0;)
                          local.get 3
                          f32.const 0x0p+0 (;=0;)
                          f32.gt
                          select
                          local.set 3
                        end
                        local.get 4
                        f32.const 0x1.fep+7 (;=255;)
                        f32.mul
                        i32.trunc_sat_f32_u
                        local.get 6
                        f32.const 0x1.fep+7 (;=255;)
                        f32.mul
                        i32.trunc_sat_f32_u
                        i32.const 24
                        i32.shl
                        i32.or
                        local.get 5
                        f32.const 0x1.fep+7 (;=255;)
                        f32.mul
                        i32.trunc_sat_f32_u
                        i32.const 8
                        i32.shl
                        i32.or
                        local.get 3
                        f32.const 0x1.fep+7 (;=255;)
                        f32.mul
                        i32.trunc_sat_f32_u
                        i32.const 16
                        i32.shl
                        i32.or
                        return
                      end
                      local.get 0
                      i32.load
                      local.get 0
                      i32.load offset=4
                      local.get 2
                      i32.mul
                      i32.add
                      local.get 1
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.load
                      local.tee 0
                      i32.const 1023
                      i32.and
                      f32.convert_i32_u
                      f32.const 0x1.fe7fap-3 (;=0.249267;)
                      f32.mul
                      i32.trunc_sat_f32_u
                      i32.const 16
                      i32.shl
                      local.get 0
                      i32.const 20
                      i32.shr_u
                      i32.const 1023
                      i32.and
                      f32.convert_i32_u
                      f32.const 0x1.fe7fap-3 (;=0.249267;)
                      f32.mul
                      i32.trunc_sat_f32_u
                      i32.or
                      local.get 0
                      i32.const 10
                      i32.shr_u
                      i32.const 1023
                      i32.and
                      f32.convert_i32_u
                      f32.const 0x1.fe7fap-3 (;=0.249267;)
                      f32.mul
                      i32.trunc_sat_f32_u
                      i32.const 8
                      i32.shl
                      i32.or
                      i32.const -16777216
                      i32.or
                      return
                    end
                    local.get 0
                    i32.load
                    local.get 0
                    i32.load offset=4
                    local.get 2
                    i32.mul
                    i32.add
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.tee 0
                    i32.const 10
                    i32.shr_u
                    i32.const 1023
                    i32.and
                    f32.convert_i32_u
                    f32.const 0x1.fe7fap-3 (;=0.249267;)
                    f32.mul
                    i32.trunc_sat_f32_u
                    i32.const 8
                    i32.shl
                    local.get 0
                    i32.const 1023
                    i32.and
                    f32.convert_i32_u
                    f32.const 0x1.fe7fap-3 (;=0.249267;)
                    f32.mul
                    i32.trunc_sat_f32_u
                    i32.or
                    local.get 0
                    i32.const 20
                    i32.shr_u
                    i32.const 1023
                    i32.and
                    f32.convert_i32_u
                    f32.const 0x1.fe7fap-3 (;=0.249267;)
                    f32.mul
                    i32.trunc_sat_f32_u
                    i32.const 16
                    i32.shl
                    i32.or
                    i32.const -16777216
                    i32.or
                    return
                  end
                  local.get 0
                  i32.load
                  local.get 0
                  i32.load offset=4
                  local.get 2
                  i32.mul
                  i32.add
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.tee 0
                  i32.const 20
                  i32.shr_u
                  i32.const 1023
                  i32.and
                  f32.convert_i32_u
                  f32.const 0x1.00401p-10 (;=0.000977517;)
                  f32.mul
                  local.tee 5
                  local.get 0
                  i32.const 1023
                  i32.and
                  f32.convert_i32_u
                  f32.const 0x1.00401p-10 (;=0.000977517;)
                  f32.mul
                  local.tee 4
                  local.get 13
                  i32.const 8
                  i32.eq
                  local.tee 1
                  select
                  local.set 3
                  local.get 4
                  local.get 5
                  local.get 1
                  select
                  local.set 5
                  local.get 0
                  i32.const 30
                  i32.shr_u
                  f32.convert_i32_u
                  f32.const 0x1.555556p-2 (;=0.333333;)
                  f32.mul
                  local.set 6
                  local.get 0
                  i32.const 10
                  i32.shr_u
                  i32.const 1023
                  i32.and
                  f32.convert_i32_u
                  f32.const 0x1.00401p-10 (;=0.000977517;)
                  f32.mul
                  local.set 4
                  block  ;; label = @8
                    local.get 11
                    i32.const 2
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 6
                    f32.const 0x0p+0 (;=0;)
                    f32.eq
                    br_if 0 (;@8;)
                    f32.const 0x1p+0 (;=1;)
                    local.get 5
                    local.get 6
                    f32.div
                    local.tee 5
                    local.get 5
                    f32.const 0x1p+0 (;=1;)
                    f32.gt
                    select
                    local.tee 5
                    f32.const 0x0p+0 (;=0;)
                    local.get 5
                    f32.const 0x0p+0 (;=0;)
                    f32.gt
                    select
                    local.set 5
                    f32.const 0x1p+0 (;=1;)
                    local.get 4
                    local.get 6
                    f32.div
                    local.tee 4
                    local.get 4
                    f32.const 0x1p+0 (;=1;)
                    f32.gt
                    select
                    local.tee 4
                    f32.const 0x0p+0 (;=0;)
                    local.get 4
                    f32.const 0x0p+0 (;=0;)
                    f32.gt
                    select
                    local.set 4
                    f32.const 0x1p+0 (;=1;)
                    local.get 3
                    local.get 6
                    f32.div
                    local.tee 3
                    local.get 3
                    f32.const 0x1p+0 (;=1;)
                    f32.gt
                    select
                    local.tee 3
                    f32.const 0x0p+0 (;=0;)
                    local.get 3
                    f32.const 0x0p+0 (;=0;)
                    f32.gt
                    select
                    local.set 3
                  end
                  local.get 5
                  f32.const 0x1.fep+7 (;=255;)
                  f32.mul
                  i32.trunc_sat_f32_u
                  local.get 6
                  f32.const 0x1.fep+7 (;=255;)
                  f32.mul
                  i32.trunc_sat_f32_u
                  i32.const 24
                  i32.shl
                  i32.or
                  local.get 3
                  f32.const 0x1.fep+7 (;=255;)
                  f32.mul
                  i32.trunc_sat_f32_u
                  i32.const 16
                  i32.shl
                  i32.or
                  local.get 4
                  f32.const 0x1.fep+7 (;=255;)
                  f32.mul
                  i32.trunc_sat_f32_u
                  i32.const 8
                  i32.shl
                  i32.or
                  return
                end
                local.get 0
                i32.load
                local.get 0
                i32.load offset=4
                local.get 2
                i32.mul
                i32.add
                local.get 1
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.tee 10
                i64.const 54
                i64.shr_u
                f32.convert_i64_u
                f32.const 0x1.fe7fap-3 (;=0.249267;)
                f32.mul
                i32.trunc_sat_f32_u
                i32.const 24
                i32.shl
                local.get 10
                i64.const 38
                i64.shr_u
                i64.const 1023
                i64.and
                f32.convert_i64_u
                f32.const 0x1.fe7fap-3 (;=0.249267;)
                f32.mul
                i32.trunc_sat_f32_u
                i32.or
                local.get 10
                i64.const 6
                i64.shr_u
                i64.const 1023
                i64.and
                f32.convert_i64_u
                f32.const 0x1.fe7fap-3 (;=0.249267;)
                f32.mul
                i32.trunc_sat_f32_u
                i32.const 16
                i32.shl
                i32.or
                local.get 10
                i64.const 22
                i64.shr_u
                i64.const 1023
                i64.and
                f32.convert_i64_u
                f32.const 0x1.fe7fap-3 (;=0.249267;)
                f32.mul
                i32.trunc_sat_f32_u
                i32.const 8
                i32.shl
                i32.or
                return
              end
              local.get 0
              i32.load
              local.get 0
              i32.load offset=4
              local.get 2
              i32.mul
              i32.add
              local.get 1
              i32.const 3
              i32.shl
              i32.add
              i64.load
              local.tee 10
              i64.const 48
              i64.shr_u
              f32.convert_i64_u
              f32.const 0x1.0001p-16 (;=1.5259e-05;)
              f32.mul
              local.set 6
              local.get 10
              i64.const 65535
              i64.and
              f32.convert_i64_u
              f32.const 0x1.0001p-16 (;=1.5259e-05;)
              f32.mul
              local.set 3
              local.get 10
              i64.const 32
              i64.shr_u
              i64.const 65535
              i64.and
              f32.convert_i64_u
              f32.const 0x1.0001p-16 (;=1.5259e-05;)
              f32.mul
              local.set 5
              local.get 10
              i64.const 16
              i64.shr_u
              i64.const 65535
              i64.and
              f32.convert_i64_u
              f32.const 0x1.0001p-16 (;=1.5259e-05;)
              f32.mul
              local.set 4
              block  ;; label = @6
                local.get 11
                i32.const 2
                i32.ne
                br_if 0 (;@6;)
                local.get 6
                f32.const 0x0p+0 (;=0;)
                f32.eq
                br_if 0 (;@6;)
                local.get 5
                f32.const 0x1p+0 (;=1;)
                local.get 6
                f32.div
                local.tee 7
                f32.mul
                local.set 5
                local.get 4
                local.get 7
                f32.mul
                local.set 4
                local.get 3
                local.get 7
                f32.mul
                local.set 3
              end
              local.get 5
              f32.const 0x1.fep+7 (;=255;)
              f32.mul
              i32.trunc_sat_f32_u
              local.get 3
              f32.const 0x1.fep+7 (;=255;)
              f32.mul
              i32.trunc_sat_f32_u
              i32.const 16
              i32.shl
              local.get 6
              f32.const 0x1.fep+7 (;=255;)
              f32.mul
              i32.trunc_sat_f32_u
              i32.const 24
              i32.shl
              i32.or
              local.get 4
              f32.const 0x1.fep+7 (;=255;)
              f32.mul
              i32.trunc_sat_f32_u
              i32.const 8
              i32.shl
              i32.or
              i32.or
              return
            end
            f32.const 0x1.fep+7 (;=255;)
            v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            local.get 0
            i32.load
            local.get 0
            i32.load offset=4
            i32.const 3
            i32.shr_u
            local.get 2
            i32.mul
            i32.const 3
            i32.shl
            i32.add
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            i64.load align=1
            local.tee 10
            i32.wrap_i64
            local.tee 0
            i16x8.splat
            local.get 10
            i64.const 16
            i64.shr_u
            i32.wrap_i64
            local.tee 1
            i16x8.replace_lane 1
            v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
            v128.and
            local.tee 8
            v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
            i16x8.gt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            local.get 0
            i32x4.splat
            local.get 1
            i32x4.replace_lane 1
            i32.const 16
            i32x4.shl
            v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
            v128.and
            v128.or
            local.get 0
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.splat
            local.get 1
            i32.const 32767
            i32.and
            f32.convert_i32_u
            f32x4.replace_lane 1
            v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
            f32x4.mul
            local.get 8
            i32x4.extend_low_i16x8_u
            i32.const 13
            i32x4.shl
            v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
            i32x4.add
            local.get 8
            v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
            i16x8.lt_u
            i32x4.extend_low_i16x8_s
            v128.bitselect
            v128.or
            v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
            f32x4.mul
            v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
            f32x4.add
            local.tee 8
            f32x4.extract_lane 1
            local.get 8
            v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
            f32x4.gt
            local.tee 9
            i64x2.extend_low_i32x4_s
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            select
            local.tee 3
            f32.const 0x0p+0 (;=0;)
            local.get 3
            f32.const 0x0p+0 (;=0;)
            f32.gt
            select
            i32.trunc_sat_f32_u
            i32.const 8
            i32.shl
            f32.const 0x1.fep+7 (;=255;)
            i32.const 2139095040
            i32.const 0
            local.get 10
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.tee 1
            i32.const 32767
            i32.and
            local.tee 0
            i32.const 31743
            i32.gt_u
            select
            local.get 1
            i32.const 16
            i32.shl
            i32.const -2147483648
            i32.and
            i32.or
            local.get 0
            f32.convert_i32_u
            f32.const 0x1p-24 (;=5.96046e-08;)
            f32.mul
            i32.reinterpret_f32
            local.get 0
            i32.const 13
            i32.shl
            i32.const 939524096
            i32.add
            local.get 0
            i32.const 1024
            i32.lt_u
            select
            i32.or
            f32.reinterpret_i32
            f32.const 0x1.fep+7 (;=255;)
            f32.mul
            f32.const 0x1p-1 (;=0.5;)
            f32.add
            local.tee 3
            local.get 3
            f32.const 0x1.fep+7 (;=255;)
            f32.gt
            select
            local.tee 3
            f32.const 0x0p+0 (;=0;)
            local.get 3
            f32.const 0x0p+0 (;=0;)
            f32.gt
            select
            i32.trunc_sat_f32_u
            i32.or
            f32.const 0x1.fep+7 (;=255;)
            local.get 8
            f32x4.extract_lane 0
            local.get 9
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            select
            local.tee 3
            f32.const 0x0p+0 (;=0;)
            local.get 3
            f32.const 0x0p+0 (;=0;)
            f32.gt
            select
            i32.trunc_sat_f32_u
            i32.const 16
            i32.shl
            i32.or
            i32.const -16777216
            i32.or
            return
          end
          v128.const i32x4 0x7f800000 0x7f800000 0x7f800000 0x7f800000
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          local.get 0
          i32.load
          local.get 0
          i32.load offset=4
          i32.const 3
          i32.shr_u
          local.get 2
          i32.mul
          i32.const 3
          i32.shl
          i32.add
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i64.load align=1
          local.tee 10
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          local.tee 0
          i16x8.splat
          local.get 10
          i32.wrap_i64
          local.tee 1
          i16x8.replace_lane 1
          v128.const i32x4 0x7fff7fff 0x7fff7fff 0x7fff7fff 0x7fff7fff
          v128.and
          local.tee 8
          v128.const i32x4 0x7bff7bff 0x7bff7bff 0x7bff7bff 0x7bff7bff
          i16x8.gt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          local.get 0
          i32x4.splat
          local.get 1
          i32x4.replace_lane 1
          i32.const 16
          i32x4.shl
          v128.const i32x4 0x80000000 0x80000000 0x80000000 0x80000000
          v128.and
          v128.or
          local.get 0
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.splat
          local.get 1
          i32.const 32767
          i32.and
          f32.convert_i32_u
          f32x4.replace_lane 1
          v128.const i32x4 0x33800000 0x33800000 0x33800000 0x33800000
          f32x4.mul
          local.get 8
          i32x4.extend_low_i16x8_u
          i32.const 13
          i32x4.shl
          v128.const i32x4 0x38000000 0x38000000 0x38000000 0x38000000
          i32x4.add
          local.get 8
          v128.const i32x4 0x04000400 0x04000400 0x04000400 0x04000400
          i16x8.lt_u
          i32x4.extend_low_i16x8_s
          v128.bitselect
          v128.or
          local.set 8
          i32.const 2139095040
          i32.const 0
          local.get 10
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          local.tee 1
          i32.const 32767
          i32.and
          local.tee 0
          i32.const 31743
          i32.gt_u
          select
          local.get 1
          i32.const 16
          i32.shl
          i32.const -2147483648
          i32.and
          i32.or
          local.get 0
          f32.convert_i32_u
          f32.const 0x1p-24 (;=5.96046e-08;)
          f32.mul
          i32.reinterpret_f32
          local.get 0
          i32.const 13
          i32.shl
          i32.const 939524096
          i32.add
          local.get 0
          i32.const 1024
          i32.lt_u
          select
          i32.or
          local.set 2
          i32.const 2139095040
          i32.const 0
          local.get 10
          i64.const 48
          i64.shr_u
          i32.wrap_i64
          local.tee 1
          i32.const 32767
          i32.and
          local.tee 0
          i32.const 31743
          i32.gt_u
          select
          local.get 1
          i32.const 16
          i32.shl
          i32.const -2147483648
          i32.and
          i32.or
          local.get 0
          f32.convert_i32_u
          f32.const 0x1p-24 (;=5.96046e-08;)
          f32.mul
          i32.reinterpret_f32
          local.get 0
          i32.const 13
          i32.shl
          i32.const 939524096
          i32.add
          local.get 0
          i32.const 1024
          i32.lt_u
          select
          i32.or
          f32.reinterpret_i32
          local.set 3
          block  ;; label = @4
            local.get 11
            i32.const 2
            i32.ne
            br_if 0 (;@4;)
            local.get 3
            f32.const 0x0p+0 (;=0;)
            f32.eq
            br_if 0 (;@4;)
            f32.const 0x1p+0 (;=1;)
            local.get 3
            f32.div
            local.tee 5
            f32x4.splat
            local.get 8
            f32x4.mul
            local.set 8
            local.get 5
            local.get 2
            f32.reinterpret_i32
            f32.mul
            i32.reinterpret_f32
            local.set 2
          end
          local.get 8
          local.get 3
          f32x4.replace_lane 0
          local.get 2
          f32.reinterpret_i32
          f32x4.replace_lane 2
          local.get 8
          i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 16 17 18 19
          v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
          f32x4.mul
          v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
          f32x4.add
          v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
          f32x4.pmin
          local.tee 8
          f32x4.extract_lane 2
          i32.trunc_sat_f32_u
          i32.const 8
          i32.shl
          i32.const 0
          local.get 8
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          f32x4.gt
          local.tee 9
          i32x4.extract_lane 2
          i32.const 1
          i32.and
          select
          local.get 8
          f32x4.extract_lane 3
          i32.trunc_sat_f32_u
          i32.const 0
          local.get 9
          i32x4.extract_lane 3
          i32.const 1
          i32.and
          select
          i32.or
          local.get 8
          f32x4.extract_lane 1
          i32.trunc_sat_f32_u
          i32.const 16
          i32.shl
          i32.const 0
          local.get 9
          i32x4.extract_lane 1
          i32.const 1
          i32.and
          select
          local.get 8
          f32x4.extract_lane 0
          i32.trunc_sat_f32_u
          i32.const 24
          i32.shl
          i32.const 0
          local.get 9
          i32x4.extract_lane 0
          i32.const 1
          i32.and
          select
          i32.or
          i32.or
          return
        end
        local.get 0
        i32.load
        local.get 2
        local.get 0
        i32.load offset=4
        i32.const 4
        i32.shr_u
        i32.mul
        i32.const 4
        i32.shl
        i32.add
        local.get 1
        i32.const 4
        i32.shl
        i32.add
        local.tee 0
        f32.load offset=12 align=1
        local.set 6
        local.get 0
        f32.load offset=8 align=1
        local.set 3
        local.get 0
        f32.load offset=4 align=1
        local.set 5
        local.get 0
        f32.load align=1
        local.set 4
        block  ;; label = @3
          local.get 11
          i32.const 2
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          f32.const 0x0p+0 (;=0;)
          f32.eq
          br_if 0 (;@3;)
          local.get 3
          f32.const 0x1p+0 (;=1;)
          local.get 6
          f32.div
          local.tee 7
          f32.mul
          local.set 3
          local.get 5
          local.get 7
          f32.mul
          local.set 5
          local.get 4
          local.get 7
          f32.mul
          local.set 4
        end
        f32.const 0x1.fep+7 (;=255;)
        local.get 3
        f32.const 0x1.fep+7 (;=255;)
        f32.mul
        f32.const 0x1p-1 (;=0.5;)
        f32.add
        local.tee 3
        local.get 3
        f32.const 0x1.fep+7 (;=255;)
        f32.gt
        select
        local.tee 3
        f32.const 0x0p+0 (;=0;)
        local.get 3
        f32.const 0x0p+0 (;=0;)
        f32.gt
        select
        i32.trunc_sat_f32_u
        f32.const 0x1.fep+7 (;=255;)
        local.get 5
        f32.const 0x1.fep+7 (;=255;)
        f32.mul
        f32.const 0x1p-1 (;=0.5;)
        f32.add
        local.tee 3
        local.get 3
        f32.const 0x1.fep+7 (;=255;)
        f32.gt
        select
        local.tee 3
        f32.const 0x0p+0 (;=0;)
        local.get 3
        f32.const 0x0p+0 (;=0;)
        f32.gt
        select
        i32.trunc_sat_f32_u
        i32.const 8
        i32.shl
        i32.or
        f32.const 0x1.fep+7 (;=255;)
        local.get 4
        f32.const 0x1.fep+7 (;=255;)
        f32.mul
        f32.const 0x1p-1 (;=0.5;)
        f32.add
        local.tee 3
        local.get 3
        f32.const 0x1.fep+7 (;=255;)
        f32.gt
        select
        local.tee 3
        f32.const 0x0p+0 (;=0;)
        local.get 3
        f32.const 0x0p+0 (;=0;)
        f32.gt
        select
        i32.trunc_sat_f32_u
        i32.const 16
        i32.shl
        f32.const 0x1.fep+7 (;=255;)
        local.get 6
        f32.const 0x1.fep+7 (;=255;)
        f32.mul
        f32.const 0x1p-1 (;=0.5;)
        f32.add
        local.tee 3
        local.get 3
        f32.const 0x1.fep+7 (;=255;)
        f32.gt
        select
        local.tee 3
        f32.const 0x0p+0 (;=0;)
        local.get 3
        f32.const 0x0p+0 (;=0;)
        f32.gt
        select
        i32.trunc_sat_f32_u
        i32.const 24
        i32.shl
        i32.or
        i32.or
        local.set 12
      end
      local.get 12
      return
    end
    local.get 0
    i32.const 255
    i32.and
    local.get 2
    i32.const 16
    i32.shl
    i32.or
    local.get 1
    i32.or)
  ;; Function 2684
  ;; Initial table slot: 4897
  (func $fn_2684 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.load
    local.set 3
    local.get 1
    i32.const 0
    i32.store
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    i32.const 12
    i32.add
    local.tee 1
    local.get 0
    i32.const 8
    i32.add
    local.tee 3
    local.get 2
    i32.const 8
    i32.add
    call $fn_1343
    local.get 3
    local.get 1
    call $fn_390
    local.get 0
    local.get 2
    i64.load offset=24 align=4
    i64.store offset=20 align=4
    local.get 1
    call $fn_211
    drop
    block  ;; label = @1
      local.get 2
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
      call $free
    end
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 2685
  (func $fn_2685 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    local.get 1
    i32.const 8
    i32.shr_s
    local.set 6
    local.get 0
    local.get 2
    local.get 1
    i32.const 1
    i32.and
    if (result i32)  ;; label = @1
      local.get 3
      i32.load
      local.get 6
      i32.add
      i32.load
    else
      local.get 6
    end
    local.get 3
    i32.add
    local.get 4
    i32.const 2
    local.get 1
    i32.const 2
    i32.and
    select
    local.get 5
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 9))
  ;; Function 2686
  ;; Public source: std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>& std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>::__assign_no_alias<true>(char const*, unsigned long) | match: likely
  (func $fn_2686 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 2
    i32.const 10
    i32.le_u
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store8 offset=11
      block  ;; label = @2
        local.get 2
        i32.eqz
        local.tee 3
        br_if 0 (;@2;)
        local.get 3
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 2
      i32.add
      i32.const 0
      i32.store8
      return
    end
    local.get 0
    i32.const 10
    local.get 2
    i32.const 10
    i32.sub
    local.get 0
    i32.load8_u offset=11
    i32.const 127
    i32.and
    local.tee 0
    i32.const 0
    local.get 0
    local.get 2
    local.get 1
    call $fn_2133)
  ;; Function 2687
  ;; Public source: std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>::basic_string(std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>> const&) | match: likely
  (func $fn_2687 (type 2) (param i32 i32)
    local.get 1
    i32.load8_s offset=11
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=8
      i32.store offset=8
      local.get 0
      local.get 1
      i64.load align=4
      i64.store align=4
      return
    end
    local.get 0
    local.get 1
    i32.load
    local.get 1
    i32.load offset=4
    call $fn_612)
  ;; Function 2688
  ;; Initial table slot: 9301, 9302, 9311, 9312
  (func $fn_2688 (type 1) (param i32) (result i32)
    i32.const 2147483647)
  ;; Function 2689
  ;; Initial table slot: 9281, 9282, 9291, 9292
  (func $fn_2689 (type 1) (param i32) (result i32)
    i32.const 127)
  ;; Function 2690
  (func $fn_2690 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 6
    i32.const 1872104
    call $fn_350
    local.set 10
    local.get 9
    i32.const 4
    i32.add
    local.get 6
    i32.const 1872176
    call $fn_350
    local.tee 6
    local.get 6
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    block  ;; label = @1
      local.get 9
      i32.load offset=8
      local.get 9
      i32.load8_s offset=15
      local.tee 7
      local.get 7
      i32.const 0
      i32.lt_s
      select
      i32.eqz
      if  ;; label = @2
        local.get 10
        local.get 0
        local.get 2
        local.get 3
        local.get 10
        i32.load
        i32.load offset=48
        call_indirect (type 8)
        drop
        local.get 5
        local.get 3
        local.get 2
        local.get 0
        i32.sub
        i32.const 2
        i32.shl
        i32.add
        local.tee 6
        i32.store
        br 1 (;@1;)
      end
      local.get 5
      local.get 3
      i32.store
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.tee 7
          i32.load8_u
          local.tee 8
          i32.const 43
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 0 (;@3;) 1 (;@2;)
        end
        local.get 10
        local.get 8
        i32.extend8_s
        local.get 10
        i32.load
        i32.load offset=44
        call_indirect (type 3)
        local.set 7
        local.get 5
        local.get 5
        i32.load
        local.tee 8
        i32.const 4
        i32.add
        i32.store
        local.get 8
        local.get 7
        i32.store
        local.get 0
        i32.const 1
        i32.add
        local.set 7
      end
      block  ;; label = @2
        local.get 2
        local.get 7
        i32.sub
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 7
        i32.load8_u
        i32.const 48
        i32.ne
        br_if 0 (;@2;)
        local.get 7
        i32.load8_u offset=1
        i32.const 32
        i32.or
        i32.const 120
        i32.ne
        br_if 0 (;@2;)
        local.get 10
        i32.const 48
        local.get 10
        i32.load
        i32.load offset=44
        call_indirect (type 3)
        local.set 8
        local.get 5
        local.get 5
        i32.load
        local.tee 11
        i32.const 4
        i32.add
        i32.store
        local.get 11
        local.get 8
        i32.store
        local.get 10
        local.get 7
        i32.load8_s offset=1
        local.get 10
        i32.load
        i32.load offset=44
        call_indirect (type 3)
        local.set 8
        local.get 5
        local.get 5
        i32.load
        local.tee 11
        i32.const 4
        i32.add
        i32.store
        local.get 11
        local.get 8
        i32.store
        local.get 7
        i32.const 2
        i32.add
        local.set 7
      end
      local.get 7
      local.get 2
      call $fn_1572
      local.get 6
      local.get 6
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      local.set 13
      i32.const 0
      local.set 8
      i32.const 0
      local.set 11
      local.get 7
      local.set 6
      loop (result i32)  ;; label = @2
        local.get 2
        local.get 6
        i32.le_u
        if (result i32)  ;; label = @3
          local.get 3
          local.get 7
          local.get 0
          i32.sub
          i32.const 2
          i32.shl
          i32.add
          local.get 5
          i32.load
          call $fn_3631
          local.get 5
          i32.load
        else
          block  ;; label = @4
            local.get 9
            i32.load offset=4
            local.get 9
            i32.const 4
            i32.add
            local.get 9
            i32.load8_s offset=15
            i32.const 0
            i32.lt_s
            select
            local.get 11
            i32.add
            i32.load8_s
            local.tee 12
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            local.get 12
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 5
            i32.load
            local.tee 8
            i32.const 4
            i32.add
            i32.store
            local.get 8
            local.get 13
            i32.store
            i32.const 0
            local.set 8
            local.get 11
            local.get 11
            local.get 9
            i32.load offset=8
            local.get 9
            i32.load8_s offset=15
            local.tee 12
            local.get 12
            i32.const 0
            i32.lt_s
            select
            i32.const 1
            i32.sub
            i32.lt_u
            i32.add
            local.set 11
          end
          local.get 10
          local.get 6
          i32.load8_s
          local.get 10
          i32.load
          i32.load offset=44
          call_indirect (type 3)
          local.set 12
          local.get 5
          local.get 5
          i32.load
          local.tee 14
          i32.const 4
          i32.add
          i32.store
          local.get 14
          local.get 12
          i32.store
          local.get 6
          i32.const 1
          i32.add
          local.set 6
          local.get 8
          i32.const 1
          i32.add
          local.set 8
          br 1 (;@2;)
        end
      end
      local.set 6
    end
    local.get 4
    local.get 6
    local.get 3
    local.get 1
    local.get 0
    i32.sub
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    local.get 2
    i32.eq
    select
    i32.store
    local.get 9
    i32.const 4
    i32.add
    call $fn_296
    drop
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2691
  (func $fn_2691 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 2
    i32.const 2048
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 43
      i32.store8
      local.get 0
      i32.const 1
      i32.add
      local.set 0
    end
    local.get 2
    i32.const 1024
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 35
      i32.store8
      local.get 0
      i32.const 1
      i32.add
      local.set 0
    end
    local.get 2
    i32.const 260
    i32.and
    local.tee 3
    i32.const 260
    i32.ne
    if  ;; label = @1
      local.get 0
      i32.const 10798
      i32.store16 align=1
      local.get 0
      i32.const 2
      i32.add
      local.set 0
    end
    local.get 2
    i32.const 16384
    i32.and
    local.set 2
    loop  ;; label = @1
      local.get 1
      i32.load8_u
      local.tee 4
      if  ;; label = @2
        local.get 0
        local.get 4
        i32.store8
        local.get 0
        i32.const 1
        i32.add
        local.set 0
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 256
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.const 4
          i32.ne
          br_if 1 (;@2;)
          i32.const 70
          i32.const 102
          local.get 2
          select
          br 2 (;@1;)
        end
        i32.const 69
        i32.const 101
        local.get 2
        select
        br 1 (;@1;)
      end
      i32.const 65
      i32.const 97
      local.get 2
      select
      local.get 3
      i32.const 260
      i32.eq
      br_if 0 (;@1;)
      drop
      i32.const 71
      i32.const 103
      local.get 2
      select
    end
    i32.store8
    local.get 3
    i32.const 260
    i32.ne)
  ;; Function 2692
  (func $fn_2692 (type 198) (param i32 i32 i32 i64 i32)
    (local i64 i64 i64 i64 i64 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.const 2
                  i32.sub
                  i32.const 31
                  i32.rotl
                  br_table 1 (;@6;) 2 (;@5;) 2 (;@5;) 4 (;@3;) 0 (;@7;) 2 (;@5;) 2 (;@5;) 3 (;@4;) 2 (;@5;)
                end
                local.get 0
                local.get 1
                local.get 2
                local.get 3
                call $fn_5954
                return
              end
              i32.const 64
              local.get 3
              i64.const 1
              i64.or
              i64.clz
              i32.wrap_i64
              i32.sub
              local.tee 4
              local.get 2
              local.get 1
              i32.sub
              i32.gt_s
              if  ;; label = @6
                i32.const 61
                local.set 4
                br 4 (;@2;)
              end
              local.get 1
              local.get 4
              i32.add
              local.tee 2
              local.set 4
              loop  ;; label = @6
                local.get 3
                i64.const 17
                i64.lt_u
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.tee 4
                    local.get 3
                    i32.wrap_i64
                    i32.const 1
                    i32.and
                    i32.load8_u offset=106423
                    i32.store8
                    local.get 3
                    i64.const 1
                    i64.shr_u
                    local.tee 3
                    i64.const 0
                    i64.ne
                    br_if 0 (;@8;)
                  end
                  i32.const 0
                  local.set 4
                  br 5 (;@2;)
                else
                  local.get 4
                  i32.const 4
                  i32.sub
                  local.tee 4
                  local.get 3
                  i32.wrap_i64
                  i32.const 2
                  i32.shl
                  i32.const 60
                  i32.and
                  i32.load offset=906384
                  i32.store align=1
                  local.get 3
                  i64.const 4
                  i64.shr_u
                  local.set 3
                  br 1 (;@6;)
                end
                unreachable
              end
              unreachable
            end
            local.get 2
            local.get 1
            i32.sub
            local.set 11
            local.get 4
            local.get 4
            i32.mul
            local.tee 10
            local.get 4
            i32.mul
            i64.extend_i32_u
            local.set 8
            local.get 4
            i64.extend_i32_u
            local.set 6
            local.get 10
            i64.extend_i32_u
            local.set 9
            local.get 10
            local.get 10
            i32.mul
            i64.extend_i32_u
            local.set 7
            i32.const 0
            local.set 4
            local.get 3
            local.set 5
            loop  ;; label = @5
              block  ;; label = @6
                local.get 11
                block (result i32)  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.or
                  local.get 5
                  local.get 6
                  i64.lt_u
                  br_if 0 (;@7;)
                  drop
                  local.get 4
                  i32.const 2
                  i32.or
                  local.get 5
                  local.get 9
                  i64.lt_u
                  br_if 0 (;@7;)
                  drop
                  local.get 4
                  i32.const 3
                  i32.or
                  local.get 5
                  local.get 8
                  i64.lt_u
                  br_if 0 (;@7;)
                  drop
                  local.get 5
                  local.get 7
                  i64.ge_u
                  br_if 1 (;@6;)
                  local.get 4
                  i32.const 4
                  i32.add
                end
                local.tee 4
                i32.lt_s
                if  ;; label = @7
                  local.get 0
                  i32.const 61
                  i32.store offset=4
                  br 6 (;@1;)
                end
                local.get 1
                local.get 4
                i32.add
                local.tee 1
                local.set 2
                loop  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.sub
                  local.tee 2
                  local.get 3
                  local.get 3
                  local.get 6
                  i64.div_u
                  local.tee 5
                  local.get 6
                  i64.mul
                  i64.sub
                  i32.wrap_i64
                  i32.load8_u offset=24251
                  i32.store8
                  local.get 3
                  local.get 6
                  i64.ge_u
                  local.get 5
                  local.set 3
                  br_if 0 (;@7;)
                end
                local.get 0
                i32.const 0
                i32.store offset=4
                local.get 0
                local.get 1
                i32.store
                return
              end
              local.get 4
              i32.const 4
              i32.add
              local.set 4
              local.get 5
              local.get 7
              i64.div_u
              local.set 5
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 0
          i32.const 67
          local.get 3
          i64.const 1
          i64.or
          i64.clz
          i32.wrap_i64
          i32.sub
          i32.const 2
          i32.shr_u
          local.tee 4
          local.get 2
          local.get 1
          i32.sub
          i32.gt_s
          if (result i32)  ;; label = @4
            i32.const 61
          else
            local.get 1
            local.get 4
            i32.add
            local.tee 2
            local.set 4
            loop (result i32)  ;; label = @5
              local.get 3
              i64.const 257
              i64.lt_u
              if (result i32)  ;; label = @6
                loop  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.sub
                  local.tee 4
                  local.get 3
                  i32.wrap_i64
                  i32.const 15
                  i32.and
                  i32.load8_u offset=57890
                  i32.store8
                  local.get 3
                  i64.const 4
                  i64.shr_u
                  local.tee 3
                  i64.const 0
                  i64.ne
                  br_if 0 (;@7;)
                end
                i32.const 0
              else
                local.get 4
                i32.const 2
                i32.sub
                local.tee 4
                local.get 3
                i32.wrap_i64
                i32.const 1
                i32.shl
                i32.const 510
                i32.and
                i32.load16_u offset=906576
                i32.store16 align=1
                local.get 3
                i64.const 8
                i64.shr_u
                local.set 3
                br 1 (;@5;)
              end
            end
          end
          i32.store offset=4
          br 2 (;@1;)
        end
        local.get 0
        i32.const 66
        local.get 3
        i64.const 1
        i64.or
        i64.clz
        i32.wrap_i64
        i32.sub
        i32.const 3
        i32.div_u
        local.tee 4
        local.get 2
        local.get 1
        i32.sub
        i32.gt_s
        if (result i32)  ;; label = @3
          i32.const 61
        else
          local.get 1
          local.get 4
          i32.add
          local.tee 2
          local.set 4
          loop (result i32)  ;; label = @4
            local.get 3
            i64.const 65
            i64.lt_u
            if (result i32)  ;; label = @5
              loop  ;; label = @6
                local.get 4
                i32.const 1
                i32.sub
                local.tee 4
                local.get 3
                i32.wrap_i64
                i32.const 7
                i32.and
                i32.load8_u offset=105309
                i32.store8
                local.get 3
                i64.const 3
                i64.shr_u
                local.tee 3
                i64.const 0
                i64.ne
                br_if 0 (;@6;)
              end
              i32.const 0
            else
              local.get 4
              i32.const 2
              i32.sub
              local.tee 4
              local.get 3
              i32.wrap_i64
              i32.const 1
              i32.shl
              i32.const 126
              i32.and
              i32.load16_u offset=906448
              i32.store16 align=1
              local.get 3
              i64.const 6
              i64.shr_u
              local.set 3
              br 1 (;@4;)
            end
          end
        end
        i32.store offset=4
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      i32.store offset=4
      local.get 0
      local.get 2
      i32.store
      return
    end
    local.get 0
    local.get 2
    i32.store)
  ;; Function 2693
  (func $fn_2693 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    local.get 1
    i32.const 1000000
    i32.div_u
    local.tee 2
    i32.const 1
    i32.shl
    i32.load16_u offset=907744
    i32.store16 align=1
    local.get 0
    i32.const 2
    i32.add
    local.get 2
    i32.const -1000000
    i32.mul
    local.get 1
    i32.add
    call $fn_3632)
  ;; Function 2694
  (func $fn_2694 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 9
    global.set 0
    local.get 6
    i32.const 1872112
    call $fn_350
    local.set 10
    local.get 9
    i32.const 4
    i32.add
    local.get 6
    i32.const 1872168
    call $fn_350
    local.tee 6
    local.get 6
    i32.load
    i32.load offset=20
    call_indirect (type 2)
    block  ;; label = @1
      local.get 9
      i32.load offset=8
      local.get 9
      i32.load8_s offset=15
      local.tee 7
      local.get 7
      i32.const 0
      i32.lt_s
      select
      i32.eqz
      if  ;; label = @2
        local.get 10
        local.get 0
        local.get 2
        local.get 3
        local.get 10
        i32.load
        i32.load offset=32
        call_indirect (type 8)
        drop
        local.get 5
        local.get 3
        local.get 2
        local.get 0
        i32.sub
        i32.add
        local.tee 6
        i32.store
        br 1 (;@1;)
      end
      local.get 5
      local.get 3
      i32.store
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.tee 7
          i32.load8_u
          local.tee 8
          i32.const 43
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 0 (;@3;) 1 (;@2;)
        end
        local.get 10
        local.get 8
        i32.extend8_s
        local.get 10
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        local.set 7
        local.get 5
        local.get 5
        i32.load
        local.tee 8
        i32.const 1
        i32.add
        i32.store
        local.get 8
        local.get 7
        i32.store8
        local.get 0
        i32.const 1
        i32.add
        local.set 7
      end
      block  ;; label = @2
        local.get 2
        local.get 7
        i32.sub
        i32.const 2
        i32.lt_s
        br_if 0 (;@2;)
        local.get 7
        i32.load8_u
        i32.const 48
        i32.ne
        br_if 0 (;@2;)
        local.get 7
        i32.load8_u offset=1
        i32.const 32
        i32.or
        i32.const 120
        i32.ne
        br_if 0 (;@2;)
        local.get 10
        i32.const 48
        local.get 10
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        local.set 8
        local.get 5
        local.get 5
        i32.load
        local.tee 11
        i32.const 1
        i32.add
        i32.store
        local.get 11
        local.get 8
        i32.store8
        local.get 10
        local.get 7
        i32.load8_s offset=1
        local.get 10
        i32.load
        i32.load offset=28
        call_indirect (type 3)
        local.set 8
        local.get 5
        local.get 5
        i32.load
        local.tee 11
        i32.const 1
        i32.add
        i32.store
        local.get 11
        local.get 8
        i32.store8
        local.get 7
        i32.const 2
        i32.add
        local.set 7
      end
      local.get 7
      local.get 2
      call $fn_1572
      local.get 6
      local.get 6
      i32.load
      i32.load offset=16
      call_indirect (type 1)
      local.set 13
      i32.const 0
      local.set 8
      i32.const 0
      local.set 11
      local.get 7
      local.set 6
      loop (result i32)  ;; label = @2
        local.get 2
        local.get 6
        i32.le_u
        if (result i32)  ;; label = @3
          local.get 3
          local.get 7
          local.get 0
          i32.sub
          i32.add
          local.get 5
          i32.load
          call $fn_1572
          local.get 5
          i32.load
        else
          block  ;; label = @4
            local.get 9
            i32.load offset=4
            local.get 9
            i32.const 4
            i32.add
            local.get 9
            i32.load8_s offset=15
            i32.const 0
            i32.lt_s
            select
            local.get 11
            i32.add
            i32.load8_s
            local.tee 12
            i32.eqz
            br_if 0 (;@4;)
            local.get 8
            local.get 12
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 5
            i32.load
            local.tee 8
            i32.const 1
            i32.add
            i32.store
            local.get 8
            local.get 13
            i32.store8
            i32.const 0
            local.set 8
            local.get 11
            local.get 11
            local.get 9
            i32.load offset=8
            local.get 9
            i32.load8_s offset=15
            local.tee 12
            local.get 12
            i32.const 0
            i32.lt_s
            select
            i32.const 1
            i32.sub
            i32.lt_u
            i32.add
            local.set 11
          end
          local.get 10
          local.get 6
          i32.load8_s
          local.get 10
          i32.load
          i32.load offset=28
          call_indirect (type 3)
          local.set 12
          local.get 5
          local.get 5
          i32.load
          local.tee 14
          i32.const 1
          i32.add
          i32.store
          local.get 14
          local.get 12
          i32.store8
          local.get 6
          i32.const 1
          i32.add
          local.set 6
          local.get 8
          i32.const 1
          i32.add
          local.set 8
          br 1 (;@2;)
        end
      end
      local.set 6
    end
    local.get 4
    local.get 6
    local.get 3
    local.get 1
    local.get 0
    i32.sub
    i32.add
    local.get 1
    local.get 2
    i32.eq
    select
    i32.store
    local.get 9
    i32.const 4
    i32.add
    call $fn_296
    drop
    local.get 9
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 2695
  (func $fn_2695 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 2
    local.get 1
    i32.sub
    local.set 6
    local.get 0
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.const 2
                    i32.sub
                    i32.const 31
                    i32.rotl
                    br_table 1 (;@7;) 2 (;@6;) 2 (;@6;) 4 (;@4;) 0 (;@8;) 2 (;@6;) 2 (;@6;) 3 (;@5;) 2 (;@6;)
                  end
                  local.get 6
                  i32.const 9
                  i32.le_s
                  if  ;; label = @8
                    i32.const 32
                    local.get 3
                    i32.const 1
                    i32.or
                    i32.clz
                    i32.sub
                    i32.const 1233
                    i32.mul
                    i32.const 12
                    i32.shr_u
                    local.tee 4
                    local.get 3
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.load offset=907696
                    i32.lt_u
                    i32.sub
                    i32.const 1
                    i32.add
                    local.get 6
                    i32.gt_s
                    br_if 6 (;@2;)
                  end
                  local.get 1
                  local.get 3
                  call $fn_2138
                  local.set 2
                  i32.const 0
                  br 6 (;@1;)
                end
                i32.const 32
                local.get 3
                i32.const 1
                i32.or
                i32.clz
                i32.sub
                local.tee 4
                local.get 6
                i32.gt_s
                br_if 4 (;@2;)
                local.get 1
                local.get 4
                i32.add
                local.tee 2
                local.set 1
                loop  ;; label = @7
                  local.get 3
                  i32.const 17
                  i32.lt_u
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 1
                      i32.const 1
                      i32.sub
                      local.tee 1
                      local.get 3
                      i32.const 1
                      i32.and
                      i32.load8_u offset=106423
                      i32.store8
                      local.get 3
                      i32.const 1
                      i32.shr_u
                      local.tee 3
                      br_if 0 (;@9;)
                      br 6 (;@3;)
                    end
                    unreachable
                  else
                    local.get 1
                    i32.const 4
                    i32.sub
                    local.tee 1
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.const 60
                    i32.and
                    i32.load offset=906384
                    i32.store align=1
                    local.get 3
                    i32.const 4
                    i32.shr_u
                    local.set 3
                    br 1 (;@7;)
                  end
                  unreachable
                end
                unreachable
              end
              local.get 4
              local.get 4
              i32.mul
              local.tee 8
              local.get 4
              i32.mul
              local.set 10
              local.get 8
              local.get 8
              i32.mul
              local.set 9
              local.get 3
              local.set 5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 6
                  block (result i32)  ;; label = @8
                    local.get 7
                    i32.const 1
                    i32.or
                    local.get 4
                    local.get 5
                    i32.gt_u
                    br_if 0 (;@8;)
                    drop
                    local.get 7
                    i32.const 2
                    i32.or
                    local.get 5
                    local.get 8
                    i32.lt_u
                    br_if 0 (;@8;)
                    drop
                    local.get 7
                    i32.const 3
                    i32.or
                    local.get 5
                    local.get 10
                    i32.lt_u
                    br_if 0 (;@8;)
                    drop
                    local.get 5
                    local.get 9
                    i32.ge_u
                    br_if 1 (;@7;)
                    local.get 7
                    i32.const 4
                    i32.add
                  end
                  local.tee 5
                  i32.lt_s
                  br_if 5 (;@2;)
                  local.get 1
                  local.get 5
                  i32.add
                  local.tee 2
                  local.set 1
                  loop  ;; label = @8
                    local.get 1
                    i32.const 1
                    i32.sub
                    local.tee 1
                    local.get 3
                    local.get 3
                    local.get 4
                    i32.div_u
                    local.tee 5
                    local.get 4
                    i32.mul
                    i32.sub
                    i32.load8_u offset=24251
                    i32.store8
                    local.get 3
                    local.get 4
                    i32.ge_u
                    local.get 5
                    local.set 3
                    br_if 0 (;@8;)
                  end
                  br 4 (;@3;)
                end
                local.get 7
                i32.const 4
                i32.add
                local.set 7
                local.get 5
                local.get 9
                i32.div_u
                local.set 5
                br 0 (;@6;)
              end
              unreachable
            end
            i32.const 35
            local.get 3
            i32.const 1
            i32.or
            i32.clz
            i32.sub
            i32.const 2
            i32.shr_u
            local.tee 4
            local.get 6
            i32.gt_s
            br_if 2 (;@2;)
            local.get 1
            local.get 4
            i32.add
            local.tee 2
            local.set 1
            loop  ;; label = @5
              local.get 3
              i32.const 257
              i32.lt_u
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 1
                  i32.const 1
                  i32.sub
                  local.tee 1
                  local.get 3
                  i32.const 15
                  i32.and
                  i32.load8_u offset=57890
                  i32.store8
                  local.get 3
                  i32.const 4
                  i32.shr_u
                  local.tee 3
                  br_if 0 (;@7;)
                  br 4 (;@3;)
                end
                unreachable
              else
                local.get 1
                i32.const 2
                i32.sub
                local.tee 1
                local.get 3
                i32.const 1
                i32.shl
                i32.const 510
                i32.and
                i32.load16_u offset=906576
                i32.store16 align=1
                local.get 3
                i32.const 8
                i32.shr_u
                local.set 3
                br 1 (;@5;)
              end
              unreachable
            end
            unreachable
          end
          local.get 6
          i32.const 34
          local.get 3
          i32.const 1
          i32.or
          i32.clz
          i32.sub
          i32.const 3
          i32.div_u
          local.tee 4
          i32.lt_s
          br_if 1 (;@2;)
          local.get 1
          local.get 4
          i32.add
          local.tee 2
          local.set 1
          loop  ;; label = @4
            local.get 3
            i32.const 65
            i32.lt_u
            if  ;; label = @5
              loop  ;; label = @6
                local.get 1
                i32.const 1
                i32.sub
                local.tee 1
                local.get 3
                i32.const 7
                i32.and
                i32.load8_u offset=105309
                i32.store8
                local.get 3
                i32.const 3
                i32.shr_u
                local.tee 3
                br_if 0 (;@6;)
              end
            else
              local.get 1
              i32.const 2
              i32.sub
              local.tee 1
              local.get 3
              i32.const 1
              i32.shl
              i32.const 126
              i32.and
              i32.load16_u offset=906448
              i32.store16 align=1
              local.get 3
              i32.const 6
              i32.shr_u
              local.set 3
              br 1 (;@4;)
            end
          end
        end
        i32.const 0
        br 1 (;@1;)
      end
      i32.const 61
    end
    i32.store offset=4
    local.get 0
    local.get 2
    i32.store)
  ;; Function 2696
  ;; Public source: SkRasterPipeline::appendMatrix(SkArenaAlloc*, SkMatrix const&) | src/core/SkRasterPipeline.cpp | match: exact
  (func $fn_2696 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.load offset=36
    local.tee 3
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 2
      local.get 2
      call $fn_252
      local.tee 3
      i32.store offset=36
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            i32.const 15
            i32.and
            local.tee 6
            br_table 3 (;@1;) 0 (;@4;) 1 (;@3;)
          end
          i32.const 0
          local.get 1
          i32.load offset=4
          local.tee 3
          i32.sub
          i32.const 3
          i32.and
          local.tee 4
          i32.const 8
          i32.or
          local.get 1
          i32.load offset=8
          local.get 3
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 1
            i32.const 8
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 1
            i32.load offset=4
            local.tee 3
            i32.sub
            i32.const 3
            i32.and
            local.set 4
          end
          local.get 1
          local.get 3
          local.get 4
          i32.add
          local.tee 3
          i32.const 8
          i32.add
          i32.store offset=4
          local.get 3
          local.get 2
          f32.load offset=8
          f32.store
          local.get 3
          local.get 2
          f32.load offset=20
          f32.store offset=4
          local.get 0
          i32.load offset=8
          local.set 5
          i32.const 0
          local.get 0
          i32.load
          local.tee 1
          i32.load offset=4
          local.tee 2
          i32.sub
          i32.const 3
          i32.and
          local.tee 4
          i32.const 12
          i32.or
          local.get 1
          i32.load offset=8
          local.get 2
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 1
            i32.const 12
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.sub
            i32.const 3
            i32.and
            local.set 4
          end
          local.get 1
          local.get 2
          local.get 4
          i32.add
          local.tee 1
          i32.const 12
          i32.add
          i32.store offset=4
          local.get 1
          local.get 3
          i32.store offset=8
          local.get 1
          i32.const 81
          i32.store offset=4
          local.get 1
          local.get 5
          i32.store
          local.get 0
          local.get 1
          i32.store offset=8
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=8
        local.get 1
        i32.load offset=4
        local.tee 4
        i32.sub
        local.set 5
        i32.const 0
        local.get 4
        i32.sub
        i32.const 3
        i32.and
        local.set 3
        local.get 6
        i32.const 3
        i32.le_u
        if  ;; label = @3
          local.get 1
          local.get 5
          local.get 3
          i32.const 16
          i32.or
          i32.lt_u
          if (result i32)  ;; label = @4
            local.get 1
            i32.const 16
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 1
            i32.load offset=4
            local.tee 4
            i32.sub
            i32.const 3
            i32.and
          else
            local.get 3
          end
          local.get 4
          i32.add
          local.tee 1
          i32.const 16
          i32.add
          i32.store offset=4
          local.get 1
          local.get 2
          f32.load
          f32.store
          local.get 1
          local.get 2
          f32.load offset=16
          f32.store offset=4
          local.get 1
          local.get 2
          f32.load offset=8
          f32.store offset=8
          local.get 1
          local.get 2
          f32.load offset=20
          f32.store offset=12
          local.get 0
          i32.load offset=8
          local.set 5
          i32.const 0
          local.get 0
          i32.load
          local.tee 3
          i32.load offset=4
          local.tee 2
          i32.sub
          i32.const 3
          i32.and
          local.tee 4
          i32.const 12
          i32.or
          local.get 3
          i32.load offset=8
          local.get 2
          i32.sub
          i32.gt_u
          if  ;; label = @4
            local.get 3
            i32.const 12
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 3
            i32.load offset=4
            local.tee 2
            i32.sub
            i32.const 3
            i32.and
            local.set 4
          end
          local.get 3
          local.get 2
          local.get 4
          i32.add
          local.tee 2
          i32.const 12
          i32.add
          i32.store offset=4
          local.get 2
          local.get 1
          i32.store offset=8
          local.get 2
          i32.const 82
          i32.store offset=4
          local.get 2
          local.get 5
          i32.store
          local.get 0
          local.get 2
          i32.store offset=8
          br 1 (;@2;)
        end
        local.get 1
        local.get 5
        local.get 3
        i32.const 36
        i32.or
        i32.lt_u
        if (result i32)  ;; label = @3
          local.get 1
          i32.const 36
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 1
          i32.load offset=4
          local.tee 4
          i32.sub
          i32.const 3
          i32.and
        else
          local.get 3
        end
        local.get 4
        i32.add
        local.tee 5
        i32.const 36
        i32.add
        i32.store offset=4
        local.get 5
        local.get 2
        i32.load offset=32
        i32.store offset=32
        local.get 5
        local.get 2
        v128.load offset=16 align=4
        v128.store offset=16 align=4
        local.get 5
        local.get 2
        v128.load align=4
        v128.store align=4
        local.get 2
        i32.load offset=36
        local.tee 4
        i32.const 192
        i32.and
        i32.const 128
        i32.eq
        if  ;; label = @3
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
          local.tee 4
          i32.store offset=36
        end
        local.get 0
        i32.load
        local.tee 2
        i32.load offset=8
        local.get 2
        i32.load offset=4
        local.tee 1
        i32.sub
        local.set 6
        i32.const 0
        local.get 1
        i32.sub
        i32.const 3
        i32.and
        local.tee 3
        i32.const 12
        i32.or
        local.set 7
        local.get 0
        i32.load offset=8
        local.set 8
        local.get 4
        i32.const 8
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 6
          local.get 7
          i32.lt_u
          if  ;; label = @4
            local.get 2
            i32.const 12
            i32.const 4
            call $fn_232
            i32.const 0
            local.get 2
            i32.load offset=4
            local.tee 1
            i32.sub
            i32.const 3
            i32.and
            local.set 3
          end
          local.get 2
          local.get 1
          local.get 3
          i32.add
          local.tee 1
          i32.const 12
          i32.add
          i32.store offset=4
          local.get 1
          local.get 5
          i32.store offset=8
          local.get 1
          i32.const 83
          i32.store offset=4
          local.get 1
          local.get 8
          i32.store
          local.get 0
          local.get 1
          i32.store offset=8
          br 1 (;@2;)
        end
        local.get 6
        local.get 7
        i32.lt_u
        if  ;; label = @3
          local.get 2
          i32.const 12
          i32.const 4
          call $fn_232
          i32.const 0
          local.get 2
          i32.load offset=4
          local.tee 1
          i32.sub
          i32.const 3
          i32.and
          local.set 3
        end
        local.get 2
        local.get 1
        local.get 3
        i32.add
        local.tee 1
        i32.const 12
        i32.add
        i32.store offset=4
        local.get 1
        local.get 5
        i32.store offset=8
        local.get 1
        i32.const 84
        i32.store offset=4
        local.get 1
        local.get 8
        i32.store
        local.get 0
        local.get 1
        i32.store offset=8
      end
      local.get 0
      local.get 0
      i32.load offset=16
      i32.const 1
      i32.add
      i32.store offset=16
    end)
  ;; Function 2697
  (func $fn_2697 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 12
    global.set 0
    local.get 12
    local.get 1
    i32.store offset=108
    local.get 12
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          local.get 2
          i32.sub
          i32.const 12
          i32.div_s
          local.tee 10
          i32.const 101
          i32.ge_u
          if  ;; label = @4
            local.get 10
            call $malloc
            local.tee 16
            local.set 9
            local.get 16
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 9
          local.set 7
          local.get 2
          local.set 1
          loop  ;; label = @4
            local.get 1
            local.get 3
            i32.eq
            if  ;; label = @5
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 0
                local.get 12
                i32.const 108
                i32.add
                local.tee 1
                call $fn_426
                i32.const 1
                local.get 10
                select
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_426
                  if  ;; label = @8
                    local.get 5
                    local.get 5
                    i32.load
                    i32.const 2
                    i32.or
                    i32.store
                  end
                  loop  ;; label = @8
                    local.get 2
                    local.get 3
                    i32.eq
                    br_if 6 (;@2;)
                    local.get 9
                    i32.load8_u
                    i32.const 2
                    i32.eq
                    br_if 7 (;@1;)
                    local.get 9
                    i32.const 1
                    i32.add
                    local.set 9
                    local.get 2
                    i32.const 12
                    i32.add
                    local.set 2
                    br 0 (;@8;)
                  end
                  unreachable
                end
                block (result i32)  ;; label = @7
                  local.get 0
                  i32.load
                  local.tee 1
                  i32.load offset=12
                  local.tee 7
                  local.get 1
                  i32.load offset=16
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=36
                    call_indirect (type 1)
                    br 1 (;@7;)
                  end
                  local.get 7
                  i32.load
                end
                local.set 13
                local.get 6
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  local.get 13
                  local.get 4
                  i32.load
                  i32.load offset=28
                  call_indirect (type 3)
                  local.set 13
                end
                local.get 8
                i32.const 1
                i32.add
                local.set 14
                i32.const 0
                local.set 17
                local.get 9
                local.set 7
                local.get 2
                local.set 1
                loop  ;; label = @7
                  local.get 1
                  local.get 3
                  i32.eq
                  if  ;; label = @8
                    local.get 14
                    local.set 8
                    local.get 17
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 0
                    call $fn_1398
                    drop
                    local.get 9
                    local.set 7
                    local.get 2
                    local.set 1
                    local.get 10
                    local.get 11
                    i32.add
                    i32.const 2
                    i32.lt_u
                    br_if 2 (;@6;)
                    loop  ;; label = @9
                      local.get 1
                      local.get 3
                      i32.eq
                      if  ;; label = @10
                        br 4 (;@6;)
                      else
                        block  ;; label = @11
                          local.get 7
                          i32.load8_u
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=4
                          local.get 1
                          i32.load8_s offset=11
                          local.tee 14
                          local.get 14
                          i32.const 0
                          i32.lt_s
                          select
                          local.get 8
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 7
                          i32.const 0
                          i32.store8
                          local.get 11
                          i32.const 1
                          i32.sub
                          local.set 11
                        end
                        local.get 7
                        i32.const 1
                        i32.add
                        local.set 7
                        local.get 1
                        i32.const 12
                        i32.add
                        local.set 1
                        br 1 (;@9;)
                      end
                      unreachable
                    end
                    unreachable
                  else
                    block  ;; label = @9
                      local.get 7
                      i32.load8_u
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 8
                      i32.const 2
                      i32.shl
                      local.get 1
                      i32.load
                      local.get 1
                      local.get 1
                      i32.load8_s offset=11
                      i32.const 0
                      i32.lt_s
                      select
                      i32.add
                      i32.load
                      local.set 15
                      block  ;; label = @10
                        local.get 6
                        if (result i32)  ;; label = @11
                          local.get 15
                        else
                          local.get 4
                          local.get 15
                          local.get 4
                          i32.load
                          i32.load offset=28
                          call_indirect (type 3)
                        end
                        local.get 13
                        i32.eq
                        if  ;; label = @11
                          i32.const 1
                          local.set 17
                          local.get 1
                          i32.load offset=4
                          local.get 1
                          i32.load8_s offset=11
                          local.tee 15
                          local.get 15
                          i32.const 0
                          i32.lt_s
                          select
                          local.get 14
                          i32.ne
                          br_if 2 (;@9;)
                          local.get 7
                          i32.const 2
                          i32.store8
                          local.get 11
                          i32.const 1
                          i32.add
                          local.set 11
                          br 1 (;@10;)
                        end
                        local.get 7
                        i32.const 0
                        i32.store8
                      end
                      local.get 10
                      i32.const 1
                      i32.sub
                      local.set 10
                    end
                    local.get 7
                    i32.const 1
                    i32.add
                    local.set 7
                    local.get 1
                    i32.const 12
                    i32.add
                    local.set 1
                    br 1 (;@7;)
                  end
                  unreachable
                end
                unreachable
              end
              unreachable
            else
              local.get 7
              i32.const 1
              i32.const 2
              local.get 1
              i32.load offset=4
              local.get 1
              i32.load8_s offset=11
              local.tee 8
              local.get 8
              i32.const 0
              i32.lt_s
              select
              local.tee 8
              select
              i32.store8
              local.get 7
              i32.const 1
              i32.add
              local.set 7
              local.get 1
              i32.const 12
              i32.add
              local.set 1
              local.get 11
              local.get 8
              i32.eqz
              local.tee 8
              i32.add
              local.set 11
              local.get 10
              local.get 8
              i32.sub
              local.set 10
              br 1 (;@4;)
            end
            unreachable
          end
          unreachable
        end
        call $fn_237
        unreachable
      end
      local.get 5
      local.get 5
      i32.load
      i32.const 4
      i32.or
      i32.store
    end
    local.get 16
    call $free
    local.get 12
    i32.const 112
    i32.add
    global.set 0
    local.get 2)
  ;; Function 2698
  (func $fn_2698 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 12
    global.set 0
    local.get 12
    local.get 1
    i32.store offset=108
    local.get 12
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          local.get 2
          i32.sub
          i32.const 12
          i32.div_s
          local.tee 10
          i32.const 101
          i32.ge_u
          if  ;; label = @4
            local.get 10
            call $malloc
            local.tee 15
            local.set 9
            local.get 15
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 9
          local.set 7
          local.get 2
          local.set 1
          loop  ;; label = @4
            local.get 1
            local.get 3
            i32.eq
            if  ;; label = @5
              i32.const 0
              local.set 8
              loop  ;; label = @6
                local.get 0
                local.get 12
                i32.const 108
                i32.add
                local.tee 1
                call $fn_411
                i32.const 1
                local.get 10
                select
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_411
                  if  ;; label = @8
                    local.get 5
                    local.get 5
                    i32.load
                    i32.const 2
                    i32.or
                    i32.store
                  end
                  loop  ;; label = @8
                    local.get 2
                    local.get 3
                    i32.eq
                    br_if 6 (;@2;)
                    local.get 9
                    i32.load8_u
                    i32.const 2
                    i32.eq
                    br_if 7 (;@1;)
                    local.get 9
                    i32.const 1
                    i32.add
                    local.set 9
                    local.get 2
                    i32.const 12
                    i32.add
                    local.set 2
                    br 0 (;@8;)
                  end
                  unreachable
                end
                block (result i32)  ;; label = @7
                  local.get 0
                  i32.load
                  local.tee 1
                  i32.load offset=12
                  local.tee 7
                  local.get 1
                  i32.load offset=16
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=36
                    call_indirect (type 1)
                    br 1 (;@7;)
                  end
                  local.get 7
                  i32.load8_u
                end
                local.set 1
                local.get 8
                i32.const 1
                i32.add
                local.set 13
                i32.const 0
                local.set 16
                local.get 6
                if (result i32)  ;; label = @7
                  local.get 1
                else
                  local.get 4
                  local.get 1
                  i32.extend8_s
                  local.get 4
                  i32.load
                  i32.load offset=12
                  call_indirect (type 3)
                end
                i32.const 255
                i32.and
                local.set 17
                local.get 9
                local.set 7
                local.get 2
                local.set 1
                loop  ;; label = @7
                  local.get 1
                  local.get 3
                  i32.eq
                  if  ;; label = @8
                    local.get 13
                    local.set 8
                    local.get 16
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 0
                    call $fn_1399
                    drop
                    local.get 9
                    local.set 7
                    local.get 2
                    local.set 1
                    local.get 10
                    local.get 11
                    i32.add
                    i32.const 2
                    i32.lt_u
                    br_if 2 (;@6;)
                    loop  ;; label = @9
                      local.get 1
                      local.get 3
                      i32.eq
                      if  ;; label = @10
                        br 4 (;@6;)
                      else
                        block  ;; label = @11
                          local.get 7
                          i32.load8_u
                          i32.const 2
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 1
                          i32.load offset=4
                          local.get 1
                          i32.load8_s offset=11
                          local.tee 13
                          local.get 13
                          i32.const 0
                          i32.lt_s
                          select
                          local.get 8
                          i32.eq
                          br_if 0 (;@11;)
                          local.get 7
                          i32.const 0
                          i32.store8
                          local.get 11
                          i32.const 1
                          i32.sub
                          local.set 11
                        end
                        local.get 7
                        i32.const 1
                        i32.add
                        local.set 7
                        local.get 1
                        i32.const 12
                        i32.add
                        local.set 1
                        br 1 (;@9;)
                      end
                      unreachable
                    end
                    unreachable
                  else
                    block  ;; label = @9
                      local.get 7
                      i32.load8_u
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load
                      local.get 1
                      local.get 1
                      i32.load8_s offset=11
                      i32.const 0
                      i32.lt_s
                      select
                      local.get 8
                      i32.add
                      i32.load8_s
                      local.set 14
                      block  ;; label = @10
                        local.get 6
                        if (result i32)  ;; label = @11
                          local.get 14
                        else
                          local.get 4
                          local.get 14
                          local.get 4
                          i32.load
                          i32.load offset=12
                          call_indirect (type 3)
                        end
                        i32.const 255
                        i32.and
                        local.get 17
                        i32.eq
                        if  ;; label = @11
                          i32.const 1
                          local.set 16
                          local.get 1
                          i32.load offset=4
                          local.get 1
                          i32.load8_s offset=11
                          local.tee 14
                          local.get 14
                          i32.const 0
                          i32.lt_s
                          select
                          local.get 13
                          i32.ne
                          br_if 2 (;@9;)
                          local.get 7
                          i32.const 2
                          i32.store8
                          local.get 11
                          i32.const 1
                          i32.add
                          local.set 11
                          br 1 (;@10;)
                        end
                        local.get 7
                        i32.const 0
                        i32.store8
                      end
                      local.get 10
                      i32.const 1
                      i32.sub
                      local.set 10
                    end
                    local.get 7
                    i32.const 1
                    i32.add
                    local.set 7
                    local.get 1
                    i32.const 12
                    i32.add
                    local.set 1
                    br 1 (;@7;)
                  end
                  unreachable
                end
                unreachable
              end
              unreachable
            else
              local.get 7
              i32.const 1
              i32.const 2
              local.get 1
              i32.load offset=4
              local.get 1
              i32.load8_s offset=11
              local.tee 8
              local.get 8
              i32.const 0
              i32.lt_s
              select
              local.tee 8
              select
              i32.store8
              local.get 7
              i32.const 1
              i32.add
              local.set 7
              local.get 1
              i32.const 12
              i32.add
              local.set 1
              local.get 11
              local.get 8
              i32.eqz
              local.tee 8
              i32.add
              local.set 11
              local.get 10
              local.get 8
              i32.sub
              local.set 10
              br 1 (;@4;)
            end
            unreachable
          end
          unreachable
        end
        call $fn_237
        unreachable
      end
      local.get 5
      local.get 5
      i32.load
      i32.const 4
      i32.or
      i32.store
    end
    local.get 15
    call $free
    local.get 12
    i32.const 112
    i32.add
    global.set 0
    local.get 2)
  ;; Function 2699
  (func $fn_2699 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    local.get 2
    local.get 1
    i32.sub
    local.tee 3
    i32.const 2147483639
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 10
        i32.le_u
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.store8 offset=11
          br 1 (;@2;)
        end
        local.get 3
        i32.const 7
        i32.or
        local.tee 5
        i32.const 1
        i32.add
        call $allocate_or_abort_207
        local.set 4
        local.get 0
        local.get 5
        i32.const 2147483647
        i32.sub
        i32.store offset=8
        local.get 0
        local.get 4
        i32.store
        local.get 0
        local.get 3
        i32.store offset=4
        local.get 4
        local.set 0
      end
      block  ;; label = @2
        local.get 1
        local.get 2
        i32.eq
        br_if 0 (;@2;)
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        local.get 3
        memory.copy
      end
      local.get 0
      local.get 3
      i32.add
      i32.const 0
      i32.store8
      return
    end
    call $fn_237
    unreachable)

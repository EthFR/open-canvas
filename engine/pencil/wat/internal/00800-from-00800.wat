  ;; Function 800
  ;; Public source: GrFragmentProcessor::cloneAndRegisterAllChildProcessors(GrFragmentProcessor const&) | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  (func $fn_800 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    i32.load offset=20
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.const 16
      i32.add
      local.set 5
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=16
          local.get 6
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.load
            i32.load offset=12
            call_indirect (type 1)
            local.set 2
            local.get 4
            i64.load offset=36 align=4
            local.set 7
            local.get 3
            local.get 2
            i32.store offset=8
            local.get 2
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store offset=4
              local.get 5
              local.get 3
              i32.const 4
              i32.add
              call $fn_311
              drop
              local.get 3
              i32.load offset=4
              local.set 2
              local.get 3
              i32.const 0
              i32.store offset=4
              local.get 2
              i32.eqz
              br_if 2 (;@3;)
              local.get 2
              local.get 2
              i32.load
              i32.load offset=4
              call_indirect (type 0)
              br 2 (;@3;)
            end
            local.get 2
            local.get 7
            i32.wrap_i64
            local.tee 4
            i32.store offset=36
            local.get 2
            local.get 7
            i64.const 32
            i64.shr_u
            i64.store8 offset=40
            local.get 2
            i32.load8_u offset=32
            i32.const 64
            i32.and
            if  ;; label = @5
              local.get 0
              local.get 0
              i32.load offset=32
              i32.const 64
              i32.or
              i32.store offset=32
            end
            block  ;; label = @5
              local.get 4
              i32.const 1
              i32.sub
              i32.const 1
              i32.gt_u
              br_if 0 (;@5;)
              local.get 2
              i32.load8_u offset=32
              i32.const 24
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              local.get 0
              i32.load offset=32
              i32.const 8
              i32.or
              i32.store offset=32
            end
            local.get 2
            local.get 0
            i32.store offset=28
            local.get 5
            local.get 3
            i32.const 8
            i32.add
            call $fn_311
            drop
            local.get 3
            i32.load offset=8
            local.set 2
            local.get 3
            i32.const 0
            i32.store offset=8
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            local.get 2
            i32.load
            i32.load offset=4
            call_indirect (type 0)
            br 1 (;@3;)
          end
          local.get 3
          i32.const 0
          i32.store offset=12
          local.get 5
          local.get 3
          i32.const 12
          i32.add
          call $fn_311
          drop
          local.get 3
          i32.load offset=12
          local.set 2
          local.get 3
          i32.const 0
          i32.store offset=12
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=4
          call_indirect (type 0)
        end
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 1
        i32.load offset=20
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 801
  ;; Public source: GrSkSLFP::addChild(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, bool) | src/gpu/ganesh/effects/GrSkSLFP.cpp | match: exact
  (func $fn_801 (type 4) (param i32 i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=20
    local.set 4
    local.get 0
    block (result i32)  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=32
        br 1 (;@1;)
      end
      local.get 1
      if (result i32)  ;; label = @2
        local.get 1
        i32.load offset=32
        i32.const -8
        i32.or
      else
        i32.const -1
      end
      local.get 0
      i32.load offset=32
      i32.and
    end
    i32.const -5
    i32.and
    i32.store offset=32
    local.get 3
    local.get 0
    i32.load offset=44
    i32.load offset=60
    local.get 4
    i32.const 3
    i32.shl
    i32.add
    i64.load align=4
    local.tee 5
    i64.store
    local.get 3
    local.get 5
    i64.store offset=8
    local.get 0
    local.get 1
    local.get 3
    call $fn_465
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 802
  ;; Initial table slot: 6606, 6614, 6618, 6620, 6636, 6655, 6679, 6686, 6688, 6727, 6740, 6775, 6776, 6789, 6821
  (func $fn_802 (type 9) (param i32 i32 i32 i32 i32)
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 0
    i32.load
    call_indirect (type 6))
  ;; Function 803
  ;; Initial table slot: 6591, 6597, 6599, 6601, 6608, 6616, 6634, 6657, 6695, 6702, 6705, 6810, 6814, 6815, 6819
  (func $fn_803 (type 6) (param i32 i32 i32 i32)
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load
    call_indirect (type 4))
  ;; Function 804
  ;; Public source: void sort_r_simple<>(void*, unsigned long, unsigned long, int (*)(void const*, void const*)) | match: likely
  (func $fn_804 (type 6) (param i32 i32 i32 i32)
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
        call $fn_804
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
  ;; Function 805
  ;; Public source: hb_vector_t<hb_pair_t<double, Triple>, false>::alloc(unsigned int, bool) | third_party/externals/harfbuzz/src/hb-subset-instancer-solver.cc | match: exact
  (func $fn_805 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.load
    local.tee 3
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      local.get 1
      local.get 3
      i32.le_u
      if  ;; label = @2
        i32.const 1
        return
      end
      local.get 3
      local.set 2
      loop  ;; label = @2
        local.get 1
        local.get 2
        local.get 2
        i32.const 1
        i32.shr_u
        i32.add
        i32.const 8
        i32.add
        local.tee 2
        i32.gt_u
        br_if 0 (;@2;)
      end
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 134217728
        i32.ge_u
        if  ;; label = @3
          local.get 3
          i32.const -1
          i32.xor
          local.set 2
          i32.const 0
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 1
              local.get 3
              i32.const 1
              i32.sub
              i32.const -3
              i32.gt_u
              br_if 1 (;@4;)
              local.get 0
              i32.load offset=8
              call $free
              br 1 (;@4;)
            end
            local.get 0
            i32.load offset=8
            local.set 1
            block  ;; label = @5
              local.get 3
              if (result i32)  ;; label = @6
                local.get 1
              else
                local.get 1
                br_if 1 (;@5;)
                i32.const 0
              end
              local.get 2
              i32.const 5
              i32.shl
              call $fn_229
              local.tee 1
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 5
            i32.shl
            call $malloc
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=4
            i32.const 5
            i32.shl
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 0
            i32.load offset=8
            local.get 3
            memory.copy
          end
          local.get 0
          local.get 1
          i32.store offset=8
          i32.const 1
          br 1 (;@2;)
        end
        local.get 0
        i32.load
        local.tee 1
        local.get 2
        i32.ge_u
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 1
        i32.const -1
        i32.xor
        local.set 2
        i32.const 0
      end
      local.set 4
      local.get 0
      local.get 2
      i32.store
    end
    local.get 4)
  ;; Function 806
  ;; Public source: SkPDFStreamOut(std::__2::unique_ptr<SkPDFDict, std::__2::default_delete<SkPDFDict>>, std::__2::unique_ptr<SkStreamAsset, std::__2::default_delete<SkStreamAsset>>, SkPDFDocument*, SkPDFSteamCompressionEnabled) | src/pdf/SkPDFTypes.cpp | match: likely
  (func $fn_806 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 2
    i32.const 1
    i32.atomic.rmw.add offset=2940
    local.set 6
    block  ;; label = @1
      local.get 2
      i32.load offset=3080
      local.tee 7
      if  ;; label = @2
        local.get 2
        i32.const 1
        i32.atomic.rmw.add offset=2944
        drop
        i32.const 24
        call $allocate_or_abort_207
        local.tee 4
        local.get 6
        i32.store offset=20
        local.get 4
        local.get 2
        i32.store offset=16
        local.get 4
        local.get 3
        i32.store8 offset=12
        local.get 4
        local.get 1
        i32.store offset=8
        local.get 4
        local.get 0
        i32.store offset=4
        local.get 4
        i32.const 1833592
        i32.store
        local.get 5
        local.get 4
        i32.store offset=24
        local.get 7
        local.get 5
        i32.const 8
        i32.add
        local.tee 1
        local.get 7
        i32.load
        i32.load offset=12
        call_indirect (type 2)
        local.get 1
        local.get 5
        i32.load offset=24
        local.tee 0
        i32.eq
        if (result i32)  ;; label = @3
          i32.const 16
        else
          local.get 0
          i32.eqz
          br_if 2 (;@1;)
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
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 3
      local.get 2
      local.get 6
      call $fn_4202
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=4
        call_indirect (type 0)
      end
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        call $fn_2291
        local.get 0
        i32.load offset=12
        drop
        local.get 0
        i32.load offset=4
        call $free
      end
      local.get 0
      call $free
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 6)
  ;; Function 807
  ;; Public source: std::__2::pair<SkPDFUnion, SkPDFUnion>* std::__2::vector<std::__2::pair<SkPDFUnion, SkPDFUnion>, std::__2::allocator<std::__2::pair<SkPDFUnion, SkPDFUnion>>>::__emplace_back_slow_path<SkPDFUnion, SkPDFUnion>(SkPDFUnion&&, SkPDFUnion&&) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_807 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.get 0
      i32.load
      local.tee 4
      i32.sub
      local.tee 5
      i32.const 4
      i32.shr_s
      i32.const 1
      i32.add
      local.tee 3
      i32.const 268435456
      i32.lt_u
      if  ;; label = @2
        local.get 5
        i32.const 268435455
        local.get 0
        i32.load offset=8
        local.get 4
        i32.sub
        local.tee 4
        i32.const 3
        i32.shr_s
        local.tee 6
        local.get 3
        local.get 3
        local.get 6
        i32.lt_u
        select
        local.get 4
        i32.const 2147483632
        i32.ge_u
        select
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.const 268435456
          i32.ge_u
          br_if 2 (;@1;)
          local.get 3
          i32.const 4
          i32.shl
          call $allocate_or_abort_207
        else
          i32.const 0
        end
        local.tee 4
        i32.add
        local.get 1
        local.get 2
        call $fn_773
        local.set 1
        local.get 0
        i32.load
        local.tee 2
        local.get 0
        i32.load offset=4
        local.tee 5
        local.get 1
        local.get 2
        local.get 5
        i32.sub
        i32.add
        local.tee 2
        call $fn_4204
        local.get 0
        local.get 1
        i32.const 16
        i32.add
        local.tee 5
        i32.store offset=4
        local.get 0
        i32.load
        local.set 1
        local.get 0
        local.get 2
        i32.store
        local.get 0
        i32.load offset=8
        drop
        local.get 0
        local.get 4
        local.get 3
        i32.const 4
        i32.shl
        i32.add
        i32.store offset=8
        local.get 1
        if  ;; label = @3
          local.get 1
          call $free
        end
        local.get 5
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 808
  ;; Public source: SkPDFArray::appendRef(SkPDFIndirectReference) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_808 (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 13
    i32.store8 offset=12
    local.get 2
    local.get 1
    i32.store offset=8
    block  ;; label = @1
      local.get 0
      i32.load offset=8
      local.tee 3
      local.get 0
      i32.load offset=12
      i32.lt_u
      if  ;; label = @2
        local.get 3
        local.get 1
        i32.store
        local.get 3
        i32.const 13
        i32.store8 offset=4
        local.get 0
        local.get 3
        i32.const 8
        i32.add
        i32.store offset=8
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 2
      i32.const 8
      i32.add
      call $fn_1173
      local.set 1
      local.get 2
      i32.load8_u offset=12
      local.set 3
      local.get 0
      local.get 1
      i32.store offset=8
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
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
  ;; Function 809
  ;; Public source: AlmostBequalUlps(float, float) | src/pathops/SkPathOpsTypes.cpp | match: exact
  (func $fn_809 (type 65) (param f32 f32) (result i32)
    (local i32 i32 f32 f32)
    local.get 1
    f32.abs
    local.set 4
    block (result i32)  ;; label = @1
      local.get 0
      f32.abs
      local.tee 5
      f32.const 0x1p-23 (;=1.19209e-07;)
      f32.le
      if  ;; label = @2
        i32.const 1
        local.get 4
        f32.const 0x1p-23 (;=1.19209e-07;)
        f32.le
        br_if 1 (;@1;)
        drop
      end
      i32.const 0
      local.get 5
      i32.reinterpret_f32
      i32.sub
      local.get 0
      i32.reinterpret_f32
      local.tee 2
      local.get 2
      i32.const 0
      i32.lt_s
      select
      local.tee 2
      i32.const 0
      local.get 4
      i32.reinterpret_f32
      i32.sub
      local.get 1
      i32.reinterpret_f32
      local.tee 3
      local.get 3
      i32.const 0
      i32.lt_s
      select
      local.tee 3
      i32.const 2
      i32.add
      i32.lt_s
      local.get 3
      local.get 2
      i32.const 2
      i32.add
      i32.lt_s
      i32.and
    end)
  ;; Function 810
  ;; Public source: ReadHuffmanCode | match: likely
  (func $fn_810 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 8
    global.set 0
    local.get 1
    i32.const 24
    i32.add
    local.tee 6
    i32.const 1
    call $via_image_encode_to_bytes_456
    local.set 10
    local.get 0
    i32.const 2
    i32.shl
    local.tee 5
    if  ;; label = @1
      local.get 2
      i32.const 0
      local.get 5
      memory.fill
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 10
          if  ;; label = @4
            local.get 6
            i32.const 1
            call $via_image_encode_to_bytes_456
            local.get 2
            local.get 6
            i32.const 8
            i32.const 1
            local.get 6
            i32.const 1
            call $via_image_encode_to_bytes_456
            select
            call $via_image_encode_to_bytes_456
            i32.const 2
            i32.shl
            i32.add
            i32.const 1
            i32.store
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 2
            local.get 6
            i32.const 8
            call $via_image_encode_to_bytes_456
            i32.const 2
            i32.shl
            i32.add
            i32.const 1
            i32.store
            br 1 (;@3;)
          end
          local.get 8
          i32.const 0
          i32.const 76
          memory.fill
          local.get 6
          i32.const 4
          call $via_image_encode_to_bytes_456
          i32.const 4
          i32.add
          local.tee 5
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 8
              local.get 4
              i32.const 841968
              i32.add
              i32.load8_u
              i32.const 2
              i32.shl
              i32.add
              local.get 6
              i32.const 3
              call $via_image_encode_to_bytes_456
              i32.store
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            i32.const 128
            local.get 8
            i32.const 76
            i32.add
            local.tee 7
            call $fn_4475
            i32.eqz
            br_if 0 (;@4;)
            local.get 7
            i32.const 7
            local.get 8
            i32.const 19
            call $fn_4476
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.set 10
            local.get 6
            i32.const 1
            call $via_image_encode_to_bytes_456
            if  ;; label = @5
              local.get 6
              local.get 6
              i32.const 3
              call $via_image_encode_to_bytes_456
              i32.const 1
              i32.shl
              i32.const 2
              i32.add
              call $via_image_encode_to_bytes_456
              i32.const 2
              i32.add
              local.tee 10
              local.get 0
              i32.gt_s
              br_if 1 (;@4;)
            end
            block  ;; label = @5
              local.get 0
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              i32.const 8
              local.set 12
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 10
                i32.eqz
                br_if 1 (;@5;)
                local.get 1
                i32.load offset=44
                local.tee 7
                i32.const 32
                i32.ge_s
                if  ;; label = @7
                  local.get 6
                  call $fn_1670
                  local.get 1
                  i32.load offset=44
                  local.set 7
                end
                local.get 1
                local.get 7
                local.get 8
                i32.load offset=92
                i32.load
                local.get 1
                i64.load offset=24
                local.get 7
                i32.const 63
                i32.and
                i64.extend_i32_u
                i64.shr_u
                i32.wrap_i64
                i32.const 127
                i32.and
                i32.const 2
                i32.shl
                i32.add
                local.tee 5
                i32.load8_u
                i32.add
                i32.store offset=44
                block  ;; label = @7
                  local.get 5
                  i32.load16_u offset=2
                  local.tee 9
                  i32.const 15
                  i32.le_u
                  if  ;; label = @8
                    local.get 2
                    local.get 4
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 9
                    i32.store
                    local.get 9
                    local.get 12
                    local.get 9
                    select
                    local.set 12
                    local.get 4
                    i32.const 1
                    i32.add
                    local.set 4
                    br 1 (;@7;)
                  end
                  local.get 9
                  i32.const 16
                  i32.sub
                  local.tee 5
                  i32.const 841990
                  i32.add
                  i32.load8_u
                  local.get 6
                  local.get 5
                  i32.const 841987
                  i32.add
                  i32.load8_u
                  call $via_image_encode_to_bytes_456
                  i32.add
                  local.tee 11
                  local.get 4
                  i32.add
                  local.tee 5
                  local.get 0
                  i32.gt_s
                  br_if 3 (;@4;)
                  local.get 11
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  local.get 12
                  i32.const 0
                  local.get 9
                  i32.const 16
                  i32.eq
                  select
                  local.set 13
                  block  ;; label = @8
                    local.get 11
                    i32.const 4
                    i32.ge_u
                    if  ;; label = @9
                      local.get 2
                      local.get 4
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 9
                      local.get 4
                      local.get 11
                      i32.const 2147483644
                      i32.and
                      local.tee 14
                      i32.add
                      local.set 4
                      local.get 13
                      i32x4.splat
                      local.set 15
                      i32.const 0
                      local.set 7
                      loop  ;; label = @10
                        local.get 9
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 15
                        v128.store align=4
                        local.get 7
                        i32.const 4
                        i32.add
                        local.tee 7
                        local.get 14
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 11
                      local.get 14
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 2
                      local.get 4
                      i32.const 2
                      i32.shl
                      i32.add
                      local.get 13
                      i32.store
                      local.get 4
                      i32.const 1
                      i32.add
                      local.tee 4
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 5
                  local.set 4
                end
                local.get 10
                i32.const 1
                i32.sub
                local.set 10
                local.get 0
                local.get 4
                i32.gt_s
                br_if 0 (;@6;)
              end
            end
            local.get 8
            i32.const 76
            i32.add
            call $fn_1448
            br 1 (;@3;)
          end
          local.get 8
          i32.const 76
          i32.add
          call $fn_1448
          block  ;; label = @4
            local.get 1
            i32.load
            br_table 0 (;@4;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 2 (;@2;) 0 (;@4;) 2 (;@2;)
          end
          local.get 1
          i32.const 3
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        i32.load offset=48
        br_if 0 (;@2;)
        local.get 3
        i32.const 8
        local.get 2
        local.get 0
        call $fn_4476
        local.tee 4
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 4
      block  ;; label = @2
        local.get 1
        i32.load
        br_table 0 (;@2;) 1 (;@1;) 1 (;@1;) 1 (;@1;) 1 (;@1;) 0 (;@2;) 1 (;@1;)
      end
      local.get 1
      i32.const 3
      i32.store
    end
    local.get 8
    i32.const 96
    i32.add
    global.set 0
    local.get 4)
  ;; Function 811
  ;; Public source: VP8PutBitUniform | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_811 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 3
    i32.const 1
    i32.shr_s
    local.set 2
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      local.get 0
      i32.load offset=4
      i32.add
      i32.store offset=4
      local.get 3
      local.get 2
      i32.sub
      local.set 2
    end
    local.get 0
    local.get 2
    i32.store
    block  ;; label = @1
      local.get 2
      i32.const 126
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.shl
      i32.store offset=4
      local.get 0
      local.get 0
      i32.load offset=12
      local.tee 3
      i32.const 1
      i32.add
      i32.store offset=12
      local.get 0
      local.get 2
      i32.const 830928
      i32.add
      i32.load8_u
      i32.store
      local.get 3
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      call $via_image_encode_to_bytes_1306
    end
    local.get 1)
  ;; Function 812
  ;; Public source: hb_bit_set_t::previous(unsigned int*) const | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: exact
  (func $fn_812 (type 3) (param i32 i32) (result i32)
    (local i64 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.tee 5
    i32.const -1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.const -1
      local.set 3
      block  ;; label = @2
        local.get 0
        i32.load offset=28
        i32.const 1
        i32.sub
        local.tee 1
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        local.set 4
        local.get 0
        i32.load offset=20
        local.set 5
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 4
                local.get 5
                local.get 1
                i32.const 3
                i32.shl
                i32.add
                local.tee 3
                i32.load offset=4
                i32.const 72
                i32.mul
                i32.add
                local.tee 0
                i32.load
                i32.const 1
                i32.add
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;)
              end
              local.get 0
              v128.load offset=8 align=8
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i64x2.ne
              v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
              v128.and
              local.get 0
              v128.load offset=24 align=8
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i64x2.ne
              v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
              v128.and
              i16x8.narrow_i32x4_u
              local.get 0
              v128.load offset=40 align=8
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i64x2.ne
              v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
              v128.and
              local.get 0
              v128.load offset=56 align=8
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i64x2.ne
              v128.const i32x4 0x0000ffff 0x00000000 0x0000ffff 0x00000000
              v128.and
              i16x8.narrow_i32x4_u
              i16x8.narrow_i32x4_u
              v128.any_true
              br_if 1 (;@4;)
              local.get 0
              i32.const 0
              i32.store
            end
            i32.const -1
            local.set 3
            local.get 1
            i32.const 0
            i32.gt_s
            local.get 1
            i32.const 1
            i32.sub
            local.set 1
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
        local.get 3
        i32.load
        i32.const 9
        i32.shl
        local.set 3
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i64.load offset=64
            local.tee 2
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 448
              local.set 1
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=56
            local.tee 2
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 384
              local.set 1
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=48
            local.tee 2
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 320
              local.set 1
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=40
            local.tee 2
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 256
              local.set 1
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=32
            local.tee 2
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 192
              local.set 1
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=24
            local.tee 2
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 128
              local.set 1
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=16
            local.tee 2
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 64
              local.set 1
              br 1 (;@4;)
            end
            i32.const 0
            local.tee 1
            local.get 0
            i64.load offset=8
            local.tee 2
            i64.eqz
            br_if 1 (;@3;)
            drop
          end
          local.get 1
          local.get 2
          i64.clz
          i32.wrap_i64
          i32.or
          i32.const 63
          i32.xor
        end
        local.get 3
        i32.add
        local.set 3
      end
      local.get 3
      i32.store
      local.get 3
      i32.const -1
      i32.ne
      return
    end
    local.get 5
    i32.const 9
    i32.shr_u
    local.set 6
    local.get 0
    i32.load offset=20
    local.set 8
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 9
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 9
      i32.const 1
      i32.sub
      local.set 7
      loop  ;; label = @2
        block  ;; label = @3
          local.get 8
          local.get 3
          local.get 7
          i32.add
          i32.const 1
          i32.shr_u
          local.tee 4
          i32.const 3
          i32.shl
          i32.add
          i32.load
          local.tee 10
          local.get 6
          i32.gt_s
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.sub
            local.set 7
            br 1 (;@3;)
          end
          local.get 6
          local.get 10
          i32.eq
          if  ;; label = @4
            local.get 4
            local.set 3
            br 3 (;@1;)
          end
          local.get 4
          i32.const 1
          i32.add
          local.set 3
        end
        local.get 3
        local.get 7
        i32.le_s
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        local.get 9
        i32.ge_u
        br_if 0 (;@2;)
        local.get 8
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.tee 7
        i32.load
        local.get 6
        i32.ne
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 5
          i32.const 511
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          i32.const 810032
          local.get 0
          i32.load offset=32
          local.get 7
          i32.load offset=4
          local.tee 4
          i32.const 72
          i32.mul
          i32.add
          local.get 4
          local.get 0
          i32.load offset=28
          i32.ge_u
          select
          i32.const 8
          i32.add
          local.tee 6
          local.get 5
          i32.const 511
          i32.add
          local.tee 5
          i32.const 6
          i32.shr_u
          i32.const 7
          i32.and
          local.tee 4
          i32.const 3
          i32.shl
          i32.add
          i64.load
          i64.const -1
          i64.const -1
          local.get 5
          i32.const 63
          i32.and
          local.tee 5
          i32.const 1
          i32.add
          i64.extend_i32_u
          i64.shl
          i64.const -1
          i64.xor
          local.get 5
          i32.const 63
          i32.eq
          select
          i64.and
          local.tee 2
          i64.const 0
          i64.ne
          if  ;; label = @4
            local.get 4
            local.set 5
            br 3 (;@1;)
          end
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 4
          i32.const 1
          i32.sub
          local.tee 5
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 2
          i64.const 0
          i64.ne
          br_if 2 (;@1;)
          local.get 4
          i32.const 1
          i32.eq
          br_if 0 (;@3;)
          local.get 6
          local.get 4
          i32.const 2
          i32.sub
          local.tee 5
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 2
          i64.const 0
          i64.ne
          br_if 2 (;@1;)
          local.get 4
          i32.const 3
          i32.lt_u
          br_if 0 (;@3;)
          local.get 6
          local.get 4
          i32.const 3
          i32.sub
          local.tee 5
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 2
          i64.const 0
          i64.ne
          br_if 2 (;@1;)
          local.get 4
          i32.const 3
          i32.eq
          br_if 0 (;@3;)
          local.get 6
          local.get 4
          i32.const 4
          i32.sub
          local.tee 5
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 2
          i64.const 0
          i64.ne
          br_if 2 (;@1;)
          local.get 4
          i32.const 5
          i32.lt_u
          br_if 0 (;@3;)
          local.get 6
          local.get 4
          i32.const 5
          i32.sub
          local.tee 5
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 2
          i64.const 0
          i64.ne
          br_if 2 (;@1;)
          local.get 4
          i32.const 5
          i32.eq
          br_if 0 (;@3;)
          local.get 6
          local.get 4
          i32.const 6
          i32.sub
          local.tee 5
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 2
          i64.const 0
          i64.ne
          br_if 2 (;@1;)
          local.get 4
          i32.const 7
          i32.ne
          br_if 0 (;@3;)
          local.get 6
          local.get 4
          i32.const 7
          i32.sub
          local.tee 5
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 2
          i64.const 0
          i64.ne
          br_if 2 (;@1;)
        end
        local.get 1
        i32.const -1
        i32.store
      end
      local.get 3
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 1
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=32
            local.get 8
            local.get 3
            i32.const 1
            i32.sub
            local.tee 1
            i32.const 3
            i32.shl
            i32.add
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
            local.tee 0
            i64.load offset=64
            local.tee 2
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 448
              local.set 3
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=56
            local.tee 2
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 384
              local.set 3
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=48
            local.tee 2
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 320
              local.set 3
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=40
            local.tee 2
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 256
              local.set 3
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=32
            local.tee 2
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 192
              local.set 3
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=24
            local.tee 2
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 128
              local.set 3
              br 1 (;@4;)
            end
            local.get 0
            i64.load offset=16
            local.tee 2
            i64.const 0
            i64.ne
            if  ;; label = @5
              i32.const 64
              local.set 3
              br 1 (;@4;)
            end
            i32.const 0
            local.tee 3
            local.get 0
            i64.load offset=8
            local.tee 2
            i64.eqz
            br_if 1 (;@3;)
            drop
          end
          local.get 3
          local.get 2
          i64.clz
          i32.wrap_i64
          i32.or
          i32.const 63
          i32.xor
        end
        local.get 8
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        i32.load
        i32.const 9
        i32.shl
        i32.or
        i32.store
        i32.const 1
        return
      end
      local.get 1
      i32.const -1
      i32.store
      i32.const 0
      return
    end
    local.get 1
    local.get 2
    i64.clz
    i32.wrap_i64
    local.get 5
    i32.const 6
    i32.shl
    i32.or
    i32.const 63
    i32.xor
    local.tee 0
    i32.store
    local.get 1
    local.get 0
    local.get 7
    i32.load
    i32.const 9
    i32.shl
    i32.add
    i32.store
    i32.const 1)
  ;; Function 813
  ;; Public source: void OT::Layout::Common::CoverageFormat2_4<OT::Layout::SmallTypes>::intersect_set<hb_set_t&, (void*)0>(hb_set_t const&, hb_set_t&) const | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: close
  (func $fn_813 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=2 align=1
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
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
      i32.const 6
      i32.mul
      i32.add
      i32.const 4
      i32.add
      local.set 19
      local.get 1
      i32.const 12
      i32.add
      local.set 13
      local.get 0
      i32.const 4
      i32.add
      local.set 14
      loop  ;; label = @2
        local.get 17
        local.get 14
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
        local.tee 0
        i32.gt_u
        br_if 1 (;@1;)
        local.get 14
        i32.load16_u offset=2 align=1
        local.set 3
        local.get 5
        local.get 0
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 17
        loop  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 1
                                i32.load8_u offset=48
                                i32.eqz
                                if  ;; label = @15
                                  local.get 13
                                  local.get 5
                                  i32.const 4
                                  i32.add
                                  call $fn_221
                                  local.set 0
                                  local.get 5
                                  i32.load offset=4
                                  local.set 9
                                  br 1 (;@14;)
                                end
                                local.get 5
                                i32.load offset=4
                                local.tee 3
                                i32.const -2
                                i32.eq
                                br_if 1 (;@13;)
                                local.get 5
                                local.get 3
                                i32.store offset=8
                                local.get 13
                                local.get 5
                                i32.const 8
                                i32.add
                                call $fn_221
                                drop
                                i32.const 1
                                local.set 0
                                local.get 3
                                i32.const 1
                                i32.add
                                local.tee 9
                                local.get 5
                                i32.load offset=8
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 5
                                  local.get 3
                                  i32.store offset=8
                                  local.get 5
                                  local.get 3
                                  i32.store offset=12
                                  i32.const 0
                                  local.set 9
                                  local.get 13
                                  local.get 5
                                  i32.const 12
                                  i32.add
                                  call $fn_221
                                  if  ;; label = @16
                                    local.get 5
                                    i32.load offset=12
                                    local.set 0
                                    loop  ;; label = @17
                                      block  ;; label = @18
                                        local.get 5
                                        local.get 0
                                        i32.store offset=8
                                        local.get 13
                                        local.get 5
                                        i32.const 12
                                        i32.add
                                        call $fn_221
                                        local.get 5
                                        i32.load offset=8
                                        local.set 3
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 5
                                        i32.load offset=12
                                        local.tee 0
                                        local.get 3
                                        i32.const 1
                                        i32.add
                                        i32.eq
                                        br_if 1 (;@17;)
                                      end
                                    end
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.set 9
                                  end
                                  local.get 9
                                  i32.const -1
                                  i32.ne
                                  local.set 0
                                end
                                local.get 5
                                local.get 9
                                i32.store offset=4
                              end
                              local.get 0
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 9
                              local.get 17
                              i32.gt_u
                              br_if 0 (;@13;)
                              local.get 2
                              i32.load8_u offset=12
                              local.set 0
                              local.get 2
                              i32.load8_u offset=48
                              i32.const 1
                              i32.eq
                              if  ;; label = @14
                                local.get 0
                                i32.const 1
                                i32.and
                                i32.eqz
                                br_if 11 (;@3;)
                                local.get 9
                                i32.const 9
                                i32.shr_u
                                local.set 7
                                local.get 2
                                i32.load offset=32
                                local.set 11
                                block (result i32)  ;; label = @15
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load offset=28
                                    local.tee 3
                                    local.get 2
                                    i32.atomic.load offset=20
                                    local.tee 0
                                    i32.le_u
                                    br_if 0 (;@16;)
                                    local.get 11
                                    local.get 0
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.tee 0
                                    i32.load
                                    local.get 7
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 2
                                    i32.load offset=44
                                    local.get 0
                                    i32.load offset=4
                                    i32.const 72
                                    i32.mul
                                    i32.add
                                    br 1 (;@15;)
                                  end
                                  local.get 3
                                  i32.const 0
                                  i32.le_s
                                  br_if 12 (;@3;)
                                  local.get 3
                                  i32.const 1
                                  i32.sub
                                  local.set 0
                                  i32.const 0
                                  local.set 4
                                  loop  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 11
                                        local.get 0
                                        local.get 4
                                        i32.add
                                        i32.const 1
                                        i32.shr_u
                                        local.tee 10
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        local.tee 8
                                        i32.load
                                        local.tee 3
                                        local.get 7
                                        i32.gt_s
                                        if  ;; label = @19
                                          local.get 10
                                          i32.const 1
                                          i32.sub
                                          local.set 0
                                          br 1 (;@18;)
                                        end
                                        local.get 3
                                        local.get 7
                                        i32.eq
                                        br_if 1 (;@17;)
                                        local.get 10
                                        i32.const 1
                                        i32.add
                                        local.set 4
                                      end
                                      local.get 0
                                      local.get 4
                                      i32.ge_s
                                      br_if 1 (;@16;)
                                      br 14 (;@3;)
                                    end
                                  end
                                  local.get 2
                                  local.get 10
                                  i32.atomic.store offset=20
                                  local.get 2
                                  i32.load offset=44
                                  local.get 8
                                  i32.load offset=4
                                  i32.const 72
                                  i32.mul
                                  i32.add
                                end
                                local.tee 3
                                i32.eqz
                                br_if 11 (;@3;)
                                local.get 2
                                i32.const -1
                                i32.store offset=16
                                local.get 3
                                local.get 9
                                i32.const 3
                                i32.shr_u
                                i32.const 56
                                i32.and
                                i32.add
                                local.tee 0
                                local.get 0
                                i64.load offset=8
                                i64.const -2
                                local.get 9
                                i64.extend_i32_u
                                i64.rotl
                                i64.and
                                i64.store offset=8
                                local.get 3
                                i32.const -1
                                i32.store
                                br 11 (;@3;)
                              end
                              local.get 9
                              i32.const -1
                              i32.eq
                              br_if 10 (;@3;)
                              local.get 0
                              i32.const 1
                              i32.and
                              i32.eqz
                              br_if 10 (;@3;)
                              local.get 2
                              i32.const -1
                              i32.store offset=16
                              local.get 9
                              i32.const 9
                              i32.shr_u
                              local.set 15
                              local.get 2
                              i32.load offset=32
                              local.set 4
                              block  ;; label = @14
                                local.get 2
                                i32.load offset=28
                                local.tee 3
                                local.get 2
                                i32.atomic.load offset=20
                                local.tee 0
                                i32.le_u
                                br_if 0 (;@14;)
                                local.get 4
                                local.get 0
                                i32.const 3
                                i32.shl
                                i32.add
                                local.tee 0
                                i32.load
                                local.get 15
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 2
                                i32.load offset=44
                                local.get 0
                                i32.load offset=4
                                i32.const 72
                                i32.mul
                                i32.add
                                br 6 (;@8;)
                              end
                              local.get 2
                              i32.load offset=40
                              local.set 12
                              block  ;; label = @14
                                local.get 3
                                i32.const 0
                                i32.le_s
                                if  ;; label = @15
                                  i32.const 0
                                  local.set 8
                                  br 1 (;@14;)
                                end
                                local.get 3
                                i32.const 1
                                i32.sub
                                local.set 0
                                i32.const 0
                                local.set 8
                                loop  ;; label = @15
                                  block  ;; label = @16
                                    local.get 4
                                    local.get 0
                                    local.get 8
                                    i32.add
                                    i32.const 1
                                    i32.shr_u
                                    local.tee 3
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    i32.load
                                    local.tee 11
                                    local.get 15
                                    i32.gt_s
                                    if  ;; label = @17
                                      local.get 3
                                      i32.const 1
                                      i32.sub
                                      local.set 0
                                      br 1 (;@16;)
                                    end
                                    local.get 11
                                    local.get 15
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 3
                                      local.set 8
                                      br 8 (;@9;)
                                    end
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.set 8
                                  end
                                  local.get 0
                                  local.get 8
                                  i32.ge_s
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 2
                              i32.load offset=36
                              local.set 0
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 12
                                  i32.const -1
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 0
                                    i32.const 0
                                    i32.lt_s
                                    br_if 12 (;@4;)
                                    local.get 12
                                    i32.const 1
                                    i32.add
                                    local.tee 3
                                    i32.const 0
                                    local.get 3
                                    i32.const 0
                                    i32.gt_s
                                    select
                                    local.set 6
                                    local.get 3
                                    i32.const 2
                                    i32.gt_u
                                    br_if 1 (;@15;)
                                    local.get 0
                                    local.get 3
                                    i32.ge_u
                                    br_if 1 (;@15;)
                                    i32.const 1
                                    local.set 18
                                    local.get 6
                                    local.get 12
                                    local.get 6
                                    local.get 12
                                    i32.gt_u
                                    select
                                    local.tee 3
                                    local.get 0
                                    i32.gt_u
                                    br_if 2 (;@14;)
                                    local.get 3
                                    local.get 0
                                    i32.const 2
                                    i32.shr_u
                                    i32.lt_u
                                    br_if 2 (;@14;)
                                    local.get 0
                                    local.set 3
                                    br 6 (;@10;)
                                  end
                                  i32.const 0
                                  local.set 6
                                  local.get 0
                                  i32.const 0
                                  i32.lt_s
                                  br_if 11 (;@4;)
                                end
                                i32.const 0
                                local.set 18
                                local.get 0
                                local.set 3
                                local.get 0
                                local.get 6
                                i32.ge_u
                                br_if 4 (;@10;)
                                loop  ;; label = @15
                                  local.get 6
                                  local.get 3
                                  local.get 3
                                  i32.const 1
                                  i32.shr_u
                                  i32.add
                                  i32.const 8
                                  i32.add
                                  local.tee 3
                                  i32.gt_u
                                  br_if 0 (;@15;)
                                end
                              end
                              local.get 3
                              i32.const 59652323
                              i32.gt_u
                              br_if 2 (;@11;)
                              local.get 2
                              i32.load offset=44
                              local.set 4
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 0
                                  if (result i32)  ;; label = @16
                                    local.get 4
                                  else
                                    local.get 4
                                    br_if 1 (;@15;)
                                    i32.const 0
                                  end
                                  local.get 3
                                  i32.const 72
                                  i32.mul
                                  call $fn_229
                                  local.tee 0
                                  br_if 1 (;@14;)
                                  br 3 (;@12;)
                                end
                                local.get 3
                                i32.const 72
                                i32.mul
                                call $malloc
                                local.tee 0
                                i32.eqz
                                br_if 2 (;@12;)
                                local.get 2
                                i32.load offset=40
                                i32.const 72
                                i32.mul
                                local.tee 4
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 4
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 0
                                local.get 2
                                i32.load offset=44
                                local.get 4
                                memory.copy
                              end
                              local.get 2
                              local.get 3
                              i32.store offset=36
                              local.get 2
                              local.get 0
                              i32.store offset=44
                              br 3 (;@10;)
                            end
                            local.get 14
                            i32.const 6
                            i32.add
                            local.tee 14
                            local.get 19
                            i32.ne
                            br_if 10 (;@2;)
                            br 11 (;@1;)
                          end
                          local.get 3
                          local.get 2
                          i32.load offset=36
                          local.tee 0
                          i32.le_u
                          local.get 0
                          local.set 3
                          br_if 1 (;@10;)
                        end
                        local.get 2
                        local.get 0
                        i32.const -1
                        i32.xor
                        i32.store offset=36
                        local.get 2
                        i32.const 0
                        i32.store8 offset=12
                        br 7 (;@3;)
                      end
                      block  ;; label = @10
                        local.get 6
                        local.get 2
                        i32.load offset=40
                        local.tee 0
                        i32.le_u
                        br_if 0 (;@10;)
                        local.get 2
                        i32.load offset=44
                        local.set 7
                        i32.const 0
                        local.set 10
                        local.get 6
                        local.get 0
                        local.tee 4
                        i32.sub
                        i32.const 3
                        i32.and
                        local.tee 11
                        if  ;; label = @11
                          loop  ;; label = @12
                            local.get 7
                            local.get 4
                            i32.const 72
                            i32.mul
                            i32.add
                            local.tee 16
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            v128.store offset=8 align=8
                            local.get 16
                            i32.const 0
                            i32.store
                            local.get 16
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            v128.store offset=56 align=8
                            local.get 16
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            v128.store offset=40 align=8
                            local.get 16
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            v128.store offset=24 align=8
                            local.get 4
                            i32.const 1
                            i32.add
                            local.set 4
                            local.get 10
                            i32.const 1
                            i32.add
                            local.tee 10
                            local.get 11
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 0
                        local.get 6
                        i32.sub
                        i32.const -4
                        i32.gt_u
                        br_if 0 (;@10;)
                        loop  ;; label = @11
                          local.get 7
                          local.get 4
                          i32.const 72
                          i32.mul
                          i32.add
                          local.tee 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=8 align=8
                          local.get 0
                          i32.const 0
                          i32.store
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=80 align=8
                          local.get 0
                          i32.const 0
                          i32.store offset=72
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=152 align=8
                          local.get 0
                          i32.const 0
                          i32.store offset=144
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=224 align=8
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=56 align=8
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=40 align=8
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=24 align=8
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=96 align=8
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=112 align=8
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=128 align=8
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=168 align=8
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=184 align=8
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=200 align=8
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=272 align=8
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=256 align=8
                          local.get 0
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          v128.store offset=240 align=8
                          local.get 0
                          i32.const 0
                          i32.store offset=216
                          local.get 4
                          i32.const 4
                          i32.add
                          local.tee 4
                          local.get 6
                          i32.ne
                          br_if 0 (;@11;)
                        end
                      end
                      local.get 2
                      local.get 6
                      i32.store offset=40
                      block  ;; label = @10
                        local.get 2
                        i32.load offset=24
                        local.tee 0
                        i32.const 0
                        i32.ge_s
                        if  ;; label = @11
                          local.get 0
                          local.set 4
                          local.get 0
                          local.get 6
                          i32.ge_u
                          br_if 1 (;@10;)
                          loop  ;; label = @12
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
                            br_if 0 (;@12;)
                          end
                          local.get 4
                          i32.const 536870911
                          i32.le_u
                          if  ;; label = @12
                            local.get 2
                            i32.load offset=32
                            local.set 3
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 0
                                  if (result i32)  ;; label = @16
                                    local.get 3
                                  else
                                    local.get 3
                                    br_if 1 (;@15;)
                                    i32.const 0
                                  end
                                  local.get 4
                                  i32.const 3
                                  i32.shl
                                  call $fn_229
                                  local.tee 0
                                  br_if 1 (;@14;)
                                  br 2 (;@13;)
                                end
                                local.get 4
                                i32.const 3
                                i32.shl
                                call $malloc
                                local.tee 0
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 2
                                i32.load offset=28
                                i32.const 3
                                i32.shl
                                local.tee 3
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 3
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 0
                                local.get 2
                                i32.load offset=32
                                local.get 3
                                memory.copy
                              end
                              local.get 2
                              local.get 4
                              i32.store offset=24
                              local.get 2
                              local.get 0
                              i32.store offset=32
                              br 3 (;@10;)
                            end
                            local.get 4
                            local.get 2
                            i32.load offset=24
                            local.tee 0
                            i32.le_u
                            br_if 2 (;@10;)
                            local.get 2
                            i32.load offset=36
                            local.set 3
                          end
                          local.get 2
                          local.get 0
                          i32.const -1
                          i32.xor
                          i32.store offset=24
                        end
                        local.get 3
                        i32.const 0
                        i32.lt_s
                        br_if 6 (;@4;)
                        local.get 2
                        i32.load offset=28
                        local.tee 0
                        i32.const 0
                        local.get 0
                        i32.const 0
                        i32.gt_s
                        select
                        local.set 7
                        local.get 18
                        i32.eqz
                        br_if 3 (;@7;)
                        local.get 7
                        local.get 2
                        i32.load offset=40
                        local.tee 0
                        local.get 0
                        local.get 7
                        i32.lt_u
                        select
                        local.tee 4
                        local.get 3
                        i32.gt_u
                        br_if 4 (;@6;)
                        local.get 4
                        local.get 3
                        i32.const 2
                        i32.shr_u
                        i32.lt_u
                        br_if 4 (;@6;)
                        br 5 (;@5;)
                      end
                      block  ;; label = @10
                        local.get 6
                        local.get 2
                        i32.load offset=28
                        local.tee 3
                        i32.le_u
                        br_if 0 (;@10;)
                        local.get 6
                        local.get 3
                        i32.sub
                        i32.const 3
                        i32.shl
                        local.tee 0
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 2
                        i32.load offset=32
                        local.get 3
                        i32.const 3
                        i32.shl
                        i32.add
                        i32.const 0
                        local.get 0
                        memory.fill
                      end
                      local.get 2
                      local.get 6
                      i32.store offset=28
                      local.get 2
                      i32.load offset=44
                      local.get 12
                      i32.const 72
                      i32.mul
                      i32.add
                      local.tee 0
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=8 align=8
                      local.get 0
                      i32.const 0
                      i32.store
                      local.get 0
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=56 align=8
                      local.get 0
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=40 align=8
                      local.get 0
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=24 align=8
                      local.get 8
                      i32.const 3
                      i32.shl
                      local.set 4
                      local.get 6
                      local.get 8
                      i32.const -1
                      i32.xor
                      i32.add
                      i32.const 3
                      i32.shl
                      local.tee 3
                      if  ;; label = @10
                        local.get 2
                        i32.load offset=32
                        local.get 4
                        i32.add
                        local.tee 0
                        i32.const 8
                        i32.add
                        local.get 0
                        local.get 3
                        memory.copy
                      end
                      local.get 2
                      i32.load offset=32
                      local.get 4
                      i32.add
                      local.get 15
                      i64.extend_i32_u
                      local.get 12
                      i64.extend_i32_u
                      i64.const 32
                      i64.shl
                      i64.or
                      i64.store align=4
                      local.get 2
                      i32.load offset=32
                      local.set 4
                    end
                    local.get 2
                    local.get 8
                    i32.atomic.store offset=20
                    local.get 2
                    i32.load offset=44
                    local.get 4
                    local.get 8
                    i32.const 3
                    i32.shl
                    i32.add
                    i32.load offset=4
                    i32.const 72
                    i32.mul
                    i32.add
                  end
                  local.tee 3
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 3
                  local.get 9
                  i32.const 3
                  i32.shr_u
                  i32.const 56
                  i32.and
                  i32.add
                  local.tee 0
                  local.get 0
                  i64.load offset=8
                  i64.const 1
                  local.get 9
                  i32.const 63
                  i32.and
                  i64.extend_i32_u
                  i64.shl
                  i64.or
                  i64.store offset=8
                  local.get 3
                  i32.const -1
                  i32.store
                  br 4 (;@3;)
                end
                local.get 0
                local.get 3
                local.tee 4
                i32.le_s
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 7
                  local.get 4
                  local.get 4
                  i32.const 1
                  i32.shr_u
                  i32.add
                  i32.const 8
                  i32.add
                  local.tee 4
                  i32.gt_u
                  br_if 0 (;@7;)
                end
              end
              local.get 4
              i32.const 59652323
              i32.le_u
              if  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 4
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 0
                      local.get 3
                      i32.const 1
                      i32.sub
                      i32.const -3
                      i32.gt_u
                      br_if 1 (;@8;)
                      local.get 2
                      i32.load offset=44
                      call $free
                      br 1 (;@8;)
                    end
                    local.get 2
                    i32.load offset=44
                    local.set 0
                    block  ;; label = @9
                      local.get 3
                      if (result i32)  ;; label = @10
                        local.get 0
                      else
                        local.get 0
                        br_if 1 (;@9;)
                        i32.const 0
                      end
                      local.get 4
                      i32.const 72
                      i32.mul
                      call $fn_229
                      local.tee 0
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                    local.get 4
                    i32.const 72
                    i32.mul
                    call $malloc
                    local.tee 0
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 2
                    i32.load offset=40
                    i32.const 72
                    i32.mul
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 2
                    i32.load offset=44
                    local.get 3
                    memory.copy
                  end
                  local.get 2
                  local.get 4
                  i32.store offset=36
                  local.get 2
                  local.get 0
                  i32.store offset=44
                  br 2 (;@5;)
                end
                local.get 4
                local.get 2
                i32.load offset=36
                local.tee 3
                i32.le_u
                br_if 1 (;@5;)
              end
              local.get 2
              local.get 3
              i32.const -1
              i32.xor
              i32.store offset=36
              local.get 2
              i32.const 0
              i32.store8 offset=12
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 7
              local.get 2
              i32.load offset=40
              local.tee 0
              i32.le_u
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=44
              local.set 11
              i32.const 0
              local.set 8
              local.get 7
              local.get 0
              local.tee 4
              i32.sub
              i32.const 3
              i32.and
              local.tee 3
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 11
                  local.get 4
                  i32.const 72
                  i32.mul
                  i32.add
                  local.tee 10
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=8 align=8
                  local.get 10
                  i32.const 0
                  i32.store
                  local.get 10
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=56 align=8
                  local.get 10
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=40 align=8
                  local.get 10
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  v128.store offset=24 align=8
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 4
                  local.get 8
                  i32.const 1
                  i32.add
                  local.tee 8
                  local.get 3
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 0
              local.get 7
              i32.sub
              i32.const -4
              i32.gt_u
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 11
                local.get 4
                i32.const 72
                i32.mul
                i32.add
                local.tee 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=8 align=8
                local.get 0
                i32.const 0
                i32.store
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=80 align=8
                local.get 0
                i32.const 0
                i32.store offset=72
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=152 align=8
                local.get 0
                i32.const 0
                i32.store offset=144
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=224 align=8
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=56 align=8
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=40 align=8
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=24 align=8
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=96 align=8
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=112 align=8
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=128 align=8
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=168 align=8
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=184 align=8
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=200 align=8
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=272 align=8
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=256 align=8
                local.get 0
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=240 align=8
                local.get 0
                i32.const 0
                i32.store offset=216
                local.get 4
                i32.const 4
                i32.add
                local.tee 4
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 2
            local.get 7
            i32.store offset=40
          end
          local.get 2
          i32.const 0
          i32.store8 offset=12
          br 0 (;@3;)
        end
        unreachable
      end
      unreachable
    end
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 814
  ;; Public source: void OT::Layout::Common::CoverageFormat1_3<OT::Layout::SmallTypes>::intersect_set<hb_set_t&, (void*)0>(hb_set_t const&, hb_set_t&) const | third_party/externals/harfbuzz/src/hb-ot-layout.cc (shared by several files) | match: close
  (func $fn_814 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load16_u offset=2 align=1
    local.tee 3
    if  ;; label = @1
      i32.const 1
      local.get 3
      i32.const 8
      i32.shl
      local.get 3
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.tee 3
      local.get 3
      i32.const 1
      i32.le_u
      select
      local.set 12
      local.get 2
      i32.const 12
      i32.add
      local.set 7
      local.get 0
      i32.const 4
      i32.add
      local.set 9
      loop  ;; label = @2
        local.get 0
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
        local.get 5
        i32.le_u
        if (result i32)  ;; label = @3
          i32.const 810032
        else
          local.get 9
          local.get 5
          i32.const 1
          i32.shl
          i32.add
        end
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
        local.tee 10
        i32.const 9
        i32.shr_u
        local.set 6
        local.get 1
        i32.load offset=32
        local.set 11
        block  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const 0
            block (result i32)  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=28
                local.tee 3
                local.get 1
                i32.atomic.load offset=20
                local.tee 4
                i32.le_u
                br_if 0 (;@6;)
                local.get 11
                local.get 4
                i32.const 3
                i32.shl
                i32.add
                local.tee 4
                i32.load
                local.get 6
                i32.ne
                br_if 0 (;@6;)
                local.get 1
                i32.load offset=44
                local.get 4
                i32.load offset=4
                i32.const 72
                i32.mul
                i32.add
                br 1 (;@5;)
              end
              i32.const 0
              local.get 3
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
              drop
              local.get 3
              i32.const 1
              i32.sub
              local.set 3
              i32.const 0
              local.set 4
              block  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 11
                    local.get 3
                    local.get 4
                    i32.add
                    i32.const 1
                    i32.shr_u
                    local.tee 8
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 13
                    i32.load
                    local.tee 14
                    local.get 6
                    i32.gt_s
                    if  ;; label = @9
                      local.get 8
                      i32.const 1
                      i32.sub
                      local.set 3
                      br 1 (;@8;)
                    end
                    local.get 6
                    local.get 14
                    i32.eq
                    br_if 2 (;@6;)
                    local.get 8
                    i32.const 1
                    i32.add
                    local.set 4
                  end
                  local.get 3
                  local.get 4
                  i32.ge_s
                  br_if 0 (;@7;)
                end
                i32.const 0
                br 2 (;@4;)
              end
              local.get 1
              local.get 8
              i32.atomic.store offset=20
              local.get 1
              i32.load offset=44
              local.get 13
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
            end
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            drop
            local.get 3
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
          end
          local.get 1
          i32.load8_u offset=48
          i32.eq
          br_if 0 (;@3;)
          local.get 0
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
          local.get 5
          i32.le_u
          if (result i32)  ;; label = @4
            i32.const 810032
          else
            local.get 9
            local.get 5
            i32.const 1
            i32.shl
            i32.add
          end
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
          local.set 3
          local.get 2
          i32.load8_u offset=48
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 7
            local.get 3
            call $fn_265
            br 1 (;@3;)
          end
          local.get 7
          i32.load8_u
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.store offset=16
          local.get 7
          local.get 3
          call $fn_243
          local.tee 6
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 3
          i32.const 3
          i32.shr_u
          i32.const 56
          i32.and
          i32.add
          local.tee 4
          local.get 4
          i64.load offset=8
          i64.const 1
          local.get 3
          i32.const 63
          i32.and
          i64.extend_i32_u
          i64.shl
          i64.or
          i64.store offset=8
          local.get 6
          i32.const -1
          i32.store
        end
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 12
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 815
  (func $fn_815 (type 19) (result i32)
    (local i32)
    i32.const 1
    i32.const 52
    call $fn_289
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 810032
      return
    end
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
    i32.const 0
    i32.store offset=16
    local.get 0
    i32.const 1
    i32.store8 offset=12
    local.get 0
    i32.const 0
    i32.atomic.store offset=20
    local.get 0
    i32.const 0
    i32.store8 offset=48
    local.get 0
    i64.const 0
    i64.store offset=40 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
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
    i32.atomic.load
    drop
    local.get 0)
  ;; Function 816
  ;; Public source: hb_lazy_loader_t<OT::GSUB_accelerator_t, hb_face_lazy_loader_t<OT::GSUB_accelerator_t, 26u>, hb_face_t, 26u, OT::GSUB_accelerator_t>::destroy(OT::GSUB_accelerator_t*) | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: close
  ;; Direct call path from pencil_font_collection_clear_caches
  (func $via_font_collection_clear_caches_816 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    if  ;; label = @1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.atomic.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=24
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 48
          i32.add
          local.set 4
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 4
            local.get 2
            i32.const 48
            i32.mul
            i32.add
            i32.load
            call $free
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 1
            i32.load offset=24
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 1
        call $free
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=8
    call $free
    local.get 0
    i32.load
    call $via_font_collection_clear_caches_210
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    call $free)
  ;; Function 817
  ;; Public source: icu::UnicodeSet::_appendToPat(icu::UnicodeString&, int, signed char) | third_party/externals/icu/source/common/uniset.cpp | match: close
  (func $fn_817 (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 2
      if (result i32)  ;; label = @2
        local.get 1
        i32.const 127
        i32.sub
        i32.const -95
        i32.lt_u
      else
        local.get 1
        call $fn_5049
      end
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_5048
        br 1 (;@1;)
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 36
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 0 (;@4;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 0 (;@4;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 0 (;@4;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 0 (;@4;) 0 (;@4;) 0 (;@4;) 0 (;@4;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 0 (;@4;) 1 (;@3;) 0 (;@4;) 1 (;@3;)
          end
          local.get 3
          i32.const 92
          i32.store16 offset=12
          local.get 0
          local.get 3
          i32.const 12
          i32.add
          i32.const 0
          i32.const 1
          call $fn_372
          drop
          br 1 (;@2;)
        end
        local.get 1
        call $fn_3253
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const 92
        i32.store16 offset=14
        local.get 0
        local.get 3
        i32.const 14
        i32.add
        i32.const 0
        i32.const 1
        call $fn_372
        drop
      end
      local.get 0
      local.get 1
      call $fn_2007
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 818
  ;; Public source: icu::BytesTrie::~BytesTrie() | third_party/externals/icu/source/common/bytestrie.cpp | match: exact
  (func $fn_818 (type 1) (param i32) (result i32)
    local.get 0
    i32.load
    call $fn_214
    local.get 0)
  ;; Function 819
  ;; Public source: icu::UVector::~UVector() | third_party/externals/icu/source/common/uvector.cpp | match: exact
  ;; Initial table slot: 3810
  (func $fn_819 (type 1) (param i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 944520
    i32.store
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=4
      local.tee 1
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 3
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.load offset=16
          call_indirect (type 0)
          local.get 0
          i32.load offset=4
          local.set 1
        end
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 1
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 0
    i32.load offset=12
    call $fn_214
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0)
  ;; Function 820
  ;; Public source: icu::UnicodeString::releaseBuffer(int) | third_party/externals/icu/source/common/unistr.cpp | match: close
  (func $fn_820 (type 2) (param i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const -1
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=4
      local.tee 4
      i32.const 16
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      i32.const 29
      local.get 0
      i32.load offset=12
      local.get 4
      i32.const 2
      i32.and
      local.tee 3
      select
      local.set 2
      local.get 0
      block (result i32)  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 1
          i32.const -1
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.const 6
            i32.add
            local.get 0
            i32.load offset=16
            local.get 3
            select
            local.tee 3
            local.set 1
            block  ;; label = @5
              local.get 2
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 3
              local.get 2
              i32.const 1
              i32.shl
              i32.add
              local.set 2
              loop  ;; label = @6
                local.get 1
                i32.load16_u
                i32.eqz
                br_if 1 (;@5;)
                local.get 1
                i32.const 2
                i32.add
                local.tee 1
                local.get 2
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 1
            local.get 3
            i32.sub
            i32.const 1
            i32.shr_s
            br 1 (;@3;)
          end
          local.get 1
          local.get 2
          local.get 1
          local.get 2
          i32.lt_s
          select
        end
        local.tee 1
        i32.const 1023
        i32.le_s
        if  ;; label = @3
          local.get 4
          i32.const 31
          i32.and
          local.get 1
          i32.const 5
          i32.shl
          i32.or
          br 1 (;@2;)
        end
        local.get 0
        local.get 1
        i32.store offset=8
        local.get 4
        i32.const -32
        i32.or
      end
      i32.const 65519
      i32.and
      i32.store16 offset=4
    end)
  ;; Function 821
  ;; Direct callers in the API: pencil_blender_make_mode
  (func $fn_821 (type 2) (param i32 i32)
    local.get 1
    call $fn_5093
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
  ;; Function 822
  (func $fn_822 (type 2) (param i32 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=97
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        local.get 0
        i32.load
        local.tee 2
        i32.sub
        i32.const 36
        i32.ge_u
        if (result i32)  ;; label = @3
          local.get 1
          local.get 2
          v128.load align=1
          v128.store align=1
          local.get 1
          local.get 2
          i32.load offset=32 align=1
          i32.store offset=32 align=1
          local.get 1
          local.get 2
          v128.load offset=16 align=1
          v128.store offset=16 align=1
          local.get 1
          i32.const 128
          i32.store offset=36
          local.get 1
          local.get 1
          call $fn_252
          i32.store offset=36
          i32.const 36
        else
          i32.const 0
        end
        local.set 2
        local.get 0
        i32.load8_u offset=97
        local.set 3
        block  ;; label = @3
          local.get 2
          local.get 2
          i32.const 3
          i32.add
          i32.const -4
          i32.and
          i32.eq
          local.get 2
          i32.const 0
          i32.ne
          i32.and
          br_if 0 (;@3;)
          local.get 3
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.store8 offset=97
          local.get 0
          local.get 0
          i32.load offset=4
          i32.store
          br 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.and
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      i64.const 69784829952
      i64.store offset=32 align=4
      local.get 1
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 1
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i32.load8_u offset=97
      local.set 4
    end
    block  ;; label = @1
      local.get 2
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      local.tee 1
      local.get 2
      i32.ge_u
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=97
      local.get 0
      local.get 0
      i32.load offset=4
      i32.store
      return
    end
    local.get 0
    i32.load
    local.tee 2
    i32.const 3
    i32.and
    i32.eqz
    local.get 1
    local.get 0
    i32.load offset=4
    local.tee 3
    local.get 2
    i32.sub
    i32.le_u
    i32.and
    local.get 4
    i32.or
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.store8 offset=97
      local.get 0
      local.get 3
      i32.store
      return
    end
    local.get 4
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      i32.add
      i32.store
    end)
  ;; Function 823
  ;; Public source: SkReadBuffer::skip(unsigned long, unsigned long) | src/core/SkReadBuffer.cpp | match: exact
  (func $fn_823 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i64)
    local.get 0
    i32.load8_u offset=97
    local.set 3
    block  ;; label = @1
      i32.const -1
      local.get 1
      i64.extend_i32_u
      local.get 2
      i64.extend_i32_u
      i64.mul
      local.tee 5
      i32.wrap_i64
      local.get 5
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      select
      local.tee 1
      local.get 1
      i32.const 3
      i32.add
      i32.const -4
      i32.and
      local.tee 2
      i32.le_u
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=97
      local.get 0
      local.get 0
      i32.load offset=4
      i32.store
      i32.const 0
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      i32.const 3
      i32.and
      i32.eqz
      local.get 2
      local.get 0
      i32.load offset=4
      local.tee 4
      local.get 1
      i32.sub
      i32.le_u
      i32.and
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=97
      local.get 0
      local.get 4
      i32.store
      i32.const 0
      return
    end
    local.get 3
    i32.const 1
    i32.and
    if (result i32)  ;; label = @1
      i32.const 0
    else
      local.get 0
      local.get 1
      local.get 2
      i32.add
      i32.store
      local.get 1
    end)
  ;; Function 824
  ;; Public source: SkColorInfo::makeColorType(SkColorType) const | src/core/SkImageInfo.cpp | match: likely
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $fn_824 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 1
    i32.load offset=8
    local.set 3
    local.get 1
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 2
    i32.store offset=4
    local.get 0
    local.get 1
    i32.store)
  ;; Function 825
  ;; Public source: SkBlockAllocator::SkBlockAllocator(SkBlockAllocator::GrowthPolicy, unsigned long, unsigned long) | src/core/SkBlockAllocator.cpp | match: exact
  (func $fn_825 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 0
    i64.const 24
    i64.store offset=28 align=4
    local.get 0
    i64.const 0
    i64.store offset=16
    local.get 0
    local.get 0
    i32.const 16
    i32.add
    i32.store
    local.get 0
    local.get 3
    i32.const 24
    i32.add
    i32.store offset=24
    local.get 0
    local.get 1
    i32.const -3
    i32.and
    i32.const 1
    i32.eq
    i64.extend_i32_u
    local.get 0
    i64.load offset=8
    i64.const -70368744177664
    i64.and
    i64.or
    i64.const 8388608
    i64.or
    i64.store offset=8
    local.get 0
    local.get 0
    i32.load offset=4
    i32.const -262144
    i32.and
    local.get 1
    i32.const 16
    i32.shl
    i32.const 196608
    i32.and
    i32.const 65535
    local.get 2
    i32.const 7
    i32.add
    i32.const 3
    i32.shr_u
    local.tee 1
    local.get 1
    i32.const 65535
    i32.ge_u
    select
    i32.or
    i32.or
    i32.store offset=4
    local.get 0)
  ;; Function 826
  ;; Public source: SkSL::RP::Builder::label(int) | src/sksl/codegen/SkSLRasterPipelineBuilder.cpp | match: exact
  (func $fn_826 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 6
      loop  ;; label = @2
        local.get 6
        local.get 4
        i32.const 5
        i32.shl
        i32.add
        local.tee 5
        i32.const 32
        i32.sub
        local.tee 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.load
        local.tee 3
        i32.const 253
        i32.sub
        local.tee 7
        i32.const 4
        i32.le_u
        local.get 7
        i32.const 3
        i32.ne
        i32.and
        i32.eqz
        local.get 3
        i32.const 567
        i32.ne
        i32.and
        br_if 1 (;@1;)
        local.get 5
        i32.const 20
        i32.sub
        i32.load
        local.get 1
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        local.get 4
        i32.const 1
        i32.sub
        local.tee 5
        i32.store offset=4
        local.get 4
        i32.const 1
        i32.gt_s
        local.get 5
        local.set 4
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 0
    i32.store offset=24
    local.get 2
    i64.const 0
    i64.store offset=16 align=4
    local.get 2
    local.get 1
    i32.store offset=12
    local.get 2
    i32.const -1
    i32.store offset=8
    local.get 2
    i64.const -4294966768
    i64.store align=4
    local.get 2
    local.get 0
    i32.load offset=20
    i32.store offset=28
    local.get 0
    local.get 2
    call $fn_337
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 827
  ;; Public source: SkSL::SymbolTable::injectWithoutOwnership(SkSL::Symbol*) | src/sksl/ir/SkSLSymbolTable.cpp | match: exact
  (func $fn_827 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 1
    i64.load offset=12 align=4
    local.tee 12
    i64.store offset=16
    local.get 2
    local.get 12
    i32.wrap_i64
    local.tee 7
    local.get 12
    i64.const 32
    i64.shr_u
    local.tee 12
    i32.wrap_i64
    local.tee 8
    i32.const 0
    call $fn_250
    local.tee 3
    i32.store offset=24
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=28
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          i32.const 1
          local.get 3
          local.get 3
          i32.const 1
          i32.le_u
          select
          local.tee 9
          local.get 4
          i32.const 1
          i32.sub
          i32.and
          local.set 3
          local.get 0
          i32.load offset=32
          local.set 10
          loop  ;; label = @4
            local.get 10
            local.get 3
            i32.const 20
            i32.mul
            i32.add
            local.tee 6
            i32.load
            local.tee 11
            i32.eqz
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 9
              local.get 11
              i32.ne
              br_if 0 (;@5;)
              local.get 12
              local.get 6
              i64.load offset=4 align=4
              local.tee 13
              i64.const 32
              i64.shr_u
              i64.ne
              br_if 0 (;@5;)
              local.get 7
              local.get 13
              i32.wrap_i64
              local.get 8
              call $fn_219
              i32.eqz
              br_if 3 (;@2;)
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
            local.get 5
            i32.const 1
            i32.add
            local.tee 5
            local.get 4
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 2
        local.get 2
        i32.load offset=24
        i32.store offset=8
        local.get 2
        local.get 2
        i64.load offset=16
        i64.store
        local.get 0
        i32.const 24
        i32.add
        local.get 2
        call $fn_3412
        br 1 (;@1;)
      end
      local.get 6
      i32.const 16
      i32.add
    end
    local.get 1
    i32.store
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 828
  ;; Public source: SkSL::BinaryExpression::Make(SkSL::Context const&, SkSL::Position, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>, SkSL::Operator, std::__2::unique_ptr<SkSL::Expression, std::__2::default_delete<SkSL::Expression>>) | src/sksl/ir/SkSLBinaryExpression.cpp | match: exact
  (func $fn_828 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 3
    i32.store8 offset=27
    local.get 5
    i32.const 27
    i32.add
    local.get 0
    local.get 2
    i32.load offset=12
    local.get 4
    i32.load offset=12
    local.get 5
    i32.const 20
    i32.add
    local.get 5
    i32.const 16
    i32.add
    local.get 5
    i32.const 12
    i32.add
    call $fn_1529
    drop
    local.get 1
    i32.load
    local.set 1
    local.get 5
    i32.load offset=12
    local.set 3
    local.get 5
    i32.load8_u offset=27
    local.tee 6
    i32.const 15
    i32.eq
    if  ;; label = @1
      local.get 2
      i32.load offset=12
      local.get 0
      local.get 4
      call $fn_3410
      drop
    end
    local.get 5
    local.get 1
    i32.store offset=8
    local.get 5
    local.get 1
    i32.store offset=28
    block  ;; label = @1
      local.get 0
      local.get 5
      i32.const 8
      i32.add
      local.get 2
      local.get 6
      local.get 4
      local.get 3
      call $fn_5460
      local.tee 0
      i32.eqz
      if  ;; label = @2
        i32.const 28
        call $fn_245
        local.tee 0
        local.get 3
        i32.store offset=12
        local.get 0
        i32.const 25
        i32.store offset=8
        local.get 0
        local.get 1
        i32.store offset=4
        local.get 0
        local.get 4
        i32.store offset=24
        local.get 0
        local.get 6
        i32.store8 offset=20
        local.get 0
        local.get 2
        i32.store offset=16
        local.get 0
        i32.const 931168
        i32.store
        br 1 (;@1;)
      end
      local.get 4
      local.get 4
      i32.load
      i32.load offset=4
      call_indirect (type 0)
      local.get 2
      local.get 2
      i32.load
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0
    local.get 0)
  ;; Function 829
  ;; Public source: SkMatrix::getMaxScale() const | src/core/SkMatrix.cpp | match: exact
  (func $fn_829 (type 24) (param i32) (result f32)
    (local f32 f32 f32 f32 f32 f32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 7
    global.set 0
    local.get 0
    i32.load offset=36
    local.tee 8
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 0
      call $fn_252
      local.tee 8
      i32.store offset=36
    end
    local.get 7
    i32.const 1
    i32.store offset=24
    local.get 7
    local.get 7
    i32.const 28
    i32.add
    i32.store offset=20
    local.get 7
    local.get 7
    i64.load offset=20 align=4
    i64.store offset=8
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 8
          i32.const 15
          i32.and
          local.tee 8
          i32.const 8
          i32.and
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 8
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.load offset=12
              i32.eqz
              br_if 3 (;@2;)
              local.get 7
              i32.load offset=8
              i32.const 1065353216
              i32.store
              br 1 (;@4;)
            end
            local.get 8
            i32.const 4
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.load offset=12
              i32.eqz
              br_if 3 (;@2;)
              local.get 7
              i32.load offset=8
              local.get 0
              f32.load offset=16
              f32.abs
              local.tee 1
              local.get 0
              f32.load
              f32.abs
              local.tee 2
              local.get 1
              local.get 2
              f32.gt
              select
              f32.store
              br 1 (;@4;)
            end
            local.get 0
            f32.load offset=4
            local.tee 3
            local.get 3
            f32.mul
            local.get 0
            f32.load offset=16
            local.tee 4
            local.get 4
            f32.mul
            f32.add
            local.set 1
            local.get 0
            f32.load
            local.tee 5
            local.get 5
            f32.mul
            local.get 0
            f32.load offset=12
            local.tee 6
            local.get 6
            f32.mul
            f32.add
            local.set 2
            local.get 7
            i32.load offset=12
            local.set 0
            block (result f32)  ;; label = @5
              local.get 5
              local.get 3
              f32.mul
              local.get 6
              local.get 4
              f32.mul
              f32.add
              local.tee 3
              local.get 3
              f32.mul
              local.tee 3
              f32.const 0x1p-24 (;=5.96046e-08;)
              f32.le
              if  ;; label = @6
                local.get 0
                i32.eqz
                br_if 4 (;@2;)
                local.get 1
                local.get 2
                local.get 1
                local.get 2
                f32.gt
                select
                br 1 (;@5;)
              end
              local.get 0
              i32.eqz
              br_if 3 (;@2;)
              local.get 2
              local.get 1
              f32.add
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              local.get 2
              local.get 1
              f32.sub
              local.tee 1
              local.get 1
              f32.mul
              local.get 3
              f32.const 0x1p+2 (;=4;)
              f32.mul
              f32.add
              f32.sqrt
              f32.const 0x1p-1 (;=0.5;)
              f32.mul
              f32.add
            end
            local.set 1
            local.get 7
            i32.load offset=8
            local.tee 0
            local.get 1
            f32.store
            local.get 1
            local.get 1
            f32.sub
            local.tee 2
            local.get 2
            f32.ne
            br_if 1 (;@3;)
            local.get 0
            f32.const 0x0p+0 (;=0;)
            local.get 1
            local.get 1
            f32.const 0x0p+0 (;=0;)
            f32.lt
            select
            f32.sqrt
            f32.store
          end
          i32.const 1
          local.set 9
        end
        local.get 9
        br 1 (;@1;)
      end
      unreachable
    end
    local.set 0
    local.get 7
    f32.load offset=28
    local.get 7
    i32.const 32
    i32.add
    global.set 0
    f32.const -0x1p+0 (;=-1;)
    local.get 0
    select)
  ;; Function 830
  ;; Public source: SkTypeface_FreeType::getFaceRec() const | src/ports/SkFontHost_FreeType.cpp | match: close
  (func $fn_830 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      i32.const 1853540
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1853540
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      call $allocate_or_abort_207
      local.tee 2
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.const 0
      i32.store8 offset=4
      local.get 2
      i32.const 1
      i32.store
      i32.const 1853536
      local.get 2
      i32.store
      i32.const 1853540
      i32.const 257
      i32.store16 align=1
    end
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.atomic.load8_u offset=38
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;) 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.const 1
        i32.atomic.rmw8.cmpxchg_u offset=38
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        global.get 0
        i32.const -64
        i32.add
        local.tee 9
        global.set 0
        block  ;; label = @3
          i32.const 1853540
          i32.atomic.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          i32.const 1853540
          call $fn_215
          i32.eqz
          br_if 0 (;@3;)
          i32.const 12
          call $allocate_or_abort_207
          local.tee 1
          i32.const 0
          i32.store offset=8
          local.get 1
          i32.const 0
          i32.store8 offset=4
          local.get 1
          i32.const 1
          i32.store
          i32.const 1853536
          local.get 1
          i32.store
          i32.const 1853540
          i32.const 257
          i32.store16 align=1
        end
        block  ;; label = @3
          local.get 0
          local.get 0
          i32.load
          i32.load offset=136
          call_indirect (type 1)
          local.tee 8
          i32.eqz
          if  ;; label = @4
            br 1 (;@3;)
          end
          block  ;; label = @4
            local.get 8
            i32.load
            local.tee 3
            if  ;; label = @5
              i32.const 56
              call $allocate_or_abort_207
              local.set 4
              local.get 8
              i32.const 0
              i32.store
              local.get 4
              i32.const 0
              i32.store offset=52
              local.get 4
              i32.const 0
              i32.store16 offset=48
              local.get 4
              local.get 3
              i32.store offset=44
              local.get 4
              i32.const 0
              i32.store
              local.get 4
              i64.const 0
              i64.store offset=4 align=4
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=12 align=4
              local.get 4
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=28 align=4
              local.get 3
              local.get 3
              i32.load
              i32.load offset=44
              call_indirect (type 1)
              local.set 1
              local.get 4
              i32.const 2067
              i32.store offset=28
              local.get 4
              i32.const 2068
              i32.store offset=24
              local.get 4
              local.get 3
              i32.store offset=16
              local.get 4
              local.get 1
              i32.store offset=8
              block  ;; label = @6
                i32.const 1853540
                i32.atomic.load8_u
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                i32.const 1853540
                call $fn_215
                i32.eqz
                br_if 0 (;@6;)
                i32.const 12
                call $allocate_or_abort_207
                local.tee 1
                i32.const 0
                i32.store offset=8
                local.get 1
                i32.const 0
                i32.store8 offset=4
                local.get 1
                i32.const 1
                i32.store
                i32.const 1853536
                local.get 1
                i32.store
                i32.const 1853540
                i32.const 257
                i32.store16 align=1
              end
              block  ;; label = @6
                i32.const 1853540
                i32.atomic.load8_u
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                i32.const 1853540
                call $fn_215
                i32.eqz
                br_if 0 (;@6;)
                i32.const 12
                call $allocate_or_abort_207
                local.tee 1
                i32.const 0
                i32.store offset=8
                local.get 1
                i32.const 0
                i32.store8 offset=4
                local.get 1
                i32.const 1
                i32.store
                i32.const 1853536
                local.get 1
                i32.store
                i32.const 1853540
                i32.const 257
                i32.store16 align=1
              end
              block  ;; label = @6
                i32.const 1853504
                i32.load
                local.tee 7
                if  ;; label = @7
                  i32.const 1853508
                  i32.load
                  local.set 1
                  br 1 (;@6;)
                end
                i32.const 4
                call $allocate_or_abort_207
                local.tee 1
                i32.const 0
                i32.store
                local.get 1
                call $fn_3524
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load
                  call $fn_3452
                  local.get 1
                  i32.load
                  call $fn_3451
                  local.get 1
                  i32.load
                  drop
                end
                i32.const 1853508
                local.get 1
                i32.store
                i32.const 1853504
                i32.load
                local.set 7
              end
              i32.const 1853504
              local.get 7
              i32.const 1
              i32.add
              i32.store
              local.get 1
              i32.load
              drop
              local.get 9
              i32.const 0
              i32.store offset=40
              local.get 9
              i64.const 0
              i64.store offset=32 align=4
              local.get 9
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=16 align=4
              local.get 9
              block (result i32)  ;; label = @6
                local.get 4
                i32.load offset=44
                local.tee 3
                local.get 3
                i32.load
                i32.load offset=48
                call_indirect (type 1)
                local.tee 1
                if  ;; label = @7
                  local.get 9
                  local.get 1
                  i32.store offset=16
                  local.get 9
                  local.get 3
                  local.get 3
                  i32.load
                  i32.load offset=44
                  call_indirect (type 1)
                  i32.store offset=20
                  i32.const 1
                  br 1 (;@6;)
                end
                local.get 9
                local.get 4
                i32.const 4
                i32.add
                i32.store offset=28
                i32.const 2
              end
              i32.store offset=12
              i32.const 1853508
              i32.load
              i32.load
              local.get 9
              i32.const 12
              i32.add
              local.get 8
              i32.load offset=4
              local.get 9
              i32.const 44
              i32.add
              i32.const 1
              call $fn_2095
              i32.eqz
              if  ;; label = @6
                local.get 4
                i32.load
                local.set 3
                local.get 4
                local.get 9
                i32.load offset=44
                local.tee 1
                i32.store
                block  ;; label = @7
                  local.get 3
                  if (result i32)  ;; label = @8
                    local.get 3
                    call $fn_1553
                    local.get 4
                    i32.load
                  else
                    local.get 1
                  end
                  i32.load8_u offset=9
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 8
                    i32.load offset=12
                    local.tee 1
                    i32.const 5
                    i32.ge_u
                    if  ;; label = @9
                      local.get 1
                      i32.const 4
                      call $fn_277
                      local.set 7
                      local.get 8
                      i32.load offset=12
                      local.set 1
                      br 1 (;@8;)
                    end
                    local.get 9
                    i32.const 48
                    i32.add
                    i32.const 0
                    local.get 1
                    select
                    local.set 7
                  end
                  local.get 9
                  local.get 7
                  i32.store offset=44
                  block  ;; label = @8
                    local.get 1
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 8
                    i32.load offset=20
                    local.set 11
                    local.get 1
                    i32.const 4
                    i32.ge_u
                    if  ;; label = @9
                      local.get 1
                      i32.const 2147483644
                      i32.and
                      local.set 2
                      loop  ;; label = @10
                        local.get 7
                        local.get 6
                        i32.const 2
                        i32.shl
                        local.tee 3
                        i32.add
                        local.get 3
                        local.get 11
                        i32.add
                        v128.load align=4
                        v128.store align=4
                        local.get 6
                        i32.const 4
                        i32.add
                        local.tee 6
                        local.get 2
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 1
                      local.get 2
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 7
                      local.get 2
                      i32.const 2
                      i32.shl
                      local.tee 3
                      i32.add
                      local.get 3
                      local.get 11
                      i32.add
                      i32.load
                      i32.store
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 2
                      local.get 1
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 4
                  i32.load
                  local.set 5
                  block  ;; label = @8
                    i32.const 0
                    local.get 1
                    local.get 7
                    select
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      local.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 5
                        i32.load offset=8
                        local.tee 6
                        i32.const 32768
                        i32.and
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                      local.get 5
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 5
                      i32.load offset=8
                      local.set 6
                    end
                    local.get 6
                    i32.const 256
                    i32.and
                    i32.eqz
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        i32.load offset=128
                        local.tee 11
                        i32.load offset=32
                        local.tee 6
                        i32.const 2
                        i32.add
                        br_table 2 (;@8;) 1 (;@9;) 0 (;@10;) 1 (;@9;)
                      end
                      block  ;; label = @10
                        local.get 5
                        i32.load offset=96
                        local.tee 3
                        i32.load
                        i32.load offset=32
                        local.tee 2
                        i32.eqz
                        if  ;; label = @11
                          i32.const 0
                          local.set 6
                          br 1 (;@10;)
                        end
                        local.get 3
                        i32.const 33454
                        local.get 2
                        call_indirect (type 3)
                        local.set 6
                        local.get 5
                        i32.load offset=128
                        local.set 11
                      end
                      local.get 11
                      local.get 6
                      i32.const -2
                      local.get 6
                      select
                      i32.store offset=32
                    end
                    local.get 6
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 6
                    i32.load offset=20
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 1
                    local.get 7
                    local.get 2
                    call_indirect (type 5)
                    i32.const 2
                    i32.add
                    local.tee 2
                    i32.const 2
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=8
                    local.set 1
                    local.get 5
                    block (result i32)  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          br_table 1 (;@10;) 3 (;@8;) 0 (;@11;)
                        end
                        local.get 1
                        i32.const -32769
                        i32.and
                        br 1 (;@9;)
                      end
                      local.get 1
                      i32.const 32768
                      i32.or
                    end
                    local.tee 1
                    i32.store offset=8
                    block  ;; label = @9
                      local.get 6
                      i32.load offset=44
                      local.tee 2
                      if (result i32)  ;; label = @10
                        local.get 5
                        local.get 2
                        call_indirect (type 0)
                        local.get 5
                        i32.load offset=8
                      else
                        local.get 1
                      end
                      i32.const 256
                      i32.and
                      i32.eqz
                      br_if 0 (;@9;)
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 5
                          i32.load offset=128
                          local.tee 7
                          i32.load offset=36
                          local.tee 1
                          i32.const 2
                          i32.add
                          br_table 2 (;@9;) 1 (;@10;) 0 (;@11;) 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 5
                          i32.load offset=96
                          local.tee 1
                          i32.load
                          i32.load offset=32
                          local.tee 2
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.set 1
                            br 1 (;@11;)
                          end
                          local.get 1
                          i32.const 34417
                          local.get 2
                          call_indirect (type 3)
                          local.set 1
                          local.get 5
                          i32.load offset=128
                          local.set 7
                        end
                        local.get 7
                        local.get 1
                        i32.const -2
                        local.get 1
                        select
                        i32.store offset=36
                      end
                      local.get 1
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 1
                      i32.load offset=28
                      local.tee 2
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 5
                      local.get 2
                      call_indirect (type 0)
                    end
                    local.get 5
                    i32.load offset=120
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 5
                    i32.load offset=116
                    local.get 2
                    call_indirect (type 0)
                    local.get 5
                    i32.const 0
                    i32.store offset=116
                  end
                  local.get 9
                  i32.load offset=44
                  local.tee 2
                  local.get 9
                  i32.const 48
                  i32.add
                  i32.eq
                  br_if 0 (;@7;)
                  local.get 2
                  call $free_if_nonzero_208
                end
                global.get 0
                i32.const 32
                i32.sub
                local.tee 10
                global.set 0
                block  ;; label = @7
                  block (result i32)  ;; label = @8
                    i32.const 35
                    local.get 4
                    i32.load
                    local.tee 2
                    i32.eqz
                    br_if 0 (;@8;)
                    drop
                    i32.const 6
                    local.get 10
                    i32.const -12
                    i32.eq
                    br_if 0 (;@8;)
                    drop
                    local.get 2
                    i32.load8_u offset=8
                    i32.const 8
                    i32.and
                    if  ;; label = @9
                      local.get 10
                      local.get 2
                      v128.load offset=692 align=4
                      v128.store offset=12 align=4
                      local.get 10
                      local.get 2
                      i32.load offset=708
                      i32.store offset=28
                      i32.const 0
                      br 1 (;@8;)
                    end
                    local.get 10
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=12 align=4
                    local.get 10
                    i32.const 0
                    i32.store offset=28
                    i32.const 0
                  end
                  br_if 0 (;@7;)
                  local.get 10
                  i32.load16_u offset=12
                  local.set 2
                  local.get 8
                  i32.load offset=8
                  local.set 1
                  local.get 10
                  i32.const 0
                  i32.store offset=8
                  local.get 4
                  i32.load
                  local.tee 3
                  if (result i32)  ;; label = @8
                    local.get 1
                    i32.const 0
                    local.get 2
                    local.get 1
                    i32.const 65535
                    i32.and
                    i32.gt_u
                    select
                    i32.const 0
                    local.get 1
                    i32.const 65536
                    i32.lt_u
                    select
                    i32.const 65535
                    i32.and
                    local.set 1
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 10
                        i32.const 8
                        i32.add
                        local.tee 2
                        block (result i32)  ;; label = @11
                          local.get 3
                          i32.load8_u offset=8
                          i32.const 8
                          i32.and
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.get 2
                            br_if 1 (;@11;)
                            drop
                            br 3 (;@9;)
                          end
                          local.get 3
                          i32.load16_u offset=712
                          local.get 1
                          i32.ne
                          if  ;; label = @12
                            local.get 3
                            local.get 1
                            local.get 3
                            i32.load offset=580
                            i32.load offset=136
                            call_indirect (type 3)
                            local.tee 12
                            br_if 3 (;@9;)
                            local.get 3
                            local.get 1
                            i32.store16 offset=712
                          end
                          local.get 2
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 3
                          i32.load offset=716
                        end
                        i32.store
                      end
                      i32.const 0
                      local.set 12
                    end
                    local.get 12
                  else
                    i32.const 35
                  end
                  br_if 0 (;@7;)
                  local.get 10
                  i32.load offset=8
                  local.tee 6
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 10
                  i32.load16_u offset=24
                  local.tee 7
                  i32.store16 offset=48
                  local.get 8
                  i32.load offset=16
                  local.tee 12
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    local.get 8
                    i32.load offset=40
                    local.set 11
                    i32.const 0
                    local.set 1
                    loop  ;; label = @9
                      local.get 7
                      local.get 11
                      local.get 1
                      i32.const 3
                      i32.shl
                      i32.add
                      local.tee 3
                      i32.load16_u
                      local.tee 2
                      i32.gt_u
                      if  ;; label = @10
                        local.get 6
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.add
                        local.get 3
                        i32.load offset=4
                        i32.store align=1
                      end
                      local.get 1
                      i32.const 1
                      i32.add
                      local.tee 1
                      local.get 12
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 7
                  i32.const 2
                  i32.shl
                  call $allocate_or_abort_207
                  local.set 2
                  local.get 4
                  i32.load offset=52
                  local.set 1
                  local.get 4
                  local.get 2
                  i32.store offset=52
                  local.get 1
                  if  ;; label = @8
                    local.get 1
                    call $free
                    local.get 4
                    i32.load16_u offset=48
                    local.set 7
                  end
                  local.get 7
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=52
                  local.set 5
                  local.get 10
                  i32.load offset=8
                  local.set 6
                  i32.const 0
                  local.set 12
                  i32.const 0
                  local.set 2
                  block  ;; label = @8
                    local.get 7
                    i32.const 4
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 6
                    i32.sub
                    i32.const 16
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 7
                    i32.const 65532
                    i32.and
                    local.set 2
                    i32.const 0
                    local.set 1
                    loop  ;; label = @9
                      local.get 5
                      local.get 1
                      i32.const 2
                      i32.shl
                      local.tee 3
                      i32.add
                      local.get 3
                      local.get 6
                      i32.add
                      v128.load align=1
                      v128.store align=4
                      local.get 1
                      i32.const 4
                      i32.add
                      local.tee 1
                      local.get 2
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 2
                    local.get 7
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  local.get 2
                  local.set 1
                  local.get 7
                  i32.const 3
                  i32.and
                  local.tee 11
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 5
                      local.get 1
                      i32.const 2
                      i32.shl
                      local.tee 3
                      i32.add
                      local.get 3
                      local.get 6
                      i32.add
                      i32.load align=1
                      i32.store
                      local.get 1
                      i32.const 1
                      i32.add
                      local.set 1
                      local.get 12
                      i32.const 1
                      i32.add
                      local.tee 12
                      local.get 11
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 2
                  local.get 7
                  i32.sub
                  i32.const -4
                  i32.gt_u
                  br_if 0 (;@7;)
                  loop  ;; label = @8
                    local.get 5
                    local.get 1
                    i32.const 2
                    i32.shl
                    local.tee 3
                    i32.add
                    local.get 3
                    local.get 6
                    i32.add
                    i32.load align=1
                    i32.store
                    local.get 5
                    local.get 3
                    i32.const 4
                    i32.add
                    local.tee 2
                    i32.add
                    local.get 2
                    local.get 6
                    i32.add
                    i32.load align=1
                    i32.store
                    local.get 5
                    local.get 3
                    i32.const 8
                    i32.add
                    local.tee 2
                    i32.add
                    local.get 2
                    local.get 6
                    i32.add
                    i32.load align=1
                    i32.store
                    local.get 5
                    local.get 3
                    i32.const 12
                    i32.add
                    local.tee 2
                    i32.add
                    local.get 2
                    local.get 6
                    i32.add
                    i32.load align=1
                    i32.store
                    local.get 1
                    i32.const 4
                    i32.add
                    local.tee 1
                    local.get 7
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 10
                i32.const 32
                i32.add
                global.set 0
                local.get 4
                i32.load
                local.tee 2
                i32.load offset=92
                br_if 2 (;@4;)
                local.get 2
                i32.const 1937337698
                call $fn_2094
                drop
                br 2 (;@4;)
              end
              local.get 4
              call $fn_2576
              call $free
            end
            i32.const 0
            local.set 4
          end
          local.get 8
          i32.load offset=40
          local.tee 2
          local.get 8
          i32.const 44
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 2
            call $free_if_nonzero_208
          end
          local.get 8
          i32.load offset=20
          local.tee 2
          local.get 8
          i32.const 24
          i32.add
          i32.ne
          if  ;; label = @4
            local.get 2
            call $free_if_nonzero_208
          end
          local.get 8
          i32.load
          local.set 2
          local.get 8
          i32.const 0
          i32.store
          local.get 2
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            i32.load offset=4
            call_indirect (type 0)
          end
          local.get 8
          call $free
        end
        local.get 9
        i32.const -64
        i32.sub
        global.set 0
        local.get 0
        i32.load offset=40
        local.set 2
        local.get 0
        local.get 4
        i32.store offset=40
        local.get 2
        if  ;; label = @3
          local.get 2
          call $fn_2576
          call $free
        end
        local.get 0
        i32.const 2
        i32.atomic.store8 offset=38
        local.get 0
        i32.load offset=40
        return
      end
      loop  ;; label = @2
        local.get 0
        i32.atomic.load8_u offset=38
        i32.const 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=40)
  ;; Function 831
  ;; Public source: png_reset_crc | third_party/externals/libpng/png.c | match: exact
  (func $fn_831 (type 0) (param i32)
    local.get 0
    i32.const 0
    i32.const 0
    i32.const 0
    call $fn_563
    i32.store offset=408)
  ;; Function 832
  (func $fn_832 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 i64 i64 i64 v128)
    global.get 0
    i32.const 704
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=40
      i32.load8_u offset=41
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=48
                    local.tee 7
                    i32.const 192
                    i32.and
                    i32.const 64
                    i32.ne
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          f32.load offset=40
                          local.tee 16
                          f32.const 0x0p+0 (;=0;)
                          f32.eq
                          if  ;; label = @12
                            local.get 5
                            i32.const 160
                            i32.add
                            local.set 7
                            local.get 2
                            i32.load offset=20
                            local.tee 6
                            if  ;; label = @13
                              local.get 7
                              local.get 6
                              local.get 6
                              i32.load
                              i32.load offset=28
                              call_indirect (type 2)
                              br 2 (;@11;)
                            end
                            local.get 7
                            i32.const 1
                            i32.store8 offset=4
                            local.get 7
                            i32.const 3
                            i32.store
                            br 1 (;@11;)
                          end
                          local.get 7
                          i32.const 1
                          i32.and
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 16
                          local.get 0
                          i32.load offset=36
                          local.get 5
                          i32.const 24
                          i32.add
                          call $fn_2634
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 5
                          f32.load offset=24
                          local.set 16
                          local.get 5
                          i32.const 160
                          i32.add
                          local.set 7
                          block  ;; label = @12
                            local.get 2
                            i32.load offset=20
                            local.tee 6
                            if  ;; label = @13
                              local.get 7
                              local.get 6
                              local.get 6
                              i32.load
                              i32.load offset=28
                              call_indirect (type 2)
                              br 1 (;@12;)
                            end
                            local.get 7
                            i32.const 1
                            i32.store8 offset=4
                            local.get 7
                            i32.const 3
                            i32.store
                          end
                          local.get 16
                          f32.const 0x1p+0 (;=1;)
                          f32.ne
                          br_if 1 (;@10;)
                        end
                        local.get 5
                        i32.const 216
                        i32.add
                        local.get 2
                        call $fn_286
                        local.tee 8
                        f32.const 0x0p+0 (;=0;)
                        f32.store offset=40
                        br 1 (;@9;)
                      end
                      local.get 5
                      i32.load8_u offset=164
                      i32.const 1
                      i32.ne
                      br_if 1 (;@8;)
                      i32.const 6940
                      local.get 5
                      i32.load offset=160
                      local.tee 7
                      i32.shr_u
                      local.get 7
                      i32.const 13
                      i32.lt_u
                      i32.and
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 2
                      f32.load offset=36
                      local.set 17
                      local.get 5
                      i32.const 216
                      i32.add
                      local.get 2
                      call $fn_286
                      local.tee 8
                      f32.const 0x0p+0 (;=0;)
                      f32.store offset=40
                      local.get 8
                      f32.const 0x1p+0 (;=1;)
                      local.get 16
                      f32.const 0x1p+8 (;=256;)
                      f32.mul
                      i32.trunc_sat_f32_s
                      local.get 17
                      f32.const 0x1.fep+7 (;=255;)
                      f32.mul
                      f64.promote_f32
                      f64.const 0x1p-1 (;=0.5;)
                      f64.add
                      f64.floor
                      f32.demote_f64
                      local.tee 16
                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                      local.get 16
                      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
                      f32.lt
                      select
                      local.tee 16
                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                      local.get 16
                      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
                      f32.gt
                      select
                      i32.trunc_sat_f32_s
                      i32.const 255
                      i32.and
                      i32.mul
                      i32.const 8
                      i32.shr_s
                      f32.convert_i32_u
                      f32.const 0x1.010102p-8 (;=0.00392157;)
                      f32.mul
                      local.tee 16
                      local.get 16
                      f32.const 0x1p+0 (;=1;)
                      f32.gt
                      select
                      local.tee 16
                      f32.const 0x0p+0 (;=0;)
                      local.get 16
                      f32.const 0x0p+0 (;=0;)
                      f32.gt
                      select
                      f32.store offset=36
                    end
                    local.get 5
                    i32.const 624
                    i32.add
                    local.tee 7
                    local.get 8
                    call $fn_643
                    i32.const 1
                    i32.store8 offset=52
                    local.get 8
                    call $fn_249
                    drop
                    local.get 7
                    local.get 2
                    local.get 5
                    i32.load8_u offset=676
                    local.tee 8
                    i32.const 1
                    i32.and
                    select
                    br 1 (;@7;)
                  end
                  local.get 5
                  i32.const 0
                  i32.store8 offset=676
                  local.get 5
                  i32.const 0
                  i32.store8 offset=624
                  local.get 2
                end
                local.tee 6
                i32.load
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.const 624
                  i32.add
                  local.get 2
                  local.get 8
                  i32.const 1
                  i32.and
                  select
                  i32.load offset=48
                  local.get 5
                  i32.const 216
                  i32.add
                  call $fn_399
                  drop
                  local.get 5
                  i32.const 0
                  i32.store8 offset=212
                  local.get 5
                  i32.const 0
                  i32.store8 offset=160
                  local.get 5
                  i32.const 0
                  i32.store offset=156
                  i32.const 192
                  i32.and
                  br_if 1 (;@6;)
                  local.get 5
                  local.get 0
                  i32.load offset=36
                  local.tee 2
                  i64.load offset=32 align=4
                  i64.store offset=112
                  local.get 5
                  local.get 2
                  v128.load offset=16 align=4
                  v128.store offset=96 align=8
                  local.get 5
                  local.get 2
                  v128.load align=4
                  v128.store offset=80 align=8
                  local.get 3
                  if  ;; label = @8
                    local.get 5
                    i32.const 80
                    i32.add
                    local.get 3
                    call $via_picture_recorder_finish_589
                  end
                  local.get 5
                  i32.load offset=116
                  local.tee 2
                  i32.const 128
                  i32.and
                  if  ;; label = @8
                    local.get 5
                    local.get 5
                    i32.const 80
                    i32.add
                    call $fn_252
                    local.tee 2
                    i32.store offset=116
                  end
                  local.get 2
                  i32.const 15
                  i32.and
                  br_if 2 (;@5;)
                  local.get 5
                  i32.const 24
                  i32.add
                  local.get 1
                  i32.const 1
                  call $fn_1556
                  local.get 5
                  local.get 5
                  i64.load offset=69 align=1
                  i64.store offset=205 align=1
                  local.get 5
                  local.get 5
                  v128.load offset=56 align=4
                  v128.store offset=192 align=8
                  local.get 5
                  local.get 5
                  v128.load offset=40 align=4
                  v128.store offset=176 align=8
                  local.get 5
                  local.get 5
                  v128.load offset=24 align=4
                  v128.store offset=160 align=8
                  br 3 (;@4;)
                end
                local.get 5
                i32.const 216
                i32.add
                call $fn_399
                drop
                local.get 5
                i32.const 0
                i32.store8 offset=212
                local.get 5
                i32.const 0
                i32.store8 offset=160
                local.get 5
                i32.const 0
                i32.store offset=156
              end
              local.get 5
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=136 align=8
              block (result i32)  ;; label = @6
                i32.const 0
                local.get 0
                i32.load offset=40
                i32.load8_u offset=41
                br_if 0 (;@6;)
                drop
                local.get 5
                i32.const 24
                i32.add
                local.tee 2
                local.get 0
                i32.load offset=36
                call $fn_303
                i32.const 0
                local.get 5
                i32.load8_u offset=64
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                drop
                local.get 5
                local.get 0
                i32.load offset=40
                local.tee 7
                i32.const 0
                i32.const 20
                local.get 7
                i32.load8_u offset=40
                select
                i32.add
                local.tee 7
                v128.load64_zero align=4
                v128.const i32x4 0x80000002 0x80000002 0x80000002 0x80000002
                i32x4.max_s
                local.get 7
                v128.load64_zero offset=8 align=4
                v128.const i32x4 0x7ffffffe 0x7ffffffe 0x7ffffffe 0x7ffffffe
                i32x4.min_s
                i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
                v128.const i32x4 0xffffffff 0xffffffff 0x00000001 0x00000001
                i32x4.add
                f32x4.convert_i32x4_s
                v128.store offset=80
                local.get 2
                local.get 5
                i32.const 136
                i32.add
                local.tee 2
                local.get 5
                i32.const 80
                i32.add
                call $fn_259
                drop
                local.get 2
              end
              local.set 2
              local.get 5
              i32.const 0
              i32.store8 offset=132
              local.get 5
              i32.const 0
              i32.store8 offset=124
              local.get 3
              if  ;; label = @6
                local.get 5
                i32.const 24
                i32.add
                local.tee 7
                local.get 1
                local.get 3
                call $fn_5734
                block  ;; label = @7
                  local.get 5
                  i32.load8_u offset=132
                  local.tee 1
                  local.get 5
                  i32.load8_u offset=32
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 5
                    i32.const 124
                    i32.add
                    local.get 7
                    call $fn_533
                    br 1 (;@7;)
                  end
                  local.get 1
                  if  ;; label = @8
                    local.get 5
                    i32.const 124
                    i32.add
                    call $fn_217
                    drop
                    local.get 5
                    i32.const 0
                    i32.store8 offset=132
                    br 1 (;@7;)
                  end
                  local.get 5
                  i32.load offset=24
                  local.set 1
                  local.get 5
                  i32.const 0
                  i32.store offset=24
                  local.get 5
                  local.get 1
                  i32.store offset=124
                  local.get 5
                  local.get 5
                  i32.load16_u offset=28
                  i32.store16 offset=128
                  local.get 5
                  i32.const 1
                  i32.store8 offset=132
                end
                local.get 5
                i32.load8_u offset=32
                i32.const 1
                i32.eq
                if  ;; label = @7
                  local.get 5
                  i32.const 24
                  i32.add
                  call $fn_217
                  drop
                end
                local.get 5
                i32.const 124
                i32.add
                local.set 1
                local.get 5
                i32.load8_u offset=132
                i32.const 1
                i32.ne
                br_if 4 (;@2;)
              end
              local.get 1
              local.get 6
              local.get 5
              i32.const 216
              i32.add
              local.tee 1
              local.get 2
              local.get 0
              i32.load offset=36
              call $via_path_make_stroked_2106
              local.set 7
              local.get 1
              local.get 0
              i32.load offset=36
              call $fn_1542
              drop
              local.get 5
              i32.const 24
              i32.add
              local.get 1
              call $fn_1541
              block (result i32)  ;; label = @6
                local.get 5
                i32.load8_u offset=40
                i32.const 1
                i32.ne
                if  ;; label = @7
                  i32.const 0
                  local.set 3
                  i32.const 0
                  br 1 (;@6;)
                end
                local.get 5
                i32.load offset=608
                local.tee 2
                i32.const 4
                i32.eq
                if  ;; label = @7
                  local.get 5
                  local.get 5
                  i64.load offset=472 align=4
                  local.tee 18
                  i64.store offset=696 align=4
                  local.get 5
                  local.get 5
                  i64.load offset=516 align=4
                  local.tee 19
                  i64.store offset=688 align=4
                  local.get 5
                  local.get 5
                  i64.load offset=592 align=4
                  local.tee 20
                  i64.store offset=680 align=4
                  local.get 5
                  local.get 18
                  i64.store offset=16
                  local.get 5
                  local.get 19
                  i64.store offset=8
                  local.get 5
                  local.get 20
                  i64.store
                  local.get 5
                  i32.const 16
                  i32.add
                  local.get 5
                  i32.const 8
                  i32.add
                  local.get 5
                  call $fn_2669
                  local.set 2
                end
                local.get 5
                local.get 5
                v128.load offset=24 align=4
                v128.store offset=80 align=8
                i32.const 1
                local.set 3
                local.get 5
                i32.load offset=612
                local.set 8
                local.get 5
                i32.load8_u offset=604
                local.set 10
                local.get 5
                i32.load offset=596
                local.set 9
                local.get 5
                i32.load offset=592
                local.set 12
                local.get 5
                i32.load offset=520
                local.set 14
                local.get 5
                i32.load offset=516
                local.set 13
                local.get 5
                i32.load offset=476
                local.set 11
                local.get 5
                i32.load offset=472
              end
              local.set 1
              local.get 5
              local.get 9
              i32.store offset=180
              local.get 5
              local.get 12
              i32.store offset=176
              local.get 5
              local.get 14
              i32.store offset=172
              local.get 5
              local.get 13
              i32.store offset=168
              local.get 5
              local.get 11
              i32.store offset=164
              local.get 5
              local.get 1
              i32.store offset=160
              local.get 5
              local.get 5
              v128.load offset=80 align=8
              v128.store offset=184 align=4
              local.get 5
              local.get 3
              i32.store8 offset=212
              local.get 5
              local.get 8
              i32.store8 offset=208
              local.get 5
              local.get 2
              i32.store offset=204
              local.get 5
              local.get 10
              i32.store8 offset=200
              local.get 5
              i32.load8_u offset=132
              i32.const 1
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 5
              i32.const 124
              i32.add
              call $fn_217
              drop
              br 2 (;@3;)
            end
            local.get 5
            i32.const 24
            i32.add
            local.tee 2
            local.get 1
            i32.const 0
            call $fn_1556
            local.get 5
            local.get 5
            i64.load offset=69 align=1
            i64.store offset=205 align=1
            local.get 5
            local.get 5
            v128.load offset=56 align=4
            v128.store offset=192 align=8
            local.get 5
            local.get 5
            v128.load offset=40 align=4
            v128.store offset=176 align=8
            local.get 5
            local.get 5
            v128.load offset=24 align=4
            v128.store offset=160 align=8
            local.get 5
            i32.load8_u offset=212
            i32.const 1
            i32.ne
            br_if 2 (;@2;)
            local.get 2
            local.get 5
            i32.const 160
            i32.add
            local.get 5
            i32.const 80
            i32.add
            call $fn_3584
            local.get 2
            i32.load
            local.set 7
            local.get 2
            i32.const 0
            i32.store
            local.get 5
            i32.load offset=156
            local.set 3
            local.get 5
            local.get 7
            i32.store offset=156
            block  ;; label = @5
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
              call $fn_566
              call $free
            end
            local.get 5
            i32.load offset=156
            local.get 2
            call $fn_217
            drop
            i32.eqz
            br_if 2 (;@2;)
            local.get 2
            local.get 5
            i32.load offset=156
            local.get 1
            i32.load8_u offset=4
            i32.const 1
            call $fn_1560
            local.get 5
            i32.load8_u offset=212
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 5
              local.get 5
              i32.load8_u offset=72
              i32.store8 offset=208
              local.get 5
              local.get 5
              v128.load offset=56 align=4
              v128.store offset=192 align=8
              local.get 5
              local.get 5
              v128.load offset=40 align=4
              v128.store offset=176 align=8
              local.get 5
              local.get 5
              v128.load offset=24 align=4
              v128.store offset=160 align=8
              br 1 (;@4;)
            end
            local.get 5
            local.get 5
            i32.load offset=72
            i32.store offset=208
            local.get 5
            local.get 5
            v128.load offset=56 align=4
            v128.store offset=192 align=8
            local.get 5
            local.get 5
            v128.load offset=40 align=4
            v128.store offset=176 align=8
            local.get 5
            local.get 5
            v128.load offset=24 align=4
            v128.store offset=160 align=8
            local.get 5
            i32.const 1
            i32.store8 offset=212
          end
          i32.const 1
          local.set 7
        end
        local.get 5
        i32.load8_u offset=212
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        global.get 0
        i32.const 2800
        i32.sub
        local.tee 8
        global.set 0
        local.get 5
        i32.const 160
        i32.add
        local.tee 1
        v128.load offset=24 align=4
        local.tee 21
        v128.const i32x4 0xfe7fffff 0xfe7fffff 0x7e7fffff 0x7e7fffff
        f32x4.ge
        v128.not
        local.get 21
        v128.const i32x4 0xfe7fffff 0xfe7fffff 0x7e7fffff 0x7e7fffff
        f32x4.le
        v128.not
        i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
        v128.any_true
        i32.eqz
        if  ;; label = @3
          local.get 6
          local.set 3
          local.get 8
          i32.const 0
          i32.store offset=20
          local.get 8
          i32.const 2760
          i32.add
          local.get 8
          i32.const 24
          i32.add
          i32.const 2736
          i32.const 2736
          call $fn_375
          local.set 14
          local.get 8
          local.get 1
          v128.load offset=24 align=4
          v128.store align=8
          local.get 0
          i32.load offset=36
          local.set 6
          local.get 0
          i32.load offset=32
          local.set 10
          local.get 0
          i32.load offset=40
          i32.load offset=44
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 0
          i32.const 4
          i32.add
          local.set 9
          local.get 8
          local.get 2
          i32.store offset=2796
          block  ;; label = @4
            local.get 0
            i32.load offset=44
            local.tee 2
            if  ;; label = @5
              local.get 8
              local.get 2
              v128.load align=4
              v128.store offset=2776 align=8
              br 1 (;@4;)
            end
            local.get 8
            i32.const 2776
            i32.add
            local.tee 2
            i64.const 1056964608
            i64.store offset=8 align=4
            local.get 2
            i64.const 0
            i64.store align=4
          end
          local.get 8
          local.get 9
          local.get 6
          local.get 3
          local.get 14
          local.get 4
          local.get 8
          i32.const 2796
          i32.add
          local.get 8
          i32.const 2776
          i32.add
          local.get 8
          local.get 10
          call_indirect (type 15)
          i32.store offset=20
          block  ;; label = @4
            local.get 8
            i32.load offset=2796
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
          local.get 8
          i32.load offset=20
          local.set 4
          block  ;; label = @4
            local.get 3
            i32.load offset=8
            local.tee 2
            if  ;; label = @5
              local.get 0
              i32.load offset=36
              local.set 12
              local.get 0
              i32.load offset=40
              local.set 9
              global.get 0
              i32.const 1296
              i32.sub
              local.tee 6
              global.set 0
              local.get 6
              i32.const 1280
              i32.add
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store
              local.get 6
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              v128.store offset=1264
              block  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  i64.const 8589934592
                  local.set 18
                  local.get 1
                  local.get 6
                  i32.const 1264
                  i32.add
                  i32.const 0
                  call $fn_5868
                  local.tee 10
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.const 80
                    i32.add
                    local.get 1
                    call $fn_5841
                    local.get 6
                    i32.load8_u offset=96
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 6
                    local.get 6
                    v128.load offset=80 align=4
                    v128.store offset=1264
                    i64.const 4294967296
                    local.set 18
                  end
                  local.get 6
                  i32.const 0
                  i32.store8 offset=136
                  local.get 6
                  i32.const 0
                  i32.store8 offset=80
                  local.get 6
                  local.get 18
                  local.get 6
                  i32.const 1264
                  i32.add
                  i64.extend_i32_u
                  i64.or
                  local.tee 18
                  i64.store offset=16
                  local.get 2
                  i32.load
                  i32.load offset=52
                  local.set 13
                  local.get 9
                  i32.load8_u offset=40
                  local.set 11
                  local.get 6
                  local.get 18
                  i64.store offset=8
                  local.get 2
                  local.get 6
                  i32.const 8
                  i32.add
                  local.get 12
                  local.get 9
                  i32.const 0
                  i32.const 20
                  local.get 11
                  select
                  i32.add
                  local.get 6
                  i32.const 80
                  i32.add
                  local.tee 11
                  i32.const 0
                  local.get 13
                  call_indirect (type 12)
                  local.tee 13
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 11
                    local.get 6
                    i32.const 108
                    i32.add
                    local.get 6
                    i32.const 124
                    i32.add
                    local.get 10
                    i32.const 1
                    i32.xor
                    local.get 9
                    local.get 4
                    call $fn_3549
                  end
                  block  ;; label = @8
                    local.get 6
                    i32.load8_u offset=136
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 6
                    i32.load offset=132
                    local.tee 10
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      i32.load offset=80
                      call $free_if_nonzero_208
                      local.get 6
                      i32.load offset=132
                      local.tee 10
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    local.get 10
                    i32.const 0
                    call $via_image_make_copy_with_default_mipmaps_287
                  end
                  i32.const 0
                  local.set 10
                  block  ;; label = @8
                    local.get 13
                    br_table 2 (;@6;) 0 (;@8;) 1 (;@7;)
                  end
                  i32.const 1
                  local.set 10
                  br 1 (;@6;)
                end
                i32.const 0
                local.set 10
                local.get 6
                i32.const 1256
                i32.add
                i32.const 0
                i32.store8
                local.get 6
                i32.const 1248
                i32.add
                i64.const 0
                i64.store
                local.get 6
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=1232 align=8
                local.get 6
                i32.const 1224
                i32.add
                i32.const 0
                i32.store8
                local.get 6
                i32.const 1216
                i32.add
                i64.const 0
                i64.store
                local.get 6
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=1200 align=8
                local.get 1
                local.get 9
                i32.const 0
                i32.const 20
                local.get 9
                i32.load8_u offset=40
                select
                i32.add
                local.get 2
                local.get 12
                local.get 6
                i32.const 1232
                i32.add
                local.tee 11
                local.get 7
                call $fn_3539
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                i32.load offset=1232
                local.set 13
                block  ;; label = @7
                  local.get 2
                  local.get 6
                  i32.const 1200
                  i32.add
                  local.tee 15
                  local.get 11
                  local.get 12
                  i32.const 0
                  local.get 2
                  i32.load
                  i32.load offset=32
                  call_indirect (type 10)
                  local.tee 10
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 6
                  i32.load offset=1200
                  local.set 12
                  local.get 6
                  i32.const 80
                  i32.add
                  local.get 9
                  local.get 4
                  call $fn_1244
                  local.tee 2
                  i32.load offset=1116
                  local.set 11
                  local.get 6
                  i32.const 16
                  i32.add
                  local.get 2
                  i32.load offset=1112
                  local.get 15
                  i32.const 4
                  i32.or
                  call $fn_921
                  local.tee 9
                  i32.load8_u offset=60
                  i32.eqz
                  if  ;; label = @8
                    local.get 9
                    i32.const 44
                    i32.add
                    local.set 15
                    loop  ;; label = @9
                      local.get 11
                      local.get 6
                      i32.const 1200
                      i32.add
                      local.get 15
                      local.get 11
                      i32.load
                      i32.load offset=28
                      call_indirect (type 4)
                      local.get 9
                      call $fn_920
                      local.get 9
                      i32.load8_u offset=60
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 2
                  i32.const 24
                  i32.add
                  call $fn_654
                  drop
                  local.get 2
                  call $via_picture_recorder_finish_368
                  local.get 12
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 12
                  call $free_if_nonzero_208
                end
                local.get 13
                i32.eqz
                br_if 0 (;@6;)
                local.get 13
                call $free_if_nonzero_208
              end
              local.get 6
              i32.const 1296
              i32.add
              global.set 0
              local.get 10
              br_if 1 (;@4;)
            end
            local.get 1
            local.get 0
            i32.load offset=40
            local.get 4
            block (result i32)  ;; label = @5
              i32.const 1395
              i32.const 1394
              local.get 3
              i32.load offset=48
              local.tee 0
              i32.const 1
              i32.and
              local.tee 1
              select
              local.get 7
              br_if 0 (;@5;)
              drop
              i32.const 1398
              i32.const 1397
              i32.const 1396
              local.get 0
              i32.const 2
              i32.shr_u
              i32.const 3
              i32.and
              local.tee 0
              i32.const 2
              i32.eq
              select
              local.get 0
              i32.const 1
              i32.eq
              local.tee 2
              select
              local.get 1
              br_if 0 (;@5;)
              drop
              i32.const 1401
              i32.const 1400
              i32.const 1399
              local.get 0
              i32.const 2
              i32.eq
              select
              local.get 2
              select
            end
            call_indirect (type 4)
          end
          local.get 14
          call $fn_280
          drop
        end
        local.get 8
        i32.const 2800
        i32.add
        global.set 0
      end
      block  ;; label = @2
        local.get 5
        i32.load offset=156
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
        call $fn_566
        call $free
      end
      local.get 5
      i32.const 216
      i32.add
      call $fn_345
      drop
      local.get 5
      i32.load8_u offset=676
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.const 624
      i32.add
      call $fn_249
      drop
    end
    local.get 5
    i32.const 704
    i32.add
    global.set 0)
  ;; Function 833
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_833 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load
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
    end)
  ;; Function 834
  ;; Public source: hb_font_get_glyph_h_kerning_nil(hb_font_t*, void*, unsigned int, unsigned int, void*) | third_party/externals/harfbuzz/src/hb-font.cc | match: exact
  ;; Initial table slot: 1180, 2151, 2695, 2725, 2855, 3726, 4233, 4514, 4515, 4599, 4600, 4774, 4775, 6903, 6904
  (func $fn_834 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    i32.const 0)
  ;; Function 835
  ;; Public source: std::__2::basic_streambuf<wchar_t, std::__2::char_traits<wchar_t>>::sbumpc[abi:nqn230103]() | match: exact
  (func $fn_835 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load offset=12
    local.tee 1
    local.get 0
    i32.load offset=16
    i32.eq
    if  ;; label = @1
      local.get 0
      local.get 0
      i32.load
      i32.load offset=40
      call_indirect (type 1)
      return
    end
    local.get 1
    i32.load
    local.get 0
    local.get 1
    i32.const 4
    i32.add
    i32.store offset=12)
  ;; Function 836
  ;; Public source: __addtf3 | match: close
  (func $fn_836 (type 73) (param i32 i64 i64 i64 i64)
    (local i32 i32 i32 i32 i64 i64 i64 i64)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 6
    global.set 0
    local.get 4
    i64.const 9223372036854775807
    i64.and
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i64.eqz
        local.tee 5
        local.get 2
        i64.const 9223372036854775807
        i64.and
        local.tee 10
        i64.const 9223090561878065152
        i64.sub
        i64.const -9223090561878065152
        i64.lt_u
        local.get 10
        i64.eqz
        select
        i32.eqz
        if  ;; label = @3
          local.get 3
          i64.const 0
          i64.ne
          local.get 9
          i64.const 9223090561878065152
          i64.sub
          local.tee 11
          i64.const -9223090561878065152
          i64.gt_u
          local.get 11
          i64.const -9223090561878065152
          i64.eq
          select
          br_if 1 (;@2;)
        end
        local.get 5
        local.get 10
        i64.const 9223090561878065152
        i64.lt_u
        local.get 10
        i64.const 9223090561878065152
        i64.eq
        select
        i32.eqz
        if  ;; label = @3
          local.get 2
          i64.const 140737488355328
          i64.or
          local.set 4
          local.get 1
          local.set 3
          br 2 (;@1;)
        end
        local.get 3
        i64.eqz
        local.get 9
        i64.const 9223090561878065152
        i64.lt_u
        local.get 9
        i64.const 9223090561878065152
        i64.eq
        select
        i32.eqz
        if  ;; label = @3
          local.get 4
          i64.const 140737488355328
          i64.or
          local.set 4
          br 2 (;@1;)
        end
        local.get 1
        local.get 10
        i64.const 9223090561878065152
        i64.xor
        i64.or
        i64.eqz
        if  ;; label = @3
          i64.const 9223231299366420480
          local.get 2
          local.get 1
          local.get 3
          i64.xor
          local.get 2
          local.get 4
          i64.xor
          i64.const -9223372036854775808
          i64.xor
          i64.or
          i64.eqz
          local.tee 5
          select
          local.set 4
          i64.const 0
          local.get 1
          local.get 5
          select
          local.set 3
          br 2 (;@1;)
        end
        local.get 3
        local.get 9
        i64.const 9223090561878065152
        i64.xor
        i64.or
        i64.eqz
        br_if 1 (;@1;)
        local.get 1
        local.get 10
        i64.or
        i64.eqz
        if  ;; label = @3
          local.get 3
          local.get 9
          i64.or
          i64.const 0
          i64.ne
          br_if 2 (;@1;)
          local.get 1
          local.get 3
          i64.and
          local.set 3
          local.get 2
          local.get 4
          i64.and
          local.set 4
          br 2 (;@1;)
        end
        local.get 3
        local.get 9
        i64.or
        i64.const 0
        i64.ne
        br_if 0 (;@2;)
        local.get 1
        local.set 3
        local.get 2
        local.set 4
        br 1 (;@1;)
      end
      local.get 3
      local.get 1
      local.get 1
      local.get 3
      i64.lt_u
      local.get 9
      local.get 10
      i64.gt_u
      local.get 9
      local.get 10
      i64.eq
      select
      local.tee 8
      select
      local.set 10
      local.get 4
      local.get 2
      local.get 8
      select
      local.tee 12
      i64.const 281474976710655
      i64.and
      local.set 9
      local.get 2
      local.get 4
      local.get 8
      select
      local.tee 11
      i64.const 48
      i64.shr_u
      i32.wrap_i64
      i32.const 32767
      i32.and
      local.set 7
      local.get 12
      i64.const 48
      i64.shr_u
      i32.wrap_i64
      i32.const 32767
      i32.and
      local.tee 5
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 96
        i32.add
        local.get 10
        local.get 9
        local.get 10
        local.get 9
        local.get 9
        i64.eqz
        local.tee 5
        select
        i64.clz
        i64.const 64
        i64.const 0
        local.get 5
        select
        i64.add
        i32.wrap_i64
        local.tee 5
        i32.const 15
        i32.sub
        call $fn_739
        local.get 6
        i64.load offset=104
        local.set 9
        local.get 6
        i64.load offset=96
        local.set 10
        i32.const 16
        local.get 5
        i32.sub
        local.set 5
      end
      local.get 1
      local.get 3
      local.get 8
      select
      local.set 3
      local.get 11
      i64.const 281474976710655
      i64.and
      local.set 1
      local.get 7
      if (result i64)  ;; label = @2
        local.get 1
      else
        local.get 6
        i32.const 80
        i32.add
        local.get 3
        local.get 1
        local.get 3
        local.get 1
        local.get 1
        i64.eqz
        local.tee 7
        select
        i64.clz
        i64.const 64
        i64.const 0
        local.get 7
        select
        i64.add
        i32.wrap_i64
        local.tee 7
        i32.const 15
        i32.sub
        call $fn_739
        i32.const 16
        local.get 7
        i32.sub
        local.set 7
        local.get 6
        i64.load offset=80
        local.set 3
        local.get 6
        i64.load offset=88
      end
      i64.const 3
      i64.shl
      local.get 3
      i64.const 61
      i64.shr_u
      i64.or
      i64.const 2251799813685248
      i64.or
      local.set 1
      local.get 9
      i64.const 3
      i64.shl
      local.get 10
      i64.const 61
      i64.shr_u
      i64.or
      local.get 2
      local.get 4
      i64.xor
      local.set 4
      block (result i64)  ;; label = @2
        local.get 3
        i64.const 3
        i64.shl
        local.tee 2
        local.get 5
        local.get 7
        i32.eq
        br_if 0 (;@2;)
        drop
        local.get 5
        local.get 7
        i32.sub
        local.tee 7
        i32.const 127
        i32.gt_u
        if  ;; label = @3
          i64.const 0
          local.set 1
          i64.const 1
          br 1 (;@2;)
        end
        local.get 6
        i32.const -64
        i32.sub
        local.get 2
        local.get 1
        i32.const 128
        local.get 7
        i32.sub
        call $fn_739
        local.get 6
        i32.const 48
        i32.add
        local.get 2
        local.get 1
        local.get 7
        call $fn_1578
        local.get 6
        i64.load offset=56
        local.set 1
        local.get 6
        i64.load offset=48
        local.get 6
        i64.load offset=64
        local.get 6
        i64.load offset=72
        i64.or
        i64.const 0
        i64.ne
        i64.extend_i32_u
        i64.or
      end
      local.set 9
      i64.const 2251799813685248
      i64.or
      local.set 11
      local.get 10
      i64.const 3
      i64.shl
      local.set 10
      block  ;; label = @2
        local.get 4
        i64.const 0
        i64.lt_s
        if  ;; label = @3
          i64.const 0
          local.set 3
          i64.const 0
          local.set 4
          local.get 9
          local.get 10
          i64.xor
          local.get 1
          local.get 11
          i64.xor
          i64.or
          i64.eqz
          br_if 2 (;@1;)
          local.get 10
          local.get 9
          i64.sub
          local.set 2
          local.get 11
          local.get 1
          i64.sub
          local.get 9
          local.get 10
          i64.gt_u
          i64.extend_i32_u
          i64.sub
          local.tee 4
          i64.const 2251799813685247
          i64.gt_u
          br_if 1 (;@2;)
          local.get 6
          i32.const 32
          i32.add
          local.get 2
          local.get 4
          local.get 2
          local.get 4
          local.get 4
          i64.eqz
          local.tee 7
          select
          i64.clz
          i64.const 64
          i64.const 0
          local.get 7
          select
          i64.or
          i32.wrap_i64
          i32.const 12
          i32.sub
          local.tee 7
          call $fn_739
          local.get 5
          local.get 7
          i32.sub
          local.set 5
          local.get 6
          i64.load offset=40
          local.set 4
          local.get 6
          i64.load offset=32
          local.set 2
          br 1 (;@2;)
        end
        local.get 9
        local.get 10
        i64.add
        local.tee 2
        local.get 9
        i64.lt_u
        i64.extend_i32_u
        local.get 1
        local.get 11
        i64.add
        i64.add
        local.tee 4
        i64.const 4503599627370496
        i64.and
        i64.eqz
        br_if 0 (;@2;)
        local.get 9
        i64.const 1
        i64.and
        local.get 4
        i64.const 63
        i64.shl
        local.get 2
        i64.const 1
        i64.shr_u
        i64.or
        i64.or
        local.set 2
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        local.get 4
        i64.const 1
        i64.shr_u
        local.set 4
      end
      local.get 12
      i64.const -9223372036854775808
      i64.and
      local.set 3
      local.get 5
      i32.const 32767
      i32.ge_s
      if  ;; label = @2
        local.get 3
        i64.const 9223090561878065152
        i64.or
        local.set 4
        i64.const 0
        local.set 3
        br 1 (;@1;)
      end
      i32.const 0
      local.set 7
      block  ;; label = @2
        local.get 5
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 5
          local.set 7
          br 1 (;@2;)
        end
        local.get 6
        i32.const 16
        i32.add
        local.get 2
        local.get 4
        local.get 5
        i32.const 127
        i32.add
        call $fn_739
        local.get 6
        local.get 2
        local.get 4
        i32.const 1
        local.get 5
        i32.sub
        call $fn_1578
        local.get 6
        i64.load
        local.get 6
        i64.load offset=16
        local.get 6
        i64.load offset=24
        i64.or
        i64.const 0
        i64.ne
        i64.extend_i32_u
        i64.or
        local.set 2
        local.get 6
        i64.load offset=8
        local.set 4
      end
      local.get 4
      i64.const 61
      i64.shl
      local.get 2
      i64.const 3
      i64.shr_u
      i64.or
      local.set 1
      local.get 4
      i64.const 3
      i64.shr_u
      i64.const 281474976710655
      i64.and
      local.get 7
      i64.extend_i32_u
      i64.const 48
      i64.shl
      i64.or
      local.get 3
      i64.or
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.wrap_i64
          i32.const 7
          i32.and
          local.tee 5
          i32.const 4
          i32.ne
          if  ;; label = @4
            local.get 4
            local.get 1
            local.get 1
            local.get 5
            i32.const 4
            i32.gt_u
            i64.extend_i32_u
            i64.add
            local.tee 3
            i64.gt_u
            i64.extend_i32_u
            i64.add
            local.set 4
            br 1 (;@3;)
          end
          local.get 4
          local.get 1
          local.get 1
          local.get 1
          i64.const 1
          i64.and
          i64.add
          local.tee 3
          i64.gt_u
          i64.extend_i32_u
          i64.add
          local.set 4
          br 1 (;@2;)
        end
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
      end
    end
    local.get 0
    local.get 3
    i64.store
    local.get 0
    local.get 4
    i64.store offset=8
    local.get 6
    i32.const 112
    i32.add
    global.set 0)
  ;; Function 837
  ;; Public source: GrSurfaceProxy::~GrSurfaceProxy() | src/gpu/ganesh/GrSurfaceProxy.cpp | match: close
  ;; Initial table slot: 8598
  (func $fn_837 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1848516
    i32.store
    local.get 0
    i32.load8_s offset=187
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=184
      drop
      local.get 0
      i32.load offset=176
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=160
      local.tee 1
      local.get 0
      i32.const 144
      i32.add
      i32.eq
      if (result i32)  ;; label = @2
        i32.const 16
      else
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
        i32.const 20
      end
      local.set 2
      local.get 1
      local.get 1
      i32.load
      local.get 2
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.const 16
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
      call $fn_241
    end
    local.get 0)
  ;; Function 838
  ;; Public source: SkTDStorage::reset() | src/core/SkTDArray.cpp | match: exact
  (func $fn_838 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load
    local.set 1
    local.get 0
    i32.load offset=4
    call $free_if_nonzero_208
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    local.get 1
    i32.store)
  ;; Function 839
  ;; Public source: GrFragmentProcessor::SwizzleOutput(std::__2::unique_ptr<GrFragmentProcessor, std::__2::default_delete<GrFragmentProcessor>>, skgpu::Swizzle const&)::SwizzleFragmentProcessor::~SwizzleFragmentProcessor() | src/gpu/ganesh/GrFragmentProcessor.cpp | match: exact
  ;; Initial table slot: 7064, 7075, 7085, 7094, 7103, 7112, 7161, 7754, 7763, 7773, 7927, 8023, 8032, 8549
  (func $fn_839 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 1837784
    i32.store
    local.get 0
    i32.load offset=20
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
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
        i32.const 4
        i32.add
        local.tee 2
        local.get 3
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load8_u offset=24
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      call $free_if_nonzero_208
    end
    local.get 0
    call $fn_676)
  ;; Function 840
  ;; Public source: GrGLSLShaderBuilder::appendTextureLookup(SkString*, GrResourceHandle<GrGLSLUniformHandler::SamplerHandleKind>, char const*) const | src/gpu/ganesh/glsl/GrGLSLShaderBuilder.cpp | match: close
  (func $fn_840 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    i32.load offset=4
    local.tee 5
    local.get 5
    i32.load
    i32.load offset=16
    call_indirect (type 1)
    local.tee 5
    local.get 2
    local.get 5
    i32.load
    i32.load offset=28
    call_indirect (type 3)
    local.set 5
    local.get 4
    local.get 3
    i32.store offset=20
    local.get 4
    local.get 5
    i32.store offset=16
    local.get 1
    i32.const 109146
    local.get 4
    i32.const 16
    i32.add
    call $fn_291
    local.get 4
    local.get 0
    i32.load offset=4
    local.tee 0
    local.get 0
    i32.load
    i32.load offset=16
    call_indirect (type 1)
    local.tee 0
    local.get 2
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 3)
    local.tee 0
    i32.store16 offset=30
    local.get 0
    i32.const 65535
    i32.and
    i32.const 12816
    i32.ne
    if  ;; label = @1
      local.get 4
      i32.const 24
      i32.add
      local.tee 0
      local.get 4
      i32.const 30
      i32.add
      call $fn_1862
      local.get 4
      local.get 4
      i32.load offset=24
      i32.const 8
      i32.add
      i32.store
      local.get 1
      i32.const 37968
      local.get 4
      call $fn_291
      local.get 0
      call $fn_209
      drop
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 841
  ;; Public source: GrBackendFormat::GrBackendFormat(GrBackendFormat const&) | src/gpu/ganesh/GrBackendSurface.cpp | match: exact
  (func $fn_841 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 0
    i32.store8 offset=80
    local.get 0
    local.get 1
    i32.load offset=88
    i32.store offset=88
    local.get 0
    local.get 1
    i32.load offset=92
    i32.store offset=92
    local.get 0
    local.get 1
    i32.load8_u offset=96
    local.tee 2
    i32.store8 offset=96
    local.get 2
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      local.get 0
      local.get 1
      i32.load
      i32.load offset=36
      call_indirect (type 2)
    end
    local.get 0)
  ;; Function 842
  ;; Public source: hb_inc_bimap_t::add(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-cff-common.cc (shared by several files) | match: exact
  (func $fn_842 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    local.get 1
    i32.store offset=12
    local.get 3
    block (result i32)  ;; label = @1
      i32.const 810708
      local.get 0
      i32.load offset=32
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 810708
      local.get 5
      local.get 1
      i32.const 506952113
      i32.mul
      i32.const 1073741823
      i32.and
      local.get 0
      i32.load offset=28
      i32.rem_u
      local.tee 2
      i32.const 12
      i32.mul
      i32.add
      local.tee 4
      i32.load offset=4
      local.tee 6
      i32.const 2
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      drop
      block  ;; label = @2
        local.get 1
        local.get 4
        i32.load
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.load offset=24
          local.set 7
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 5
            local.get 4
            i32.const 1
            i32.add
            local.tee 4
            local.get 2
            i32.add
            local.get 7
            i32.and
            local.tee 2
            i32.const 12
            i32.mul
            i32.add
            local.tee 8
            i32.load offset=4
            local.tee 6
            i32.const 2
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            local.get 8
            i32.load
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        i32.const 8
        i32.add
        i32.const 810708
        local.get 6
        i32.const 1
        i32.and
        select
        br 1 (;@1;)
      end
      i32.const 810708
    end
    i32.load
    local.tee 2
    i32.store offset=8
    block  ;; label = @1
      local.get 2
      i32.const -1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.load offset=40
      i32.store offset=8
      local.get 0
      local.get 3
      i32.const 12
      i32.add
      local.get 1
      i32.const -1640531535
      i32.mul
      local.get 3
      i32.const 8
      i32.add
      i32.const 1
      call $fn_371
      drop
      block  ;; label = @2
        local.get 0
        i32.load offset=40
        local.tee 2
        local.get 0
        i32.load offset=36
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i32.const 36
          i32.add
          local.get 2
          i32.const 1
          i32.add
          i32.const 0
          call $fn_242
          i32.eqz
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=40
          local.set 2
        end
        local.get 0
        local.get 2
        i32.const 1
        i32.add
        i32.store offset=40
        local.get 0
        i32.load offset=44
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        local.get 3
        i32.load offset=12
        i32.store
        br 1 (;@1;)
      end
      i32.const 1858944
      i32.const 810032
      i32.load
      i32.store
    end
    local.get 3
    i32.load offset=8
    drop
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 843
  ;; Public source: SkPDFDict::insertTextString(char const*, SkString) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_843 (type 4) (param i32 i32 i32)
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
    i32.const 11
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
  ;; Function 844
  ;; Public source: SkDQuad::ptAtT(double) const | src/pathops/SkPathOpsQuad.cpp | match: exact
  (func $fn_844 (type 29) (param i32 i32 f64)
    (local f64 f64)
    local.get 2
    f64.const 0x0p+0 (;=0;)
    f64.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load align=8
      v128.store align=8
      return
    end
    local.get 2
    f64.const 0x1p+0 (;=1;)
    f64.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load offset=32 align=8
      v128.store align=8
      return
    end
    local.get 0
    f64.const 0x1p+0 (;=1;)
    local.get 2
    f64.sub
    local.tee 3
    local.get 3
    f64.mul
    local.tee 4
    local.get 1
    f64.load
    f64.mul
    local.get 2
    local.get 3
    local.get 3
    f64.add
    f64.mul
    local.tee 3
    local.get 1
    f64.load offset=16
    f64.mul
    f64.add
    local.get 2
    local.get 2
    f64.mul
    local.tee 2
    local.get 1
    f64.load offset=32
    f64.mul
    f64.add
    f64.store
    local.get 0
    local.get 4
    local.get 1
    f64.load offset=8
    f64.mul
    local.get 3
    local.get 1
    f64.load offset=24
    f64.mul
    f64.add
    local.get 2
    local.get 1
    f64.load offset=40
    f64.mul
    f64.add
    f64.store offset=8)
  ;; Function 845
  ;; Public source: SkDConic::ptAtT(double) const | src/pathops/SkPathOpsConic.cpp | match: exact
  (func $fn_845 (type 29) (param i32 i32 f64)
    (local f32 v128 v128 v128 v128 f64)
    local.get 2
    f64.const 0x0p+0 (;=0;)
    f64.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load align=8
      v128.store align=8
      return
    end
    local.get 2
    f64.const 0x1p+0 (;=1;)
    f64.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      v128.load offset=32 align=8
      v128.store align=8
      return
    end
    local.get 0
    local.get 1
    v128.load align=8
    local.tee 4
    local.get 2
    f64x2.splat
    local.tee 6
    local.get 1
    v128.load offset=16 align=8
    local.get 1
    f32.load offset=48
    local.tee 3
    f64.promote_f32
    f64x2.splat
    f64x2.mul
    local.tee 5
    local.get 4
    f64x2.sub
    local.tee 7
    local.get 7
    f64x2.add
    local.get 6
    local.get 4
    local.get 1
    v128.load offset=32 align=8
    local.get 5
    local.get 5
    f64x2.add
    f64x2.sub
    f64x2.add
    f64x2.mul
    f64x2.add
    f64x2.mul
    f64x2.add
    local.get 2
    local.get 3
    f32.const -0x1p+0 (;=-1;)
    f32.add
    local.tee 3
    local.get 3
    f32.add
    f64.promote_f32
    local.tee 8
    local.get 2
    local.get 8
    f64.mul
    f64.sub
    f64.mul
    f64.const 0x1p+0 (;=1;)
    f64.add
    f64x2.splat
    f64x2.div
    v128.store align=8)
  ;; Function 846
  ;; Public source: SkDLine::exactPoint(SkDPoint const&) const | src/pathops/SkPathOpsLine.cpp | match: exact
  (func $fn_846 (type 92) (param i32 i32) (result f64)
    (local f64 f64)
    local.get 1
    f64.load offset=8
    local.set 2
    block (result f64)  ;; label = @1
      local.get 1
      f64.load
      local.tee 3
      local.get 0
      f64.load
      f64.eq
      if  ;; label = @2
        f64.const 0x0p+0 (;=0;)
        local.get 2
        local.get 0
        f64.load offset=8
        f64.eq
        br_if 1 (;@1;)
        drop
      end
      f64.const 0x1p+0 (;=1;)
      f64.const -0x1p+0 (;=-1;)
      local.get 2
      local.get 0
      f64.load offset=24
      f64.eq
      select
      f64.const -0x1p+0 (;=-1;)
      local.get 3
      local.get 0
      f64.load offset=16
      f64.eq
      select
    end)
  ;; Function 847
  ;; Public source: AlmostPequalUlps(float, float) | src/pathops/SkPathOpsTypes.cpp | match: exact
  (func $fn_847 (type 65) (param f32 f32) (result i32)
    (local i32 i32 f32 f32)
    local.get 1
    f32.abs
    local.set 4
    block (result i32)  ;; label = @1
      local.get 0
      f32.abs
      local.tee 5
      f32.const 0x1p-21 (;=4.76837e-07;)
      f32.le
      if  ;; label = @2
        i32.const 1
        local.get 4
        f32.const 0x1p-21 (;=4.76837e-07;)
        f32.le
        br_if 1 (;@1;)
        drop
      end
      i32.const 0
      local.get 5
      i32.reinterpret_f32
      i32.sub
      local.get 0
      i32.reinterpret_f32
      local.tee 2
      local.get 2
      i32.const 0
      i32.lt_s
      select
      local.tee 2
      i32.const 0
      local.get 4
      i32.reinterpret_f32
      i32.sub
      local.get 1
      i32.reinterpret_f32
      local.tee 3
      local.get 3
      i32.const 0
      i32.lt_s
      select
      local.tee 3
      i32.const 8
      i32.add
      i32.lt_s
      local.get 3
      local.get 2
      i32.const 8
      i32.add
      i32.lt_s
      i32.and
    end)
  ;; Function 848
  ;; Public source: VP8LBackwardRefsClear | third_party/externals/libwebp/src/enc/backward_references_enc.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_848 (type 0) (param i32)
    (local i32 i32)
    local.get 0
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=16
      i32.store
    end
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 0
    i32.const 8
    i32.add
    i32x4.replace_lane 1
    local.get 0
    i32.load offset=8
    local.tee 2
    i32x4.replace_lane 2
    v128.store offset=8 align=4
    local.get 2
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        i32.load
        local.set 1
        local.get 2
        call $free
        local.get 0
        local.get 1
        i32.store offset=16
        local.get 1
        local.tee 2
        br_if 0 (;@2;)
      end
    end)
  ;; Function 849
  ;; Public source: VP8PutSignedBits | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_849 (type 4) (param i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load
    local.tee 4
    i32.const 1
    i32.shr_s
    local.set 3
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 3
      i32.const 1
      i32.add
      local.tee 3
      local.get 0
      i32.load offset=4
      i32.add
      i32.store offset=4
      local.get 4
      local.get 3
      i32.sub
      local.set 3
    end
    local.get 0
    local.get 3
    i32.store
    block  ;; label = @1
      local.get 3
      i32.const 126
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.shl
      i32.store offset=4
      local.get 0
      local.get 0
      i32.load offset=12
      local.tee 4
      i32.const 1
      i32.add
      i32.store offset=12
      local.get 0
      local.get 3
      i32.const 830928
      i32.add
      i32.load8_u
      i32.store
      local.get 4
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      call $via_image_encode_to_bytes_1306
    end
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        i32.const 1
        local.get 2
        i32.shl
        local.set 2
        i32.const 1
        local.get 1
        i32.const 1
        i32.shl
        i32.sub
        local.set 4
        loop  ;; label = @3
          local.get 0
          i32.load
          local.tee 5
          i32.const 1
          i32.shr_s
          local.set 3
          local.get 2
          local.tee 1
          local.get 4
          i32.and
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.const 1
            i32.add
            local.tee 2
            local.get 0
            i32.load offset=4
            i32.add
            i32.store offset=4
            local.get 5
            local.get 2
            i32.sub
            local.set 3
          end
          local.get 0
          local.get 3
          i32.store
          block  ;; label = @4
            local.get 3
            i32.const 126
            i32.gt_s
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load offset=4
            i32.const 1
            i32.shl
            i32.store offset=4
            local.get 0
            local.get 0
            i32.load offset=12
            local.tee 2
            i32.const 1
            i32.add
            i32.store offset=12
            local.get 0
            local.get 3
            i32.const 830928
            i32.add
            i32.load8_u
            i32.store
            local.get 2
            i32.const 0
            i32.lt_s
            br_if 0 (;@4;)
            local.get 0
            call $via_image_encode_to_bytes_1306
          end
          local.get 1
          i32.const 1
          i32.shr_u
          local.set 2
          local.get 1
          i32.const 2
          i32.ge_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 1
      local.get 2
      i32.shl
      local.set 2
      local.get 1
      i32.const 1
      i32.shl
      local.set 4
      loop  ;; label = @2
        local.get 0
        i32.load
        local.tee 5
        i32.const 1
        i32.shr_s
        local.set 3
        local.get 2
        local.tee 1
        local.get 4
        i32.and
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.const 1
          i32.add
          local.tee 2
          local.get 0
          i32.load offset=4
          i32.add
          i32.store offset=4
          local.get 5
          local.get 2
          i32.sub
          local.set 3
        end
        local.get 0
        local.get 3
        i32.store
        block  ;; label = @3
          local.get 3
          i32.const 126
          i32.gt_s
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load offset=4
          i32.const 1
          i32.shl
          i32.store offset=4
          local.get 0
          local.get 0
          i32.load offset=12
          local.tee 2
          i32.const 1
          i32.add
          i32.store offset=12
          local.get 0
          local.get 3
          i32.const 830928
          i32.add
          i32.load8_u
          i32.store
          local.get 2
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 0
          call $via_image_encode_to_bytes_1306
        end
        local.get 1
        i32.const 1
        i32.shr_u
        local.set 2
        local.get 1
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 850
  ;; Public source: j12copy_sample_rows | third_party/externals/libjpeg-turbo/src/jutils.c | match: exact
  (func $fn_850 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.shl
      local.set 6
      local.get 0
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 5
      local.get 2
      local.get 3
      i32.const 2
      i32.shl
      i32.add
      local.set 3
      block  ;; label = @2
        local.get 4
        i32.const 3
        i32.and
        local.tee 0
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.set 2
          br 1 (;@2;)
        end
        i32.const 0
        local.set 1
        local.get 4
        local.set 2
        loop  ;; label = @3
          local.get 6
          if  ;; label = @4
            local.get 3
            i32.load
            local.get 5
            i32.load
            local.get 6
            memory.copy
          end
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          local.get 3
          i32.const 4
          i32.add
          local.set 3
          local.get 5
          i32.const 4
          i32.add
          local.set 5
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 6
        i32.eqz
        local.tee 0
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load
          local.get 5
          i32.load
          local.get 6
          memory.copy
        end
        local.get 0
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load offset=4
          local.get 5
          i32.load offset=4
          local.get 6
          memory.copy
        end
        local.get 0
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load offset=8
          local.get 5
          i32.load offset=8
          local.get 6
          memory.copy
        end
        local.get 0
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load offset=12
          local.get 5
          i32.load offset=12
          local.get 6
          memory.copy
        end
        local.get 3
        i32.const 16
        i32.add
        local.set 3
        local.get 5
        i32.const 16
        i32.add
        local.set 5
        local.get 2
        i32.const 5
        i32.sub
        local.get 2
        i32.const 4
        i32.sub
        local.set 2
        i32.const -2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 851
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_851 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 6
      local.get 0
      i32.load
      local.tee 3
      i32.sub
      local.tee 5
      i32.const 3
      i32.shr_s
      local.tee 7
      i32.const 1
      i32.add
      local.tee 4
      i32.const 536870912
      i32.lt_u
      if  ;; label = @2
        i32.const 536870911
        local.get 0
        i32.load offset=8
        local.get 3
        i32.sub
        local.tee 8
        i32.const 2
        i32.shr_s
        local.tee 9
        local.get 4
        local.get 4
        local.get 9
        i32.lt_u
        select
        local.get 8
        i32.const 2147483640
        i32.ge_u
        select
        local.tee 4
        i32.const 536870912
        i32.ge_u
        br_if 1 (;@1;)
        local.get 5
        local.get 4
        i32.const 3
        i32.shl
        local.tee 8
        call $allocate_or_abort_207
        local.tee 9
        i32.add
        local.tee 5
        local.get 1
        i32.load
        i32.store
        local.get 2
        i32.load
        local.set 1
        local.get 2
        i32.const 0
        i32.store
        local.get 5
        local.get 1
        i32.store offset=4
        local.get 5
        local.get 7
        i32.const 3
        i32.shl
        i32.sub
        local.set 4
        local.get 3
        local.get 6
        i32.ne
        if  ;; label = @3
          local.get 3
          local.set 1
          local.get 4
          local.set 2
          loop  ;; label = @4
            local.get 2
            local.get 1
            i32.load
            i32.store
            local.get 1
            i32.load offset=4
            local.set 7
            local.get 1
            i32.const 0
            i32.store offset=4
            local.get 2
            local.get 7
            i32.store offset=4
            local.get 2
            i32.const 8
            i32.add
            local.set 2
            local.get 1
            i32.const 8
            i32.add
            local.tee 1
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          loop  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load offset=4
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
              i32.load offset=4
              local.tee 2
              if  ;; label = @6
                local.get 1
                i32.load offset=12
                local.get 1
                i32.load offset=8
                local.get 2
                call_indirect (type 2)
              end
              local.get 1
              call $free
            end
            local.get 3
            i32.const 8
            i32.add
            local.tee 3
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load offset=8
          drop
          local.get 0
          i32.load
          local.set 3
        end
        local.get 0
        local.get 8
        local.get 9
        i32.add
        i32.store offset=8
        local.get 0
        local.get 5
        i32.const 8
        i32.add
        local.tee 1
        i32.store offset=4
        local.get 0
        local.get 4
        i32.store
        local.get 3
        if  ;; label = @3
          local.get 3
          call $free
        end
        local.get 1
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 852
  ;; Public source: hb_glyf_scratch_t::~hb_glyf_scratch_t() | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: exact
  ;; Direct call path from pencil_font_collection_clear_caches
  (func $via_font_collection_clear_caches_852 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=96
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=100
      local.get 0
      i32.load offset=104
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=104
    local.get 0
    i64.const 0
    i64.store offset=96 align=4
    local.get 0
    i32.load offset=84
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=88
      local.get 0
      i32.load offset=92
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=92
    local.get 0
    i64.const 0
    i64.store offset=84 align=4
    local.get 0
    i32.load offset=72
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=76
      local.get 0
      i32.load offset=80
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=80
    local.get 0
    i64.const 0
    i64.store offset=72 align=4
    local.get 0
    i32.load offset=60
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=64
      local.get 0
      i32.load offset=68
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=68
    local.get 0
    i64.const 0
    i64.store offset=60 align=4
    local.get 0
    i32.load offset=48
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=52
      local.get 0
      i32.load offset=56
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=56
    local.get 0
    i64.const 0
    i64.store offset=48 align=4
    local.get 0
    i32.load offset=36
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=40
      local.get 0
      i32.load offset=44
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=44
    local.get 0
    i64.const 0
    i64.store offset=36 align=4
    local.get 0
    i32.load offset=12
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=16
      local.get 0
      i32.load offset=20
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i64.const 0
    i64.store offset=12 align=4
    local.get 0
    i32.load
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.load offset=8
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0)
  ;; Function 853
  ;; Public source: SkRGBA4f<(SkAlphaType)3>::toSkColor() const | src/core/SkColor.cpp | match: exact
  ;; Direct callers in the API: pencil_canvas_draw_shadow, pencil_image_filter_make_drop_shadow, pencil_image_filter_make_drop_shadow_only, pencil_text_style_add_shadow, pencil_text_style_set_color4f, pencil_text_style_set_decoration_color
  (func $fn_853 (type 1) (param i32) (result i32)
    (local v128 v128)
    local.get 0
    v128.load align=4
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    v128.const i32x4 0x3f000000 0x3f000000 0x3f000000 0x3f000000
    f32x4.add
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.pmin
    local.tee 1
    f32x4.extract_lane 3
    i32.trunc_sat_f32_u
    i32.const 24
    i32.shl
    i32.const 0
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.gt
    local.tee 2
    i32x4.extract_lane 3
    i32.const 1
    i32.and
    select
    local.get 1
    f32x4.extract_lane 0
    i32.trunc_sat_f32_u
    i32.const 16
    i32.shl
    i32.const 0
    local.get 2
    i32x4.extract_lane 0
    i32.const 1
    i32.and
    select
    i32.or
    local.get 1
    f32x4.extract_lane 1
    i32.trunc_sat_f32_u
    i32.const 8
    i32.shl
    i32.const 0
    local.get 2
    i32x4.extract_lane 1
    i32.const 1
    i32.and
    select
    local.get 1
    f32x4.extract_lane 2
    i32.trunc_sat_f32_u
    i32.const 0
    local.get 2
    i32x4.extract_lane 2
    i32.const 1
    i32.and
    select
    i32.or
    i32.or)
  ;; Function 854
  ;; Public source: icu::UnicodeString::doReplace(int, int, char16_t const*, int, int) | third_party/externals/icu/source/common/unistr.cpp | match: close
  (func $fn_854 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 9
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load16_u offset=4
      local.tee 6
      i32.const 17
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 10
      local.get 6
      i32.extend16_s
      local.tee 8
      i32.const 5
      i32.shr_s
      local.tee 11
      local.get 8
      i32.const 0
      i32.lt_s
      select
      local.set 7
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          if  ;; label = @4
            local.get 1
            local.set 6
            br 1 (;@3;)
          end
          local.get 8
          i32.const 8
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.set 6
            br 1 (;@3;)
          end
          local.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load offset=12
            local.get 2
            local.get 7
            local.get 2
            local.get 7
            i32.lt_s
            select
            i32.const 0
            local.get 2
            i32.const 0
            i32.ge_s
            select
            local.tee 1
            i32.sub
            i32.store offset=12
            local.get 0
            local.get 0
            i32.load offset=16
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            i32.store offset=16
            local.get 7
            local.get 1
            i32.sub
            local.tee 1
            i32.const 1023
            i32.le_s
            if  ;; label = @5
              local.get 0
              local.get 8
              i32.const 14
              i32.and
              local.get 1
              i32.const 5
              i32.shl
              i32.or
              i32.store16 offset=4
              br 4 (;@1;)
            end
            local.get 0
            local.get 1
            i32.store offset=8
            local.get 0
            local.get 8
            i32.const 65504
            i32.or
            i32.store16 offset=4
            br 3 (;@1;)
          end
          i32.const 0
          local.set 6
          local.get 1
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 2
            local.get 7
            local.get 1
            local.get 7
            local.get 1
            local.get 7
            i32.lt_s
            select
            local.tee 6
            i32.sub
            i32.lt_s
            br_if 1 (;@3;)
            local.get 6
            i32.const 1023
            i32.le_s
            br_if 2 (;@2;)
            local.get 0
            local.get 6
            i32.store offset=8
            local.get 0
            local.get 8
            i32.const 65504
            i32.or
            i32.store16 offset=4
            local.get 0
            local.get 6
            i32.store offset=12
            br 3 (;@1;)
          end
          local.get 2
          local.get 7
          i32.ge_s
          br_if 1 (;@2;)
        end
        local.get 6
        local.get 7
        i32.eq
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 4
          local.get 5
          call $fn_372
          local.set 0
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 3
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 5
            i32.const 0
            local.set 3
            br 1 (;@3;)
          end
          local.get 3
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          local.set 3
          local.get 5
          i32.const 0
          i32.ge_s
          br_if 0 (;@3;)
          local.get 3
          call $fn_577
          local.set 5
          local.get 0
          i32.load16_s offset=4
          local.tee 8
          i32.const 5
          i32.shr_s
          local.set 11
          local.get 0
          i32.load offset=8
          local.set 10
        end
        local.get 7
        local.get 2
        local.get 10
        local.get 11
        local.get 8
        i32.const 0
        i32.lt_s
        select
        local.tee 1
        local.get 6
        local.get 1
        local.get 1
        local.get 6
        i32.gt_s
        select
        i32.const 0
        local.get 6
        i32.const 0
        i32.ge_s
        select
        local.tee 10
        i32.sub
        local.tee 1
        local.get 1
        local.get 2
        i32.gt_s
        select
        i32.const 0
        local.get 2
        i32.const 0
        i32.ge_s
        select
        local.tee 6
        i32.sub
        local.tee 2
        i32.const 2147483647
        i32.xor
        local.get 5
        i32.lt_s
        if  ;; label = @3
          block  ;; label = @4
            local.get 8
            i32.const 4
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=16
            i32.const 4
            i32.sub
            i32.const 1
            i32.atomic.rmw.sub
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=16
            i32.const 4
            i32.sub
            call $fn_214
          end
          local.get 0
          i32.const 1
          i32.store16 offset=4
          local.get 0
          i64.const 0
          i64.store offset=12 align=4
          br 2 (;@1;)
        end
        local.get 0
        i32.const 6
        i32.add
        local.tee 11
        local.get 0
        i32.load offset=16
        local.tee 4
        local.get 8
        i32.const 2
        i32.and
        select
        local.set 1
        block  ;; label = @3
          local.get 8
          i32.const 25
          i32.and
          br_if 0 (;@3;)
          local.get 8
          i32.const 4
          i32.and
          if (result i32)  ;; label = @4
            local.get 4
            i32.const 4
            i32.sub
            i32.atomic.load
            i32.const 1
            i32.eq
          else
            i32.const 1
          end
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 3
          local.get 1
          local.get 7
          i32.const 1
          i32.shl
          i32.add
          i32.ge_u
          br_if 0 (;@3;)
          local.get 9
          i32.const 2
          i32.store16 offset=20
          local.get 9
          i32.const 943520
          i32.store offset=16
          local.get 9
          i32.const 16
          i32.add
          local.get 3
          i32.const 0
          local.get 5
          call $fn_372
          drop
          block  ;; label = @4
            local.get 9
            i32.load16_u offset=20
            local.tee 1
            i32.const 1
            i32.and
            if  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=4
                i32.const 4
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=16
                i32.const 4
                i32.sub
                i32.const 1
                i32.atomic.rmw.sub
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=16
                i32.const 4
                i32.sub
                call $fn_214
              end
              local.get 0
              i32.const 1
              i32.store16 offset=4
              local.get 0
              i64.const 0
              i64.store offset=12 align=4
              br 1 (;@4;)
            end
            local.get 0
            local.get 10
            local.get 6
            local.get 9
            i32.const 22
            i32.add
            local.get 9
            i32.load offset=32
            local.get 1
            i32.const 2
            i32.and
            select
            i32.const 0
            local.get 5
            call $fn_854
            local.set 0
          end
          local.get 9
          i32.const 943520
          i32.store offset=16
          block  ;; label = @4
            local.get 9
            i32.load8_u offset=20
            i32.const 4
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            i32.load offset=32
            i32.const 4
            i32.sub
            i32.const 1
            i32.atomic.rmw.sub
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 9
            i32.load offset=32
            i32.const 4
            i32.sub
            call $fn_214
          end
          br 2 (;@1;)
        end
        local.get 2
        local.get 5
        i32.add
        local.set 4
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=4
          i32.const 2
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.const 30
          i32.lt_s
          br_if 0 (;@3;)
          local.get 9
          i32.const 16
          i32.add
          local.set 2
          block  ;; label = @4
            local.get 7
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            local.get 7
            i32.const 1
            i32.shl
            local.tee 8
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 1
            local.get 8
            memory.copy
          end
          local.get 2
          local.set 1
        end
        local.get 9
        i32.const 0
        i32.store offset=12
        local.get 0
        local.get 4
        i32.const 2147483637
        local.get 4
        i32.const 2
        i32.shr_s
        i32.const 128
        i32.add
        local.tee 2
        local.get 4
        i32.add
        local.get 2
        i32.const 2147483637
        local.get 4
        i32.sub
        i32.gt_s
        select
        i32.const 0
        local.get 9
        i32.const 12
        i32.add
        call $fn_1336
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            local.get 11
            local.get 0
            i32.load offset=16
            local.get 0
            i32.load8_u offset=4
            i32.const 2
            i32.and
            select
            local.tee 2
            i32.ne
            if  ;; label = @5
              block  ;; label = @6
                local.get 10
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 10
                i32.const 1
                i32.shl
                local.tee 8
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                local.get 1
                local.get 8
                memory.copy
              end
              local.get 7
              local.get 6
              local.get 10
              i32.add
              local.tee 6
              i32.sub
              local.tee 7
              i32.const 0
              i32.gt_s
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 5
            local.get 6
            i32.eq
            br_if 1 (;@3;)
            local.get 7
            local.get 6
            local.get 10
            i32.add
            local.tee 6
            i32.sub
            local.tee 7
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
          end
          local.get 7
          i32.const 1
          i32.shl
          local.tee 7
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 10
          i32.const 1
          i32.shl
          i32.add
          local.get 5
          i32.const 1
          i32.shl
          i32.add
          local.get 1
          local.get 6
          i32.const 1
          i32.shl
          i32.add
          local.get 7
          memory.copy
        end
        block  ;; label = @3
          local.get 5
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 5
          i32.const 1
          i32.shl
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          local.get 10
          i32.const 1
          i32.shl
          i32.add
          local.get 3
          local.get 1
          memory.copy
        end
        local.get 0
        i32.load16_u offset=4
        local.set 1
        local.get 0
        local.get 4
        i32.const 1023
        i32.le_s
        if (result i32)  ;; label = @3
          local.get 1
          i32.const 31
          i32.and
          local.get 4
          i32.const 5
          i32.shl
          i32.or
        else
          local.get 0
          local.get 4
          i32.store offset=8
          local.get 1
          i32.const -32
          i32.or
        end
        i32.store16 offset=4
        local.get 9
        i32.load offset=12
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 1
        call $fn_214
        br 1 (;@1;)
      end
      local.get 0
      local.get 8
      i32.const 14
      i32.and
      local.get 6
      i32.const 5
      i32.shl
      i32.or
      i32.store16 offset=4
      local.get 0
      local.get 6
      i32.store offset=12
    end
    local.get 9
    i32.const 80
    i32.add
    global.set 0
    local.get 0)
  ;; Function 855
  ;; Public source: icu::UnicodeString::UnicodeString(signed char, icu::ConstChar16Ptr, int) | third_party/externals/icu/source/common/unistr.cpp | match: exact
  (func $fn_855 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 8
    i32.store16 offset=4
    local.get 0
    i32.const 943520
    i32.store
    local.get 2
    i32.load
    local.tee 4
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 2
      i32.store16 offset=4
      local.get 0
      return
    end
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const -1
          i32.lt_s
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          local.tee 2
          local.get 3
          i32.const -1
          i32.eq
          local.tee 5
          i32.and
          br_if 0 (;@3;)
          local.get 2
          br_if 1 (;@2;)
          local.get 5
          br_if 1 (;@2;)
          local.get 4
          local.get 3
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          br_if 0 (;@3;)
          i32.const 8
          br 2 (;@1;)
        end
        local.get 0
        i32.const 1
        i32.store16 offset=4
        local.get 0
        i64.const 0
        i64.store offset=12 align=4
        local.get 0
        return
      end
      i32.const 8
      local.get 3
      i32.const -1
      i32.ne
      br_if 0 (;@1;)
      drop
      local.get 4
      call $fn_577
      local.set 3
      local.get 0
      i32.load16_u offset=4
    end
    local.set 2
    local.get 3
    local.get 1
    i32.const 0
    i32.ne
    i32.add
    local.set 1
    local.get 3
    i32.const 1023
    i32.le_s
    if (result i32)  ;; label = @1
      local.get 2
      i32.const 31
      i32.and
      local.get 3
      i32.const 5
      i32.shl
      i32.or
    else
      local.get 0
      local.get 3
      i32.store offset=8
      local.get 2
      i32.const -32
      i32.or
    end
    local.set 3
    local.get 0
    local.get 4
    i32.store offset=16
    local.get 0
    local.get 3
    i32.store16 offset=4
    local.get 0
    local.get 1
    i32.store offset=12
    local.get 0)
  ;; Function 856
  ;; Public source: icu::UnicodeString::setToBogus() | third_party/externals/icu/source/common/unistr.cpp | match: likely
  (func $fn_856 (type 0) (param i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=4
      i32.const 4
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.const 4
      i32.sub
      i32.const 1
      i32.atomic.rmw.sub
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.const 4
      i32.sub
      call $fn_214
    end
    local.get 0
    i32.const 1
    i32.store16 offset=4
    local.get 0
    i64.const 0
    i64.store offset=12 align=4)
  ;; Function 857
  ;; Public source: SkImageInfo::computeByteSize(unsigned long) const | src/core/SkImageInfo.cpp | match: exact
  (func $fn_857 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i64 i64)
    local.get 0
    i32.load offset=16
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.const 30
    i32.lt_u
    if  ;; label = @1
      i32.const -1
      i32.const -1
      i32.const -1
      i32.const -1
      i32.const -1
      local.get 2
      i32.const 1
      i32.sub
      i64.extend_i32_u
      local.get 1
      i64.extend_i32_u
      i64.mul
      local.tee 4
      i32.wrap_i64
      local.tee 1
      local.get 0
      i64.load32_u offset=12
      local.get 3
      i32.const 2
      i32.shl
      i32.const 129996
      i32.add
      i64.load32_u
      i64.mul
      local.tee 5
      i32.wrap_i64
      i32.add
      local.tee 0
      local.get 0
      i32.const 0
      i32.lt_s
      select
      local.get 5
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      select
      local.get 4
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      select
      local.get 2
      i64.extend_i32_s
      i64.const 2147483647
      i64.add
      i64.const 4294967296
      i64.ge_u
      select
      local.get 0
      local.get 1
      i32.lt_u
      select
      return
    end
    unreachable)
  ;; Function 858
  ;; Public source: SkColorInfo::makeAlphaType(SkAlphaType) const | src/core/SkImageInfo.cpp | match: likely
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $fn_858 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 1
    i32.load offset=4
    local.set 3
    local.get 1
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 0
    local.get 2
    i32.store offset=8
    local.get 0
    local.get 3
    i32.store offset=4
    local.get 0
    local.get 1
    i32.store)
  ;; Function 859
  ;; Public source: SkImageFilter_Base::flatten(SkWriteBuffer&) const | src/core/SkImageFilter.cpp | match: exact
  ;; Initial table slot: 3229
  (func $fn_859 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 1
    local.get 0
    i32.load offset=24
    local.get 1
    i32.load
    i32.load offset=28
    call_indirect (type 2)
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 2
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 3
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          local.get 0
          i32.load offset=8
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 2
          i32.const 0
          i32.ne
          local.get 1
          i32.load
          i32.load offset=16
          call_indirect (type 2)
          local.get 2
          if  ;; label = @4
            local.get 1
            local.get 2
            local.get 1
            i32.load
            i32.load offset=44
            call_indirect (type 2)
          end
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 0
          i32.load offset=24
          local.tee 2
          i32.lt_s
          br_if 0 (;@3;)
        end
      end
      return
    end
    unreachable)
  ;; Function 860
  ;; Public source: SkSurface::getCanvas() | src/image/SkSurface.cpp | match: exact
  ;; Direct call path from pencil_surface_get_canvas
  ;; Direct callers in the API: pencil_surface_get_canvas
  (func $via_surface_get_canvas_860 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=36
      local.tee 1
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load
      i32.load offset=36
      call_indirect (type 1)
      local.set 1
      local.get 0
      i32.load offset=40
      local.set 2
      local.get 0
      local.get 1
      i32.store offset=40
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        local.get 0
        i32.load offset=40
        local.set 1
      end
      local.get 1
      if  ;; label = @2
        local.get 1
        local.get 0
        i32.store offset=2628
      end
      block  ;; label = @2
        local.get 0
        local.get 0
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        if  ;; label = @3
          local.get 0
          local.get 0
          local.get 0
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          local.tee 1
          local.get 0
          i32.load offset=40
          local.get 1
          i32.load
          i32.load offset=16
          call_indirect (type 3)
          local.tee 1
          i32.store offset=36
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=36
        local.set 1
      end
      local.get 1
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=40
      local.tee 1
      i32.store offset=36
    end
    local.get 1)
  ;; Function 861
  ;; Public source: GrStyledShape::unstyledKeySize() const | src/gpu/ganesh/geometry/GrStyledShape.cpp | match: exact
  (func $fn_861 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=176
      local.tee 1
      br_if 0 (;@1;)
      i32.const 1
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=52
                i32.const 1
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 2 (;@4;) 4 (;@2;) 3 (;@3;) 1 (;@5;) 5 (;@1;)
              end
              i32.const 3
              local.set 1
              br 4 (;@1;)
            end
            i32.const 5
            local.set 1
            br 3 (;@1;)
          end
          i32.const 13
          local.set 1
          br 2 (;@1;)
        end
        i32.const 8
        local.set 1
        br 1 (;@1;)
      end
      local.get 0
      i64.load offset=112
      i64.eqz
      if  ;; label = @2
        i32.const 0
        local.set 1
        br 1 (;@1;)
      end
      local.get 2
      local.get 0
      i32.load
      i64.load offset=52 align=4
      i64.store offset=8 align=4
      local.get 2
      i32.load offset=12
      local.tee 3
      i32.const 10
      i32.gt_s
      if  ;; label = @2
        i32.const 3
        local.set 1
        br 1 (;@1;)
      end
      local.get 2
      i32.const 8
      i32.add
      local.tee 1
      local.get 0
      i32.load
      i64.load offset=36 align=4
      i64.store align=4
      local.get 2
      i32.load offset=12
      local.set 4
      local.get 1
      local.get 0
      i32.load
      i64.load offset=44 align=4
      i64.store align=4
      i32.const 3
      local.set 1
      local.get 2
      i32.load offset=12
      local.get 4
      i32.const 1
      i32.shl
      local.get 3
      i32.const 3
      i32.add
      i32.const 2
      i32.shr_s
      i32.add
      i32.add
      i32.const 1
      i32.add
      local.tee 0
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.add
      local.set 1
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1
    i32.const 65535
    i32.and)
  ;; Function 862
  ;; Public source: std::__2::basic_string<char, std::__2::char_traits<char>, std::__2::allocator<char>>::basic_string[abi:nn190106]<0>(char const*) | src/core/SkMesh.cpp (shared by several files) | match: exact
  (func $fn_862 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 1
    call $fn_218
    local.tee 2
    i32.const 2147483640
    i32.lt_u
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.const 11
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 7
            i32.or
            local.tee 4
            i32.const 1
            i32.add
            call $allocate_or_abort_207
            local.set 3
            local.get 0
            local.get 4
            i32.const 2147483647
            i32.sub
            i32.store offset=8
            local.get 0
            local.get 3
            i32.store
            local.get 0
            local.get 2
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store8 offset=11
          local.get 0
          local.set 3
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        local.get 2
        memory.copy
      end
      local.get 2
      local.get 3
      i32.add
      i32.const 0
      i32.store8
      local.get 0
      return
    end
    call $fn_225
    unreachable)
  ;; Function 863
  ;; Public source: SkSL::RP::Builder::swizzle(int, SkSpan<signed char const, 4294967295ul>) | src/sksl/codegen/SkSLRasterPipelineBuilder.cpp | match: close
  (func $fn_863 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=4
              local.tee 6
              i32.const 17
              i32.lt_s
              if  ;; label = @6
                local.get 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=8
                local.get 6
                i32.eqz
                br_if 2 (;@4;)
                local.get 6
                if  ;; label = @7
                  local.get 3
                  local.get 2
                  i32.load
                  local.get 6
                  memory.copy
                end
                local.get 6
                i32.const 0
                i32.le_s
                if  ;; label = @7
                  local.get 6
                  local.set 4
                  br 2 (;@5;)
                end
                local.get 3
                i32.load8_u
                if  ;; label = @7
                  local.get 6
                  local.set 4
                  br 4 (;@3;)
                end
                local.get 1
                local.get 6
                i32.sub
                local.set 7
                local.get 3
                i32.const 1
                i32.or
                local.set 9
                local.get 6
                local.set 4
                loop  ;; label = @7
                  local.get 4
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 7
                    local.set 1
                    br 4 (;@4;)
                  end
                  local.get 6
                  local.get 10
                  i32.const -1
                  i32.xor
                  i32.add
                  local.set 8
                  local.get 3
                  local.get 4
                  i32.add
                  local.set 5
                  local.get 9
                  local.set 2
                  loop  ;; label = @8
                    local.get 2
                    i32.load8_u
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 5
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 4
                  i32.const 2
                  i32.lt_s
                  if  ;; label = @8
                    local.get 7
                    local.set 1
                    br 4 (;@4;)
                  end
                  i32.const 1
                  local.set 2
                  block  ;; label = @8
                    local.get 8
                    i32.const 16
                    i32.ge_u
                    if  ;; label = @9
                      local.get 8
                      i32.const -16
                      i32.and
                      local.tee 11
                      i32.const 1
                      i32.or
                      local.set 2
                      i32.const 0
                      local.set 5
                      loop  ;; label = @10
                        local.get 3
                        local.get 5
                        i32.add
                        local.tee 12
                        local.get 12
                        v128.load offset=1 align=1
                        v128.const i32x4 0xffffffff 0xffffffff 0xffffffff 0xffffffff
                        i8x16.add
                        v128.store align=1
                        local.get 5
                        i32.const 16
                        i32.add
                        local.tee 5
                        local.get 11
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 8
                      local.get 11
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    loop  ;; label = @9
                      local.get 2
                      local.get 3
                      i32.add
                      local.tee 5
                      i32.const 1
                      i32.sub
                      local.get 5
                      i32.load8_u
                      i32.const 1
                      i32.sub
                      i32.store8
                      local.get 2
                      i32.const 1
                      i32.add
                      local.tee 2
                      local.get 4
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  local.get 4
                  i32.const 1
                  i32.sub
                  local.tee 4
                  i32.add
                  i32.const 0
                  i32.store8
                  local.get 10
                  i32.const 1
                  i32.add
                  local.set 10
                  local.get 1
                  i32.const 1
                  i32.sub
                  local.set 1
                  local.get 3
                  i32.load8_u
                  i32.eqz
                  br_if 0 (;@7;)
                end
                br 3 (;@3;)
              end
              global.get 0
              i32.const 16
              i32.sub
              local.tee 0
              global.set 0
              local.get 0
              i32.const 1165
              i32.store offset=4
              local.get 0
              i32.const 105437
              i32.store offset=8
              local.get 0
              i32.const 43788
              i32.store
              i32.const 125774
              local.get 0
              call $fn_231
              unreachable
            end
            local.get 4
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 1
          local.get 0
          i32.load offset=20
          call $fn_441
          br 1 (;@2;)
        end
        local.get 4
        i32.const 4
        i32.le_s
        local.get 1
        i32.const 4
        i32.le_s
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 0
          i32.const 20
          i32.add
          local.get 4
          i32x4.splat
          local.get 3
          i32.load8_s
          local.get 3
          i32.load8_s offset=1
          local.get 3
          i32.load8_s offset=3
          local.get 3
          i32.load8_s offset=5
          local.get 3
          i32.load8_s offset=7
          i32.const 8
          i32.shl
          local.get 3
          i32.load8_u offset=6
          i32.const 4
          i32.shl
          i32.or
          i32.or
          i32.const 8
          i32.shl
          local.get 3
          i32.load8_s offset=4
          i32.const 4
          i32.shl
          i32.or
          i32.or
          i32.const 8
          i32.shl
          local.get 3
          i32.load8_s offset=2
          i32.const 4
          i32.shl
          i32.or
          i32.or
          i32.const 4
          i32.shl
          i32.or
          i32x4.replace_lane 1
          local.get 3
          i32.load8_s offset=8
          local.get 3
          i32.load8_s offset=9
          local.get 3
          i32.load8_s offset=11
          local.get 3
          i32.load8_s offset=13
          local.get 3
          i32.load8_s offset=15
          i32.const 8
          i32.shl
          local.get 3
          i32.load8_u offset=14
          i32.const 4
          i32.shl
          i32.or
          i32.or
          i32.const 8
          i32.shl
          local.get 3
          i32.load8_s offset=12
          i32.const 4
          i32.shl
          i32.or
          i32.or
          i32.const 8
          i32.shl
          local.get 3
          i32.load8_s offset=10
          i32.const 4
          i32.shl
          i32.or
          i32.or
          i32.const 4
          i32.shl
          i32.or
          i32x4.replace_lane 2
          v128.load32_lane 3
          v128.store offset=32 align=4
          local.get 3
          v128.const i32x4 0x00000167 0xffffffff 0xffffffff 0x00000000
          local.get 1
          i32x4.replace_lane 3
          v128.store offset=16 align=4
          local.get 0
          local.get 3
          i32.const 16
          i32.add
          call $fn_337
          br 1 (;@2;)
        end
        local.get 4
        i32.const 17
        i32.ge_u
        br_if 1 (;@1;)
        local.get 4
        i32.const 3
        i32.and
        local.set 6
        local.get 3
        local.get 4
        i32.add
        local.set 2
        i32.const 0
        local.set 7
        block  ;; label = @3
          local.get 4
          i32.const 1
          i32.sub
          i32.const 3
          i32.lt_u
          if  ;; label = @4
            i32.const 0
            local.set 5
            br 1 (;@3;)
          end
          local.get 4
          i32.const 28
          i32.and
          local.set 8
          i32.const 0
          local.set 5
          i32.const 0
          local.set 9
          loop  ;; label = @4
            local.get 2
            i32.const 2
            i32.sub
            i32.load8_s
            local.get 5
            i32.const 8
            i32.shl
            local.get 2
            i32.const 1
            i32.sub
            i32.load8_s
            i32.const 4
            i32.shl
            i32.or
            i32.or
            i32.const 8
            i32.shl
            local.get 2
            i32.const 3
            i32.sub
            i32.load8_s
            i32.const 4
            i32.shl
            i32.or
            local.get 2
            i32.const 4
            i32.sub
            local.tee 2
            i32.load8_s
            i32.or
            local.set 5
            local.get 9
            i32.const 4
            i32.add
            local.tee 9
            local.get 8
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        if  ;; label = @3
          loop  ;; label = @4
            local.get 2
            i32.const 1
            i32.sub
            local.tee 2
            i32.load8_s
            local.get 5
            i32.const 4
            i32.shl
            i32.or
            local.set 5
            local.get 7
            i32.const 1
            i32.add
            local.tee 7
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i64.const 0
        i64.store offset=36 align=4
        local.get 3
        local.get 5
        i32.store offset=32
        local.get 3
        local.get 1
        i32.store offset=28
        local.get 3
        i64.const -1
        i64.store offset=20 align=4
        local.get 3
        local.get 4
        i32.const 354
        i32.add
        i32.store offset=16
        local.get 3
        local.get 0
        i32.load offset=20
        i32.store offset=44
        local.get 0
        local.get 3
        i32.const 16
        i32.add
        call $fn_337
      end
      local.get 3
      i32.const 48
      i32.add
      global.set 0
      return
    end
    unreachable)
  ;; Function 864
  ;; Public source: SkSL::Parser::expression() | src/sksl/SkSLParser.cpp | match: close
  (func $fn_864 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 0
    i32.store offset=16
    local.get 1
    local.get 0
    i32.store offset=12
    local.get 0
    i32.const 88
    i32.add
    local.set 2
    local.get 0
    i32.load offset=88
    i32.const 93
    i32.eq
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.const 20
        i32.add
        local.get 0
        call $fn_279
        local.get 1
        i32.load offset=20
        i32.const 89
        i32.sub
        i32.const 3
        i32.lt_u
        br_if 0 (;@2;)
      end
      local.get 2
      local.get 1
      i64.load offset=20 align=4
      i64.store align=4
      local.get 2
      local.get 1
      i32.load offset=28
      i32.store offset=8
    end
    local.get 1
    local.get 0
    call $fn_1222
    local.tee 4
    i32.store offset=8
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.load
          local.tee 3
          i32.const 93
          i32.eq
          if (result i32)  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.const 20
              i32.add
              local.get 0
              call $fn_279
              local.get 1
              i32.load offset=20
              i32.const 89
              i32.sub
              i32.const 3
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 2
            local.get 1
            i64.load offset=20 align=4
            i64.store align=4
            local.get 2
            local.get 1
            i32.load offset=28
            i32.store offset=8
            local.get 2
            i32.load
          else
            local.get 3
          end
          i32.const 51
          i32.ne
          br_if 1 (;@2;)
          local.get 1
          i32.const 0
          i32.store offset=24
          local.get 1
          i32.const 2602
          i32.store offset=20
          local.get 1
          local.get 1
          i64.load offset=20 align=4
          i64.store
          local.get 0
          local.get 1
          i32.const 12
          i32.add
          i32.const 34
          local.get 1
          local.get 1
          i32.const 8
          i32.add
          call $fn_917
          br_if 0 (;@3;)
        end
        i32.const 0
        local.set 3
        local.get 1
        i32.load offset=8
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        local.get 0
        i32.load
        i32.load offset=4
        call_indirect (type 0)
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=8
      local.set 3
    end
    local.get 1
    i32.load offset=12
    local.tee 0
    local.get 0
    i32.load offset=84
    local.get 1
    i32.load offset=16
    i32.sub
    i32.store offset=84
    local.get 1
    i32.const 32
    i32.add
    global.set 0
    local.get 3)
  ;; Function 865
  ;; Public source: SkTableMaskFilterImpl::type() const | src/effects/SkTableMaskFilter.cpp | match: exact
  ;; Initial table slot: 918, 2265, 2875, 3257, 3396, 5426, 6307, 6335, 6355, 7283, 9165, 9173, 9181, 9189
  (func $fn_865 (type 1) (param i32) (result i32)
    i32.const 4)
  ;; Function 866
  ;; Public source: get_deltas_for_var_index_base | third_party/externals/freetype/src/sfnt/sfnt.c | match: exact
  (func $fn_866 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const -1
      i32.eq
      if  ;; label = @2
        local.get 3
        i32.const 2
        i32.shl
        local.tee 0
        i32.eqz
        br_if 1 (;@1;)
        local.get 4
        i32.const 0
        local.get 0
        memory.fill
        return
      end
      local.get 0
      i32.load offset=588
      local.set 8
      local.get 4
      local.get 0
      local.get 1
      i32.const 40
      i32.add
      local.tee 9
      block (result i32)  ;; label = @2
        local.get 1
        i32.load offset=76
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.set 6
          i32.const 0
          br 1 (;@2;)
        end
        local.get 6
        local.get 2
        local.get 1
        i32.load offset=68
        local.tee 5
        i32.const 1
        i32.sub
        local.get 2
        local.get 5
        i32.lt_u
        select
        i32.const 2
        i32.shl
        local.tee 5
        i32.add
        i32.load
        local.set 6
        local.get 1
        i32.load offset=72
        local.get 5
        i32.add
        i32.load
      end
      local.get 6
      local.get 8
      i32.load offset=56
      call_indirect (type 8)
      i32.store
      local.get 3
      i32.const 1
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.add
      local.set 5
      local.get 4
      local.get 0
      local.get 9
      local.get 1
      i32.load offset=76
      local.tee 6
      if (result i32)  ;; label = @2
        local.get 6
        local.get 5
        local.get 1
        i32.load offset=68
        local.tee 7
        i32.const 1
        i32.sub
        local.get 5
        local.get 7
        i32.lt_u
        select
        i32.const 2
        i32.shl
        local.tee 7
        i32.add
        i32.load
        local.set 5
        local.get 1
        i32.load offset=72
        local.get 7
        i32.add
        i32.load
      else
        i32.const 0
      end
      local.get 5
      local.get 8
      i32.load offset=56
      call_indirect (type 8)
      i32.store offset=4
      local.get 3
      i32.const 2
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.add
      local.set 5
      local.get 4
      local.get 0
      local.get 9
      local.get 1
      i32.load offset=76
      local.tee 6
      if (result i32)  ;; label = @2
        local.get 6
        local.get 5
        local.get 1
        i32.load offset=68
        local.tee 7
        i32.const 1
        i32.sub
        local.get 5
        local.get 7
        i32.lt_u
        select
        i32.const 2
        i32.shl
        local.tee 7
        i32.add
        i32.load
        local.set 5
        local.get 1
        i32.load offset=72
        local.get 7
        i32.add
        i32.load
      else
        i32.const 0
      end
      local.get 5
      local.get 8
      i32.load offset=56
      call_indirect (type 8)
      i32.store offset=8
      local.get 3
      i32.const 3
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 3
      i32.add
      local.set 5
      local.get 4
      local.get 0
      local.get 9
      local.get 1
      i32.load offset=76
      local.tee 6
      if (result i32)  ;; label = @2
        local.get 6
        local.get 5
        local.get 1
        i32.load offset=68
        local.tee 7
        i32.const 1
        i32.sub
        local.get 5
        local.get 7
        i32.lt_u
        select
        i32.const 2
        i32.shl
        local.tee 7
        i32.add
        i32.load
        local.set 5
        local.get 1
        i32.load offset=72
        local.get 7
        i32.add
        i32.load
      else
        i32.const 0
      end
      local.get 5
      local.get 8
      i32.load offset=56
      call_indirect (type 8)
      i32.store offset=12
      local.get 3
      i32.const 4
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 4
      i32.add
      local.set 5
      local.get 4
      local.get 0
      local.get 9
      local.get 1
      i32.load offset=76
      local.tee 6
      if (result i32)  ;; label = @2
        local.get 6
        local.get 5
        local.get 1
        i32.load offset=68
        local.tee 7
        i32.const 1
        i32.sub
        local.get 5
        local.get 7
        i32.lt_u
        select
        i32.const 2
        i32.shl
        local.tee 7
        i32.add
        i32.load
        local.set 5
        local.get 1
        i32.load offset=72
        local.get 7
        i32.add
        i32.load
      else
        i32.const 0
      end
      local.get 5
      local.get 8
      i32.load offset=56
      call_indirect (type 8)
      i32.store offset=16
      local.get 3
      i32.const 5
      i32.eq
      br_if 0 (;@1;)
      local.get 2
      i32.const 5
      i32.add
      local.set 2
      local.get 4
      local.get 0
      local.get 9
      local.get 1
      i32.load offset=76
      local.tee 3
      if (result i32)  ;; label = @2
        local.get 3
        local.get 2
        local.get 1
        i32.load offset=68
        local.tee 6
        i32.const 1
        i32.sub
        local.get 2
        local.get 6
        i32.lt_u
        select
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        i32.load
        local.set 2
        local.get 1
        i32.load offset=72
        local.get 6
        i32.add
        i32.load
      else
        i32.const 0
      end
      local.get 2
      local.get 8
      i32.load offset=56
      call_indirect (type 8)
      i32.store offset=20
    end)
  ;; Function 867
  ;; Public source: SkMatrix::preTranslate(float, float) | src/core/SkMatrix.cpp | match: close
  (func $fn_867 (type 61) (param i32 f32 f32) (result i32)
    (local i32 i32 f32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.load offset=36
    local.tee 4
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 0
      local.get 0
      call $fn_252
      local.tee 4
      i32.store offset=36
    end
    block  ;; label = @1
      local.get 0
      block (result f32)  ;; label = @2
        local.get 4
        i32.const 14
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 0
          f32.load offset=8
          f32.add
          local.tee 5
          f32.store offset=8
          local.get 2
          local.get 0
          f32.load offset=20
          f32.add
          br 1 (;@2;)
        end
        local.get 4
        i32.const 8
        i32.and
        if  ;; label = @3
          local.get 3
          i32.const 1065353216
          i32.store offset=40
          local.get 3
          i64.const 0
          i64.store offset=32 align=4
          local.get 3
          i64.const 4575657221408423936
          i64.store offset=20 align=4
          local.get 3
          i64.const 1065353216
          i64.store offset=8 align=4
          local.get 3
          local.get 2
          f32.store offset=28
          local.get 3
          local.get 1
          f32.store offset=16
          local.get 3
          i32.const 17
          i32.const 17
          i32.const 16
          local.get 2
          f32.const 0x0p+0 (;=0;)
          f32.ne
          select
          local.get 1
          f32.const 0x0p+0 (;=0;)
          f32.ne
          select
          local.tee 4
          i32.store offset=44
          local.get 4
          i32.const 1
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 0
          local.get 3
          i32.const 8
          i32.add
          call $fn_406
          br 2 (;@1;)
        end
        local.get 0
        local.get 0
        f32.load offset=8
        local.get 1
        local.get 0
        f32.load
        f32.mul
        local.get 2
        local.get 0
        f32.load offset=4
        f32.mul
        f32.add
        f32.add
        local.tee 5
        f32.store offset=8
        local.get 0
        f32.load offset=20
        local.get 1
        local.get 0
        f32.load offset=12
        f32.mul
        local.get 2
        local.get 0
        f32.load offset=16
        f32.mul
        f32.add
        f32.add
      end
      local.tee 2
      f32.store offset=20
      local.get 0
      local.get 4
      i32.const -2
      i32.and
      local.get 5
      f32.const 0x0p+0 (;=0;)
      f32.ne
      local.get 2
      f32.const 0x0p+0 (;=0;)
      f32.ne
      i32.or
      i32.or
      i32.store offset=36
    end
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    local.get 0)
  ;; Function 868
  ;; Public source: png_app_error | third_party/externals/libpng/pngerror.c | match: exact
  (func $fn_868 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.load8_u offset=214
    i32.const 64
    i32.and
    if  ;; label = @1
      local.get 0
      i32.load offset=172
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        call $via_image_encode_to_bytes_869
        return
      end
      local.get 0
      local.get 1
      local.get 2
      call_indirect (type 2)
      return
    end
    local.get 0
    local.get 1
    call $fn_284
    unreachable)
  ;; Function 869
  ;; Public source: png_default_warning | third_party/externals/libpng/pngerror.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_869 (type 0) (param i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    local.get 0
    i32.store
    i32.const 908168
    i32.load
    local.tee 0
    i32.const 38096
    local.get 1
    call $via_image_encode_to_bytes_3660
    local.get 0
    call $fn_2713
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 870
  ;; Direct callers in the API: pencil_path_builder_cubic_to, pencil_path_make_as_winding, pencil_path_make_from_svg
  (func $fn_870 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    call $fn_398
    local.get 0
    i32.const 256
    i32.add
    i32.const 3
    call $fn_470
    local.tee 5
    local.get 1
    i64.load align=4
    i64.store align=4
    local.get 5
    local.get 2
    i64.load align=4
    i64.store offset=8 align=4
    local.get 5
    local.get 3
    i64.load align=4
    i64.store offset=16 align=4
    local.get 4
    i32.const 4
    i32.store8 offset=15
    local.get 0
    i32.const 300
    i32.add
    local.get 4
    i32.const 15
    i32.add
    call $fn_333
    local.get 0
    local.get 0
    i32.load offset=396
    i32.const 8
    i32.or
    i32.store offset=396
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 871
  ;; Public source: SkBulkGlyphMetrics::~SkBulkGlyphMetrics() | src/core/SkStrikeSpec.cpp | match: likely
  ;; Direct callers in the API: pencil_canvas_draw_simple_text
  (func $fn_871 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=92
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
    i32.load offset=88
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 1
      local.get 0
      i32.const 4
      i32.add
      i32.ne
      if  ;; label = @2
        local.get 1
        call $free_if_nonzero_208
      end
      local.get 0
      i32.const 0
      i32.store offset=88
      local.get 0
      i32.const 0
      i32.store
    end)
  ;; Function 872
  ;; Initial table slot: 1280, 1453, 1457, 1460, 1461, 2802, 2990, 2991, 2992, 3007, 3008, 6911, 9021, 9024
  (func $fn_872 (type 6) (param i32 i32 i32 i32)
    local.get 0
    i32.const 0
    i32.store)
  ;; Function 873
  (func $fn_873 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 2
      i32.const 0
      i32.store offset=8
      local.get 2
      i32.const 12
      i32.add
      local.get 1
      i32.const 0
      local.get 2
      i32.const 8
      i32.add
      call $fn_1561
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
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 874
  ;; Public source: SkAAClip::Builder::addRun(int, int, unsigned int, int) | src/core/SkAAClip.cpp | match: exact
  (func $fn_874 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load
    local.set 7
    block (result i32)  ;; label = @1
      local.get 2
      local.get 0
      i32.load offset=4
      i32.sub
      local.tee 5
      local.get 0
      i32.load offset=36
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=32
        local.tee 2
        i32.load offset=4
        br 1 (;@1;)
      end
      local.get 0
      local.get 5
      i32.store offset=36
      local.get 0
      i32.const 1
      call $fn_5847
      local.tee 2
      i32.const 0
      i32.store offset=4
      local.get 2
      local.get 5
      i32.store
      local.get 0
      local.get 2
      i32.store offset=32
      i32.const 0
    end
    local.get 2
    i32.load offset=8
    local.set 0
    local.get 7
    i32.add
    local.tee 5
    local.get 1
    i32.ne
    if  ;; label = @1
      local.get 1
      local.get 5
      i32.sub
      local.tee 5
      local.set 1
      loop  ;; label = @2
        local.get 0
        i32.const 2
        call $fn_499
        local.get 0
        i32.load offset=4
        local.get 0
        i32.load offset=12
        i32.add
        local.tee 6
        i32.const 1
        i32.sub
        i32.const 0
        i32.store8
        local.get 6
        i32.const 2
        i32.sub
        i32.const 255
        local.get 1
        local.get 1
        i32.const 255
        i32.ge_s
        select
        local.tee 6
        i32.store8
        local.get 1
        local.get 6
        i32.sub
        local.tee 1
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
      end
      local.get 2
      local.get 2
      i32.load offset=4
      local.get 5
      i32.add
      i32.store offset=4
    end
    local.get 4
    local.set 1
    loop  ;; label = @1
      local.get 0
      i32.const 2
      call $fn_499
      local.get 0
      i32.load offset=4
      local.get 0
      i32.load offset=12
      i32.add
      local.tee 5
      i32.const 1
      i32.sub
      local.get 3
      i32.store8
      local.get 5
      i32.const 2
      i32.sub
      i32.const 255
      local.get 1
      local.get 1
      i32.const 255
      i32.ge_s
      select
      local.tee 5
      i32.store8
      local.get 1
      local.get 5
      i32.sub
      local.tee 1
      i32.const 0
      i32.gt_s
      br_if 0 (;@1;)
    end
    local.get 2
    local.get 2
    i32.load offset=4
    local.get 4
    i32.add
    i32.store offset=4)
  ;; Function 875
  ;; Public source: SkRRect::setOval(SkRect const&) | src/core/SkRRect.cpp | match: exact
  (func $fn_875 (type 2) (param i32 i32)
    (local v128 v128 v128 f32)
    local.get 1
    v128.load64_zero align=4
    local.tee 2
    local.get 2
    f32x4.sub
    f32x4.extract_lane 0
    local.get 2
    f32x4.extract_lane 1
    f32.mul
    local.get 1
    v128.load64_zero offset=8 align=4
    local.tee 3
    f32x4.extract_lane 0
    f32.mul
    local.get 3
    f32x4.extract_lane 1
    f32.mul
    local.tee 5
    local.get 5
    f32.ne
    if  ;; label = @1
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 0
      i32.const 0
      i32.store offset=48
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      return
    end
    local.get 0
    local.get 2
    local.get 3
    f32x4.pmin
    local.tee 4
    local.get 2
    local.get 3
    f32x4.pmax
    local.tee 2
    i8x16.shuffle 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23
    v128.store align=4
    local.get 4
    f32x4.extract_lane 0
    local.get 2
    f32x4.extract_lane 0
    f32.lt
    local.get 4
    f32x4.extract_lane 1
    local.get 2
    f32x4.extract_lane 1
    f32.lt
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=16 align=4
      local.get 0
      i32.const 0
      i32.store offset=48
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=32 align=4
      return
    end
    local.get 2
    f64x2.promote_low_f32x4
    local.get 4
    f64x2.promote_low_f32x4
    f64x2.sub
    v128.const i32x4 0x00000000 0x3fe00000 0x00000000 0x3fe00000
    f64x2.mul
    local.tee 2
    f64x2.extract_lane 0
    f32.demote_f64
    f32x4.splat
    local.get 2
    f64x2.extract_lane 1
    f32.demote_f64
    f32x4.replace_lane 1
    local.tee 3
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.eq
    local.tee 2
    i64x2.extract_lane 0
    local.get 2
    i64x2.extend_low_i32x4_s
    i64x2.extract_lane 1
    i64.or
    i32.wrap_i64
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 2
      i32.store offset=48
      local.get 0
      local.get 3
      local.get 2
      i8x16.shuffle 0 1 2 3 4 5 6 7 0 1 2 3 4 5 6 7
      local.tee 2
      v128.store offset=32 align=4
      local.get 0
      local.get 2
      v128.store offset=16 align=4
      return
    end
    local.get 0
    i32.const 16
    i32.add
    local.tee 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i32.const 1
    i32.store offset=48)
  ;; Function 876
  ;; Public source: std::__2::ios_base::~ios_base() | match: exact
  ;; Initial table slot: 9097
  (func $fn_876 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 899488
    i32.store
    local.get 0
    i32.load offset=28
    if  ;; label = @1
      local.get 0
      i32.const 0
      call $fn_5972
      local.get 0
      i32.const 28
      i32.add
      call $fn_1255
      local.get 0
      i32.load offset=32
      call $free
      local.get 0
      i32.load offset=36
      call $free
      local.get 0
      i32.load offset=48
      call $free
      local.get 0
      i32.load offset=60
      call $free
    end
    local.get 0)
  ;; Function 877
  ;; Public source: cbrtf | match: exact
  (func $fn_877 (type 52) (param f32) (result f32)
    (local f64 f64 f64 f64 i32 i32 f32)
    local.get 0
    i32.reinterpret_f32
    i32.const 2147483647
    i32.and
    local.tee 5
    i32.const 2139095040
    i32.ge_u
    if  ;; label = @1
      local.get 0
      local.get 0
      f32.add
      return
    end
    i32.const 709958130
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.const 8388607
        i32.gt_u
        if  ;; label = @3
          local.get 0
          local.set 7
          br 1 (;@2;)
        end
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        f32.const 0x1p+24 (;=1.67772e+07;)
        f32.mul
        local.tee 7
        i32.reinterpret_f32
        i32.const 2147483647
        i32.and
        local.set 5
        i32.const 642849266
        local.set 6
      end
      local.get 0
      f64.promote_f32
      local.tee 2
      local.get 2
      f64.add
      local.tee 4
      local.get 5
      i32.const 3
      i32.div_u
      local.get 6
      i32.add
      f32.reinterpret_i32
      local.get 7
      f32.copysign
      f64.promote_f32
      local.tee 1
      local.get 1
      f64.mul
      local.get 1
      f64.mul
      local.tee 3
      f64.add
      local.get 1
      f64.mul
      local.get 3
      local.get 3
      local.get 2
      f64.add
      f64.add
      f64.div
      local.tee 1
      local.get 4
      local.get 1
      local.get 1
      local.get 1
      f64.mul
      f64.mul
      local.tee 1
      f64.add
      f64.mul
      local.get 1
      local.get 1
      local.get 2
      f64.add
      f64.add
      f64.div
      f32.demote_f64
      local.set 0
    end
    local.get 0)
  ;; Function 878
  ;; Public source: __floatsitf | match: close
  (func $fn_878 (type 2) (param i32 i32)
    (local i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    block (result i64)  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        i64.const 0
        br 1 (;@1;)
      end
      local.get 3
      local.get 1
      local.get 1
      i32.const 31
      i32.shr_s
      local.tee 2
      i32.xor
      local.get 2
      i32.sub
      local.tee 2
      i64.extend_i32_u
      i64.const 0
      local.get 2
      i32.clz
      local.tee 2
      i32.const 81
      i32.add
      call $fn_739
      local.get 3
      i64.load offset=8
      i64.const 281474976710656
      i64.xor
      i32.const 16414
      local.get 2
      i32.sub
      i64.extend_i32_u
      i64.const 48
      i64.shl
      i64.add
      i64.const -9223372036854775808
      i64.const 0
      local.get 1
      i32.const 0
      i32.lt_s
      select
      i64.or
      local.set 4
      local.get 3
      i64.load
    end
    i64.store
    local.get 0
    local.get 4
    i64.store offset=8
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 879
  ;; Public source: GrFragmentProcessors::Make(SkShader const*, GrFPArgs const&, SkShaders::MatrixRec const&) | src/gpu/ganesh/GrFragmentProcessors.cpp | match: likely
  (func $fn_879 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 i64 v128 v128)
    global.get 0
    i32.const 560
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.eqz
                    br_if 0 (;@8;)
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
                                                local.get 0
                                                local.get 0
                                                i32.load
                                                i32.load offset=36
                                                call_indirect (type 1)
                                                br_table 0 (;@22;) 1 (;@21;) 2 (;@20;) 3 (;@19;) 4 (;@18;) 14 (;@8;) 5 (;@17;) 6 (;@16;) 7 (;@15;) 8 (;@14;) 9 (;@13;) 10 (;@12;) 14 (;@8;) 14 (;@8;) 11 (;@11;) 12 (;@10;)
                                              end
                                              block  ;; label = @22
                                                local.get 0
                                                i32.load offset=8
                                                local.tee 6
                                                i32.eqz
                                                if  ;; label = @23
                                                  i32.const 0
                                                  local.get 1
                                                  local.get 2
                                                  call $fn_879
                                                  local.set 5
                                                  br 1 (;@22;)
                                                end
                                                local.get 6
                                                i32.const 1
                                                i32.atomic.rmw.add offset=4
                                                drop
                                                local.get 6
                                                local.get 1
                                                local.get 2
                                                call $fn_879
                                                local.set 5
                                                local.get 6
                                                i32.const -1
                                                i32.atomic.rmw.add offset=4
                                                i32.const 1
                                                i32.ne
                                                br_if 0 (;@22;)
                                                local.get 6
                                                local.get 6
                                                i32.load
                                                i32.load offset=8
                                                call_indirect (type 0)
                                              end
                                              block  ;; label = @22
                                                local.get 0
                                                i32.load offset=12
                                                local.tee 6
                                                i32.eqz
                                                if  ;; label = @23
                                                  i32.const 0
                                                  local.get 1
                                                  local.get 2
                                                  call $fn_879
                                                  local.set 1
                                                  br 1 (;@22;)
                                                end
                                                local.get 6
                                                i32.const 1
                                                i32.atomic.rmw.add offset=4
                                                drop
                                                local.get 6
                                                local.get 1
                                                local.get 2
                                                call $fn_879
                                                local.set 1
                                                local.get 6
                                                i32.const -1
                                                i32.atomic.rmw.add offset=4
                                                i32.const 1
                                                i32.ne
                                                br_if 0 (;@22;)
                                                local.get 6
                                                local.get 6
                                                i32.load
                                                i32.load offset=8
                                                call_indirect (type 0)
                                              end
                                              local.get 5
                                              if  ;; label = @22
                                                local.get 1
                                                i32.eqz
                                                br_if 13 (;@9;)
                                                local.get 1
                                                local.get 5
                                                local.get 0
                                                i32.load offset=16
                                                i32.const 1
                                                call $fn_766
                                                local.set 4
                                                br 14 (;@8;)
                                              end
                                              local.get 1
                                              i32.eqz
                                              br_if 13 (;@8;)
                                              local.get 1
                                              local.get 1
                                              i32.load
                                              i32.load offset=4
                                              call_indirect (type 0)
                                              br 13 (;@8;)
                                            end
                                            local.get 3
                                            i32.const 512
                                            i32.add
                                            local.get 0
                                            i32.const 12
                                            i32.add
                                            local.tee 2
                                            call $fn_303
                                            local.get 3
                                            i32.load8_u offset=552
                                            i32.const 1
                                            i32.ne
                                            br_if 12 (;@8;)
                                            local.get 0
                                            i32.load offset=8
                                            local.tee 0
                                            if  ;; label = @21
                                              local.get 0
                                              i32.const 1
                                              i32.atomic.rmw.add offset=4
                                              drop
                                            end
                                            local.get 0
                                            local.get 1
                                            local.get 3
                                            i32.const 192
                                            i32.add
                                            local.get 2
                                            call $fn_1496
                                            call $fn_879
                                            local.set 1
                                            block  ;; label = @21
                                              local.get 0
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 0
                                              i32.const -1
                                              i32.atomic.rmw.add offset=4
                                              i32.const 1
                                              i32.ne
                                              br_if 0 (;@21;)
                                              local.get 0
                                              local.get 0
                                              i32.load
                                              i32.load offset=8
                                              call_indirect (type 0)
                                            end
                                            local.get 1
                                            i32.eqz
                                            br_if 12 (;@8;)
                                            local.get 3
                                            i32.const 512
                                            i32.add
                                            local.get 1
                                            call $fn_675
                                            call $fn_2818
                                            local.set 4
                                            br 12 (;@8;)
                                          end
                                          local.get 3
                                          i32.const 192
                                          i32.add
                                          call $fn_508
                                          i32.const 3
                                          local.get 1
                                          i32.load offset=4
                                          i32.load
                                          i32.const 3
                                          call $fn_428
                                          local.get 3
                                          local.get 0
                                          v128.load offset=8 align=4
                                          v128.store offset=512 align=8
                                          local.get 3
                                          i32.const 512
                                          i32.add
                                          call $fn_629
                                          local.get 3
                                          local.get 3
                                          f32.load offset=524
                                          local.tee 13
                                          local.get 3
                                          f32.load offset=520
                                          f32.mul
                                          f32.store offset=344
                                          local.get 3
                                          local.get 13
                                          f32.store offset=348
                                          local.get 3
                                          local.get 13
                                          local.get 3
                                          f32.load offset=512
                                          f32.mul
                                          f32.store offset=336
                                          local.get 3
                                          local.get 13
                                          local.get 3
                                          f32.load offset=516
                                          f32.mul
                                          f32.store offset=340
                                          local.get 3
                                          local.get 3
                                          v128.load offset=336 align=4
                                          v128.store align=8
                                          local.get 3
                                          call $fn_1613
                                          local.set 4
                                          br 11 (;@8;)
                                        end
                                        block  ;; label = @19
                                          local.get 0
                                          i32.load offset=8
                                          local.tee 5
                                          i32.eqz
                                          if  ;; label = @20
                                            i32.const 0
                                            local.get 1
                                            local.get 2
                                            call $fn_879
                                            local.set 2
                                            br 1 (;@19;)
                                          end
                                          local.get 5
                                          i32.const 1
                                          i32.atomic.rmw.add offset=4
                                          drop
                                          local.get 5
                                          local.get 1
                                          local.get 2
                                          call $fn_879
                                          local.set 2
                                          local.get 5
                                          i32.const -1
                                          i32.atomic.rmw.add offset=4
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          local.get 5
                                          local.get 5
                                          i32.load
                                          i32.load offset=8
                                          call_indirect (type 0)
                                        end
                                        local.get 2
                                        i32.eqz
                                        br_if 10 (;@8;)
                                        local.get 1
                                        i32.load
                                        local.set 4
                                        local.get 0
                                        i32.load offset=12
                                        local.tee 0
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 3
                                          i32.const 192
                                          i32.add
                                          local.get 4
                                          i32.const 0
                                          local.get 2
                                          local.get 1
                                          i32.load offset=4
                                          local.get 1
                                          i32.load offset=8
                                          call $fn_1409
                                          local.get 3
                                          i32.load offset=196
                                          local.set 4
                                          br 11 (;@8;)
                                        end
                                        local.get 0
                                        i32.const 1
                                        i32.atomic.rmw.add offset=4
                                        drop
                                        local.get 3
                                        i32.const 192
                                        i32.add
                                        local.get 4
                                        local.get 0
                                        local.get 2
                                        local.get 1
                                        i32.load offset=4
                                        local.get 1
                                        i32.load offset=8
                                        call $fn_1409
                                        local.get 0
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.eq
                                        if  ;; label = @19
                                          local.get 0
                                          local.get 0
                                          i32.load
                                          i32.load offset=8
                                          call_indirect (type 0)
                                        end
                                        local.get 3
                                        i32.load offset=196
                                        local.set 4
                                        br 10 (;@8;)
                                      end
                                      block  ;; label = @18
                                        i32.const 1870496
                                        i32.atomic.load8_u
                                        i32.const 1
                                        i32.and
                                        br_if 0 (;@18;)
                                        i32.const 1870496
                                        call $fn_215
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 3
                                        i32.const 0
                                        i32.store8 offset=338
                                        local.get 3
                                        i32.const 0
                                        i32.store8 offset=347
                                        local.get 3
                                        i32.const 0
                                        i32.store16 offset=336
                                        local.get 3
                                        i32.const 0
                                        i32.store8 offset=207
                                        local.get 3
                                        i64.const 0
                                        i64.store offset=339 align=1
                                        local.get 3
                                        local.get 3
                                        i32.load offset=343 align=1
                                        i32.store offset=200 align=1
                                        local.get 3
                                        i32.const 0
                                        i32.store16 offset=205 align=1
                                        local.get 3
                                        i32.const 0
                                        i32.store8 offset=192
                                        local.get 3
                                        local.get 3
                                        i64.load offset=336 align=2
                                        i64.store offset=193 align=1
                                        local.get 3
                                        i64.const 0
                                        i64.store offset=208
                                        local.get 3
                                        i32.const 1
                                        i32.store8 offset=204
                                        local.get 3
                                        i32.const 512
                                        i32.add
                                        local.get 3
                                        i32.const 384
                                        i32.add
                                        i32.const 21309
                                        call $fn_236
                                        local.tee 4
                                        local.get 3
                                        i32.const 192
                                        i32.add
                                        call $fn_460
                                        local.get 4
                                        call $fn_209
                                        drop
                                        local.get 3
                                        i32.load offset=512
                                        local.tee 5
                                        i32.eqz
                                        br_if 11 (;@7;)
                                        local.get 3
                                        i32.const 0
                                        i32.store offset=512
                                        local.get 3
                                        i32.const 516
                                        i32.add
                                        call $fn_209
                                        drop
                                        block  ;; label = @19
                                          local.get 3
                                          i32.load offset=512
                                          local.tee 4
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 4
                                          i32.const -1
                                          i32.atomic.rmw.add offset=4
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          local.get 4
                                          local.get 4
                                          i32.load
                                          i32.load offset=8
                                          call_indirect (type 0)
                                        end
                                        i32.const 1870492
                                        local.get 5
                                        i32.store
                                        i32.const 1870496
                                        i32.const 257
                                        i32.store16 align=1
                                      end
                                      local.get 0
                                      i32.load offset=8
                                      local.tee 5
                                      if  ;; label = @18
                                        local.get 5
                                        i32.const 1
                                        i32.atomic.rmw.add offset=4
                                        drop
                                      end
                                      local.get 2
                                      i32.load8_u offset=120
                                      local.set 6
                                      local.get 3
                                      i32.const 192
                                      i32.add
                                      local.tee 4
                                      local.get 2
                                      v128.load align=4
                                      v128.store align=4
                                      local.get 4
                                      local.get 2
                                      i64.load offset=32 align=4
                                      i64.store offset=32 align=4
                                      local.get 4
                                      local.get 2
                                      v128.load offset=16 align=4
                                      v128.store offset=16 align=4
                                      local.get 4
                                      i32.const -64
                                      i32.sub
                                      local.get 2
                                      i32.const -64
                                      i32.sub
                                      v128.load align=4
                                      v128.store align=4
                                      local.get 4
                                      local.get 2
                                      v128.load offset=48 align=4
                                      v128.store offset=48 align=4
                                      local.get 4
                                      local.get 2
                                      i64.load offset=40 align=4
                                      i64.store offset=40 align=4
                                      i32.const 908660
                                      v128.load align=4
                                      local.set 17
                                      i32.const 908644
                                      v128.load align=4
                                      local.set 18
                                      i32.const 908636
                                      i64.load align=4
                                      local.set 16
                                      local.get 4
                                      i32.const 0
                                      i32.store8 offset=121
                                      local.get 4
                                      local.get 16
                                      i64.store offset=80 align=4
                                      local.get 4
                                      local.get 18
                                      v128.store offset=88 align=4
                                      local.get 4
                                      local.get 17
                                      v128.store offset=104 align=4
                                      local.get 4
                                      local.get 6
                                      i32.store8 offset=120
                                      local.get 5
                                      local.get 1
                                      local.get 4
                                      call $fn_879
                                      local.set 6
                                      block  ;; label = @18
                                        local.get 5
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 5
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 5
                                        local.get 5
                                        i32.load
                                        i32.load offset=8
                                        call_indirect (type 0)
                                      end
                                      i32.const 0
                                      local.set 4
                                      local.get 6
                                      i32.eqz
                                      br_if 9 (;@8;)
                                      i32.const 1870492
                                      i32.load
                                      local.set 1
                                      local.get 6
                                      i32.load offset=32
                                      local.set 5
                                      local.get 3
                                      local.get 0
                                      v128.load offset=12 align=4
                                      v128.store offset=192 align=8
                                      local.get 1
                                      call $fn_361
                                      local.get 1
                                      i32.load offset=40
                                      local.get 1
                                      i32.load offset=36
                                      i32.sub
                                      i32.const 24
                                      i32.div_s
                                      i32.add
                                      call $fn_432
                                      local.get 1
                                      i32.const 1
                                      i32.atomic.rmw.add offset=4
                                      drop
                                      local.get 3
                                      local.get 1
                                      i32.store offset=512
                                      local.get 3
                                      i32.const 512
                                      i32.add
                                      i32.const 45464
                                      local.get 5
                                      i32.const 3
                                      i32.and
                                      call $fn_447
                                      local.set 0
                                      block  ;; label = @18
                                        local.get 3
                                        i32.load offset=512
                                        local.tee 1
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 1
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 1
                                        local.get 1
                                        i32.load
                                        i32.load offset=8
                                        call_indirect (type 0)
                                      end
                                      local.get 0
                                      local.get 6
                                      i32.const 1
                                      call $fn_801
                                      local.get 0
                                      local.get 3
                                      v128.load offset=192 align=8
                                      v128.store offset=72 align=1
                                      local.get 3
                                      i64.const 69784829952
                                      i64.store offset=544
                                      local.get 3
                                      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                      v128.store offset=528
                                      local.get 3
                                      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                      v128.store offset=512
                                      local.get 3
                                      i32.const 192
                                      i32.add
                                      local.tee 1
                                      local.get 2
                                      local.get 3
                                      i32.const 512
                                      i32.add
                                      call $fn_1736
                                      local.get 3
                                      i32.load8_u offset=232
                                      i32.const 1
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 0
                                        call $fn_675
                                        local.set 4
                                        br 10 (;@8;)
                                      end
                                      local.get 0
                                      local.get 0
                                      i32.load
                                      i32.load offset=4
                                      call_indirect (type 0)
                                      br 9 (;@8;)
                                    end
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 0
                                            i32.const 0
                                            i32.const 0
                                            local.get 0
                                            i32.load
                                            i32.load offset=40
                                            call_indirect (type 5)
                                            br_table 12 (;@8;) 0 (;@20;) 1 (;@19;) 2 (;@18;) 3 (;@17;) 10 (;@10;)
                                          end
                                          local.get 3
                                          i32.const 0
                                          i32.store8 offset=232
                                          local.get 3
                                          i32.const 0
                                          i32.store8 offset=192
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 0
                                                  i32.load offset=220
                                                  br_table 1 (;@22;) 0 (;@23;) 2 (;@21;) 3 (;@20;)
                                                end
                                                block  ;; label = @23
                                                  i32.const 1870504
                                                  i32.atomic.load8_u
                                                  i32.const 1
                                                  i32.and
                                                  br_if 0 (;@23;)
                                                  i32.const 1870504
                                                  call $fn_215
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 3
                                                  i32.const 0
                                                  i32.store8 offset=338
                                                  local.get 3
                                                  i32.const 0
                                                  i32.store8 offset=347
                                                  local.get 3
                                                  i32.const 0
                                                  i32.store16 offset=336
                                                  local.get 3
                                                  i32.const 0
                                                  i32.store8 offset=527
                                                  local.get 3
                                                  i64.const 0
                                                  i64.store offset=339 align=1
                                                  local.get 3
                                                  local.get 3
                                                  i32.load offset=343 align=1
                                                  i32.store offset=520 align=1
                                                  local.get 3
                                                  i32.const 0
                                                  i32.store16 offset=525 align=1
                                                  local.get 3
                                                  i32.const 0
                                                  i32.store8 offset=512
                                                  local.get 3
                                                  local.get 3
                                                  i64.load offset=336 align=2
                                                  i64.store offset=513 align=1
                                                  local.get 3
                                                  i64.const 0
                                                  i64.store offset=528
                                                  local.get 3
                                                  i32.const 1
                                                  i32.store8 offset=524
                                                  local.get 3
                                                  i32.const 384
                                                  i32.add
                                                  local.get 3
                                                  i32.const 496
                                                  i32.add
                                                  i32.const 20000
                                                  call $fn_236
                                                  local.tee 4
                                                  local.get 3
                                                  i32.const 512
                                                  i32.add
                                                  call $fn_460
                                                  local.get 4
                                                  call $fn_209
                                                  drop
                                                  local.get 3
                                                  i32.load offset=384
                                                  local.tee 5
                                                  i32.eqz
                                                  br_if 17 (;@6;)
                                                  local.get 3
                                                  i32.const 0
                                                  i32.store offset=384
                                                  local.get 3
                                                  i32.const 388
                                                  i32.add
                                                  call $fn_209
                                                  drop
                                                  block  ;; label = @24
                                                    local.get 3
                                                    i32.load offset=384
                                                    local.tee 4
                                                    i32.eqz
                                                    br_if 0 (;@24;)
                                                    local.get 4
                                                    i32.const -1
                                                    i32.atomic.rmw.add offset=4
                                                    i32.const 1
                                                    i32.ne
                                                    br_if 0 (;@24;)
                                                    local.get 4
                                                    local.get 4
                                                    i32.load
                                                    i32.load offset=8
                                                    call_indirect (type 0)
                                                  end
                                                  i32.const 1870500
                                                  local.get 5
                                                  i32.store
                                                  i32.const 1870504
                                                  i32.const 257
                                                  i32.store16 align=1
                                                end
                                                local.get 0
                                                f32.load offset=212
                                                local.get 0
                                                f32.load offset=196
                                                local.get 0
                                                f32.load offset=204
                                                f32.sub
                                                local.get 0
                                                f32.load offset=200
                                                local.get 0
                                                f32.load offset=208
                                                f32.sub
                                                call $fn_330
                                                i32.const 1870500
                                                i32.load
                                                local.tee 4
                                                call $fn_361
                                                local.get 4
                                                i32.load offset=40
                                                local.get 4
                                                i32.load offset=36
                                                i32.sub
                                                i32.const 24
                                                i32.div_s
                                                i32.add
                                                call $fn_432
                                                local.set 5
                                                local.get 4
                                                i32.const 1
                                                i32.atomic.rmw.add offset=4
                                                drop
                                                local.get 3
                                                local.get 4
                                                i32.store offset=512
                                                f32.div
                                                local.tee 13
                                                local.get 13
                                                f32.mul
                                                local.set 13
                                                local.get 5
                                                local.get 3
                                                i32.const 512
                                                i32.add
                                                i32.const 28593
                                                i32.const 0
                                                call $fn_447
                                                local.set 4
                                                block  ;; label = @23
                                                  local.get 3
                                                  i32.load offset=512
                                                  local.tee 5
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 5
                                                  i32.const -1
                                                  i32.atomic.rmw.add offset=4
                                                  i32.const 1
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 5
                                                  local.get 5
                                                  i32.load
                                                  i32.load offset=8
                                                  call_indirect (type 0)
                                                end
                                                local.get 4
                                                local.get 13
                                                f32.store offset=72 align=1
                                                br 2 (;@20;)
                                              end
                                              block  ;; label = @22
                                                i32.const 1870512
                                                i32.atomic.load8_u
                                                i32.const 1
                                                i32.and
                                                br_if 0 (;@22;)
                                                i32.const 1870512
                                                call $fn_215
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                local.get 3
                                                i32.const 0
                                                i32.store8 offset=338
                                                local.get 3
                                                i32.const 0
                                                i32.store8 offset=347
                                                local.get 3
                                                i32.const 0
                                                i32.store16 offset=336
                                                local.get 3
                                                i32.const 0
                                                i32.store8 offset=527
                                                local.get 3
                                                i64.const 0
                                                i64.store offset=339 align=1
                                                local.get 3
                                                local.get 3
                                                i32.load offset=343 align=1
                                                i32.store offset=520 align=1
                                                local.get 3
                                                i32.const 0
                                                i32.store16 offset=525 align=1
                                                local.get 3
                                                i32.const 0
                                                i32.store8 offset=512
                                                local.get 3
                                                local.get 3
                                                i64.load offset=336 align=2
                                                i64.store offset=513 align=1
                                                local.get 3
                                                i64.const 0
                                                i64.store offset=528
                                                local.get 3
                                                i32.const 1
                                                i32.store8 offset=524
                                                local.get 3
                                                i32.const 384
                                                i32.add
                                                local.get 3
                                                i32.const 496
                                                i32.add
                                                i32.const 20158
                                                call $fn_236
                                                local.tee 4
                                                local.get 3
                                                i32.const 512
                                                i32.add
                                                call $fn_460
                                                local.get 4
                                                call $fn_209
                                                drop
                                                local.get 3
                                                i32.load offset=384
                                                local.tee 5
                                                i32.eqz
                                                br_if 17 (;@5;)
                                                local.get 3
                                                i32.const 0
                                                i32.store offset=384
                                                local.get 3
                                                i32.const 388
                                                i32.add
                                                call $fn_209
                                                drop
                                                block  ;; label = @23
                                                  local.get 3
                                                  i32.load offset=384
                                                  local.tee 4
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 4
                                                  i32.const -1
                                                  i32.atomic.rmw.add offset=4
                                                  i32.const 1
                                                  i32.ne
                                                  br_if 0 (;@23;)
                                                  local.get 4
                                                  local.get 4
                                                  i32.load
                                                  i32.load offset=8
                                                  call_indirect (type 0)
                                                end
                                                i32.const 1870508
                                                local.get 5
                                                i32.store
                                                i32.const 1870512
                                                i32.const 257
                                                i32.store16 align=1
                                              end
                                              local.get 0
                                              f32.load offset=212
                                              local.set 13
                                              local.get 0
                                              f32.load offset=216
                                              local.set 14
                                              i32.const 1870508
                                              i32.load
                                              local.tee 4
                                              call $fn_361
                                              local.get 4
                                              i32.load offset=40
                                              local.get 4
                                              i32.load offset=36
                                              i32.sub
                                              i32.const 24
                                              i32.div_s
                                              i32.add
                                              call $fn_432
                                              local.get 4
                                              i32.const 1
                                              i32.atomic.rmw.add offset=4
                                              drop
                                              local.get 3
                                              local.get 4
                                              i32.store offset=512
                                              f32.const 0x1p+0 (;=1;)
                                              f32.const -0x1p+0 (;=-1;)
                                              local.get 14
                                              local.get 13
                                              f32.sub
                                              local.tee 14
                                              f32.const 0x0p+0 (;=0;)
                                              f32.ge
                                              select
                                              local.set 15
                                              local.get 13
                                              local.get 14
                                              f32.div
                                              local.set 13
                                              local.get 3
                                              i32.const 512
                                              i32.add
                                              i32.const 28632
                                              i32.const 0
                                              call $fn_447
                                              local.set 4
                                              block  ;; label = @22
                                                local.get 3
                                                i32.load offset=512
                                                local.tee 5
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                local.get 5
                                                i32.const -1
                                                i32.atomic.rmw.add offset=4
                                                i32.const 1
                                                i32.ne
                                                br_if 0 (;@22;)
                                                local.get 5
                                                local.get 5
                                                i32.load
                                                i32.load offset=8
                                                call_indirect (type 0)
                                              end
                                              local.get 4
                                              local.get 15
                                              f32.store offset=76 align=1
                                              local.get 4
                                              local.get 13
                                              f32.store offset=72 align=1
                                              local.get 0
                                              f32.load offset=196
                                              local.set 13
                                              local.get 0
                                              f32.load offset=200
                                              local.set 15
                                              local.get 3
                                              i64.const 69784829952
                                              i64.store offset=544
                                              local.get 3
                                              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                              v128.store offset=528
                                              local.get 3
                                              v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                              v128.store offset=512
                                              local.get 3
                                              i32.const 512
                                              i32.add
                                              local.get 13
                                              f32.neg
                                              local.get 15
                                              f32.neg
                                              call $fn_292
                                              local.get 3
                                              local.get 3
                                              v128.load offset=520 align=8
                                              v128.store offset=200 align=8
                                              local.get 3
                                              local.get 3
                                              v128.load offset=536 align=8
                                              v128.store offset=216 align=8
                                              local.get 3
                                              local.get 3
                                              i64.load offset=512
                                              i64.store offset=192
                                              local.get 3
                                              i32.load8_u offset=232
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 3
                                                i32.const 1
                                                i32.store8 offset=232
                                              end
                                              local.get 3
                                              i32.const 192
                                              i32.add
                                              f32.const 0x1p+0 (;=1;)
                                              local.get 14
                                              f32.div
                                              local.tee 13
                                              local.get 13
                                              call $fn_787
                                              br 1 (;@20;)
                                            end
                                            block  ;; label = @21
                                              i32.const 1870520
                                              i32.atomic.load8_u
                                              i32.const 1
                                              i32.and
                                              br_if 0 (;@21;)
                                              i32.const 1870520
                                              call $fn_215
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 3
                                              i32.const 0
                                              i32.store8 offset=338
                                              local.get 3
                                              i32.const 0
                                              i32.store8 offset=347
                                              local.get 3
                                              i32.const 0
                                              i32.store16 offset=336
                                              local.get 3
                                              i32.const 0
                                              i32.store8 offset=527
                                              local.get 3
                                              i64.const 0
                                              i64.store offset=339 align=1
                                              local.get 3
                                              local.get 3
                                              i32.load offset=343 align=1
                                              i32.store offset=520 align=1
                                              local.get 3
                                              i32.const 0
                                              i32.store16 offset=525 align=1
                                              local.get 3
                                              i32.const 0
                                              i32.store8 offset=512
                                              local.get 3
                                              local.get 3
                                              i64.load offset=336 align=2
                                              i64.store offset=513 align=1
                                              local.get 3
                                              i64.const 0
                                              i64.store offset=528
                                              local.get 3
                                              i32.const 1
                                              i32.store8 offset=524
                                              local.get 3
                                              i32.const 384
                                              i32.add
                                              local.get 3
                                              i32.const 496
                                              i32.add
                                              i32.const 19195
                                              call $fn_236
                                              local.tee 4
                                              local.get 3
                                              i32.const 512
                                              i32.add
                                              call $fn_460
                                              local.get 4
                                              call $fn_209
                                              drop
                                              local.get 3
                                              i32.load offset=384
                                              local.tee 5
                                              i32.eqz
                                              br_if 17 (;@4;)
                                              local.get 3
                                              i32.const 0
                                              i32.store offset=384
                                              local.get 3
                                              i32.const 388
                                              i32.add
                                              call $fn_209
                                              drop
                                              block  ;; label = @22
                                                local.get 3
                                                i32.load offset=384
                                                local.tee 4
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                local.get 4
                                                i32.const -1
                                                i32.atomic.rmw.add offset=4
                                                i32.const 1
                                                i32.ne
                                                br_if 0 (;@22;)
                                                local.get 4
                                                local.get 4
                                                i32.load
                                                i32.load offset=8
                                                call_indirect (type 0)
                                              end
                                              i32.const 1870516
                                              local.get 5
                                              i32.store
                                              i32.const 1870520
                                              i32.const 257
                                              i32.store16 align=1
                                            end
                                            local.get 0
                                            i32.load8_u offset=232
                                            local.set 6
                                            local.get 0
                                            f32.load offset=228
                                            local.set 14
                                            local.get 0
                                            f32.load offset=224
                                            local.set 13
                                            i32.const 1870516
                                            i32.load
                                            local.tee 4
                                            call $fn_361
                                            local.get 4
                                            i32.load offset=40
                                            local.get 4
                                            i32.load offset=36
                                            i32.sub
                                            i32.const 24
                                            i32.div_s
                                            i32.add
                                            call $fn_432
                                            local.get 4
                                            i32.const 1
                                            i32.atomic.rmw.add offset=4
                                            drop
                                            local.get 3
                                            local.get 4
                                            i32.store offset=512
                                            f32.const 0x1p+0 (;=1;)
                                            local.get 13
                                            f32.sub
                                            f32.abs
                                            f32.const 0x1p-12 (;=0.000244141;)
                                            f32.le
                                            local.tee 7
                                            i32.const -1
                                            i32.xor
                                            local.get 13
                                            f32.const 0x1p+0 (;=1;)
                                            f32.gt
                                            i32.and
                                            local.set 8
                                            local.get 14
                                            f32.const 0x1p+0 (;=1;)
                                            f32.lt
                                            local.set 9
                                            f32.const 0x1p+0 (;=1;)
                                            local.get 13
                                            f32.div
                                            local.set 13
                                            local.get 14
                                            f32.abs
                                            f32.const 0x1p-12 (;=0.000244141;)
                                            f32.le
                                            local.set 10
                                            local.get 3
                                            i32.const 512
                                            i32.add
                                            i32.const 28660
                                            i32.const 0
                                            call $fn_447
                                            local.set 4
                                            block  ;; label = @21
                                              local.get 3
                                              i32.load offset=512
                                              local.tee 5
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 5
                                              i32.const -1
                                              i32.atomic.rmw.add offset=4
                                              i32.const 1
                                              i32.ne
                                              br_if 0 (;@21;)
                                              local.get 5
                                              local.get 5
                                              i32.load
                                              i32.load offset=8
                                              call_indirect (type 0)
                                            end
                                            local.get 4
                                            i32.load offset=52
                                            local.get 4
                                            i32.const 72
                                            i32.add
                                            i32.add
                                            local.tee 5
                                            i32.const 1
                                            i32.store8
                                            local.get 4
                                            local.get 9
                                            i32.store offset=72 align=1
                                            local.get 5
                                            i32.const 1
                                            i32.store8 offset=1
                                            local.get 4
                                            local.get 7
                                            i32.store offset=76 align=1
                                            local.get 5
                                            i32.const 1
                                            i32.store8 offset=2
                                            local.get 4
                                            local.get 8
                                            i32.store offset=80 align=1
                                            local.get 5
                                            i32.const 1
                                            i32.store8 offset=3
                                            local.get 4
                                            local.get 6
                                            i32.store offset=84 align=1
                                            local.get 5
                                            i32.const 1
                                            i32.store8 offset=4
                                            local.get 4
                                            local.get 13
                                            f32.store offset=92 align=1
                                            local.get 4
                                            local.get 10
                                            i32.store offset=88 align=1
                                            local.get 4
                                            local.get 0
                                            i32.load offset=228
                                            i32.store offset=96 align=1
                                          end
                                          local.get 0
                                          local.get 1
                                          local.get 2
                                          local.get 4
                                          local.get 3
                                          i32.const 192
                                          i32.add
                                          i32.const 0
                                          local.get 3
                                          i32.load8_u offset=232
                                          select
                                          call $fn_2743
                                          local.set 4
                                          br 11 (;@8;)
                                        end
                                        block (result i32)  ;; label = @19
                                          global.get 0
                                          i32.const -64
                                          i32.add
                                          local.tee 4
                                          global.set 0
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              i32.const 1870016
                                              i32.atomic.load8_u
                                              i32.const 1
                                              i32.and
                                              br_if 0 (;@21;)
                                              i32.const 1870016
                                              call $fn_215
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 4
                                              i32.const 0
                                              i32.store8 offset=14
                                              local.get 4
                                              i32.const 0
                                              i32.store8 offset=23
                                              local.get 4
                                              i32.const 0
                                              i32.store16 offset=12
                                              local.get 4
                                              i32.const 0
                                              i32.store8 offset=39
                                              local.get 4
                                              i64.const 0
                                              i64.store offset=15 align=1
                                              local.get 4
                                              local.get 4
                                              i32.load offset=19 align=1
                                              i32.store offset=32 align=1
                                              local.get 4
                                              i32.const 0
                                              i32.store16 offset=37 align=1
                                              local.get 4
                                              i32.const 0
                                              i32.store8 offset=24
                                              local.get 4
                                              local.get 4
                                              i64.load offset=12 align=2
                                              i64.store offset=25 align=1
                                              local.get 4
                                              i64.const 0
                                              i64.store offset=40
                                              local.get 4
                                              i32.const 1
                                              i32.store8 offset=36
                                              local.get 4
                                              i32.const 56
                                              i32.add
                                              local.get 4
                                              i32.const 52
                                              i32.add
                                              i32.const 20746
                                              call $fn_236
                                              local.tee 5
                                              local.get 4
                                              i32.const 24
                                              i32.add
                                              call $fn_460
                                              local.get 5
                                              call $fn_209
                                              drop
                                              local.get 4
                                              i32.load offset=56
                                              local.tee 6
                                              i32.eqz
                                              br_if 1 (;@20;)
                                              local.get 4
                                              i32.const 0
                                              i32.store offset=56
                                              local.get 4
                                              i32.const 60
                                              i32.add
                                              call $fn_209
                                              drop
                                              block  ;; label = @22
                                                local.get 4
                                                i32.load offset=56
                                                local.tee 5
                                                i32.eqz
                                                br_if 0 (;@22;)
                                                local.get 5
                                                i32.const -1
                                                i32.atomic.rmw.add offset=4
                                                i32.const 1
                                                i32.ne
                                                br_if 0 (;@22;)
                                                local.get 5
                                                local.get 5
                                                i32.load
                                                i32.load offset=8
                                                call_indirect (type 0)
                                              end
                                              i32.const 1870012
                                              local.get 6
                                              i32.store
                                              i32.const 1870016
                                              i32.const 257
                                              i32.store16 align=1
                                            end
                                            i32.const 1870012
                                            i32.load
                                            local.tee 5
                                            call $fn_361
                                            local.get 5
                                            i32.load offset=40
                                            local.get 5
                                            i32.load offset=36
                                            i32.sub
                                            i32.const 24
                                            i32.div_s
                                            i32.add
                                            call $fn_432
                                            local.get 5
                                            i32.const 1
                                            i32.atomic.rmw.add offset=4
                                            drop
                                            local.get 4
                                            local.get 5
                                            i32.store offset=24
                                            local.get 4
                                            i32.const 24
                                            i32.add
                                            i32.const 28580
                                            i32.const 2
                                            call $fn_447
                                            local.set 6
                                            block  ;; label = @21
                                              local.get 4
                                              i32.load offset=24
                                              local.tee 5
                                              i32.eqz
                                              br_if 0 (;@21;)
                                              local.get 5
                                              i32.const -1
                                              i32.atomic.rmw.add offset=4
                                              i32.const 1
                                              i32.ne
                                              br_if 0 (;@21;)
                                              local.get 5
                                              local.get 5
                                              i32.load
                                              i32.load offset=8
                                              call_indirect (type 0)
                                            end
                                            local.get 0
                                            local.get 1
                                            local.get 2
                                            local.get 6
                                            i32.const 0
                                            call $fn_2743
                                            local.get 4
                                            i32.const -64
                                            i32.sub
                                            global.set 0
                                            br 1 (;@19;)
                                          end
                                          local.get 4
                                          i32.const 219
                                          i32.store offset=4
                                          local.get 4
                                          i32.const 56062
                                          i32.store
                                          local.get 4
                                          local.get 4
                                          i32.load offset=60
                                          i32.const 8
                                          i32.add
                                          i32.store offset=8
                                          i32.const 121689
                                          local.get 4
                                          call $fn_231
                                          unreachable
                                        end
                                        local.set 4
                                        br 10 (;@8;)
                                      end
                                      block  ;; label = @18
                                        i32.const 1870528
                                        i32.atomic.load8_u
                                        i32.const 1
                                        i32.and
                                        br_if 0 (;@18;)
                                        i32.const 1870528
                                        call $fn_215
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 3
                                        i32.const 0
                                        i32.store8 offset=514
                                        local.get 3
                                        i32.const 0
                                        i32.store8 offset=523
                                        local.get 3
                                        i32.const 0
                                        i32.store16 offset=512
                                        local.get 3
                                        i32.const 0
                                        i32.store8 offset=207
                                        local.get 3
                                        i64.const 0
                                        i64.store offset=515 align=1
                                        local.get 3
                                        local.get 3
                                        i32.load offset=519 align=1
                                        i32.store offset=200 align=1
                                        local.get 3
                                        i32.const 0
                                        i32.store16 offset=205 align=1
                                        local.get 3
                                        i32.const 0
                                        i32.store8 offset=192
                                        local.get 3
                                        local.get 3
                                        i64.load offset=512 align=2
                                        i64.store offset=193 align=1
                                        local.get 3
                                        i64.const 0
                                        i64.store offset=208
                                        local.get 3
                                        i32.const 1
                                        i32.store8 offset=204
                                        local.get 3
                                        i32.const 336
                                        i32.add
                                        local.get 3
                                        i32.const 384
                                        i32.add
                                        i32.const 20679
                                        call $fn_236
                                        local.tee 4
                                        local.get 3
                                        i32.const 192
                                        i32.add
                                        call $fn_460
                                        local.get 4
                                        call $fn_209
                                        drop
                                        local.get 3
                                        i32.load offset=336
                                        local.tee 5
                                        i32.eqz
                                        br_if 15 (;@3;)
                                        local.get 3
                                        i32.const 0
                                        i32.store offset=336
                                        local.get 3
                                        i32.const 340
                                        i32.add
                                        call $fn_209
                                        drop
                                        block  ;; label = @19
                                          local.get 3
                                          i32.load offset=336
                                          local.tee 4
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 4
                                          i32.const -1
                                          i32.atomic.rmw.add offset=4
                                          i32.const 1
                                          i32.ne
                                          br_if 0 (;@19;)
                                          local.get 4
                                          local.get 4
                                          i32.load
                                          i32.load offset=8
                                          call_indirect (type 0)
                                        end
                                        i32.const 1870524
                                        local.get 5
                                        i32.store
                                        i32.const 1870528
                                        i32.const 257
                                        i32.store16 align=1
                                      end
                                      i32.const 1870524
                                      i32.load
                                      local.tee 4
                                      call $fn_361
                                      local.get 4
                                      i32.load offset=40
                                      local.get 4
                                      i32.load offset=36
                                      i32.sub
                                      i32.const 24
                                      i32.div_s
                                      i32.add
                                      call $fn_432
                                      local.get 4
                                      i32.const 1
                                      i32.atomic.rmw.add offset=4
                                      drop
                                      local.get 3
                                      local.get 4
                                      i32.store offset=192
                                      local.get 3
                                      i32.const 192
                                      i32.add
                                      i32.const 28647
                                      i32.const 2
                                      call $fn_447
                                      local.set 5
                                      block  ;; label = @18
                                        local.get 3
                                        i32.load offset=192
                                        local.tee 4
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 4
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 4
                                        local.get 4
                                        i32.load
                                        i32.load offset=8
                                        call_indirect (type 0)
                                      end
                                      local.get 0
                                      local.get 1
                                      local.get 2
                                      local.get 5
                                      i32.const 0
                                      call $fn_2743
                                      local.set 4
                                      br 9 (;@8;)
                                    end
                                    local.get 1
                                    i32.load
                                    i32.load offset=4
                                    i32.load offset=8
                                    i32.load offset=120
                                    i32.load offset=12
                                    i32.load8_u offset=31
                                    local.set 6
                                    block  ;; label = @17
                                      i32.const 1870536
                                      i32.atomic.load8_u
                                      i32.const 1
                                      i32.and
                                      br_if 0 (;@17;)
                                      i32.const 1870536
                                      call $fn_215
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 3
                                      i32.const 0
                                      i32.store8 offset=514
                                      local.get 3
                                      i32.const 0
                                      i32.store8 offset=523
                                      local.get 3
                                      i32.const 0
                                      i32.store16 offset=512
                                      local.get 3
                                      i32.const 0
                                      i32.store8 offset=207
                                      local.get 3
                                      i64.const 0
                                      i64.store offset=515 align=1
                                      local.get 3
                                      local.get 3
                                      i32.load offset=519 align=1
                                      i32.store offset=200 align=1
                                      local.get 3
                                      i32.const 0
                                      i32.store16 offset=205 align=1
                                      local.get 3
                                      i32.const 0
                                      i32.store8 offset=192
                                      local.get 3
                                      local.get 3
                                      i64.load offset=512 align=2
                                      i64.store offset=193 align=1
                                      local.get 3
                                      i64.const 0
                                      i64.store offset=208
                                      local.get 3
                                      i32.const 1
                                      i32.store8 offset=204
                                      local.get 3
                                      i32.const 336
                                      i32.add
                                      local.get 3
                                      i32.const 384
                                      i32.add
                                      i32.const 20304
                                      call $fn_236
                                      local.tee 4
                                      local.get 3
                                      i32.const 192
                                      i32.add
                                      call $fn_460
                                      local.get 4
                                      call $fn_209
                                      drop
                                      local.get 3
                                      i32.load offset=336
                                      local.tee 5
                                      i32.eqz
                                      br_if 15 (;@2;)
                                      local.get 3
                                      i32.const 0
                                      i32.store offset=336
                                      local.get 3
                                      i32.const 340
                                      i32.add
                                      call $fn_209
                                      drop
                                      block  ;; label = @18
                                        local.get 3
                                        i32.load offset=336
                                        local.tee 4
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 4
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 4
                                        local.get 4
                                        i32.load
                                        i32.load offset=8
                                        call_indirect (type 0)
                                      end
                                      i32.const 1870532
                                      local.get 5
                                      i32.store
                                      i32.const 1870536
                                      i32.const 257
                                      i32.store16 align=1
                                    end
                                    local.get 0
                                    i32.load offset=208
                                    local.set 7
                                    local.get 0
                                    i32.load offset=204
                                    local.set 8
                                    i32.const 1870532
                                    i32.load
                                    local.tee 4
                                    call $fn_361
                                    local.get 4
                                    i32.load offset=40
                                    local.get 4
                                    i32.load offset=36
                                    i32.sub
                                    i32.const 24
                                    i32.div_s
                                    i32.add
                                    call $fn_432
                                    local.get 4
                                    i32.const 1
                                    i32.atomic.rmw.add offset=4
                                    drop
                                    local.get 3
                                    local.get 4
                                    i32.store offset=192
                                    local.get 3
                                    i32.const 192
                                    i32.add
                                    i32.const 28620
                                    i32.const 2
                                    call $fn_447
                                    local.set 4
                                    block  ;; label = @17
                                      local.get 3
                                      i32.load offset=192
                                      local.tee 5
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 5
                                      i32.const -1
                                      i32.atomic.rmw.add offset=4
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 5
                                      local.get 5
                                      i32.load
                                      i32.load offset=8
                                      call_indirect (type 0)
                                    end
                                    local.get 4
                                    local.get 7
                                    i32.store offset=76 align=1
                                    local.get 4
                                    local.get 8
                                    i32.store offset=72 align=1
                                    local.get 4
                                    i32.load offset=52
                                    local.get 4
                                    i32.const 72
                                    i32.add
                                    i32.add
                                    i32.const 1
                                    i32.store8 offset=2
                                    local.get 4
                                    local.get 6
                                    i32.store offset=80 align=1
                                    local.get 0
                                    local.get 1
                                    local.get 2
                                    local.get 4
                                    i32.const 0
                                    call $fn_2743
                                    local.set 4
                                    br 8 (;@8;)
                                  end
                                  local.get 0
                                  i64.load offset=36 align=4
                                  local.set 16
                                  local.get 3
                                  local.get 0
                                  v128.load offset=44 align=4
                                  v128.store offset=336 align=8
                                  local.get 0
                                  i32.load offset=8
                                  local.tee 4
                                  if  ;; label = @16
                                    local.get 4
                                    i32.const 1
                                    i32.atomic.rmw.add offset=4
                                    drop
                                  end
                                  block (result i32)  ;; label = @16
                                    block  ;; label = @17
                                      local.get 3
                                      f32.load offset=336
                                      f32.const 0x0p+0 (;=0;)
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 3
                                      f32.load offset=340
                                      f32.const 0x0p+0 (;=0;)
                                      f32.ne
                                      br_if 0 (;@17;)
                                      local.get 3
                                      f32.load offset=344
                                      local.get 4
                                      i32.load offset=20
                                      f32.convert_i32_s
                                      f32.ne
                                      br_if 0 (;@17;)
                                      i32.const 0
                                      local.get 3
                                      f32.load offset=348
                                      local.get 4
                                      i32.load offset=24
                                      f32.convert_i32_s
                                      f32.eq
                                      br_if 1 (;@16;)
                                      drop
                                    end
                                    local.get 3
                                    i32.const 336
                                    i32.add
                                  end
                                  local.set 6
                                  local.get 4
                                  i32.const -1
                                  i32.atomic.rmw.add offset=4
                                  i32.const 1
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 4
                                    local.get 4
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 0)
                                  end
                                  local.get 1
                                  i32.load
                                  local.get 0
                                  i32.load offset=8
                                  local.tee 5
                                  if  ;; label = @16
                                    local.get 5
                                    i32.const 1
                                    i32.atomic.rmw.add offset=4
                                    drop
                                  end
                                  local.get 3
                                  local.get 0
                                  i64.load offset=28 align=4
                                  i64.store offset=208
                                  local.get 3
                                  local.get 0
                                  v128.load offset=12 align=4
                                  v128.store offset=192 align=8
                                  local.get 3
                                  local.get 3
                                  v128.load offset=200 align=8
                                  v128.store offset=128 align=8
                                  local.get 3
                                  local.get 16
                                  i64.store offset=112
                                  local.get 3
                                  local.get 16
                                  i64.store offset=512
                                  local.get 3
                                  local.get 3
                                  i64.load offset=192
                                  i64.store offset=120
                                  i32.const 0
                                  local.set 4
                                  local.get 5
                                  local.get 3
                                  i32.const 120
                                  i32.add
                                  local.get 3
                                  i32.const 112
                                  i32.add
                                  i32.const 908636
                                  local.get 6
                                  i32.const 0
                                  call $fn_6224
                                  local.set 6
                                  block  ;; label = @16
                                    local.get 5
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 5
                                    i32.const -1
                                    i32.atomic.rmw.add offset=4
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 5
                                    local.get 5
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 0)
                                  end
                                  local.get 6
                                  i32.eqz
                                  br_if 7 (;@8;)
                                  local.get 3
                                  i64.const 69784829952
                                  i64.store offset=544
                                  local.get 3
                                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=528
                                  local.get 3
                                  v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                  v128.store offset=512
                                  local.get 3
                                  i32.const 192
                                  i32.add
                                  local.tee 5
                                  local.get 2
                                  local.get 3
                                  i32.const 512
                                  i32.add
                                  call $fn_1736
                                  local.get 3
                                  i32.load8_u offset=232
                                  i32.const 1
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 5
                                    local.get 6
                                    call $fn_675
                                    local.set 4
                                    local.get 0
                                    i32.load8_u offset=60
                                    br_if 8 (;@8;)
                                    local.get 0
                                    i32.load offset=8
                                    local.tee 2
                                    if  ;; label = @17
                                      local.get 2
                                      i32.const 1
                                      i32.atomic.rmw.add offset=4
                                      drop
                                    end
                                    local.get 2
                                    i32.load offset=8
                                    local.set 6
                                    local.get 0
                                    i32.load offset=8
                                    local.tee 5
                                    if  ;; label = @17
                                      local.get 5
                                      i32.const 1
                                      i32.atomic.rmw.add offset=4
                                      drop
                                    end
                                    local.get 4
                                    local.get 6
                                    local.get 5
                                    i32.load offset=16
                                    local.get 1
                                    i32.load offset=4
                                    i32.load
                                    i32.const 2
                                    call $fn_1275
                                    local.set 4
                                    local.get 5
                                    i32.const -1
                                    i32.atomic.rmw.add offset=4
                                    i32.const 1
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 5
                                      local.get 5
                                      i32.load
                                      i32.load offset=8
                                      call_indirect (type 0)
                                    end
                                    local.get 2
                                    i32.const -1
                                    i32.atomic.rmw.add offset=4
                                    i32.const 1
                                    i32.eq
                                    if  ;; label = @17
                                      local.get 2
                                      local.get 2
                                      i32.load
                                      i32.load offset=8
                                      call_indirect (type 0)
                                    end
                                    local.get 0
                                    i32.load offset=8
                                    local.tee 0
                                    if  ;; label = @17
                                      local.get 0
                                      i32.const 1
                                      i32.atomic.rmw.add offset=4
                                      drop
                                    end
                                    local.get 0
                                    i32.load offset=12
                                    local.tee 2
                                    i32.const 30
                                    i32.ge_u
                                    if  ;; label = @17
                                      unreachable
                                    end
                                    i32.const 9437186
                                    local.get 2
                                    i32.shr_u
                                    i32.const 1
                                    i32.and
                                    if  ;; label = @17
                                      local.get 1
                                      i32.load offset=12
                                      local.get 0
                                      i32.const -1
                                      i32.atomic.rmw.add offset=4
                                      i32.const 1
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 0
                                        i32.load
                                        i32.load offset=8
                                        call_indirect (type 0)
                                      end
                                      i32.const 1
                                      i32.eq
                                      br_if 9 (;@8;)
                                      local.get 4
                                      i32.const 0
                                      i32.const 6
                                      i32.const 0
                                      call $fn_766
                                      local.set 4
                                      br 9 (;@8;)
                                    end
                                    local.get 0
                                    i32.const -1
                                    i32.atomic.rmw.add offset=4
                                    i32.const 1
                                    i32.ne
                                    br_if 8 (;@8;)
                                    local.get 0
                                    local.get 0
                                    i32.load
                                    i32.load offset=8
                                    call_indirect (type 0)
                                    br 8 (;@8;)
                                  end
                                  local.get 6
                                  local.get 6
                                  i32.load
                                  i32.load offset=4
                                  call_indirect (type 0)
                                  br 7 (;@8;)
                                end
                                local.get 0
                                i32.load offset=48
                                local.tee 5
                                if  ;; label = @15
                                  local.get 5
                                  i32.const 1
                                  i32.atomic.rmw.add offset=4
                                  drop
                                end
                                local.get 3
                                i32.const 192
                                i32.add
                                local.tee 4
                                local.get 2
                                local.get 0
                                i32.const 8
                                i32.add
                                call $fn_5186
                                local.get 5
                                local.get 1
                                local.get 4
                                call $fn_879
                                local.set 4
                                local.get 5
                                i32.eqz
                                br_if 6 (;@8;)
                                local.get 5
                                i32.const -1
                                i32.atomic.rmw.add offset=4
                                i32.const 1
                                i32.ne
                                br_if 6 (;@8;)
                                local.get 5
                                local.get 5
                                i32.load
                                i32.load offset=8
                                call_indirect (type 0)
                                br 6 (;@8;)
                              end
                              local.get 0
                              call $fn_5179
                              local.set 5
                              global.get 0
                              i32.const 48
                              i32.sub
                              local.tee 6
                              global.set 0
                              local.get 6
                              i32.const 28
                              i32.add
                              local.tee 7
                              local.tee 4
                              i64.const 8589934593
                              i64.store offset=4 align=4
                              local.get 4
                              i32.const 0
                              i32.store
                              local.get 4
                              i64.const 4294967552
                              i64.store offset=12 align=4
                              local.get 7
                              i32.load offset=4
                              local.tee 8
                              i32.const 30
                              i32.ge_u
                              if  ;; label = @14
                                unreachable
                              end
                              local.get 5
                              i32.const 4388
                              i32.add
                              local.tee 4
                              local.get 7
                              local.get 5
                              i32.const 4
                              i32.add
                              local.get 6
                              i64.load32_s offset=40
                              local.get 8
                              i32.const 2
                              i32.shl
                              i32.const 129996
                              i32.add
                              i64.load32_s
                              i64.mul
                              local.tee 16
                              i32.wrap_i64
                              i32.const 0
                              local.get 16
                              i64.const 2147483648
                              i64.lt_u
                              select
                              i32.const 0
                              i32.const 0
                              call $fn_714
                              drop
                              local.get 4
                              i32.load
                              local.tee 8
                              if  ;; label = @14
                                local.get 8
                                i32.const 2
                                i32.store8 offset=85
                              end
                              local.get 6
                              i32.const 8
                              i32.add
                              local.tee 8
                              i32.const 256
                              i32.const 4
                              i32.const 4
                              i32.const 2
                              call $via_image_encode_to_bytes_560
                              local.get 7
                              local.get 8
                              call $fn_390
                              local.get 6
                              local.get 6
                              i64.load offset=20 align=4
                              i64.store offset=40 align=4
                              local.get 8
                              call $fn_211
                              drop
                              local.get 7
                              i32.load offset=4
                              local.tee 9
                              i32.const 30
                              i32.ge_u
                              if  ;; label = @14
                                unreachable
                              end
                              local.get 5
                              i32.const 4420
                              i32.add
                              local.tee 8
                              local.get 7
                              local.get 5
                              i32.const 260
                              i32.add
                              local.get 6
                              i64.load32_s offset=40
                              local.get 9
                              i32.const 2
                              i32.shl
                              i32.const 129996
                              i32.add
                              i64.load32_s
                              i64.mul
                              local.tee 16
                              i32.wrap_i64
                              i32.const 0
                              local.get 16
                              i64.const 2147483648
                              i64.lt_u
                              select
                              i32.const 0
                              i32.const 0
                              call $fn_714
                              drop
                              local.get 8
                              i32.load
                              local.tee 8
                              if  ;; label = @14
                                local.get 8
                                i32.const 2
                                i32.store8 offset=85
                              end
                              local.get 7
                              call $fn_211
                              drop
                              local.get 6
                              i32.const 48
                              i32.add
                              global.set 0
                              local.get 1
                              i32.load
                              i32.load offset=4
                              local.set 7
                              local.get 3
                              i32.const 192
                              i32.add
                              local.get 3
                              i32.const 336
                              i32.add
                              local.get 4
                              call $fn_320
                              local.tee 8
                              call $fn_320
                              local.tee 1
                              i32.const 0
                              i32.store offset=32
                              local.get 3
                              i32.const 52
                              i32.store offset=440
                              local.get 3
                              i32.const 26884
                              i32.store offset=436
                              local.get 3
                              local.get 3
                              i64.load offset=436 align=4
                              i64.store offset=152
                              local.get 3
                              i32.const 512
                              i32.add
                              local.get 7
                              local.get 1
                              i32.const 0
                              call $fn_1591
                              local.get 3
                              local.get 3
                              i32.load16_u offset=520
                              i32.store16 offset=456
                              local.get 3
                              local.get 3
                              i32.load offset=516
                              i32.store offset=452
                              local.get 3
                              i32.load offset=512
                              local.set 6
                              local.get 3
                              i32.const 0
                              i32.store offset=512
                              local.get 1
                              i32.load offset=32
                              local.tee 9
                              if  ;; label = @14
                                local.get 9
                                i32.const 0
                                call $via_image_make_copy_with_default_mipmaps_287
                              end
                              local.get 1
                              call $fn_246
                              local.get 8
                              call $fn_246
                              local.get 3
                              i32.const 192
                              i32.add
                              local.get 3
                              i32.const 384
                              i32.add
                              local.get 5
                              i32.const 4420
                              i32.add
                              local.tee 9
                              call $fn_320
                              local.tee 10
                              call $fn_320
                              local.tee 8
                              i32.const 0
                              i32.store offset=32
                              local.get 3
                              i32.const 45
                              i32.store offset=472
                              local.get 3
                              i32.const 26976
                              i32.store offset=468
                              local.get 3
                              local.get 3
                              i64.load offset=468 align=4
                              i64.store offset=144
                              local.get 3
                              i32.const 512
                              i32.add
                              local.get 7
                              local.get 8
                              i32.const 0
                              call $fn_1591
                              local.get 3
                              local.get 3
                              i32.load16_u offset=520
                              i32.store16 offset=332
                              local.get 3
                              local.get 3
                              i32.load offset=516
                              i32.store offset=328
                              local.get 3
                              i32.load offset=512
                              local.set 1
                              local.get 3
                              i32.const 0
                              i32.store offset=512
                              local.get 8
                              i32.load offset=32
                              local.tee 11
                              if  ;; label = @14
                                local.get 11
                                i32.const 0
                                call $via_image_make_copy_with_default_mipmaps_287
                              end
                              local.get 8
                              call $fn_246
                              local.get 10
                              call $fn_246
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 6
                                    if  ;; label = @17
                                      local.get 1
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 0
                                      i32.load8_u offset=36
                                      local.set 8
                                      local.get 0
                                      i32.load offset=20
                                      local.set 9
                                      local.get 0
                                      i32.load offset=8
                                      local.set 10
                                      local.get 3
                                      local.get 3
                                      i32.load16_u offset=456
                                      i32.store16 offset=504
                                      local.get 3
                                      local.get 3
                                      i32.load16_u offset=332
                                      i32.store16 offset=488
                                      local.get 3
                                      local.get 6
                                      i32.store offset=496
                                      local.get 3
                                      local.get 3
                                      i32.load offset=452
                                      i32.store offset=500
                                      local.get 3
                                      local.get 1
                                      i32.store offset=480
                                      local.get 3
                                      local.get 3
                                      i32.load offset=328
                                      i32.store offset=484
                                      local.get 7
                                      i32.load offset=8
                                      i32.load offset=120
                                      local.set 4
                                      global.get 0
                                      i32.const 96
                                      i32.sub
                                      local.tee 1
                                      global.set 0
                                      local.get 3
                                      i32.load offset=496
                                      local.set 0
                                      local.get 3
                                      i32.const 0
                                      i32.store offset=496
                                      local.get 1
                                      local.get 0
                                      i32.store offset=68
                                      local.get 1
                                      local.get 3
                                      i32.load16_u offset=504
                                      i32.store16 offset=76
                                      local.get 1
                                      local.get 3
                                      i32.load offset=500
                                      i32.store offset=72
                                      local.get 1
                                      i32.const 874024
                                      v128.load align=4
                                      v128.store offset=40 align=8
                                      local.get 1
                                      i32.const 68
                                      i32.add
                                      i32.const 2
                                      i32.const 908636
                                      local.get 1
                                      i32.const 40
                                      i32.add
                                      local.get 4
                                      i32.const 874240
                                      call $fn_1074
                                      local.set 6
                                      block  ;; label = @18
                                        local.get 1
                                        i32.load offset=68
                                        local.tee 0
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 0
                                        local.get 0
                                        i32.load
                                        i32.load offset=4
                                        call_indirect (type 0)
                                      end
                                      local.get 3
                                      i32.load offset=480
                                      local.set 0
                                      local.get 3
                                      i32.const 0
                                      i32.store offset=480
                                      local.get 1
                                      local.get 0
                                      i32.store offset=56
                                      local.get 1
                                      i32.const -64
                                      i32.sub
                                      local.get 3
                                      i32.load16_u offset=488
                                      i32.store16
                                      local.get 1
                                      local.get 3
                                      i32.load offset=484
                                      i32.store offset=60
                                      local.get 1
                                      i32.const 874024
                                      v128.load align=4
                                      v128.store offset=24 align=8
                                      local.get 1
                                      i32.const 56
                                      i32.add
                                      i32.const 2
                                      i32.const 908636
                                      local.get 1
                                      i32.const 24
                                      i32.add
                                      local.get 4
                                      i32.const 874240
                                      call $fn_1074
                                      local.set 4
                                      block  ;; label = @18
                                        local.get 1
                                        i32.load offset=56
                                        local.tee 0
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 0
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 0
                                        local.get 0
                                        i32.load
                                        i32.load offset=4
                                        call_indirect (type 0)
                                      end
                                      i32.const 60
                                      call $fn_357
                                      local.tee 0
                                      local.get 0
                                      i32.const 8
                                      i32.add
                                      i32.store offset=16
                                      local.get 0
                                      i32.const 39
                                      i32.store offset=4
                                      local.get 0
                                      i64.const 0
                                      i64.store offset=28 align=4
                                      local.get 0
                                      i64.const 17179869184
                                      i64.store offset=20 align=4
                                      local.get 0
                                      i64.const 0
                                      i64.store offset=33 align=1
                                      local.get 0
                                      local.get 5
                                      i32.store offset=56
                                      local.get 0
                                      local.get 8
                                      i32.store8 offset=52
                                      local.get 0
                                      local.get 9
                                      i32.store offset=48
                                      local.get 0
                                      local.get 10
                                      i32.store offset=44
                                      local.get 0
                                      i32.const 1848260
                                      i32.store
                                      local.get 1
                                      i32.const 0
                                      i32.store8 offset=92
                                      local.get 1
                                      i32.const 4
                                      i32.store offset=88
                                      local.get 1
                                      local.get 1
                                      i64.load offset=88 align=4
                                      i64.store offset=16
                                      local.get 0
                                      local.get 6
                                      local.get 1
                                      i32.const 16
                                      i32.add
                                      call $fn_465
                                      local.get 1
                                      i32.const 0
                                      i32.store8 offset=84
                                      local.get 1
                                      i32.const 4
                                      i32.store offset=80
                                      local.get 1
                                      local.get 1
                                      i64.load offset=80 align=4
                                      i64.store offset=8
                                      local.get 0
                                      local.get 4
                                      local.get 1
                                      i32.const 8
                                      i32.add
                                      call $fn_465
                                      local.get 0
                                      local.get 0
                                      i32.load offset=32
                                      i32.const 16
                                      i32.or
                                      i32.store offset=32
                                      local.get 1
                                      i32.const 96
                                      i32.add
                                      global.set 0
                                      block  ;; label = @18
                                        local.get 3
                                        i32.load offset=480
                                        local.tee 1
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 1
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 1
                                        local.get 1
                                        i32.load
                                        i32.load offset=4
                                        call_indirect (type 0)
                                      end
                                      block  ;; label = @18
                                        local.get 3
                                        i32.load offset=496
                                        local.tee 1
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 1
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 1
                                        local.get 1
                                        i32.load
                                        i32.load offset=4
                                        call_indirect (type 0)
                                      end
                                      i32.const 0
                                      local.set 4
                                      local.get 0
                                      i32.eqz
                                      br_if 9 (;@8;)
                                      local.get 3
                                      i64.const 69784829952
                                      i64.store offset=544
                                      local.get 3
                                      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                      v128.store offset=528
                                      local.get 3
                                      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                      v128.store offset=512
                                      local.get 3
                                      i32.const 192
                                      i32.add
                                      local.tee 1
                                      local.get 2
                                      local.get 3
                                      i32.const 512
                                      i32.add
                                      call $fn_1736
                                      local.get 3
                                      i32.load8_u offset=232
                                      i32.const 1
                                      i32.ne
                                      br_if 3 (;@14;)
                                      local.get 1
                                      local.get 0
                                      call $fn_675
                                      local.set 4
                                      br 9 (;@8;)
                                    end
                                    local.get 1
                                    i32.eqz
                                    br_if 1 (;@15;)
                                    local.get 1
                                    i32.const -1
                                    i32.atomic.rmw.add offset=4
                                    i32.const 1
                                    i32.ne
                                    br_if 1 (;@15;)
                                    local.get 1
                                    local.get 1
                                    i32.load
                                    i32.load offset=4
                                    call_indirect (type 0)
                                    br 1 (;@15;)
                                  end
                                  local.get 6
                                  i32.const -1
                                  i32.atomic.rmw.add offset=4
                                  i32.const 1
                                  i32.ne
                                  br_if 0 (;@15;)
                                  local.get 6
                                  local.get 6
                                  i32.load
                                  i32.load offset=4
                                  call_indirect (type 0)
                                end
                                local.get 9
                                call $fn_246
                                local.get 4
                                call $fn_246
                                local.get 5
                                call $free
                                i32.const 0
                                local.set 4
                                br 6 (;@8;)
                              end
                              local.get 0
                              local.get 0
                              i32.load
                              i32.load offset=4
                              call_indirect (type 0)
                              br 5 (;@8;)
                            end
                            local.get 1
                            i32.load
                            i32.load offset=4
                            local.set 6
                            i32.const 4
                            local.set 5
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
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            block  ;; label = @37
                                                                              block  ;; label = @38
                                                                                local.get 1
                                                                                i32.load offset=4
                                                                                i32.load offset=8
                                                                                local.tee 4
                                                                                br_table 25 (;@13;) 24 (;@14;) 24 (;@14;) 25 (;@13;) 23 (;@15;) 0 (;@38;) 1 (;@37;) 2 (;@36;) 3 (;@35;) 4 (;@34;) 5 (;@33;) 6 (;@32;) 7 (;@31;) 8 (;@30;) 9 (;@29;) 10 (;@28;) 25 (;@13;) 11 (;@27;) 12 (;@26;) 14 (;@24;) 13 (;@25;) 15 (;@23;) 16 (;@22;) 17 (;@21;) 19 (;@19;) 18 (;@20;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 20 (;@18;) 21 (;@17;) 22 (;@16;) 25 (;@13;) 25 (;@13;) 25 (;@13;) 28 (;@10;)
                                                                              end
                                                                              i32.const 4
                                                                              local.set 4
                                                                              br 23 (;@14;)
                                                                            end
                                                                            i32.const 27
                                                                            local.set 4
                                                                            br 22 (;@14;)
                                                                          end
                                                                          i32.const 5
                                                                          local.set 4
                                                                          br 21 (;@14;)
                                                                        end
                                                                        i32.const 19
                                                                        local.set 4
                                                                        br 20 (;@14;)
                                                                      end
                                                                      i32.const 6
                                                                      local.set 4
                                                                      br 19 (;@14;)
                                                                    end
                                                                    i32.const 29
                                                                    local.set 4
                                                                    br 18 (;@14;)
                                                                  end
                                                                  i32.const 7
                                                                  local.set 4
                                                                  br 17 (;@14;)
                                                                end
                                                                i32.const 8
                                                                local.set 4
                                                                br 16 (;@14;)
                                                              end
                                                              i32.const 9
                                                              local.set 4
                                                              br 15 (;@14;)
                                                            end
                                                            i32.const 13
                                                            local.set 4
                                                            br 14 (;@14;)
                                                          end
                                                          i32.const 14
                                                          local.set 4
                                                          br 13 (;@14;)
                                                        end
                                                        i32.const 20
                                                        local.set 4
                                                        br 12 (;@14;)
                                                      end
                                                      i32.const 16
                                                      local.set 4
                                                      br 11 (;@14;)
                                                    end
                                                    i32.const 15
                                                    local.set 4
                                                    br 10 (;@14;)
                                                  end
                                                  i32.const 17
                                                  local.set 4
                                                  br 9 (;@14;)
                                                end
                                                i32.const 18
                                                local.set 4
                                                br 8 (;@14;)
                                              end
                                              i32.const 23
                                              local.set 4
                                              br 7 (;@14;)
                                            end
                                            i32.const 25
                                            local.set 4
                                            br 6 (;@14;)
                                          end
                                          i32.const 26
                                          local.set 4
                                          br 5 (;@14;)
                                        end
                                        i32.const 22
                                        local.set 4
                                        br 4 (;@14;)
                                      end
                                      i32.const 28
                                      local.set 4
                                      br 3 (;@14;)
                                    end
                                    i32.const 24
                                    local.set 4
                                    br 2 (;@14;)
                                  end
                                  i32.const 21
                                  local.set 4
                                  br 1 (;@14;)
                                end
                                i32.const 3
                                local.set 4
                              end
                              local.get 4
                              local.set 5
                            end
                            local.get 3
                            i32.const 328
                            i32.add
                            call $fn_414
                            block  ;; label = @13
                              local.get 1
                              i32.load offset=4
                              i32.load
                              local.tee 4
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 4
                              if  ;; label = @14
                                local.get 4
                                i32.const 1
                                i32.atomic.rmw.add
                                drop
                              end
                              local.get 3
                              i32.load offset=328
                              local.set 7
                              local.get 3
                              local.get 4
                              i32.store offset=328
                              local.get 7
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 7
                              i32.const -1
                              i32.atomic.rmw.add
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 7
                              call $free
                            end
                            local.get 3
                            local.get 0
                            v128.load offset=12 align=4
                            v128.store offset=336 align=8
                            local.get 3
                            i64.const 69784829952
                            i64.store offset=544
                            local.get 3
                            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                            v128.store offset=528
                            local.get 3
                            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                            v128.store offset=512
                            local.get 3
                            i32.const 512
                            i32.add
                            local.tee 4
                            local.get 2
                            local.get 2
                            i32.const 40
                            i32.add
                            call $fn_406
                            local.get 3
                            i32.const 192
                            i32.add
                            local.get 3
                            i32.const 336
                            i32.add
                            local.get 4
                            local.get 5
                            local.get 3
                            i32.load offset=328
                            local.get 6
                            i32.load offset=8
                            i32.load offset=120
                            i32.load offset=52
                            local.get 1
                            i32.load offset=8
                            call $fn_5183
                            i32.const 0
                            local.set 4
                            block  ;; label = @13
                              local.get 3
                              i32.load8_u offset=192
                              i32.const 1
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 3
                              i32.const 244
                              i32.add
                              local.set 8
                              block  ;; label = @14
                                local.get 3
                                i32.load offset=248
                                local.tee 4
                                i32.const 26
                                i32.le_u
                                i32.const 0
                                i32.const 1
                                local.get 4
                                i32.shl
                                i32.const 131088384
                                i32.and
                                select
                                i32.eqz
                                if  ;; label = @15
                                  local.get 6
                                  local.get 4
                                  call $fn_3927
                                  i32.const 0
                                  i32.gt_s
                                  br_if 1 (;@14;)
                                end
                                local.get 3
                                i64.load offset=256 align=4
                                local.set 16
                                local.get 3
                                i32.const 336
                                i32.add
                                local.tee 7
                                local.get 8
                                i32.const 4
                                call $fn_824
                                local.get 7
                                i32.load
                                local.set 9
                                local.get 7
                                i32.const 0
                                i32.store
                                local.get 3
                                i32.const 512
                                i32.add
                                local.tee 4
                                local.get 9
                                i32.store
                                local.get 4
                                local.get 7
                                i64.load offset=4 align=4
                                i64.store offset=4 align=4
                                local.get 4
                                local.get 16
                                i64.store offset=12 align=4
                                local.get 7
                                call $fn_211
                                drop
                                local.get 8
                                local.get 4
                                call $fn_390
                                local.get 3
                                local.get 4
                                i64.load offset=12 align=4
                                i64.store offset=256 align=4
                                local.get 4
                                call $fn_211
                                drop
                              end
                              block  ;; label = @14
                                i32.const 1870544
                                i32.atomic.load8_u
                                i32.const 1
                                i32.and
                                br_if 0 (;@14;)
                                i32.const 1870544
                                call $fn_215
                                i32.eqz
                                br_if 0 (;@14;)
                                i32.const 1870540
                                call $fn_514
                                i32.store16
                                i32.const 1870544
                                i32.const 257
                                i32.store16 align=1
                              end
                              local.get 3
                              i64.const 0
                              i64.store offset=548 align=4
                              local.get 3
                              i64.const 0
                              i64.store offset=516 align=4
                              local.get 3
                              local.get 3
                              i32.const 516
                              i32.add
                              local.tee 7
                              i32.store offset=512
                              local.get 3
                              i32.load offset=328
                              local.tee 4
                              i32.load offset=4
                              local.set 9
                              local.get 4
                              i32.load offset=8
                              local.set 10
                              local.get 0
                              i32.load offset=8
                              local.tee 4
                              if  ;; label = @14
                                local.get 4
                                i32.const 1
                                i32.atomic.rmw.add offset=4
                                drop
                              end
                              local.get 4
                              i32.load offset=8
                              local.set 11
                              local.get 3
                              local.get 0
                              v128.load offset=12 align=4
                              v128.store offset=496 align=8
                              local.get 3
                              local.get 3
                              v128.load offset=264 align=4
                              v128.store offset=480 align=8
                              local.get 3
                              i64.load offset=196 align=4
                              local.set 16
                              local.get 4
                              i32.const -1
                              i32.atomic.rmw.add offset=4
                              i32.const 1
                              i32.eq
                              if  ;; label = @14
                                local.get 4
                                local.get 4
                                i32.load
                                i32.load offset=8
                                call_indirect (type 0)
                              end
                              i32.const 1870540
                              i32.load16_u
                              local.set 12
                              local.get 3
                              i32.load offset=512
                              local.tee 4
                              local.get 7
                              i32.ne
                              if  ;; label = @14
                                local.get 4
                                call $free_if_nonzero_208
                              end
                              local.get 3
                              i32.const 16
                              i32.const 4
                              call $fn_277
                              local.tee 4
                              i32.store offset=512
                              local.get 4
                              local.get 12
                              i32.const 917504
                              i32.or
                              i32.store offset=4
                              local.get 3
                              i32.const 62368
                              i32.store offset=552
                              local.get 4
                              local.get 11
                              i32.store offset=20
                              local.get 4
                              local.get 5
                              i32.store offset=16
                              local.get 4
                              local.get 9
                              i32.store offset=12
                              local.get 4
                              local.get 10
                              i32.store offset=8
                              local.get 3
                              v128.load offset=496 align=8
                              local.set 17
                              local.get 4
                              local.get 16
                              i64.store offset=40 align=4
                              local.get 4
                              local.get 17
                              v128.store offset=24 align=4
                              local.get 4
                              local.get 3
                              v128.load offset=480 align=8
                              v128.store offset=48 align=4
                              local.get 3
                              i32.load offset=512
                              local.tee 4
                              local.get 4
                              i32.const 4
                              i32.add
                              local.get 4
                              i32.load16_u offset=6
                              i32.const 2
                              i32.shl
                              i32.const 4
                              i32.add
                              i32.const 0
                              call $fn_250
                              i32.store
                              local.get 6
                              i32.load offset=32
                              local.set 5
                              local.get 3
                              i32.const 12816
                              i32.store16 offset=476
                              local.get 3
                              i64.const 0
                              i64.store offset=468 align=4
                              local.get 3
                              i32.const 384
                              i32.add
                              local.get 5
                              local.get 3
                              i32.const 512
                              i32.add
                              call $fn_1831
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      local.get 3
                                      i32.load offset=384
                                      local.tee 4
                                      if  ;; label = @18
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
                                        local.set 1
                                        local.get 3
                                        i32.const 12816
                                        i32.store16 offset=476
                                        local.get 3
                                        i32.const 0
                                        i32.store offset=472
                                        local.get 3
                                        local.get 1
                                        local.get 4
                                        i32.add
                                        i32.store offset=468
                                        br 1 (;@17;)
                                      end
                                      local.get 3
                                      i32.const 464
                                      i32.add
                                      local.tee 4
                                      local.get 6
                                      i32.const 1
                                      local.get 8
                                      i32.const 0
                                      i32.const 0
                                      local.get 3
                                      i32.const 264
                                      i32.add
                                      i32.const 0
                                      local.get 1
                                      i32.load
                                      i32.load offset=8
                                      i32.load8_u offset=171
                                      call $fn_1413
                                      block  ;; label = @18
                                        local.get 0
                                        i32.load offset=8
                                        local.tee 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 3
                                          i32.const 436
                                          i32.add
                                          local.get 3
                                          i32.const 192
                                          i32.add
                                          local.get 4
                                          i32.const 0
                                          call $fn_5182
                                          br 1 (;@18;)
                                        end
                                        local.get 1
                                        i32.const 1
                                        i32.atomic.rmw.add offset=4
                                        drop
                                        local.get 3
                                        i32.const 436
                                        i32.add
                                        local.get 3
                                        i32.const 192
                                        i32.add
                                        local.get 3
                                        i32.const 464
                                        i32.add
                                        local.get 1
                                        call $fn_5182
                                        local.get 1
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 1
                                        local.get 1
                                        i32.load
                                        i32.load offset=8
                                        call_indirect (type 0)
                                      end
                                      block  ;; label = @18
                                        local.get 3
                                        i32.load offset=464
                                        local.tee 1
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 1
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 1
                                        local.get 1
                                        i32.load
                                        i32.load offset=8
                                        call_indirect (type 0)
                                      end
                                      local.get 3
                                      i32.load offset=436
                                      local.tee 1
                                      i32.eqz
                                      br_if 1 (;@16;)
                                      local.get 1
                                      i32.const 1
                                      i32.atomic.rmw.add offset=4
                                      drop
                                      local.get 3
                                      i32.const 336
                                      i32.add
                                      local.get 6
                                      local.get 1
                                      i32.const 0
                                      i32.const 0
                                      call $fn_935
                                      local.get 1
                                      i32.const -1
                                      i32.atomic.rmw.add offset=4
                                      i32.const 1
                                      i32.eq
                                      if  ;; label = @18
                                        local.get 1
                                        local.get 1
                                        i32.load
                                        i32.load offset=8
                                        call_indirect (type 0)
                                      end
                                      local.get 3
                                      i32.load offset=336
                                      local.set 4
                                      local.get 3
                                      i32.const 0
                                      i32.store offset=336
                                      local.get 3
                                      i32.load offset=468
                                      local.set 1
                                      local.get 3
                                      local.get 4
                                      i32.store offset=468
                                      block  ;; label = @18
                                        local.get 1
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 1
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 1
                                        local.get 1
                                        i32.load
                                        i32.load offset=4
                                        call_indirect (type 0)
                                      end
                                      local.get 3
                                      local.get 3
                                      i32.load offset=340
                                      i32.store offset=472
                                      local.get 3
                                      local.get 3
                                      i32.load16_u offset=344
                                      i32.store16 offset=476
                                      local.get 5
                                      local.get 3
                                      i32.const 512
                                      i32.add
                                      local.get 3
                                      i32.load offset=468
                                      local.tee 1
                                      if (result i32)  ;; label = @18
                                        local.get 1
                                        local.get 1
                                        i32.load
                                        i32.load offset=12
                                        call_indirect (type 1)
                                      else
                                        i32.const 0
                                      end
                                      call $fn_1262
                                      block  ;; label = @18
                                        local.get 3
                                        i32.load offset=336
                                        local.tee 1
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        local.get 1
                                        i32.const -1
                                        i32.atomic.rmw.add offset=4
                                        i32.const 1
                                        i32.ne
                                        br_if 0 (;@18;)
                                        local.get 1
                                        local.get 1
                                        i32.load
                                        i32.load offset=4
                                        call_indirect (type 0)
                                      end
                                      local.get 3
                                      i32.load offset=436
                                      local.tee 1
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 1
                                      i32.const -1
                                      i32.atomic.rmw.add offset=4
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 1
                                      i32.load
                                      i32.load offset=8
                                      call_indirect (type 0)
                                    end
                                    block  ;; label = @17
                                      local.get 3
                                      i32.load offset=384
                                      local.tee 1
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 1
                                      i32.load
                                      i32.const 12
                                      i32.sub
                                      i32.load
                                      i32.add
                                      local.tee 1
                                      i32.const 4
                                      i32.add
                                      i32.const -1
                                      i32.atomic.rmw.add
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 1
                                      i32.load
                                      i32.load offset=4
                                      call_indirect (type 0)
                                    end
                                    local.get 0
                                    i32.load offset=28
                                    local.set 1
                                    local.get 0
                                    i32.load offset=32
                                    local.set 4
                                    local.get 0
                                    i32.load offset=36
                                    local.set 0
                                    local.get 3
                                    local.get 3
                                    i32.load offset=468
                                    i32.store offset=452
                                    local.get 3
                                    i32.const 0
                                    i32.store offset=468
                                    local.get 3
                                    local.get 3
                                    i32.load16_u offset=476
                                    i32.store16 offset=460
                                    local.get 3
                                    local.get 3
                                    i32.load offset=472
                                    i32.store offset=456
                                    local.get 3
                                    i64.const 4294967296
                                    i64.store offset=444 align=4
                                    local.get 3
                                    local.get 0
                                    i32.store offset=440
                                    local.get 3
                                    local.get 4
                                    i32.store8 offset=437
                                    local.get 3
                                    local.get 1
                                    i32.store8 offset=436
                                    local.get 6
                                    i32.load offset=8
                                    i32.load offset=120
                                    local.set 0
                                    local.get 3
                                    local.get 3
                                    v128.load offset=436 align=4
                                    v128.store offset=160 align=8
                                    local.get 3
                                    i32.const 452
                                    i32.add
                                    i32.const 2
                                    i32.const 908636
                                    local.get 3
                                    i32.const 160
                                    i32.add
                                    local.get 0
                                    i32.const 874240
                                    call $fn_1074
                                    local.set 0
                                    block  ;; label = @17
                                      local.get 3
                                      i32.load offset=452
                                      local.tee 1
                                      i32.eqz
                                      br_if 0 (;@17;)
                                      local.get 1
                                      i32.const -1
                                      i32.atomic.rmw.add offset=4
                                      i32.const 1
                                      i32.ne
                                      br_if 0 (;@17;)
                                      local.get 1
                                      local.get 1
                                      i32.load
                                      i32.load offset=4
                                      call_indirect (type 0)
                                    end
                                    local.get 3
                                    i64.const 69784829952
                                    i64.store offset=416
                                    local.get 3
                                    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                    v128.store offset=400
                                    local.get 3
                                    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                                    v128.store offset=384
                                    local.get 3
                                    i32.const 384
                                    i32.add
                                    local.tee 1
                                    local.get 3
                                    f32.load offset=196
                                    local.get 3
                                    f32.load offset=200
                                    call $fn_462
                                    local.get 3
                                    i32.const 336
                                    i32.add
                                    local.tee 4
                                    local.get 2
                                    local.get 1
                                    call $fn_1736
                                    local.get 3
                                    i32.load8_u offset=376
                                    i32.eqz
                                    br_if 1 (;@15;)
                                    local.get 4
                                    local.get 0
                                    call $fn_675
                                    local.set 4
                                    br 2 (;@14;)
                                  end
                                  block  ;; label = @16
                                    local.get 3
                                    i32.load offset=384
                                    local.tee 0
                                    i32.eqz
                                    br_if 0 (;@16;)
                                    local.get 0
                                    local.get 0
                                    i32.load
                                    i32.const 12
                                    i32.sub
                                    i32.load
                                    i32.add
                                    local.tee 0
                                    i32.const 4
                                    i32.add
                                    i32.const -1
                                    i32.atomic.rmw.add
                                    i32.const 1
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 0
                                    local.get 0
                                    i32.load
                                    i32.load offset=4
                                    call_indirect (type 0)
                                  end
                                  i32.const 0
                                  local.set 4
                                  br 1 (;@14;)
                                end
                                i32.const 0
                                local.set 4
                                local.get 0
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 0
                                local.get 0
                                i32.load
                                i32.load offset=4
                                call_indirect (type 0)
                              end
                              block  ;; label = @14
                                local.get 3
                                i32.load offset=468
                                local.tee 0
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 0
                                i32.const -1
                                i32.atomic.rmw.add offset=4
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 0
                                local.get 0
                                i32.load
                                i32.load offset=4
                                call_indirect (type 0)
                              end
                              block  ;; label = @14
                                local.get 3
                                i32.load offset=548
                                local.tee 0
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 0
                                i32.const -1
                                i32.atomic.rmw.add
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 0
                                i32.load offset=4
                                local.tee 1
                                if  ;; label = @15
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
                              i32.load offset=512
                              local.tee 0
                              local.get 7
                              i32.eq
                              br_if 0 (;@13;)
                              local.get 0
                              call $free_if_nonzero_208
                            end
                            local.get 3
                            i32.const 244
                            i32.add
                            call $fn_211
                            drop
                            local.get 3
                            i32.load offset=328
                            local.tee 0
                            i32.eqz
                            br_if 4 (;@8;)
                            local.get 0
                            i32.const -1
                            i32.atomic.rmw.add
                            i32.const 1
                            i32.ne
                            br_if 4 (;@8;)
                            local.get 0
                            call $free
                            br 4 (;@8;)
                          end
                          local.get 1
                          i32.load
                          i32.load offset=4
                          i32.load offset=8
                          i32.load offset=120
                          local.set 5
                          local.get 0
                          local.get 0
                          i32.load
                          i32.load offset=52
                          call_indirect (type 1)
                          i32.load offset=20
                          i32.load offset=4
                          i32.load offset=48
                          local.get 5
                          i32.load offset=8
                          i32.gt_s
                          br_if 3 (;@8;)
                          local.get 0
                          local.get 0
                          i32.load
                          i32.load offset=52
                          call_indirect (type 1)
                          local.tee 4
                          i32.load offset=40
                          local.set 5
                          local.get 3
                          local.get 4
                          i32.load offset=36
                          local.tee 4
                          i32.store offset=384
                          local.get 3
                          local.get 5
                          local.get 4
                          i32.sub
                          i32.const 24
                          i32.div_s
                          i32.store offset=388
                          local.get 3
                          i32.const 436
                          i32.add
                          local.set 4
                          local.get 1
                          i32.load offset=4
                          i32.load
                          local.set 7
                          global.get 0
                          i32.const 16
                          i32.sub
                          local.tee 5
                          global.set 0
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 0
                                i32.load offset=16
                                local.tee 6
                                if  ;; label = @15
                                  local.get 6
                                  i32.const 1
                                  i32.atomic.rmw.add
                                  drop
                                  local.get 4
                                  local.get 6
                                  i32.store
                                  br 1 (;@14;)
                                end
                                local.get 5
                                local.get 7
                                i32.store offset=12
                                local.get 0
                                i32.load offset=40
                                local.tee 6
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 4
                                local.get 6
                                local.get 5
                                i32.const 12
                                i32.add
                                local.get 6
                                i32.load
                                i32.load offset=24
                                call_indirect (type 4)
                              end
                              local.get 5
                              i32.const 16
                              i32.add
                              global.set 0
                              br 1 (;@12;)
                            end
                            call $fn_237
                            unreachable
                          end
                          local.get 1
                          i32.load offset=4
                          i32.load
                          local.set 5
                          local.get 3
                          local.get 3
                          i64.load offset=384 align=4
                          i64.store offset=184
                          local.get 3
                          i32.const 480
                          i32.add
                          local.get 3
                          i32.const 184
                          i32.add
                          local.get 4
                          local.get 5
                          call $fn_2528
                          block  ;; label = @12
                            local.get 3
                            i32.load offset=436
                            local.tee 4
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 4
                            i32.const -1
                            i32.atomic.rmw.add
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 4
                            i32.load offset=4
                            local.tee 5
                            if  ;; label = @13
                              local.get 4
                              i32.load offset=12
                              local.get 4
                              i32.load offset=8
                              local.get 5
                              call_indirect (type 2)
                            end
                            local.get 4
                            call $free
                          end
                          local.get 1
                          i64.load align=4
                          local.set 16
                          local.get 1
                          i32.load offset=8
                          local.set 1
                          local.get 3
                          i32.const 1
                          i32.store offset=348
                          local.get 3
                          local.get 1
                          i32.store offset=344
                          local.get 3
                          local.get 16
                          i64.store offset=336 align=4
                          local.get 0
                          i32.load offset=8
                          local.tee 1
                          if  ;; label = @12
                            local.get 1
                            i32.const 1
                            i32.atomic.rmw.add offset=4
                            drop
                          end
                          local.get 3
                          local.get 1
                          i32.store offset=468
                          local.get 3
                          i32.load offset=480
                          local.set 1
                          local.get 3
                          i32.const 0
                          i32.store offset=480
                          local.get 3
                          local.get 1
                          i32.store offset=452
                          local.get 0
                          i32.load offset=52
                          local.set 1
                          local.get 3
                          local.get 0
                          i32.load offset=48
                          local.tee 0
                          i32.store offset=496
                          local.get 3
                          local.get 1
                          local.get 0
                          i32.sub
                          i32.const 2
                          i32.shr_s
                          i32.store offset=500
                          local.get 3
                          local.get 3
                          i64.load offset=496 align=4
                          i64.store offset=176
                          local.get 3
                          i32.const 192
                          i32.add
                          local.get 3
                          i32.const 468
                          i32.add
                          i32.const 41792
                          local.get 3
                          i32.const 452
                          i32.add
                          i32.const 0
                          i32.const 0
                          local.get 3
                          i32.const 176
                          i32.add
                          local.get 3
                          i32.const 336
                          i32.add
                          call $fn_3723
                          local.get 3
                          i32.load offset=196
                          local.set 1
                          local.get 3
                          i32.const 0
                          i32.store offset=196
                          local.get 3
                          i32.load8_u offset=192
                          local.set 5
                          block  ;; label = @12
                            local.get 3
                            i32.load offset=452
                            local.tee 0
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.const -1
                            i32.atomic.rmw.add
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load offset=4
                            local.tee 4
                            if  ;; label = @13
                              local.get 0
                              i32.load offset=12
                              local.get 0
                              i32.load offset=8
                              local.get 4
                              call_indirect (type 2)
                            end
                            local.get 0
                            call $free
                          end
                          block  ;; label = @12
                            local.get 3
                            i32.load offset=468
                            local.tee 0
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.const -1
                            i32.atomic.rmw.add offset=4
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 0
                            local.get 0
                            i32.load
                            i32.load offset=8
                            call_indirect (type 0)
                          end
                          i32.const 0
                          local.set 4
                          block (result i32)  ;; label = @12
                            local.get 1
                            local.get 5
                            i32.const 1
                            i32.and
                            i32.eqz
                            br_if 0 (;@12;)
                            drop
                            local.get 3
                            i64.const 69784829952
                            i64.store offset=544
                            local.get 3
                            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                            v128.store offset=528
                            local.get 3
                            v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
                            v128.store offset=512
                            local.get 3
                            i32.const 192
                            i32.add
                            local.tee 0
                            local.get 2
                            local.get 3
                            i32.const 512
                            i32.add
                            call $fn_1736
                            local.get 1
                            local.get 3
                            i32.load8_u offset=232
                            i32.const 1
                            i32.ne
                            br_if 0 (;@12;)
                            drop
                            local.get 0
                            local.get 1
                            call $fn_675
                            local.set 4
                            i32.const 0
                          end
                          local.tee 0
                          if  ;; label = @12
                            local.get 0
                            local.get 0
                            i32.load
                            i32.load offset=4
                            call_indirect (type 0)
                          end
                          local.get 3
                          i32.load offset=480
                          local.tee 0
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 0
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 3 (;@8;)
                          local.get 0
                          i32.load offset=4
                          local.tee 1
                          if  ;; label = @12
                            local.get 0
                            i32.load offset=12
                            local.get 0
                            i32.load offset=8
                            local.get 1
                            call_indirect (type 2)
                          end
                          local.get 0
                          call $free
                          br 3 (;@8;)
                        end
                        local.get 1
                        i32.load offset=4
                        local.tee 7
                        i32.load offset=12
                        local.set 9
                        local.get 7
                        i32.load
                        local.tee 4
                        if  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.atomic.rmw.add
                          drop
                        end
                        local.get 3
                        local.get 4
                        i32.store offset=496
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            local.get 3
                            i32.load offset=496
                            local.tee 4
                            br_if 0 (;@12;)
                            local.get 3
                            i32.const 192
                            i32.add
                            call $fn_414
                            local.get 3
                            i32.load offset=192
                            local.set 4
                            local.get 3
                            i32.const 0
                            i32.store offset=192
                            local.get 3
                            i32.load offset=496
                            local.set 5
                            local.get 3
                            local.get 4
                            i32.store offset=496
                            local.get 5
                            if  ;; label = @13
                              local.get 5
                              i32.const -1
                              i32.atomic.rmw.add
                              i32.const 1
                              i32.eq
                              if  ;; label = @14
                                local.get 5
                                call $free
                              end
                              block  ;; label = @14
                                local.get 3
                                i32.load offset=192
                                local.tee 4
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 4
                                i32.const -1
                                i32.atomic.rmw.add
                                i32.const 1
                                i32.ne
                                br_if 0 (;@14;)
                                local.get 4
                                call $free
                              end
                              local.get 3
                              i32.load offset=496
                              local.set 4
                            end
                            local.get 4
                            br_if 0 (;@12;)
                            i32.const 0
                            local.set 4
                            i32.const 1
                            br 1 (;@11;)
                          end
                          local.get 4
                          i32.const 1
                          i32.atomic.rmw.add
                          drop
                          i32.const 0
                        end
                        local.set 8
                        local.get 0
                        i32.load offset=12
                        local.tee 5
                        local.get 4
                        local.get 5
                        select
                        local.tee 5
                        if  ;; label = @11
                          local.get 5
                          i32.const 1
                          i32.atomic.rmw.add
                          drop
                        end
                        local.get 0
                        i32.load offset=16
                        local.tee 6
                        local.get 5
                        local.get 6
                        select
                        local.tee 6
                        if  ;; label = @11
                          local.get 6
                          i32.const 1
                          i32.atomic.rmw.add
                          drop
                        end
                        local.get 0
                        i32.load8_u offset=20
                        local.set 10
                        local.get 5
                        if  ;; label = @11
                          local.get 5
                          i32.const 1
                          i32.atomic.rmw.add
                          drop
                        end
                        block  ;; label = @11
                          local.get 6
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 6
                          i32.const 1
                          i32.atomic.rmw.add
                          drop
                          local.get 6
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 6
                          call $free
                        end
                        block  ;; label = @11
                          local.get 5
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 5
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 5
                          call $free
                        end
                        block  ;; label = @11
                          local.get 8
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          call $free
                        end
                        local.get 7
                        i32.load offset=8
                        local.set 8
                        local.get 3
                        i32.load offset=496
                        local.tee 4
                        if  ;; label = @11
                          local.get 4
                          i32.const 1
                          i32.atomic.rmw.add
                          drop
                        end
                        local.get 3
                        local.get 4
                        i32.store offset=480
                        local.get 3
                        i32.const 192
                        i32.add
                        local.get 8
                        local.get 9
                        local.get 3
                        i32.const 480
                        i32.add
                        call $fn_765
                        local.set 8
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=480
                          local.tee 4
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          call $free
                        end
                        local.get 7
                        i32.load offset=8
                        local.set 4
                        local.get 5
                        if  ;; label = @11
                          local.get 5
                          i32.const 1
                          i32.atomic.rmw.add
                          drop
                        end
                        local.get 3
                        local.get 5
                        i32.store offset=436
                        local.get 3
                        i32.const 512
                        i32.add
                        local.get 4
                        i32.const 3
                        local.get 9
                        local.get 10
                        select
                        local.tee 10
                        local.get 3
                        i32.const 436
                        i32.add
                        call $fn_765
                        local.set 9
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=436
                          local.tee 4
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          call $free
                        end
                        local.get 7
                        i32.load offset=8
                        local.set 4
                        local.get 6
                        if  ;; label = @11
                          local.get 6
                          i32.const 1
                          i32.atomic.rmw.add
                          drop
                        end
                        local.get 3
                        local.get 6
                        i32.store offset=468
                        local.get 3
                        i32.const 336
                        i32.add
                        local.get 4
                        local.get 10
                        local.get 3
                        i32.const 468
                        i32.add
                        call $fn_765
                        local.set 7
                        block  ;; label = @11
                          local.get 3
                          i32.load offset=468
                          local.tee 4
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 4
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          call $free
                        end
                        local.get 1
                        i32.load
                        local.set 4
                        local.get 1
                        i64.load offset=8 align=4
                        local.set 16
                        local.get 3
                        local.get 9
                        i32.store offset=388
                        local.get 3
                        local.get 16
                        i64.store offset=392 align=4
                        local.get 3
                        local.get 4
                        i32.store offset=384
                        block  ;; label = @11
                          local.get 0
                          i32.load offset=8
                          local.tee 0
                          i32.eqz
                          if  ;; label = @12
                            i32.const 0
                            local.get 3
                            i32.const 384
                            i32.add
                            local.get 2
                            call $fn_879
                            local.set 4
                            br 1 (;@11;)
                          end
                          local.get 0
                          i32.const 1
                          i32.atomic.rmw.add offset=4
                          drop
                          local.get 0
                          local.get 3
                          i32.const 384
                          i32.add
                          local.get 2
                          call $fn_879
                          local.set 4
                          local.get 0
                          i32.const -1
                          i32.atomic.rmw.add offset=4
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 0
                          local.get 0
                          i32.load
                          i32.load offset=8
                          call_indirect (type 0)
                        end
                        local.get 4
                        if (result i32)  ;; label = @11
                          local.get 4
                          i32.const 0
                          local.get 8
                          local.get 9
                          call $fn_1274
                          call $fn_2819
                          local.get 7
                          local.get 8
                          call $fn_1274
                        else
                          i32.const 0
                        end
                        local.set 4
                        local.get 7
                        call $fn_251
                        local.get 9
                        call $fn_251
                        local.get 8
                        call $fn_251
                        block  ;; label = @11
                          local.get 6
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 6
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 6
                          call $free
                        end
                        block  ;; label = @11
                          local.get 5
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 5
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 5
                          call $free
                        end
                        local.get 3
                        i32.load offset=496
                        local.tee 0
                        i32.eqz
                        br_if 2 (;@8;)
                        local.get 0
                        i32.const -1
                        i32.atomic.rmw.add
                        i32.const 1
                        i32.ne
                        br_if 2 (;@8;)
                        local.get 0
                        call $free
                        br 2 (;@8;)
                      end
                      unreachable
                    end
                    local.get 5
                    local.get 5
                    i32.load
                    i32.load offset=4
                    call_indirect (type 0)
                  end
                  local.get 3
                  i32.const 560
                  i32.add
                  global.set 0
                  local.get 4
                  return
                end
                local.get 3
                i32.const 219
                i32.store offset=20
                local.get 3
                i32.const 56062
                i32.store offset=16
                local.get 3
                local.get 3
                i32.load offset=516
                i32.const 8
                i32.add
                i32.store offset=24
                i32.const 121689
                local.get 3
                i32.const 16
                i32.add
                call $fn_231
                br 5 (;@1;)
              end
              local.get 3
              i32.const 219
              i32.store offset=36
              local.get 3
              i32.const 56062
              i32.store offset=32
              local.get 3
              local.get 3
              i32.load offset=388
              i32.const 8
              i32.add
              i32.store offset=40
              i32.const 121689
              local.get 3
              i32.const 32
              i32.add
              call $fn_231
              br 4 (;@1;)
            end
            local.get 3
            i32.const 219
            i32.store offset=52
            local.get 3
            i32.const 56062
            i32.store offset=48
            local.get 3
            local.get 3
            i32.load offset=388
            i32.const 8
            i32.add
            i32.store offset=56
            i32.const 121689
            local.get 3
            i32.const 48
            i32.add
            call $fn_231
            br 3 (;@1;)
          end
          local.get 3
          i32.const 219
          i32.store offset=68
          local.get 3
          i32.const 56062
          i32.store offset=64
          local.get 3
          local.get 3
          i32.load offset=388
          i32.const 8
          i32.add
          i32.store offset=72
          i32.const 121689
          local.get 3
          i32.const -64
          i32.sub
          call $fn_231
          br 2 (;@1;)
        end
        local.get 3
        i32.const 219
        i32.store offset=84
        local.get 3
        i32.const 56062
        i32.store offset=80
        local.get 3
        local.get 3
        i32.load offset=340
        i32.const 8
        i32.add
        i32.store offset=88
        i32.const 121689
        local.get 3
        i32.const 80
        i32.add
        call $fn_231
        br 1 (;@1;)
      end
      local.get 3
      i32.const 219
      i32.store offset=100
      local.get 3
      i32.const 56062
      i32.store offset=96
      local.get 3
      local.get 3
      i32.load offset=340
      i32.const 8
      i32.add
      i32.store offset=104
      i32.const 121689
      local.get 3
      i32.const 96
      i32.add
      call $fn_231
    end
    unreachable)
  ;; Function 880
  ;; Initial table slot: 7738, 7743
  (func $fn_880 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.const 1842092
    i32.store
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
    block  ;; label = @1
      local.get 0
      i32.load offset=36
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0
    i32.const 1848112
    i32.store
    local.get 0
    i32.const 20
    i32.add
    call $fn_251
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
      i32.load offset=4
      call_indirect (type 0)
    end
    local.get 0)
  ;; Function 881
  ;; Public source: GrQuad::MakeFromSkQuad(SkPoint const*, SkMatrix const&) | src/gpu/ganesh/geometry/GrQuad.cpp | match: close
  (func $fn_881 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 f32 f32 f32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    f32.load
    local.set 6
    local.get 1
    f32.load offset=24
    local.set 7
    local.get 1
    f32.load offset=8
    local.set 8
    local.get 3
    local.get 1
    f32.load offset=16
    f32.store offset=76
    local.get 3
    local.get 8
    f32.store offset=72
    local.get 3
    local.get 7
    f32.store offset=68
    local.get 3
    local.get 6
    f32.store offset=64
    local.get 1
    f32.load offset=4
    local.set 6
    local.get 1
    f32.load offset=28
    local.set 7
    local.get 1
    f32.load offset=12
    local.set 8
    local.get 3
    local.get 1
    f32.load offset=20
    f32.store offset=60
    local.get 3
    local.get 8
    f32.store offset=56
    local.get 3
    local.get 7
    f32.store offset=52
    local.get 3
    local.get 6
    f32.store offset=48
    local.get 2
    i32.load offset=36
    local.tee 4
    i32.const 192
    i32.and
    i32.const 128
    i32.eq
    if  ;; label = @1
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
    block  ;; label = @1
      local.get 4
      i32.const 8
      i32.and
      if  ;; label = @2
        i32.const 3
        local.set 5
        br 1 (;@1;)
      end
      i32.const 2
      local.set 5
      local.get 1
      f32.load
      local.get 1
      f32.load offset=24
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=8
      local.get 1
      f32.load offset=16
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=4
      local.get 1
      f32.load offset=12
      f32.ne
      br_if 0 (;@1;)
      local.get 1
      f32.load offset=20
      local.get 1
      f32.load offset=28
      f32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.const 128
      i32.and
      if  ;; label = @2
        local.get 2
        local.get 2
        call $fn_252
        local.tee 4
        i32.store offset=36
      end
      local.get 4
      i32.const 16
      i32.and
      if  ;; label = @2
        i32.const 0
        local.set 5
        br 1 (;@1;)
      end
      local.get 2
      call $fn_2069
      local.get 2
      i32.load offset=36
      local.set 4
      if  ;; label = @2
        i32.const 1
        local.set 5
        br 1 (;@1;)
      end
      local.get 4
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
        local.tee 4
        i32.store offset=36
      end
      i32.const 3
      i32.const 2
      local.get 4
      i32.const 8
      i32.and
      select
      local.set 5
    end
    local.get 4
    i32.const 128
    i32.and
    if  ;; label = @1
      local.get 2
      local.get 2
      call $fn_252
      local.tee 4
      i32.store offset=36
    end
    block  ;; label = @1
      local.get 4
      i32.const 15
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 3
        v128.load offset=64
        v128.store align=4
        local.get 0
        local.get 3
        v128.load offset=48
        v128.store offset=16 align=4
        local.get 0
        v128.const i32x4 0x3f800000 0x3f800000 0x3f800000 0x3f800000
        v128.store offset=32 align=4
        br 1 (;@1;)
      end
      local.get 3
      i32.const -64
      i32.sub
      local.get 3
      i32.const 48
      i32.add
      local.get 2
      local.get 3
      i32.const 32
      i32.add
      local.get 3
      i32.const 16
      i32.add
      local.get 3
      call $fn_6399
      local.get 0
      local.get 3
      v128.load offset=32
      v128.store align=4
      local.get 0
      local.get 3
      v128.load offset=16
      v128.store offset=16 align=4
      local.get 0
      local.get 3
      v128.load
      v128.store offset=32 align=4
    end
    local.get 0
    local.get 5
    i32.store offset=48
    local.get 3
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 882
  ;; Public source: GrDrawOpAtlas::~GrDrawOpAtlas() | src/gpu/ganesh/GrDrawOpAtlas.cpp (shared by several files) | match: likely
  (func $fn_882 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=268
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=268
    local.get 3
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.sub
        local.tee 5
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 4
          i32.sub
          local.tee 2
          i32.load
          local.tee 4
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
        local.get 1
        i32.const 1073741823
        i32.and
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 4
            i32.sub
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
          block  ;; label = @4
            local.get 2
            i32.const 8
            i32.sub
            local.tee 2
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
          local.get 2
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $free
    end
    local.get 0
    i32.load offset=256
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=256
    local.get 3
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.sub
        local.tee 5
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 4
          i32.sub
          local.tee 2
          i32.load
          local.tee 4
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
        local.get 1
        i32.const 1073741823
        i32.and
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 4
            i32.sub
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
          block  ;; label = @4
            local.get 2
            i32.const 8
            i32.sub
            local.tee 2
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
          local.get 2
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $free
    end
    local.get 0
    i32.load offset=244
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=244
    local.get 3
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.sub
        local.tee 5
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 4
          i32.sub
          local.tee 2
          i32.load
          local.tee 4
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
        local.get 1
        i32.const 1073741823
        i32.and
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 4
            i32.sub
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
          block  ;; label = @4
            local.get 2
            i32.const 8
            i32.sub
            local.tee 2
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
          local.get 2
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $free
    end
    local.get 0
    i32.load offset=232
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=232
    local.get 3
    if  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.const 4
        i32.sub
        local.tee 5
        i32.load
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const 4
          i32.sub
          local.tee 2
          i32.load
          local.tee 4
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
        local.get 1
        i32.const 1073741823
        i32.and
        i32.const 1
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.const 4
            i32.sub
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
          block  ;; label = @4
            local.get 2
            i32.const 8
            i32.sub
            local.tee 2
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
          local.get 2
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=220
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
    block  ;; label = @1
      local.get 0
      i32.load offset=208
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
    block  ;; label = @1
      local.get 0
      i32.load offset=196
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
    block  ;; label = @1
      local.get 0
      i32.load offset=184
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
    i32.load offset=172
    local.tee 2
    if  ;; label = @1
      local.get 0
      local.get 2
      i32.store offset=176
      local.get 0
      i32.load offset=180
      drop
      local.get 2
      call $free
    end
    local.get 0
    i32.load8_s offset=143
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=140
      drop
      local.get 0
      i32.load offset=132
      call $free
    end
    local.get 0
    i32.load8_u offset=80
    i32.const 1
    i32.eq
    if  ;; label = @1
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
    local.get 0)
  ;; Function 883
  (func $fn_883 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.load offset=64
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.load
      local.tee 6
      i32.const 8
      i32.add
      local.set 8
      i32.const 1
      local.get 6
      i32.load
      local.tee 1
      local.get 1
      i32.const 1
      i32.le_u
      select
      local.tee 9
      local.get 5
      i32.const 1
      i32.sub
      i32.and
      local.set 1
      local.get 4
      i32.load offset=68
      local.set 10
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 10
        local.get 1
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        i32.load
        local.tee 7
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store
          return
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 7
            local.get 9
            i32.ne
            br_if 0 (;@4;)
            local.get 6
            i64.load align=1
            local.get 3
            i32.load offset=4
            local.tee 3
            i32.load offset=68
            local.tee 7
            i64.load align=1
            i64.ne
            br_if 0 (;@4;)
            local.get 8
            local.get 7
            i32.const 8
            i32.add
            local.get 6
            i32.load16_u offset=6
            i32.const 2
            i32.shl
            call $fn_219
            i32.eqz
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 3
          local.get 1
          local.get 5
          i32.const 0
          local.get 1
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 1
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 5
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 4
      local.get 3
      call $fn_2734
    end
    local.get 0
    local.get 3
    i32.store)
  ;; Function 884
  ;; Public source: GrGeometryProcessor::ProgramImpl::WriteLocalCoord(GrGLSLVertexBuilder*, GrGLSLUniformHandler*, GrShaderCaps const&, GrGeometryProcessor::ProgramImpl::GrGPArgs*, GrShaderVar, SkMatrix const&, GrResourceHandle<GrGLSLProgramDataManager::UniformHandleKind>*) | src/gpu/ganesh/GrGeometryProcessor.cpp | match: exact
  (func $fn_884 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    local.get 2
    local.get 4
    local.get 5
    i32.const 25764
    local.get 3
    i32.const 24
    i32.add
    local.get 6
    call $fn_3910)
  ;; Function 885
  ;; Public source: graph::graph_t::vertex_t::remove_parent(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-serialize.cc (shared by several files) | match: exact
  (func $fn_885 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=68
    local.get 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const -1
      i32.store offset=68
      local.get 0
      local.get 0
      i32.load offset=64
      i32.const 1
      i32.sub
      i32.store offset=64
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=108
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.const 506952113
      i32.mul
      i32.const 1073741823
      i32.and
      local.get 0
      i32.load offset=104
      i32.rem_u
      local.tee 4
      i32.const 12
      i32.mul
      i32.add
      local.tee 6
      i32.load offset=4
      local.tee 5
      i32.const 2
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=100
      local.set 7
      local.get 4
      local.set 2
      local.get 1
      local.get 6
      i32.load
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 2
          i32.add
          local.get 7
          i32.and
          local.tee 2
          i32.const 12
          i32.mul
          i32.add
          local.tee 9
          i32.load offset=4
          local.tee 5
          i32.const 2
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 9
          i32.load
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 5
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=64
      i32.const 1
      i32.sub
      i32.store offset=64
      block  ;; label = @2
        local.get 3
        local.get 2
        i32.const 12
        i32.mul
        i32.add
        local.tee 2
        i32.load offset=8
        local.tee 5
        i32.const 2
        i32.ge_u
        if  ;; label = @3
          local.get 2
          local.get 5
          i32.const 1
          i32.sub
          i32.store offset=8
          br 1 (;@2;)
        end
        local.get 6
        i32.load offset=4
        local.tee 5
        i32.const 2
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 6
        i32.load
        i32.ne
        if  ;; label = @3
          i32.const 0
          local.set 2
          loop  ;; label = @4
            local.get 3
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 4
            i32.add
            local.get 7
            i32.and
            local.tee 4
            i32.const 12
            i32.mul
            i32.add
            local.tee 6
            i32.load offset=4
            local.tee 5
            i32.const 2
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            local.get 6
            i32.load
            local.get 1
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 4
        i32.const 12
        i32.mul
        i32.add
        local.tee 1
        local.get 1
        i32.load offset=4
        i32.const -2
        i32.and
        i32.store offset=4
        local.get 0
        local.get 0
        i32.load offset=92
        i32.const 1
        i32.sub
        i32.store offset=92
      end
      local.get 0
      i32.load offset=64
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=100
        local.tee 3
        i32.const 1
        i32.add
        local.tee 4
        i32.const 2
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.load offset=108
          local.set 1
          local.get 4
          local.set 2
          loop  ;; label = @4
            local.get 1
            i32.load8_u offset=4
            i32.const 1
            i32.and
            br_if 2 (;@2;)
            local.get 1
            i32.const 12
            i32.add
            local.set 1
            local.get 2
            i32.const 1
            i32.sub
            local.tee 2
            br_if 0 (;@4;)
          end
        end
        i32.const 1858944
        local.tee 1
        i32.const 810032
        i64.load
        i64.store
        i32.const 1858952
        i32.const 810040
        i32.load
        i32.store
      end
      local.get 1
      i32.load
      local.set 1
      local.get 0
      i32.const 1
      i32.store8 offset=88
      local.get 0
      local.get 1
      i32.store offset=68
      block  ;; label = @2
        local.get 4
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        local.get 3
        i32.const 12
        i32.mul
        local.tee 1
        local.get 1
        i32.const 12
        i32.rem_u
        i32.sub
        i32.const 12
        i32.add
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=108
        i32.const 0
        local.get 1
        memory.fill
      end
      local.get 0
      i64.const 0
      i64.store offset=92 align=4
    end)
  ;; Function 886
  (func $fn_886 (type 6) (param i32 i32 i32 i32)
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
        call $fn_886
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
  ;; Function 887
  ;; Public source: bool OT::OffsetTo<OT::Paint, OT::NumType<true, unsigned int, 3u>, void, true>::serialize_subset<OT::PaintTransform<OT::NoVariable>, OT::ItemVarStoreInstancer const&>(hb_subset_context_t*, OT::OffsetTo<OT::Paint, OT::NumType<true, unsigned int, 3u>, void, true> const&, OT::PaintTransform<OT::NoVariable> const*, OT::ItemVarStoreInstancer const&) | third_party/externals/harfbuzz/src/hb-subset-table-color.cc | match: likely
  (func $fn_887 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 0
    i32.store8 offset=2
    local.get 0
    i32.const 0
    i32.store16 align=1
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          i32.load8_u offset=2
          local.get 2
          i32.load8_u offset=1
          i32.const 8
          i32.shl
          local.get 2
          i32.load8_u
          i32.const 16
          i32.shl
          i32.or
          i32.or
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=12
          local.tee 6
          call $fn_239
          drop
          local.get 3
          local.get 2
          i32.load8_u offset=2
          local.get 2
          i32.load8_u offset=1
          i32.const 8
          i32.shl
          local.get 2
          i32.load8_u
          i32.const 16
          i32.shl
          i32.or
          i32.or
          local.tee 2
          i32.add
          i32.const 810032
          local.get 2
          select
          local.get 1
          local.get 4
          call $fn_4004
          if  ;; label = @4
            i32.const 1
            local.set 5
            local.get 6
            i32.const 1
            call $fn_240
            local.tee 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 6
            i32.load offset=24
            br_if 1 (;@3;)
            local.get 6
            i32.load offset=44
            local.tee 5
            i32.const 8
            i32.add
            local.get 5
            i32.load offset=12
            i32.const 1
            i32.add
            local.tee 1
            i32.const 0
            local.get 1
            i32.const 0
            i32.gt_s
            select
            local.tee 4
            i32.const 0
            call $fn_223
            i32.eqz
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 4
              local.get 5
              i32.load offset=12
              local.tee 2
              i32.le_u
              br_if 0 (;@5;)
              local.get 4
              local.get 2
              i32.sub
              i32.const 12
              i32.mul
              local.tee 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 5
              i32.load offset=16
              local.get 2
              i32.const 12
              i32.mul
              i32.add
              i32.const 0
              local.get 1
              memory.fill
            end
            local.get 5
            local.get 4
            i32.store offset=12
            local.get 5
            i32.load offset=16
            local.get 4
            i32.const 12
            i32.mul
            i32.add
            i32.const 12
            i32.sub
            local.set 2
            br 3 (;@1;)
          end
          local.get 6
          call $fn_254
        end
        local.get 5
        return
      end
      i32.const 1858944
      local.tee 2
      i32.const 810032
      i64.load
      i64.store
      i32.const 1858952
      i32.const 810040
      i32.load
      i32.store
    end
    local.get 6
    i32.load offset=44
    i32.load offset=8
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 6
      local.get 6
      i32.load offset=24
      i32.const 1
      i32.or
      i32.store offset=24
    end
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    local.get 2
    i32.load
    i32.const -64
    i32.and
    i32.const 3
    i32.or
    i32.store
    local.get 6
    i32.load offset=44
    i32.load
    local.set 1
    local.get 2
    i32.const 3
    i32.store
    local.get 2
    local.get 0
    local.get 1
    i32.sub
    i32.store offset=4
    i32.const 1)
  ;; Function 888
  ;; Public source: remap_sid_t::add(unsigned int) | third_party/externals/harfbuzz/src/hb-subset-cff1.cc | match: exact
  (func $fn_888 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    i32.const 1
    i32.add
    i32.const 392
    i32.ge_u
    if  ;; label = @1
      local.get 2
      local.get 1
      i32.const 391
      i32.sub
      local.tee 1
      i32.store offset=12
      local.get 2
      local.get 0
      i32.load
      i32.store offset=8
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 4
            i32.add
            local.get 2
            i32.const 12
            i32.add
            local.get 1
            i32.const -1640531535
            i32.mul
            local.get 2
            i32.const 8
            i32.add
            i32.const 0
            call $fn_371
            if  ;; label = @5
              local.get 0
              i32.load offset=44
              local.tee 1
              local.get 0
              i32.load offset=40
              i32.ge_s
              if  ;; label = @6
                local.get 0
                i32.const 40
                i32.add
                local.get 1
                i32.const 1
                i32.add
                i32.const 0
                call $fn_242
                i32.eqz
                br_if 2 (;@4;)
                local.get 0
                i32.load offset=44
                local.set 1
              end
              local.get 0
              local.get 1
              i32.const 1
              i32.add
              i32.store offset=44
              local.get 0
              i32.load offset=48
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              local.get 2
              i32.load offset=12
              i32.store
              br 2 (;@3;)
            end
            i32.const 810708
            local.get 0
            i32.load offset=36
            local.tee 3
            i32.eqz
            br_if 2 (;@2;)
            drop
            i32.const 810708
            local.get 3
            local.get 2
            i32.load offset=12
            local.tee 5
            i32.const 506952113
            i32.mul
            i32.const 1073741823
            i32.and
            local.get 0
            i32.load offset=32
            i32.rem_u
            local.tee 1
            i32.const 12
            i32.mul
            i32.add
            local.tee 4
            i32.load offset=4
            local.tee 6
            i32.const 2
            i32.and
            i32.eqz
            br_if 2 (;@2;)
            drop
            block  ;; label = @5
              local.get 5
              local.get 4
              i32.load
              i32.ne
              if  ;; label = @6
                local.get 0
                i32.load offset=28
                local.set 4
                i32.const 0
                local.set 0
                loop  ;; label = @7
                  local.get 3
                  local.get 0
                  i32.const 1
                  i32.add
                  local.tee 0
                  local.get 1
                  i32.add
                  local.get 4
                  i32.and
                  local.tee 1
                  i32.const 12
                  i32.mul
                  i32.add
                  local.tee 7
                  i32.load offset=4
                  local.tee 6
                  i32.const 2
                  i32.and
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 7
                  i32.load
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              local.get 1
              i32.const 12
              i32.mul
              i32.add
              i32.const 8
              i32.add
              i32.const 810708
              local.get 6
              i32.const 1
              i32.and
              select
              br 3 (;@2;)
            end
            i32.const 810708
            br 2 (;@2;)
          end
          i32.const 1858944
          i32.const 810032
          i32.load
          i32.store
        end
        local.get 0
        local.get 0
        i32.load
        i32.const 1
        i32.add
        i32.store
        local.get 2
        i32.const 8
        i32.add
      end
      i32.load
      i32.const 391
      i32.add
      local.set 1
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 1)
  ;; Function 889
  (func $fn_889 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64 v128)
    local.get 0
    local.get 1
    i64.load align=4
    local.tee 10
    i64.store align=4
    local.get 1
    v128.load offset=8 align=4
    local.set 12
    local.get 1
    i64.load offset=24 align=4
    local.set 11
    local.get 0
    local.get 3
    i32.store offset=36
    local.get 0
    local.get 2
    i32.store offset=32
    local.get 0
    local.get 11
    i64.store offset=24 align=4
    local.get 0
    local.get 12
    v128.store offset=8 align=4
    block  ;; label = @1
      local.get 10
      i32.wrap_i64
      local.tee 1
      i32.const 1
      i32.sub
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.set 3
      loop  ;; label = @2
        local.get 0
        i32.load offset=8
        local.tee 5
        local.get 0
        i32.load offset=4
        local.tee 4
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
        i32.ge_u
        br_if 1 (;@1;)
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=32
        local.set 2
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 5
            i32.const 1
            i32.shl
            i32.add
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
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=16
        end
        local.tee 5
        i32.const 9
        i32.shr_u
        local.set 4
        local.get 2
        i32.load offset=32
        local.set 7
        block (result i32)  ;; label = @3
          i32.const 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 2
              i32.load offset=28
              local.tee 1
              local.get 2
              i32.atomic.load offset=20
              local.tee 3
              i32.le_u
              br_if 0 (;@5;)
              local.get 7
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              local.tee 3
              i32.load
              local.get 4
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.load offset=44
              local.get 3
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
              br 1 (;@4;)
            end
            i32.const 0
            local.get 1
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            drop
            local.get 1
            i32.const 1
            i32.sub
            local.set 1
            i32.const 0
            local.set 3
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 1
                  local.get 3
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 8
                  i32.load
                  local.tee 9
                  local.get 4
                  i32.gt_s
                  if  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 9
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 6
                  i32.const 1
                  i32.add
                  local.set 3
                end
                local.get 1
                local.get 3
                i32.ge_s
                br_if 0 (;@6;)
              end
              i32.const 0
              br 2 (;@3;)
            end
            local.get 2
            local.get 6
            i32.atomic.store offset=20
            local.get 2
            i32.load offset=44
            local.get 8
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
          end
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 1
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
        local.get 2
        i32.load8_u offset=48
        i32.ne
        br_if 1 (;@1;)
        local.get 0
        call $fn_638
        block  ;; label = @3
          local.get 0
          i32.load offset=24
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 3
            br 1 (;@3;)
          end
          local.get 0
          local.get 1
          i32.const 1
          i32.sub
          local.tee 3
          i32.store offset=24
          local.get 0
          local.get 0
          i32.load offset=28
          i32.const 1
          i32.add
          i32.store offset=28
          local.get 0
          local.get 0
          i32.load offset=20
          i32.const 4
          i32.add
          i32.store offset=20
        end
        local.get 0
        i32.load
        local.tee 1
        i32.const 1
        i32.sub
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0)
  ;; Function 890
  ;; Public source: hb_iter_t<hb_filter_iter_t<hb_zip_iter_t<OT::Layout::Common::Coverage::iter_t, hb_range_iter_t<unsigned int, unsigned int>>, hb_set_t const&, $_9 const&, (void*)0>, hb_pair_t<unsigned int, unsigned int>>::operator++() & | third_party/externals/harfbuzz/src/hb-subset-table-layout.cc | match: close
  (func $fn_890 (type 1) (param i32) (result i32)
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
        local.tee 5
        i32.const 1
        i32.sub
        i32.const 1
        i32.gt_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.tee 4
        local.get 0
        i32.load offset=4
        local.tee 2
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
        i32.ge_u
        br_if 0 (;@2;)
        local.get 1
        local.get 0
        i32.load offset=24
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        local.set 3
        block (result i32)  ;; label = @3
          local.get 5
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            local.get 4
            i32.const 1
            i32.shl
            i32.add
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
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=16
        end
        local.tee 5
        i32.const 9
        i32.shr_u
        local.set 4
        local.get 3
        i32.load offset=32
        local.set 7
        block (result i32)  ;; label = @3
          i32.const 0
          block (result i32)  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.load offset=28
              local.tee 1
              local.get 3
              i32.atomic.load offset=20
              local.tee 2
              i32.le_u
              br_if 0 (;@5;)
              local.get 7
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              local.tee 2
              i32.load
              local.get 4
              i32.ne
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=44
              local.get 2
              i32.load offset=4
              i32.const 72
              i32.mul
              i32.add
              br 1 (;@4;)
            end
            i32.const 0
            local.get 1
            i32.const 0
            i32.le_s
            br_if 1 (;@3;)
            drop
            local.get 1
            i32.const 1
            i32.sub
            local.set 1
            i32.const 0
            local.set 2
            block  ;; label = @5
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.get 1
                  local.get 2
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 8
                  i32.load
                  local.tee 9
                  local.get 4
                  i32.gt_s
                  if  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 9
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 6
                  i32.const 1
                  i32.add
                  local.set 2
                end
                local.get 1
                local.get 2
                i32.ge_s
                br_if 0 (;@6;)
              end
              i32.const 0
              br 2 (;@3;)
            end
            local.get 3
            local.get 6
            i32.atomic.store offset=20
            local.get 3
            i32.load offset=44
            local.get 8
            i32.load offset=4
            i32.const 72
            i32.mul
            i32.add
          end
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          drop
          local.get 1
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
        local.get 3
        i32.load8_u offset=48
        i32.eq
        br_if 1 (;@1;)
      end
    end
    local.get 0)
  ;; Function 891
  ;; Public source: SkPDFDict::insertScalar(char const*, float) | src/pdf/SkPDFTypes.cpp | match: exact
  (func $fn_891 (type 34) (param i32 i32 f32)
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
    i32.const 5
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
  ;; Function 892
  ;; Public source: ChunkSetHead | third_party/externals/libwebp/src/mux/muxinternal.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_892 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.load
    if  ;; label = @1
      i32.const 0
      return
    end
    i64.const 1
    i32.const 20
    call $via_image_encode_to_bytes_282
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i32.const -3
      return
    end
    local.get 2
    local.get 0
    v128.load align=4
    v128.store align=4
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 2
    i32.const 0
    i32.store offset=16
    local.get 1
    local.get 2
    i32.store
    i32.const 1)
  ;; Function 893
  ;; Public source: VP8ExitCritical | third_party/externals/libwebp/src/dec/frame_dec.c | match: exact
  (func $fn_893 (type 3) (param i32 i32) (result i32)
    (local i32)
    i32.const 1
    local.set 2
    local.get 0
    i32.load offset=152
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.const 128
      i32.add
      i32.const 1827956
      i32.load
      call_indirect (type 1)
      local.set 2
    end
    local.get 1
    i32.load offset=52
    local.tee 0
    if  ;; label = @1
      local.get 1
      local.get 0
      call_indirect (type 0)
    end
    local.get 2)
  ;; Function 894
  ;; Public source: VP8LBitsEntropy | third_party/externals/libwebp/src/enc/histogram_enc.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_894 (type 24) (param i32) (result f32)
    (local i32 i32 i32 i32 i32 f32 f32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=12 align=4
    local.get 1
    i32.const -1
    i32.store offset=28
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        local.tee 5
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        i32.store offset=28
        local.get 1
        local.get 1
        i32.load offset=16
        local.get 2
        i32.add
        i32.store offset=16
        local.get 1
        local.get 1
        i32.load offset=20
        i32.const 1
        i32.add
        i32.store offset=20
        block  ;; label = @3
          local.get 5
          i32.load
          local.tee 2
          i32.const 255
          i32.le_u
          if  ;; label = @4
            local.get 2
            i32.const 2
            i32.shl
            i32.const 832080
            i32.add
            f32.load
            local.set 6
            br 1 (;@3;)
          end
          local.get 2
          i32.const 1868092
          i32.load
          call_indirect (type 24)
          local.set 6
          local.get 5
          i32.load
          local.set 2
          local.get 1
          i32.load offset=24
          local.set 4
          local.get 1
          f32.load offset=12
          local.set 7
        end
        local.get 1
        local.get 7
        local.get 6
        f32.sub
        local.tee 7
        f32.store offset=12
        local.get 2
        local.get 4
        i32.le_u
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.store offset=24
        local.get 2
        local.set 4
      end
      local.get 3
      i32.const 1
      i32.add
      local.tee 3
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
    end
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 0
      i32.const 255
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 2
        i32.shl
        i32.const 832080
        i32.add
        f32.load
        local.set 6
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1868092
      i32.load
      call_indirect (type 24)
      local.set 6
      local.get 1
      f32.load offset=12
      local.set 7
    end
    local.get 1
    local.get 6
    local.get 7
    f32.add
    f32.store offset=12
    block (result f32)  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=20
        local.tee 0
        i32.const 4
        i32.gt_s
        if  ;; label = @3
          f32.const 0x1.410624p-1 (;=0.627;)
          local.set 6
          br 1 (;@2;)
        end
        f32.const 0x0p+0 (;=0;)
        local.get 0
        i32.const 2
        i32.lt_s
        br_if 1 (;@1;)
        drop
        f32.const 0x1.e66666p-1 (;=0.95;)
        local.set 6
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 2
            i32.sub
            br_table 0 (;@4;) 2 (;@2;) 1 (;@3;)
          end
          local.get 1
          i32.load offset=16
          f32.convert_i32_u
          f32.const 0x1.fae148p-1 (;=0.99;)
          f32.mul
          local.get 1
          f32.load offset=12
          f32.const 0x1.47ae14p-7 (;=0.01;)
          f32.mul
          f32.add
          br 2 (;@1;)
        end
        f32.const 0x1.666666p-1 (;=0.7;)
        local.set 6
      end
      f32.const 0x1p+0 (;=1;)
      local.get 6
      f32.sub
      local.get 1
      f32.load offset=12
      local.tee 7
      f32.mul
      local.get 6
      local.get 1
      i32.load offset=16
      f32.convert_i32_u
      local.tee 6
      local.get 6
      f32.add
      local.get 1
      i32.load offset=24
      f32.convert_i32_u
      f32.sub
      f32.mul
      f32.add
      local.tee 6
      local.get 7
      local.get 6
      local.get 7
      f32.gt
      select
    end
    local.get 1
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 895
  ;; Public source: hb_buffer_t::move_to(unsigned int) | third_party/externals/harfbuzz/src/hb-buffer.cc | match: exact
  (func $fn_895 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load8_u offset=65
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.store offset=68
          br 1 (;@2;)
        end
        local.get 0
        i32.load8_u offset=64
        i32.const 1
        i32.ne
        br_if 1 (;@1;)
        local.get 1
        local.get 0
        i32.load offset=76
        local.tee 3
        i32.gt_u
        if  ;; label = @3
          local.get 3
          local.set 4
          local.get 0
          i32.load offset=80
          local.get 1
          i32.le_u
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_290
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=76
            local.set 4
          end
          local.get 1
          local.get 3
          i32.sub
          local.set 1
          block  ;; label = @4
            local.get 0
            i32.load offset=88
            local.tee 2
            local.get 0
            i32.load offset=84
            local.tee 3
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            local.get 4
            i32.add
            local.get 0
            i32.load offset=68
            local.get 1
            i32.add
            i32.le_u
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load offset=92
            local.tee 2
            i32.store offset=88
            local.get 4
            i32.const 20
            i32.mul
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            if  ;; label = @5
              local.get 2
              local.get 3
              local.get 5
              memory.copy
            end
            local.get 0
            i32.load offset=84
            local.set 3
            local.get 0
            i32.load offset=76
            local.set 4
            local.get 0
            i32.load offset=88
            local.set 2
          end
          local.get 1
          i32.const 20
          i32.mul
          local.tee 5
          if  ;; label = @4
            local.get 2
            local.get 4
            i32.const 20
            i32.mul
            i32.add
            local.get 3
            local.get 0
            i32.load offset=68
            i32.const 20
            i32.mul
            i32.add
            local.get 5
            memory.copy
          end
          local.get 0
          local.get 0
          i32.load offset=68
          local.get 1
          i32.add
          i32.store offset=68
          local.get 0
          local.get 0
          i32.load offset=76
          local.get 1
          i32.add
          i32.store offset=76
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.ge_u
        br_if 0 (;@2;)
        local.get 0
        local.get 3
        local.get 1
        i32.sub
        local.tee 4
        local.get 0
        i32.load offset=68
        local.tee 1
        i32.gt_u
        if (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=72
            local.tee 5
            local.get 4
            local.get 1
            i32.sub
            local.tee 3
            i32.add
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 6
            local.get 0
            i32.load offset=80
            i32.lt_u
            br_if 0 (;@4;)
            local.get 0
            local.get 6
            call $fn_290
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=68
            local.set 1
            local.get 0
            i32.load offset=72
            local.set 5
          end
          local.get 0
          local.get 0
          i32.load offset=184
          local.get 1
          local.get 5
          i32.sub
          i32.add
          local.tee 2
          i32.store offset=184
          local.get 2
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store8 offset=64
            i32.const 0
            return
          end
          local.get 5
          local.get 1
          i32.sub
          i32.const 20
          i32.mul
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=84
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.tee 1
            local.get 3
            i32.const 20
            i32.mul
            i32.add
            local.get 1
            local.get 2
            memory.copy
          end
          block  ;; label = @4
            local.get 0
            i32.load offset=68
            local.get 3
            i32.add
            local.tee 1
            local.get 0
            i32.load offset=72
            local.tee 2
            i32.le_u
            br_if 0 (;@4;)
            local.get 1
            local.get 2
            i32.sub
            i32.const 20
            i32.mul
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            if  ;; label = @5
              local.get 0
              i32.load offset=84
              local.get 2
              i32.const 20
              i32.mul
              i32.add
              i32.const 0
              local.get 5
              memory.fill
            end
            local.get 0
            i32.load offset=68
            local.get 3
            i32.add
            local.set 1
            local.get 0
            i32.load offset=72
            local.set 2
          end
          local.get 0
          local.get 2
          local.get 3
          i32.add
          i32.store offset=72
          local.get 0
          i32.load offset=76
        else
          local.get 3
        end
        local.get 4
        i32.sub
        local.tee 3
        i32.store offset=76
        local.get 0
        local.get 1
        local.get 4
        i32.sub
        local.tee 1
        i32.store offset=68
        local.get 4
        i32.const 20
        i32.mul
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=84
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        local.get 0
        i32.load offset=88
        local.get 3
        i32.const 20
        i32.mul
        i32.add
        local.get 4
        memory.copy
      end
      i32.const 1
      local.set 2
    end
    local.get 2)
  ;; Function 896
  ;; Public source: hb_buffer_t::sync() | third_party/externals/harfbuzz/src/hb-buffer.cc | match: exact
  (func $fn_896 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=64
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load8_u offset=65
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        i32.load offset=72
        local.get 0
        i32.load offset=68
        local.tee 1
        i32.sub
        local.set 2
        local.get 0
        local.get 0
        i32.load offset=88
        local.tee 5
        local.get 0
        i32.load offset=84
        local.tee 6
        i32.eq
        local.get 0
        i32.load offset=76
        local.tee 4
        local.get 1
        i32.eq
        i32.and
        if (result i32)  ;; label = @3
          local.get 1
        else
          block  ;; label = @4
            local.get 2
            local.get 4
            i32.add
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            local.get 0
            i32.load offset=80
            i32.lt_u
            br_if 0 (;@4;)
            local.get 0
            local.get 3
            call $fn_290
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=68
            local.set 1
            local.get 0
            i32.load offset=84
            local.set 6
            local.get 0
            i32.load offset=76
            local.set 4
            local.get 0
            i32.load offset=88
            local.set 5
          end
          local.get 2
          i32.const 20
          i32.mul
          local.tee 3
          if  ;; label = @4
            local.get 5
            local.get 4
            i32.const 20
            i32.mul
            i32.add
            local.get 6
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.get 3
            memory.copy
          end
          local.get 0
          i32.load offset=76
        end
        local.get 2
        i32.add
        i32.store offset=76
      end
      local.get 0
      i32.load offset=88
      local.tee 1
      local.get 0
      i32.load offset=84
      local.tee 2
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.store offset=84
        local.get 0
        local.get 2
        i32.store offset=92
      end
      local.get 0
      local.get 0
      i32.load offset=76
      i32.store offset=72
    end
    local.get 0
    i32.const 0
    i32.store offset=76
    local.get 0
    i32.const 0
    i32.store8 offset=65
    local.get 0
    i32.const 0
    i32.store offset=68
    local.get 0
    local.get 0
    i32.load offset=84
    i32.store offset=88)
  ;; Function 897
  ;; Public source: hb_face_destroy | third_party/externals/harfbuzz/src/hb-face.cc | match: likely
  ;; Direct call path from pencil_font_collection_clear_caches
  (func $via_font_collection_clear_caches_897 (type 0) (param i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.atomic.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.const -57005
      i32.atomic.store
      local.get 0
      i32.atomic.load offset=8
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 24
        i32.add
        local.get 1
        call $via_font_collection_clear_caches_258
        local.get 1
        call $free
        local.get 0
        i32.const 0
        i32.atomic.store offset=8
      end
      local.get 0
      i32.atomic.load offset=224
      local.tee 1
      if  ;; label = @2
        loop  ;; label = @3
          local.get 1
          i32.load offset=4
          local.get 1
          i32.load
          call $via_font_collection_clear_caches_3106
          local.get 1
          call $free
          local.tee 1
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.atomic.load offset=52
      drop
      local.get 0
      i32.const 0
      i32.atomic.store offset=52
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=60
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=60
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=64
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=64
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=68
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=44
        call $free
        local.get 1
        i32.load offset=48
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store offset=48
        local.get 1
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=68
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=72
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=72
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=76
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=20
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store offset=20
        local.get 1
        i32.load offset=24
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store offset=24
        local.get 1
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=76
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=80
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=80
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=84
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.atomic.load offset=28
        call $free
        local.get 1
        i32.load
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store
        local.get 1
        i32.load offset=12
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const 0
          i32.store offset=16
          local.get 1
          i32.load offset=20
          call $free
        end
        local.get 1
        i32.const 0
        i32.store offset=20
        local.get 1
        i64.const 0
        i64.store offset=12 align=4
        local.get 1
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=84
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=88
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store offset=8
        local.get 1
        i32.load offset=12
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const 0
          i32.store offset=16
          local.get 1
          i32.load offset=20
          call $free
        end
        local.get 1
        i32.const 0
        i32.store offset=20
        local.get 1
        i64.const 0
        i64.store offset=12 align=4
        local.get 1
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=88
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=92
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=92
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=96
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store
        local.get 1
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=96
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=100
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=100
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=104
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=20
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store offset=20
        local.get 1
        i32.load offset=24
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store offset=24
        local.get 1
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=104
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=108
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=108
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=112
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=112
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=116
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.atomic.load offset=28
        local.tee 2
        if  ;; label = @3
          local.get 2
          call $via_font_collection_clear_caches_852
          call $free
        end
        local.get 1
        i32.load offset=24
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store offset=24
        local.get 1
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=116
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=120
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 2
        i32.atomic.load offset=224
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.load
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store offset=4
            local.get 1
            i32.load offset=8
            call $free
          end
          local.get 1
          i32.const 0
          i32.store offset=8
          local.get 1
          i64.const 0
          i64.store align=4
          local.get 1
          call $free
        end
        local.get 2
        call $via_font_collection_clear_caches_1697
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=120
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=124
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_1696
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=124
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=128
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=128
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=132
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=132
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=136
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=136
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=140
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store
        local.get 1
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=140
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=144
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=144
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=148
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_4872
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=148
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=152
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_3169
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=152
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=156
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
          local.get 1
          i32.const 0
          i32.store offset=8
          local.get 1
          i32.load offset=12
          call $free
        end
        local.get 1
        i32.const 0
        i32.store offset=12
        local.get 1
        i64.const 0
        i64.store offset=4 align=4
        local.get 1
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=156
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=160
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_816
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=160
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=164
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_816
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=164
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=168
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=168
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=172
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_3168
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=172
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=176
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_3168
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=176
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=180
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_3169
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=180
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=184
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=184
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=188
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=188
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=192
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=192
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=196
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=196
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=200
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_3167
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=200
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=204
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=204
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=208
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store
        local.get 1
        i32.load offset=4
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store offset=4
        local.get 1
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=208
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=212
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        i32.load
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store
        local.get 1
        call $free
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=212
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=216
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_4871
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=216
      block  ;; label = @2
        local.get 0
        i32.atomic.load offset=220
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 810032
        i32.eq
        br_if 0 (;@2;)
        local.get 1
        call $via_font_collection_clear_caches_210
      end
      local.get 0
      i32.const 0
      i32.atomic.store offset=220
      local.get 0
      i32.load offset=44
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=40
        local.get 1
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=32
      local.tee 1
      if  ;; label = @2
        local.get 0
        i32.load offset=28
        local.get 1
        call_indirect (type 0)
      end
      local.get 0
      call $free
    end)
  ;; Function 898
  ;; Public source: OT::hb_ot_apply_context_t::hb_ot_apply_context_t(unsigned int, hb_font_t*, hb_buffer_t*, hb_blob_t*, OT::hb_scalar_cache_t*) | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: likely
  (func $fn_898 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    local.get 0
    i64.const 0
    i64.store offset=28 align=4
    local.get 0
    i64.const -4294967296
    i64.store offset=12 align=4
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i64.const 0
    i64.store offset=68 align=4
    local.get 0
    i64.const -4294967296
    i64.store offset=52 align=4
    local.get 0
    i32.const 0
    i32.store offset=60
    local.get 0
    local.get 2
    i32.store offset=88
    local.get 0
    local.get 1
    i32.store offset=84
    local.get 0
    i32.const 0
    i32.store8 offset=24
    local.get 0
    i32.const -64
    i32.sub
    i32.const 0
    i32.store8
    local.get 2
    i32.load offset=24
    local.set 1
    local.get 0
    local.get 3
    i32.store offset=96
    local.get 0
    local.get 1
    i32.store offset=92
    local.get 0
    i64.const 0
    i64.store offset=100 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=108 align=4
    local.get 0
    i64.const 0
    i64.store offset=121 align=1
    local.get 0
    i32.const 0
    i32.store16 offset=140
    local.get 0
    i64.const 281474976710656
    i64.store offset=132 align=4
    block  ;; label = @1
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.atomic.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 4
    local.set 1
    local.get 0
    i32.const 0
    i32.store8 offset=128
    local.get 0
    local.get 1
    i32.store offset=132
    local.get 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=12
      local.tee 2
      i32.store offset=104
      local.get 0
      local.get 1
      i32.load offset=16
      local.tee 1
      i32.store offset=112
      local.get 0
      local.get 1
      local.get 2
      i32.add
      i32.store offset=108
      local.get 0
      i32.const 0
      i32.store offset=124
      local.get 0
      i32.const 0
      i32.store offset=100
      local.get 0
      local.get 1
      i32.const 67108863
      i32.gt_u
      if (result i32)  ;; label = @2
        i32.const 1073741823
      else
        i32.const 1073741823
        i32.const 16384
        local.get 1
        i32.const 6
        i32.shl
        local.tee 1
        local.get 1
        i32.const 16384
        i32.le_u
        select
        local.tee 1
        local.get 1
        i32.const 1073741823
        i32.ge_u
        select
      end
      i32.store offset=116
    end
    local.get 0
    i32.const 0
    i32.store offset=144
    block  ;; label = @1
      local.get 0
      i32.load offset=92
      local.tee 4
      i32.atomic.load offset=156
      local.tee 2
      br_if 0 (;@1;)
      local.get 4
      i32.const 156
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 4
        i32.load offset=56
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 2
          br 2 (;@1;)
        end
        local.get 1
        call $fn_1320
        local.tee 2
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 2
        end
        local.get 1
        i32.const 0
        local.get 2
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        call $fn_1319
        local.get 1
        i32.atomic.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 810032
    local.get 2
    i32.load
    local.tee 1
    i32.const 810032
    local.get 1
    select
    local.tee 1
    i32.load offset=12
    local.get 1
    i32.load offset=16
    i32.const 4
    i32.lt_u
    select
    i32.store offset=148
    block  ;; label = @1
      local.get 0
      i32.load offset=92
      local.tee 4
      i32.atomic.load offset=156
      local.tee 2
      br_if 0 (;@1;)
      local.get 4
      i32.const 156
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 4
        i32.load offset=56
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 2
          br 2 (;@1;)
        end
        local.get 1
        call $fn_1320
        local.tee 2
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 2
        end
        local.get 1
        i32.const 0
        local.get 2
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        call $fn_1319
        local.get 1
        i32.atomic.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.const 0
    i32.store offset=156
    local.get 0
    local.get 2
    i32.store offset=152
    block (result i32)  ;; label = @1
      i32.const 810032
      local.get 0
      i32.load offset=148
      local.tee 2
      i32.load16_u align=1
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
      drop
      i32.const 810032
      local.get 2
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
      i32.const 65539
      i32.lt_u
      br_if 0 (;@1;)
      drop
      i32.const 810032
      local.get 2
      i32.load offset=14 align=1
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      drop
      local.get 2
      local.get 1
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
      i32.add
    end
    local.set 1
    local.get 0
    local.get 5
    i32.store offset=164
    local.get 0
    local.get 1
    i32.store offset=160
    local.get 3
    i32.load offset=44
    local.set 1
    local.get 0
    v128.const i32x4 0x00000001 0xffffffff 0x00000000 0x00000040
    v128.store offset=172 align=4
    local.get 0
    local.get 1
    i32.store offset=168
    local.get 0
    i32.load offset=148
    local.tee 1
    i32.load16_u offset=4 align=1
    local.set 2
    local.get 1
    i32.load16_u align=1
    local.set 1
    local.get 0
    i64.const 0
    i64.store offset=252 align=4
    local.get 0
    i64.const -1
    i64.store offset=196 align=4
    local.get 0
    i32.const 257
    i32.store offset=189 align=1
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=204 align=4
    local.get 0
    local.get 1
    i32.const 256
    i32.eq
    local.get 2
    i32.const 0
    i32.ne
    i32.and
    i32.store8 offset=188
    local.get 0
    local.get 0
    i32.store offset=8
    local.get 0
    local.get 0
    i32.load offset=96
    local.tee 1
    i32.load offset=72
    local.tee 2
    i32.store offset=40
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 0
    i64.const 0
    i64.store offset=28 align=4
    local.get 0
    i64.const 4294967296
    i64.store offset=12 align=4
    local.get 0
    i32.const 1
    i32.store8 offset=21
    local.get 0
    i32.const 0
    i32.store16 offset=23 align=1
    local.get 0
    local.get 2
    i32.store offset=80
    local.get 0
    i32.const 0
    i32.store offset=76
    local.get 0
    i64.const 0
    i64.store offset=68 align=4
    local.get 0
    i32.const 0
    i32.store offset=52
    local.get 0
    i32.const 257
    i32.store16 offset=60
    local.get 0
    local.get 0
    i32.load offset=84
    i32.const 1
    i32.eq
    local.tee 2
    i32.store8 offset=22
    local.get 0
    local.get 2
    i32.store8 offset=20
    local.get 0
    local.get 2
    i32.store8 offset=62
    local.get 0
    local.get 0
    i32.store offset=48
    local.get 0
    local.get 0
    i32.const 220
    i32.add
    i32.store offset=216
    local.get 0
    i32.const 0
    i32.store16 offset=63 align=1
    local.get 0
    i32.const -1
    i32.store offset=56
    local.get 0
    i32.const 8
    i32.store offset=212
    local.get 1
    i32.load offset=188
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=200
      i32.store offset=252
      local.get 0
      local.get 1
      i32.load offset=204
      i32.store offset=256
      local.get 1
      local.get 0
      i32.store offset=204
      local.get 1
      i32.const 4671
      i32.store offset=200
    end
    local.get 0)
  ;; Function 899
  ;; Public source: hb_blob_t* hb_data_wrapper_t<hb_face_t, 22u>::call_create<hb_blob_t, hb_table_lazy_loader_t<OT::MVAR, 22u, true>>() const | third_party/externals/harfbuzz/src/hb-ot-metrics.cc (shared by several files) | match: exact
  (func $fn_899 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 88
    i32.sub
    i32.load
    local.set 0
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
    i64.const 0
    i64.store offset=32
    local.get 1
    i32.const 1
    i32.store16 offset=40
    local.get 1
    local.get 0
    i32.const 1297498450
    call $fn_288
    call $fn_4817
    local.get 1
    i32.load offset=32
    local.tee 2
    if  ;; label = @1
      local.get 2
      call $via_font_collection_clear_caches_210
    end
    local.get 1
    i32.const 48
    i32.add
    global.set 0)

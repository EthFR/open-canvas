  ;; Function 11353
  ;; Exports: Dh = pencil_path_to_svg
  (func $pencil_path_to_svg (type 3) (param $path i32) (param $lengthOut i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
    local.get 10
    i32.const 12
    i32.add
    local.set 7
    global.get 0
    i32.const 288
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 0
    i32.store offset=276
    local.get 2
    i64.const 0
    i64.store offset=268 align=4
    local.get 2
    i32.const 908872
    i32.store offset=264
    local.get 2
    i64.const 0
    i64.store offset=256
    local.get 2
    i32.const 0
    i32.store8 offset=255
    local.get 2
    local.get 2
    i32.const 256
    i32.add
    i32.store offset=248
    local.get 2
    local.get 2
    i32.const 264
    i32.add
    i32.store offset=244
    local.get 2
    local.get 2
    i32.const 255
    i32.add
    i32.store offset=240
    local.get 2
    i32.const 152
    i32.add
    local.get 2
    i32.const 172
    i32.add
    local.get $path
    i32.const 0
    call $fn_651
    local.tee 3
    call $fn_392
    block  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.load8_u offset=168
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.const 12
          i32.add
          local.set 5
          loop  ;; label = @4
            local.get 2
            i32.load offset=160
            local.set $path
            local.get 2
            i32.load offset=156
            local.set 6
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 2
                          i32.load8_u offset=152
                          br_table 1 (;@10;) 2 (;@9;) 3 (;@8;) 0 (;@11;) 4 (;@7;) 5 (;@6;) 6 (;@5;)
                        end
                        i32.const 0
                        local.set 4
                        local.get 2
                        i32.const 0
                        i32.store offset=148
                        local.get 2
                        local.get 5
                        i32.store offset=8
                        local.get 2
                        f32.load offset=164
                        local.set 11
                        local.get 2
                        i32.const 3
                        i32.store offset=284
                        local.get 2
                        local.get 6
                        i32.store offset=280
                        local.get 2
                        local.get 2
                        i64.load offset=280 align=4
                        i64.store
                        local.get 2
                        i32.const 8
                        i32.add
                        local.get 2
                        local.get 11
                        f32.const 0x1p-10 (;=0.000976562;)
                        call $fn_931
                        local.set $path
                        local.get 2
                        i32.load offset=148
                        i32.const 0
                        i32.gt_s
                        if  ;; label = @11
                          local.get $path
                          i32.const 8
                          i32.add
                          local.set $path
                          loop  ;; label = @12
                            local.get 2
                            i32.const 240
                            i32.add
                            i32.const 81
                            local.get $path
                            local.get 4
                            i32.const 4
                            i32.shl
                            i32.add
                            i32.const 2
                            call $via_path_to_svg_2987
                            local.get 4
                            i32.const 1
                            i32.add
                            local.tee 4
                            local.get 2
                            i32.load offset=148
                            i32.lt_s
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 2
                        i32.load offset=8
                        local.tee $path
                        local.get 5
                        i32.eq
                        br_if 5 (;@5;)
                        local.get $path
                        call $free_if_nonzero_208
                        br 5 (;@5;)
                      end
                      local.get $path
                      i32.eqz
                      br_if 7 (;@2;)
                      local.get 2
                      local.get 2
                      i32.load8_u offset=255
                      i32.const 5
                      i32.shl
                      i32.const 77
                      i32.or
                      i32.store8 offset=8
                      local.get 2
                      i32.const 264
                      i32.add
                      local.tee $path
                      local.get 2
                      i32.const 8
                      i32.add
                      i32.const 1
                      call $fn_396
                      drop
                      local.get 6
                      f32.load offset=4
                      local.set 12
                      local.get 2
                      f32.load offset=260
                      local.set 11
                      local.get $path
                      local.get 6
                      f32.load
                      local.get 2
                      f32.load offset=256
                      f32.sub
                      call $via_path_to_svg_1362
                      local.get $path
                      i32.const 115968
                      i32.const 1
                      call $fn_396
                      drop
                      local.get $path
                      local.get 12
                      local.get 11
                      f32.sub
                      call $via_path_to_svg_1362
                      local.get 6
                      f32.load
                      local.set 12
                      local.get 2
                      local.get 6
                      f32.load offset=4
                      local.get 2
                      i32.load8_u offset=255
                      f32.convert_i32_u
                      local.tee 11
                      f32.mul
                      f32.store offset=260
                      local.get 2
                      local.get 12
                      local.get 11
                      f32.mul
                      f32.store offset=256
                      br 4 (;@5;)
                    end
                    local.get $path
                    i32.const 1
                    i32.le_u
                    br_if 6 (;@2;)
                    local.get 2
                    local.get 2
                    i32.load8_u offset=255
                    i32.const 5
                    i32.shl
                    i32.const 76
                    i32.or
                    i32.store8 offset=8
                    local.get 2
                    i32.const 264
                    i32.add
                    local.tee $path
                    local.get 2
                    i32.const 8
                    i32.add
                    i32.const 1
                    call $fn_396
                    drop
                    local.get 6
                    f32.load offset=12
                    local.set 12
                    local.get 2
                    f32.load offset=260
                    local.set 11
                    local.get $path
                    local.get 6
                    f32.load offset=8
                    local.get 2
                    f32.load offset=256
                    f32.sub
                    call $via_path_to_svg_1362
                    local.get $path
                    i32.const 115968
                    i32.const 1
                    call $fn_396
                    drop
                    local.get $path
                    local.get 12
                    local.get 11
                    f32.sub
                    call $via_path_to_svg_1362
                    local.get 6
                    f32.load offset=8
                    local.set 12
                    local.get 2
                    local.get 6
                    f32.load offset=12
                    local.get 2
                    i32.load8_u offset=255
                    f32.convert_i32_u
                    local.tee 11
                    f32.mul
                    f32.store offset=260
                    local.get 2
                    local.get 12
                    local.get 11
                    f32.mul
                    f32.store offset=256
                    br 3 (;@5;)
                  end
                  local.get $path
                  i32.const 1
                  i32.le_u
                  br_if 5 (;@2;)
                  local.get 2
                  i32.const 240
                  i32.add
                  i32.const 81
                  local.get 6
                  i32.const 8
                  i32.add
                  i32.const 2
                  call $via_path_to_svg_2987
                  br 2 (;@5;)
                end
                local.get $path
                i32.const 1
                i32.le_u
                br_if 4 (;@2;)
                local.get 2
                i32.const 240
                i32.add
                i32.const 67
                local.get 6
                i32.const 8
                i32.add
                i32.const 3
                call $via_path_to_svg_2987
                br 1 (;@5;)
              end
              local.get 2
              i32.const 264
              i32.add
              i32.const 70465
              i32.const 1
              call $fn_396
              drop
            end
            local.get 2
            i32.const 152
            i32.add
            local.get 3
            call $fn_392
            local.get 2
            i32.load8_u offset=168
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.const 1853300
        i32.store
        local.get 7
        i32.load
        local.set 3
        block  ;; label = @3
          local.get 2
          i32.const 264
          i32.add
          local.tee 6
          i32.load offset=8
          local.tee $path
          if (result i32)  ;; label = @4
            local.get $path
            i32.load offset=4
            local.get 6
            i32.load offset=12
            local.get $path
            i32.sub
            i32.add
            i32.const 12
            i32.sub
          else
            i32.const 0
          end
          local.tee 8
          i32.eqz
          if  ;; label = @4
            local.get 7
            i32.const 1853300
            i32.store
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
            local.get 3
            i32.const 1853300
            i32.eq
            br_if 1 (;@3;)
            local.get 3
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get 3
            call $free
            br 1 (;@3;)
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.atomic.load offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 8
              i32.const 2
              i32.shr_u
              local.get 7
              i32.load
              local.tee 3
              i32.load
              local.tee $path
              i32.const 2
              i32.shr_u
              i32.gt_u
              br_if 0 (;@5;)
              block  ;; label = @6
                local.get $path
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.atomic.load offset=4
                i32.const 1
                i32.eq
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 3
                  i32.load
                  local.tee 4
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1853300
                    local.set 5
                    br 1 (;@7;)
                  end
                  local.get 4
                  i32.const -10
                  i32.gt_u
                  br_if 3 (;@4;)
                  local.get 4
                  i32.const 12
                  i32.add
                  local.tee $path
                  local.get 4
                  i32.const 9
                  i32.add
                  i32.lt_u
                  br_if 3 (;@4;)
                  local.get $path
                  i32.const -4
                  i32.and
                  call $allocate_or_abort_207
                  local.tee 5
                  i32.const 0
                  i32.store8 offset=8
                  local.get 5
                  i32.const 1
                  i32.store offset=4
                  local.get 5
                  local.get 4
                  i32.store
                  local.get 5
                  i32.const 8
                  i32.add
                  local.set $path
                  local.get 4
                  if  ;; label = @8
                    local.get $path
                    local.get 3
                    i32.const 8
                    i32.add
                    local.get 4
                    memory.copy
                  end
                  local.get $path
                  local.get 4
                  i32.add
                  i32.const 0
                  i32.store8
                  local.get 7
                  i32.load
                  local.set 3
                end
                local.get 7
                local.get 5
                i32.store
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.const 1853300
                i32.eq
                br_if 0 (;@6;)
                local.get 3
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 3
                call $free
              end
              local.get 7
              i32.load
              local.get 8
              i32.add
              i32.const 0
              i32.store8 offset=8
              local.get 7
              i32.load
              local.get 8
              i32.store
              br 2 (;@3;)
            end
            local.get 8
            i32.const -10
            i32.gt_u
            br_if 0 (;@4;)
            local.get 8
            i32.const 12
            i32.add
            local.tee $path
            local.get 8
            i32.const 9
            i32.add
            i32.lt_u
            br_if 0 (;@4;)
            local.get $path
            i32.const -4
            i32.and
            call $allocate_or_abort_207
            local.tee $path
            i32.const 0
            i32.store8 offset=8
            local.get $path
            i32.const 1
            i32.store offset=4
            local.get $path
            local.get 8
            i32.store
            local.get $path
            i32.const 8
            i32.add
            local.tee 5
            local.get 8
            i32.add
            i32.const 0
            i32.store8
            block  ;; label = @5
              local.get $path
              i32.atomic.load offset=4
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get $path
                local.set 3
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get $path
                i32.load
                local.tee 9
                i32.eqz
                if  ;; label = @7
                  i32.const 1853300
                  local.set 3
                  br 1 (;@6;)
                end
                local.get 9
                i32.const -10
                i32.gt_u
                br_if 2 (;@4;)
                local.get 9
                i32.const 12
                i32.add
                local.tee 3
                local.get 9
                i32.const 9
                i32.add
                i32.lt_u
                br_if 2 (;@4;)
                local.get 3
                i32.const -4
                i32.and
                call $allocate_or_abort_207
                local.tee 3
                i32.const 0
                i32.store8 offset=8
                local.get 3
                i32.const 1
                i32.store offset=4
                local.get 3
                local.get 9
                i32.store
                local.get 3
                i32.const 8
                i32.add
                local.set 4
                local.get 9
                if  ;; label = @7
                  local.get 4
                  local.get 5
                  local.get 9
                  memory.copy
                end
                local.get 4
                local.get 9
                i32.add
                i32.const 0
                i32.store8
              end
              local.get $path
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get $path
              call $free
            end
            local.get 3
            i32.const 8
            i32.add
            local.set 4
            local.get 7
            i32.load
            local.tee 5
            i32.load
            local.tee $path
            local.get 8
            local.get $path
            local.get 8
            i32.lt_u
            select
            local.tee $path
            if  ;; label = @5
              local.get 4
              local.get 5
              i32.const 8
              i32.add
              local.get $path
              memory.copy
            end
            local.get $path
            local.get 4
            i32.add
            i32.const 0
            i32.store8
            local.get 7
            i32.load
            local.set $path
            local.get 7
            local.get 3
            i32.store
            local.get $path
            i32.eqz
            br_if 1 (;@3;)
            local.get $path
            i32.const 1853300
            i32.eq
            br_if 1 (;@3;)
            local.get $path
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 1 (;@3;)
            local.get $path
            call $free
            br 1 (;@3;)
          end
          call $fn_1138
          unreachable
        end
        local.get 7
        call $fn_364
        local.set 5
        local.get 6
        i32.load offset=4
        local.tee 4
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            i32.load offset=4
            local.get 4
            i32.const 12
            i32.add
            local.tee $path
            i32.sub
            local.tee 3
            if  ;; label = @5
              local.get 5
              local.get $path
              local.get 3
              memory.copy
            end
            local.get 3
            local.get 5
            i32.add
            local.set 5
            local.get 4
            i32.load
            local.tee 4
            br_if 0 (;@4;)
          end
        end
        local.get 6
        call $fn_341
        drop
        local.get 2
        i32.const 288
        i32.add
        global.set 0
        br 1 (;@1;)
      end
      unreachable
    end
    local.get 10
    i32.load offset=12
    i32.load
    local.tee 5
    call $malloc
    local.set 3
    local.get 7
    call $fn_364
    local.set $path
    local.get 5
    if  ;; label = @1
      local.get 3
      local.get $path
      local.get 5
      memory.copy
    end
    local.get $lengthOut
    local.get 5
    i32.store
    local.get 10
    i32.const 12
    i32.add
    call $fn_209
    drop
    local.get 10
    i32.const 16
    i32.add
    global.set 0
    local.get 3)

  ;; Function 216
  ;; Public source: emscripten_builtin_malloc | match: close
  ;; Exports: Xc = malloc
  ;; Direct callers in the API: pencil_canvas_read_pixels, pencil_font_mgr_get_family_name, pencil_image_encode_to_bytes, pencil_image_read_pixels, pencil_paragraph_builder_get_text, pencil_paragraph_get_rects_for_placeholders, pencil_paragraph_get_rects_for_range, pencil_paragraph_get_unresolved_codepoints ...
  (func $malloc (type 1) (param $size i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 10
    global.set 0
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
                        local.get $size
                        i32.const 244
                        i32.le_u
                        if  ;; label = @11
                          i32.const 1870724
                          i32.load
                          local.tee 4
                          i32.const 16
                          local.get $size
                          i32.const 11
                          i32.add
                          i32.const 504
                          i32.and
                          local.get $size
                          i32.const 11
                          i32.lt_u
                          select
                          local.tee 6
                          i32.const 3
                          i32.shr_u
                          local.tee $size
                          i32.shr_u
                          local.tee 1
                          i32.const 3
                          i32.and
                          if  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              i32.const -1
                              i32.xor
                              i32.const 1
                              i32.and
                              local.get $size
                              i32.add
                              local.tee 3
                              i32.const 3
                              i32.shl
                              local.tee 1
                              i32.const 1870764
                              i32.add
                              local.tee $size
                              local.get 1
                              i32.load offset=1870772
                              local.tee 2
                              i32.load offset=8
                              local.tee 5
                              i32.eq
                              if  ;; label = @14
                                i32.const 1870724
                                local.get 4
                                i32.const -2
                                local.get 3
                                i32.rotl
                                i32.and
                                i32.store
                                br 1 (;@13;)
                              end
                              local.get 5
                              local.get $size
                              i32.store offset=12
                              local.get $size
                              local.get 5
                              i32.store offset=8
                            end
                            local.get 2
                            i32.const 8
                            i32.add
                            local.set $size
                            local.get 2
                            local.get 1
                            i32.const 3
                            i32.or
                            i32.store offset=4
                            local.get 1
                            local.get 2
                            i32.add
                            local.tee 1
                            local.get 1
                            i32.load offset=4
                            i32.const 1
                            i32.or
                            i32.store offset=4
                            br 11 (;@1;)
                          end
                          local.get 6
                          i32.const 1870732
                          i32.load
                          local.tee 8
                          i32.le_u
                          br_if 1 (;@10;)
                          local.get 1
                          if  ;; label = @12
                            block  ;; label = @13
                              i32.const 2
                              local.get $size
                              i32.shl
                              local.tee 2
                              i32.const 0
                              local.get 2
                              i32.sub
                              i32.or
                              local.get 1
                              local.get $size
                              i32.shl
                              i32.and
                              i32.ctz
                              local.tee 3
                              i32.const 3
                              i32.shl
                              local.tee 1
                              i32.const 1870764
                              i32.add
                              local.tee 2
                              local.get 1
                              i32.load offset=1870772
                              local.tee $size
                              i32.load offset=8
                              local.tee 5
                              i32.eq
                              if  ;; label = @14
                                i32.const 1870724
                                local.get 4
                                i32.const -2
                                local.get 3
                                i32.rotl
                                i32.and
                                local.tee 4
                                i32.store
                                br 1 (;@13;)
                              end
                              local.get 5
                              local.get 2
                              i32.store offset=12
                              local.get 2
                              local.get 5
                              i32.store offset=8
                            end
                            local.get $size
                            local.get 6
                            i32.const 3
                            i32.or
                            i32.store offset=4
                            local.get $size
                            local.get 6
                            i32.add
                            local.tee 7
                            local.get 1
                            local.get 6
                            i32.sub
                            local.tee 5
                            i32.const 1
                            i32.or
                            i32.store offset=4
                            local.get $size
                            local.get 1
                            i32.add
                            local.get 5
                            i32.store
                            local.get 8
                            if  ;; label = @13
                              local.get 8
                              i32.const -8
                              i32.and
                              i32.const 1870764
                              i32.add
                              local.set 1
                              i32.const 1870744
                              i32.load
                              local.set 2
                              block (result i32)  ;; label = @14
                                local.get 4
                                i32.const 1
                                local.get 8
                                i32.const 3
                                i32.shr_u
                                i32.shl
                                local.tee 3
                                i32.and
                                i32.eqz
                                if  ;; label = @15
                                  i32.const 1870724
                                  local.get 3
                                  local.get 4
                                  i32.or
                                  i32.store
                                  local.get 1
                                  br 1 (;@14;)
                                end
                                local.get 1
                                i32.load offset=8
                              end
                              local.set 3
                              local.get 1
                              local.get 2
                              i32.store offset=8
                              local.get 3
                              local.get 2
                              i32.store offset=12
                              local.get 2
                              local.get 1
                              i32.store offset=12
                              local.get 2
                              local.get 3
                              i32.store offset=8
                            end
                            local.get $size
                            i32.const 8
                            i32.add
                            local.set $size
                            i32.const 1870744
                            local.get 7
                            i32.store
                            i32.const 1870732
                            local.get 5
                            i32.store
                            br 11 (;@1;)
                          end
                          i32.const 1870728
                          i32.load
                          local.tee 11
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 11
                          i32.ctz
                          i32.const 2
                          i32.shl
                          i32.load offset=1871028
                          local.tee 1
                          i32.load offset=4
                          i32.const -8
                          i32.and
                          local.get 6
                          i32.sub
                          local.set 3
                          local.get 1
                          local.set 2
                          loop  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              i32.load offset=16
                              local.tee $size
                              i32.eqz
                              if  ;; label = @14
                                local.get 1
                                i32.load offset=20
                                local.tee $size
                                i32.eqz
                                br_if 1 (;@13;)
                              end
                              local.get $size
                              i32.load offset=4
                              i32.const -8
                              i32.and
                              local.get 6
                              i32.sub
                              local.tee 1
                              local.get 3
                              local.get 1
                              local.get 3
                              i32.lt_u
                              local.tee 1
                              select
                              local.set 3
                              local.get $size
                              local.get 2
                              local.get 1
                              select
                              local.set 2
                              local.get $size
                              local.set 1
                              br 1 (;@12;)
                            end
                          end
                          local.get 2
                          i32.load offset=24
                          local.set 9
                          local.get 2
                          local.get 2
                          i32.load offset=12
                          local.tee $size
                          i32.ne
                          if  ;; label = @12
                            local.get 2
                            i32.load offset=8
                            local.tee 1
                            local.get $size
                            i32.store offset=12
                            local.get $size
                            local.get 1
                            i32.store offset=8
                            br 10 (;@2;)
                          end
                          local.get 2
                          i32.load offset=20
                          local.tee 1
                          if (result i32)  ;; label = @12
                            local.get 2
                            i32.const 20
                            i32.add
                          else
                            local.get 2
                            i32.load offset=16
                            local.tee 1
                            i32.eqz
                            br_if 3 (;@9;)
                            local.get 2
                            i32.const 16
                            i32.add
                          end
                          local.set 5
                          loop  ;; label = @12
                            local.get 5
                            local.set 7
                            local.get 1
                            local.tee $size
                            i32.const 20
                            i32.add
                            local.set 5
                            local.get $size
                            i32.load offset=20
                            local.tee 1
                            br_if 0 (;@12;)
                            local.get $size
                            i32.const 16
                            i32.add
                            local.set 5
                            local.get $size
                            i32.load offset=16
                            local.tee 1
                            br_if 0 (;@12;)
                          end
                          local.get 7
                          i32.const 0
                          i32.store
                          br 9 (;@2;)
                        end
                        i32.const -1
                        local.set 6
                        local.get $size
                        i32.const -65
                        i32.gt_u
                        br_if 0 (;@10;)
                        local.get $size
                        i32.const 11
                        i32.add
                        local.tee 1
                        i32.const -8
                        i32.and
                        local.set 6
                        i32.const 1870728
                        i32.load
                        local.tee 7
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 31
                        local.set 8
                        i32.const 0
                        local.get 6
                        i32.sub
                        local.set 3
                        local.get $size
                        i32.const 16777204
                        i32.le_u
                        if  ;; label = @11
                          local.get 6
                          i32.const 38
                          local.get 1
                          i32.const 8
                          i32.shr_u
                          i32.clz
                          local.tee $size
                          i32.sub
                          i32.shr_u
                          i32.const 1
                          i32.and
                          local.get $size
                          i32.const 1
                          i32.shl
                          i32.sub
                          i32.const 62
                          i32.add
                          local.set 8
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 8
                              i32.const 2
                              i32.shl
                              i32.load offset=1871028
                              local.tee 1
                              i32.eqz
                              if  ;; label = @14
                                i32.const 0
                                local.set $size
                                br 1 (;@13;)
                              end
                              i32.const 0
                              local.set $size
                              local.get 6
                              i32.const 25
                              local.get 8
                              i32.const 1
                              i32.shr_u
                              i32.sub
                              i32.const 0
                              local.get 8
                              i32.const 31
                              i32.ne
                              select
                              i32.shl
                              local.set 2
                              loop  ;; label = @14
                                block  ;; label = @15
                                  local.get 1
                                  i32.load offset=4
                                  i32.const -8
                                  i32.and
                                  local.get 6
                                  i32.sub
                                  local.tee 4
                                  local.get 3
                                  i32.ge_u
                                  br_if 0 (;@15;)
                                  local.get 1
                                  local.set 5
                                  local.get 4
                                  local.tee 3
                                  br_if 0 (;@15;)
                                  i32.const 0
                                  local.set 3
                                  local.get 1
                                  local.set $size
                                  br 3 (;@12;)
                                end
                                local.get $size
                                local.get 1
                                i32.load offset=20
                                local.tee 4
                                local.get 4
                                local.get 1
                                local.get 2
                                i32.const 29
                                i32.shr_u
                                i32.const 4
                                i32.and
                                i32.add
                                i32.load offset=16
                                local.tee 1
                                i32.eq
                                select
                                local.get $size
                                local.get 4
                                select
                                local.set $size
                                local.get 2
                                i32.const 1
                                i32.shl
                                local.set 2
                                local.get 1
                                br_if 0 (;@14;)
                              end
                            end
                            local.get $size
                            local.get 5
                            i32.or
                            i32.eqz
                            if  ;; label = @13
                              i32.const 0
                              local.set 5
                              i32.const 2
                              local.get 8
                              i32.shl
                              local.tee $size
                              i32.const 0
                              local.get $size
                              i32.sub
                              i32.or
                              local.get 7
                              i32.and
                              local.tee $size
                              i32.eqz
                              br_if 3 (;@10;)
                              local.get $size
                              i32.ctz
                              i32.const 2
                              i32.shl
                              i32.load offset=1871028
                              local.set $size
                            end
                            local.get $size
                            i32.eqz
                            br_if 1 (;@11;)
                          end
                          loop  ;; label = @12
                            local.get $size
                            i32.load offset=4
                            i32.const -8
                            i32.and
                            local.get 6
                            i32.sub
                            local.tee 2
                            local.get 3
                            i32.lt_u
                            local.set 1
                            local.get 2
                            local.get 3
                            local.get 1
                            select
                            local.set 3
                            local.get $size
                            local.get 5
                            local.get 1
                            select
                            local.set 5
                            local.get $size
                            i32.load offset=16
                            local.tee 1
                            if (result i32)  ;; label = @13
                              local.get 1
                            else
                              local.get $size
                              i32.load offset=20
                            end
                            local.tee $size
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 5
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.const 1870732
                        i32.load
                        local.get 6
                        i32.sub
                        i32.ge_u
                        br_if 0 (;@10;)
                        local.get 5
                        i32.load offset=24
                        local.set 8
                        local.get 5
                        local.get 5
                        i32.load offset=12
                        local.tee $size
                        i32.ne
                        if  ;; label = @11
                          local.get 5
                          i32.load offset=8
                          local.tee 1
                          local.get $size
                          i32.store offset=12
                          local.get $size
                          local.get 1
                          i32.store offset=8
                          br 8 (;@3;)
                        end
                        local.get 5
                        i32.load offset=20
                        local.tee 1
                        if (result i32)  ;; label = @11
                          local.get 5
                          i32.const 20
                          i32.add
                        else
                          local.get 5
                          i32.load offset=16
                          local.tee 1
                          i32.eqz
                          br_if 3 (;@8;)
                          local.get 5
                          i32.const 16
                          i32.add
                        end
                        local.set 2
                        loop  ;; label = @11
                          local.get 2
                          local.set 4
                          local.get 1
                          local.tee $size
                          i32.const 20
                          i32.add
                          local.set 2
                          local.get $size
                          i32.load offset=20
                          local.tee 1
                          br_if 0 (;@11;)
                          local.get $size
                          i32.const 16
                          i32.add
                          local.set 2
                          local.get $size
                          i32.load offset=16
                          local.tee 1
                          br_if 0 (;@11;)
                        end
                        local.get 4
                        i32.const 0
                        i32.store
                        br 7 (;@3;)
                      end
                      local.get 6
                      i32.const 1870732
                      i32.load
                      local.tee 5
                      i32.le_u
                      if  ;; label = @10
                        i32.const 1870744
                        i32.load
                        local.set $size
                        block  ;; label = @11
                          local.get 5
                          local.get 6
                          i32.sub
                          local.tee 1
                          i32.const 16
                          i32.ge_u
                          if  ;; label = @12
                            local.get $size
                            local.get 6
                            i32.add
                            local.tee 2
                            local.get 1
                            i32.const 1
                            i32.or
                            i32.store offset=4
                            local.get $size
                            local.get 5
                            i32.add
                            local.get 1
                            i32.store
                            local.get $size
                            local.get 6
                            i32.const 3
                            i32.or
                            i32.store offset=4
                            br 1 (;@11;)
                          end
                          local.get $size
                          local.get 5
                          i32.const 3
                          i32.or
                          i32.store offset=4
                          local.get $size
                          local.get 5
                          i32.add
                          local.tee 1
                          local.get 1
                          i32.load offset=4
                          i32.const 1
                          i32.or
                          i32.store offset=4
                          i32.const 0
                          local.set 1
                          i32.const 0
                          local.set 2
                        end
                        i32.const 1870732
                        local.get 1
                        i32.store
                        i32.const 1870744
                        local.get 2
                        i32.store
                        local.get $size
                        i32.const 8
                        i32.add
                        local.set $size
                        br 9 (;@1;)
                      end
                      local.get 6
                      i32.const 1870736
                      i32.load
                      local.tee 2
                      i32.lt_u
                      if  ;; label = @10
                        i32.const 1870736
                        local.get 2
                        local.get 6
                        i32.sub
                        local.tee 1
                        i32.store
                        i32.const 1870748
                        i32.const 1870748
                        i32.load
                        local.tee $size
                        local.get 6
                        i32.add
                        local.tee 2
                        i32.store
                        local.get 2
                        local.get 1
                        i32.const 1
                        i32.or
                        i32.store offset=4
                        local.get $size
                        local.get 6
                        i32.const 3
                        i32.or
                        i32.store offset=4
                        local.get $size
                        i32.const 8
                        i32.add
                        local.set $size
                        br 9 (;@1;)
                      end
                      i32.const 0
                      local.set $size
                      local.get 6
                      i32.const 47
                      i32.add
                      local.tee 3
                      block (result i32)  ;; label = @10
                        i32.const 1871196
                        i32.load
                        if  ;; label = @11
                          i32.const 1871204
                          i32.load
                          br 1 (;@10;)
                        end
                        i32.const 1871208
                        i64.const -1
                        i64.store align=4
                        i32.const 1871200
                        i64.const 17592186048512
                        i64.store align=4
                        i32.const 1871196
                        local.get 10
                        i32.const 12
                        i32.add
                        i32.const -16
                        i32.and
                        i32.const 1431655768
                        i32.xor
                        i32.store
                        i32.const 1871216
                        i32.const 0
                        i32.store
                        i32.const 1871168
                        i32.const 0
                        i32.store
                        i32.const 4096
                      end
                      local.tee 1
                      i32.add
                      local.tee 4
                      i32.const 0
                      local.get 1
                      i32.sub
                      local.tee 7
                      i32.and
                      local.tee 1
                      local.get 6
                      i32.le_u
                      br_if 8 (;@1;)
                      i32.const 1871164
                      i32.load
                      local.tee 5
                      if  ;; label = @10
                        i32.const 1871156
                        i32.load
                        local.tee 8
                        local.get 1
                        i32.add
                        local.tee 9
                        local.get 8
                        i32.le_u
                        br_if 9 (;@1;)
                        local.get 5
                        local.get 9
                        i32.lt_u
                        br_if 9 (;@1;)
                      end
                      block  ;; label = @10
                        i32.const 1871168
                        i32.load8_u
                        i32.const 4
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  i32.const 1870748
                                  i32.load
                                  local.tee 5
                                  if  ;; label = @16
                                    i32.const 1871172
                                    local.set $size
                                    loop  ;; label = @17
                                      local.get $size
                                      i32.load
                                      local.tee 8
                                      local.get 5
                                      i32.le_u
                                      if  ;; label = @18
                                        local.get 5
                                        local.get 8
                                        local.get $size
                                        i32.load offset=4
                                        i32.add
                                        i32.lt_u
                                        br_if 3 (;@15;)
                                      end
                                      local.get $size
                                      i32.load offset=8
                                      local.tee $size
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  i32.const 0
                                  call $fn_1825
                                  local.tee 2
                                  i32.const -1
                                  i32.eq
                                  br_if 3 (;@12;)
                                  local.get 1
                                  local.set 4
                                  i32.const 1871200
                                  i32.load
                                  local.tee $size
                                  i32.const 1
                                  i32.sub
                                  local.tee 5
                                  local.get 2
                                  i32.and
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 2
                                    i32.sub
                                    local.get 2
                                    local.get 5
                                    i32.add
                                    i32.const 0
                                    local.get $size
                                    i32.sub
                                    i32.and
                                    i32.add
                                    local.set 4
                                  end
                                  local.get 4
                                  local.get 6
                                  i32.le_u
                                  br_if 3 (;@12;)
                                  i32.const 1871164
                                  i32.load
                                  local.tee $size
                                  if  ;; label = @16
                                    i32.const 1871156
                                    i32.load
                                    local.tee 5
                                    local.get 4
                                    i32.add
                                    local.tee 7
                                    local.get 5
                                    i32.le_u
                                    br_if 4 (;@12;)
                                    local.get $size
                                    local.get 7
                                    i32.lt_u
                                    br_if 4 (;@12;)
                                  end
                                  local.get 4
                                  call $fn_1825
                                  local.tee $size
                                  local.get 2
                                  i32.ne
                                  br_if 1 (;@14;)
                                  br 5 (;@10;)
                                end
                                local.get 4
                                local.get 2
                                i32.sub
                                local.get 7
                                i32.and
                                local.tee 4
                                call $fn_1825
                                local.tee 2
                                local.get $size
                                i32.load
                                local.get $size
                                i32.load offset=4
                                i32.add
                                i32.eq
                                br_if 1 (;@13;)
                                local.get 2
                                local.set $size
                              end
                              local.get $size
                              i32.const -1
                              i32.eq
                              br_if 1 (;@12;)
                              local.get 6
                              i32.const 48
                              i32.add
                              local.get 4
                              i32.le_u
                              if  ;; label = @14
                                local.get $size
                                local.set 2
                                br 4 (;@10;)
                              end
                              i32.const 1871204
                              i32.load
                              local.tee 2
                              local.get 3
                              local.get 4
                              i32.sub
                              i32.add
                              i32.const 0
                              local.get 2
                              i32.sub
                              i32.and
                              local.tee 2
                              call $fn_1825
                              i32.const -1
                              i32.eq
                              br_if 1 (;@12;)
                              local.get 2
                              local.get 4
                              i32.add
                              local.set 4
                              local.get $size
                              local.set 2
                              br 3 (;@10;)
                            end
                            local.get 2
                            i32.const -1
                            i32.ne
                            br_if 2 (;@10;)
                          end
                          i32.const 1871168
                          i32.const 1871168
                          i32.load
                          i32.const 4
                          i32.or
                          i32.store
                        end
                        local.get 1
                        call $fn_1825
                        local.set 2
                        i32.const 0
                        call $fn_1825
                        local.set $size
                        local.get 2
                        i32.const -1
                        i32.eq
                        br_if 5 (;@5;)
                        local.get $size
                        i32.const -1
                        i32.eq
                        br_if 5 (;@5;)
                        local.get $size
                        local.get 2
                        i32.le_u
                        br_if 5 (;@5;)
                        local.get $size
                        local.get 2
                        i32.sub
                        local.tee 4
                        local.get 6
                        i32.const 40
                        i32.add
                        i32.le_u
                        br_if 5 (;@5;)
                      end
                      i32.const 1871156
                      i32.const 1871156
                      i32.load
                      local.get 4
                      i32.add
                      local.tee $size
                      i32.store
                      i32.const 1871160
                      i32.load
                      local.get $size
                      i32.lt_u
                      if  ;; label = @10
                        i32.const 1871160
                        local.get $size
                        i32.store
                      end
                      block  ;; label = @10
                        i32.const 1870748
                        i32.load
                        local.tee 3
                        if  ;; label = @11
                          i32.const 1871172
                          local.set $size
                          loop  ;; label = @12
                            local.get 2
                            local.get $size
                            i32.load
                            local.tee 1
                            local.get $size
                            i32.load offset=4
                            local.tee 5
                            i32.add
                            i32.eq
                            br_if 2 (;@10;)
                            local.get $size
                            i32.load offset=8
                            local.tee $size
                            br_if 0 (;@12;)
                          end
                          br 4 (;@7;)
                        end
                        i32.const 1870740
                        i32.load
                        local.tee $size
                        i32.const 0
                        local.get $size
                        local.get 2
                        i32.le_u
                        select
                        i32.eqz
                        if  ;; label = @11
                          i32.const 1870740
                          local.get 2
                          i32.store
                        end
                        i32.const 0
                        local.set $size
                        i32.const 1871176
                        local.get 4
                        i32.store
                        i32.const 1871172
                        local.get 2
                        i32.store
                        i32.const 1870756
                        i32.const -1
                        i32.store
                        i32.const 1870760
                        i32.const 1871196
                        i32.load
                        i32.store
                        i32.const 1871184
                        i32.const 0
                        i32.store
                        loop  ;; label = @11
                          local.get $size
                          i32.const 3
                          i32.shl
                          local.tee 1
                          local.get 1
                          i32.const 1870764
                          i32.add
                          local.tee 5
                          i32.store offset=1870772
                          local.get 1
                          local.get 5
                          i32.store offset=1870776
                          local.get $size
                          i32.const 1
                          i32.add
                          local.tee $size
                          i32.const 32
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        i32.const 1870736
                        local.get 4
                        i32.const 40
                        i32.sub
                        local.tee $size
                        i32.const -8
                        local.get 2
                        i32.sub
                        i32.const 7
                        i32.and
                        local.tee 1
                        i32.sub
                        local.tee 5
                        i32.store
                        i32.const 1870748
                        local.get 1
                        local.get 2
                        i32.add
                        local.tee 1
                        i32.store
                        local.get 1
                        local.get 5
                        i32.const 1
                        i32.or
                        i32.store offset=4
                        local.get $size
                        local.get 2
                        i32.add
                        i32.const 40
                        i32.store offset=4
                        i32.const 1870752
                        i32.const 1871212
                        i32.load
                        i32.store
                        br 4 (;@6;)
                      end
                      local.get 2
                      local.get 3
                      i32.le_u
                      br_if 2 (;@7;)
                      local.get 1
                      local.get 3
                      i32.gt_u
                      br_if 2 (;@7;)
                      local.get $size
                      i32.load offset=12
                      i32.const 8
                      i32.and
                      br_if 2 (;@7;)
                      local.get $size
                      local.get 4
                      local.get 5
                      i32.add
                      i32.store offset=4
                      i32.const 1870748
                      local.get 3
                      i32.const -8
                      local.get 3
                      i32.sub
                      i32.const 7
                      i32.and
                      local.tee $size
                      i32.add
                      local.tee 1
                      i32.store
                      i32.const 1870736
                      i32.const 1870736
                      i32.load
                      local.get 4
                      i32.add
                      local.tee 2
                      local.get $size
                      i32.sub
                      local.tee $size
                      i32.store
                      local.get 1
                      local.get $size
                      i32.const 1
                      i32.or
                      i32.store offset=4
                      local.get 2
                      local.get 3
                      i32.add
                      i32.const 40
                      i32.store offset=4
                      i32.const 1870752
                      i32.const 1871212
                      i32.load
                      i32.store
                      br 3 (;@6;)
                    end
                    i32.const 0
                    local.set $size
                    br 6 (;@2;)
                  end
                  i32.const 0
                  local.set $size
                  br 4 (;@3;)
                end
                i32.const 1870740
                i32.load
                local.get 2
                i32.gt_u
                if  ;; label = @7
                  i32.const 1870740
                  local.get 2
                  i32.store
                end
                local.get 2
                local.get 4
                i32.add
                local.set 5
                i32.const 1871172
                local.set $size
                block  ;; label = @7
                  loop  ;; label = @8
                    local.get 5
                    local.get $size
                    i32.load
                    local.tee 1
                    i32.ne
                    if  ;; label = @9
                      local.get $size
                      i32.load offset=8
                      local.tee $size
                      br_if 1 (;@8;)
                      br 2 (;@7;)
                    end
                  end
                  local.get $size
                  i32.load8_u offset=12
                  i32.const 8
                  i32.and
                  i32.eqz
                  br_if 3 (;@4;)
                end
                i32.const 1871172
                local.set $size
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get $size
                    i32.load
                    local.tee 1
                    local.get 3
                    i32.le_u
                    if  ;; label = @9
                      local.get 3
                      local.get 1
                      local.get $size
                      i32.load offset=4
                      i32.add
                      local.tee 5
                      i32.lt_u
                      br_if 1 (;@8;)
                    end
                    local.get $size
                    i32.load offset=8
                    local.set $size
                    br 1 (;@7;)
                  end
                end
                i32.const 1870736
                local.get 4
                i32.const 40
                i32.sub
                local.tee $size
                i32.const -8
                local.get 2
                i32.sub
                i32.const 7
                i32.and
                local.tee 1
                i32.sub
                local.tee 7
                i32.store
                i32.const 1870748
                local.get 1
                local.get 2
                i32.add
                local.tee 1
                i32.store
                local.get 1
                local.get 7
                i32.const 1
                i32.or
                i32.store offset=4
                local.get $size
                local.get 2
                i32.add
                i32.const 40
                i32.store offset=4
                i32.const 1870752
                i32.const 1871212
                i32.load
                i32.store
                local.get 3
                local.get 5
                i32.const 39
                local.get 5
                i32.sub
                i32.const 7
                i32.and
                i32.add
                i32.const 47
                i32.sub
                local.tee $size
                local.get $size
                local.get 3
                i32.const 16
                i32.add
                i32.lt_u
                select
                local.tee 1
                i32.const 27
                i32.store offset=4
                local.get 1
                i32.const 1871180
                i64.load align=4
                i64.store offset=16 align=4
                local.get 1
                i32.const 1871172
                i64.load align=4
                i64.store offset=8 align=4
                i32.const 1871180
                local.get 1
                i32.const 8
                i32.add
                i32.store
                i32.const 1871176
                local.get 4
                i32.store
                i32.const 1871172
                local.get 2
                i32.store
                i32.const 1871184
                i32.const 0
                i32.store
                local.get 1
                i32.const 24
                i32.add
                local.set $size
                loop  ;; label = @7
                  local.get $size
                  i32.const 7
                  i32.store offset=4
                  local.get $size
                  i32.const 8
                  i32.add
                  local.get $size
                  i32.const 4
                  i32.add
                  local.set $size
                  local.get 5
                  i32.lt_u
                  br_if 0 (;@7;)
                end
                local.get 1
                local.get 3
                i32.eq
                br_if 0 (;@6;)
                local.get 1
                local.get 1
                i32.load offset=4
                i32.const -2
                i32.and
                i32.store offset=4
                local.get 3
                local.get 1
                local.get 3
                i32.sub
                local.tee 2
                i32.const 1
                i32.or
                i32.store offset=4
                local.get 1
                local.get 2
                i32.store
                block (result i32)  ;; label = @7
                  local.get 2
                  i32.const 255
                  i32.le_u
                  if  ;; label = @8
                    local.get 2
                    i32.const 248
                    i32.and
                    i32.const 1870764
                    i32.add
                    local.set $size
                    block (result i32)  ;; label = @9
                      i32.const 1870724
                      i32.load
                      local.tee 1
                      i32.const 1
                      local.get 2
                      i32.const 3
                      i32.shr_u
                      i32.shl
                      local.tee 2
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        i32.const 1870724
                        local.get 1
                        local.get 2
                        i32.or
                        i32.store
                        local.get $size
                        br 1 (;@9;)
                      end
                      local.get $size
                      i32.load offset=8
                    end
                    local.set 1
                    local.get $size
                    local.get 3
                    i32.store offset=8
                    local.get 1
                    local.get 3
                    i32.store offset=12
                    i32.const 12
                    local.set 2
                    i32.const 8
                    br 1 (;@7;)
                  end
                  i32.const 31
                  local.set $size
                  local.get 2
                  i32.const 16777215
                  i32.le_u
                  if  ;; label = @8
                    local.get 2
                    i32.const 38
                    local.get 2
                    i32.const 8
                    i32.shr_u
                    i32.clz
                    local.tee $size
                    i32.sub
                    i32.shr_u
                    i32.const 1
                    i32.and
                    local.get $size
                    i32.const 1
                    i32.shl
                    i32.or
                    i32.const 62
                    i32.xor
                    local.set $size
                  end
                  local.get 3
                  local.get $size
                  i32.store offset=28
                  local.get 3
                  i64.const 0
                  i64.store offset=16 align=4
                  local.get $size
                  i32.const 2
                  i32.shl
                  i32.const 1871028
                  i32.add
                  local.set 1
                  block  ;; label = @8
                    block  ;; label = @9
                      i32.const 1870728
                      i32.load
                      local.tee 5
                      i32.const 1
                      local.get $size
                      i32.shl
                      local.tee 4
                      i32.and
                      i32.eqz
                      if  ;; label = @10
                        i32.const 1870728
                        local.get 4
                        local.get 5
                        i32.or
                        i32.store
                        local.get 1
                        local.get 3
                        i32.store
                        br 1 (;@9;)
                      end
                      local.get 2
                      i32.const 25
                      local.get $size
                      i32.const 1
                      i32.shr_u
                      i32.sub
                      i32.const 0
                      local.get $size
                      i32.const 31
                      i32.ne
                      select
                      i32.shl
                      local.set $size
                      local.get 1
                      i32.load
                      local.set 5
                      loop  ;; label = @10
                        local.get 5
                        local.tee 1
                        i32.load offset=4
                        i32.const -8
                        i32.and
                        local.get 2
                        i32.eq
                        br_if 2 (;@8;)
                        local.get $size
                        i32.const 29
                        i32.shr_u
                        local.set 5
                        local.get $size
                        i32.const 1
                        i32.shl
                        local.set $size
                        local.get 1
                        local.get 5
                        i32.const 4
                        i32.and
                        i32.add
                        local.tee 4
                        i32.load offset=16
                        local.tee 5
                        br_if 0 (;@10;)
                      end
                      local.get 4
                      local.get 3
                      i32.store offset=16
                    end
                    local.get 3
                    local.get 1
                    i32.store offset=24
                    i32.const 8
                    local.set 2
                    local.get 3
                    local.tee 1
                    local.set $size
                    i32.const 12
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.load offset=8
                  local.tee $size
                  local.get 3
                  i32.store offset=12
                  local.get 1
                  local.get 3
                  i32.store offset=8
                  local.get 3
                  local.get $size
                  i32.store offset=8
                  i32.const 0
                  local.set $size
                  i32.const 24
                  local.set 2
                  i32.const 12
                end
                local.get 3
                i32.add
                local.get 1
                i32.store
                local.get 2
                local.get 3
                i32.add
                local.get $size
                i32.store
              end
              i32.const 1870736
              i32.load
              local.tee $size
              local.get 6
              i32.le_u
              br_if 0 (;@5;)
              i32.const 1870736
              local.get $size
              local.get 6
              i32.sub
              local.tee 1
              i32.store
              i32.const 1870748
              i32.const 1870748
              i32.load
              local.tee $size
              local.get 6
              i32.add
              local.tee 2
              i32.store
              local.get 2
              local.get 1
              i32.const 1
              i32.or
              i32.store offset=4
              local.get $size
              local.get 6
              i32.const 3
              i32.or
              i32.store offset=4
              local.get $size
              i32.const 8
              i32.add
              local.set $size
              br 4 (;@1;)
            end
            i32.const 1870720
            i32.const 48
            i32.store
            i32.const 0
            local.set $size
            br 3 (;@1;)
          end
          local.get $size
          local.get 2
          i32.store
          local.get $size
          local.get $size
          i32.load offset=4
          local.get 4
          i32.add
          i32.store offset=4
          local.get 2
          i32.const -8
          local.get 2
          i32.sub
          i32.const 7
          i32.and
          i32.add
          local.tee 8
          local.get 6
          i32.const 3
          i32.or
          i32.store offset=4
          local.get 1
          i32.const -8
          local.get 1
          i32.sub
          i32.const 7
          i32.and
          i32.add
          local.tee 4
          local.get 6
          local.get 8
          i32.add
          local.tee 3
          i32.sub
          local.set 7
          block  ;; label = @4
            i32.const 1870748
            i32.load
            local.get 4
            i32.eq
            if  ;; label = @5
              i32.const 1870748
              local.get 3
              i32.store
              i32.const 1870736
              i32.const 1870736
              i32.load
              local.get 7
              i32.add
              local.tee $size
              i32.store
              local.get 3
              local.get $size
              i32.const 1
              i32.or
              i32.store offset=4
              br 1 (;@4;)
            end
            i32.const 1870744
            i32.load
            local.get 4
            i32.eq
            if  ;; label = @5
              i32.const 1870744
              local.get 3
              i32.store
              i32.const 1870732
              i32.const 1870732
              i32.load
              local.get 7
              i32.add
              local.tee $size
              i32.store
              local.get 3
              local.get $size
              i32.const 1
              i32.or
              i32.store offset=4
              local.get $size
              local.get 3
              i32.add
              local.get $size
              i32.store
              br 1 (;@4;)
            end
            local.get 4
            i32.load offset=4
            local.tee $size
            i32.const 3
            i32.and
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get $size
              i32.const -8
              i32.and
              local.set 9
              local.get 4
              i32.load offset=12
              local.set 2
              block  ;; label = @6
                local.get $size
                i32.const 255
                i32.le_u
                if  ;; label = @7
                  local.get 4
                  i32.load offset=8
                  local.tee 1
                  local.get 2
                  i32.eq
                  if  ;; label = @8
                    i32.const 1870724
                    i32.const 1870724
                    i32.load
                    i32.const -2
                    local.get $size
                    i32.const 3
                    i32.shr_u
                    i32.rotl
                    i32.and
                    i32.store
                    br 2 (;@6;)
                  end
                  local.get 1
                  local.get 2
                  i32.store offset=12
                  local.get 2
                  local.get 1
                  i32.store offset=8
                  br 1 (;@6;)
                end
                local.get 4
                i32.load offset=24
                local.set 6
                block  ;; label = @7
                  local.get 2
                  local.get 4
                  i32.ne
                  if  ;; label = @8
                    local.get 4
                    i32.load offset=8
                    local.tee $size
                    local.get 2
                    i32.store offset=12
                    local.get 2
                    local.get $size
                    i32.store offset=8
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 4
                    i32.load offset=20
                    local.tee $size
                    if (result i32)  ;; label = @9
                      local.get 4
                      i32.const 20
                      i32.add
                    else
                      local.get 4
                      i32.load offset=16
                      local.tee $size
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 4
                      i32.const 16
                      i32.add
                    end
                    local.set 1
                    loop  ;; label = @9
                      local.get 1
                      local.set 5
                      local.get $size
                      local.tee 2
                      i32.const 20
                      i32.add
                      local.set 1
                      local.get $size
                      i32.load offset=20
                      local.tee $size
                      br_if 0 (;@9;)
                      local.get 2
                      i32.const 16
                      i32.add
                      local.set 1
                      local.get 2
                      i32.load offset=16
                      local.tee $size
                      br_if 0 (;@9;)
                    end
                    local.get 5
                    i32.const 0
                    i32.store
                    br 1 (;@7;)
                  end
                  i32.const 0
                  local.set 2
                end
                local.get 6
                i32.eqz
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 4
                  i32.load offset=28
                  local.tee $size
                  i32.const 2
                  i32.shl
                  local.tee 1
                  i32.load offset=1871028
                  local.get 4
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    i32.const 1871028
                    i32.add
                    local.get 2
                    i32.store
                    local.get 2
                    br_if 1 (;@7;)
                    i32.const 1870728
                    i32.const 1870728
                    i32.load
                    i32.const -2
                    local.get $size
                    i32.rotl
                    i32.and
                    i32.store
                    br 2 (;@6;)
                  end
                  block  ;; label = @8
                    local.get 4
                    local.get 6
                    i32.load offset=16
                    i32.eq
                    if  ;; label = @9
                      local.get 6
                      local.get 2
                      i32.store offset=16
                      br 1 (;@8;)
                    end
                    local.get 6
                    local.get 2
                    i32.store offset=20
                  end
                  local.get 2
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 2
                local.get 6
                i32.store offset=24
                local.get 4
                i32.load offset=16
                local.tee $size
                if  ;; label = @7
                  local.get 2
                  local.get $size
                  i32.store offset=16
                  local.get $size
                  local.get 2
                  i32.store offset=24
                end
                local.get 4
                i32.load offset=20
                local.tee $size
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                local.get $size
                i32.store offset=20
                local.get $size
                local.get 2
                i32.store offset=24
              end
              local.get 7
              local.get 9
              i32.add
              local.set 7
              local.get 4
              local.get 9
              i32.add
              local.tee 4
              i32.load offset=4
              local.set $size
            end
            local.get 4
            local.get $size
            i32.const -2
            i32.and
            i32.store offset=4
            local.get 3
            local.get 7
            i32.const 1
            i32.or
            i32.store offset=4
            local.get 3
            local.get 7
            i32.add
            local.get 7
            i32.store
            local.get 7
            i32.const 255
            i32.le_u
            if  ;; label = @5
              local.get 7
              i32.const 248
              i32.and
              i32.const 1870764
              i32.add
              local.set $size
              block (result i32)  ;; label = @6
                i32.const 1870724
                i32.load
                local.tee 1
                i32.const 1
                local.get 7
                i32.const 3
                i32.shr_u
                i32.shl
                local.tee 2
                i32.and
                i32.eqz
                if  ;; label = @7
                  i32.const 1870724
                  local.get 1
                  local.get 2
                  i32.or
                  i32.store
                  local.get $size
                  br 1 (;@6;)
                end
                local.get $size
                i32.load offset=8
              end
              local.set 1
              local.get $size
              local.get 3
              i32.store offset=8
              local.get 1
              local.get 3
              i32.store offset=12
              local.get 3
              local.get $size
              i32.store offset=12
              local.get 3
              local.get 1
              i32.store offset=8
              br 1 (;@4;)
            end
            i32.const 31
            local.set 2
            local.get 7
            i32.const 16777215
            i32.le_u
            if  ;; label = @5
              local.get 7
              i32.const 38
              local.get 7
              i32.const 8
              i32.shr_u
              i32.clz
              local.tee $size
              i32.sub
              i32.shr_u
              i32.const 1
              i32.and
              local.get $size
              i32.const 1
              i32.shl
              i32.or
              i32.const 62
              i32.xor
              local.set 2
            end
            local.get 3
            local.get 2
            i32.store offset=28
            local.get 3
            i64.const 0
            i64.store offset=16 align=4
            local.get 2
            i32.const 2
            i32.shl
            i32.const 1871028
            i32.add
            local.set $size
            block  ;; label = @5
              block  ;; label = @6
                i32.const 1870728
                i32.load
                local.tee 1
                i32.const 1
                local.get 2
                i32.shl
                local.tee 5
                i32.and
                i32.eqz
                if  ;; label = @7
                  i32.const 1870728
                  local.get 1
                  local.get 5
                  i32.or
                  i32.store
                  local.get $size
                  local.get 3
                  i32.store
                  br 1 (;@6;)
                end
                local.get 7
                i32.const 25
                local.get 2
                i32.const 1
                i32.shr_u
                i32.sub
                i32.const 0
                local.get 2
                i32.const 31
                i32.ne
                select
                i32.shl
                local.set 2
                local.get $size
                i32.load
                local.set 1
                loop  ;; label = @7
                  local.get 1
                  local.tee $size
                  i32.load offset=4
                  i32.const -8
                  i32.and
                  local.get 7
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 2
                  i32.const 29
                  i32.shr_u
                  local.set 1
                  local.get 2
                  i32.const 1
                  i32.shl
                  local.set 2
                  local.get $size
                  local.get 1
                  i32.const 4
                  i32.and
                  i32.add
                  local.tee 5
                  i32.load offset=16
                  local.tee 1
                  br_if 0 (;@7;)
                end
                local.get 5
                local.get 3
                i32.store offset=16
              end
              local.get 3
              local.get $size
              i32.store offset=24
              local.get 3
              local.get 3
              i32.store offset=12
              local.get 3
              local.get 3
              i32.store offset=8
              br 1 (;@4;)
            end
            local.get $size
            i32.load offset=8
            local.tee 1
            local.get 3
            i32.store offset=12
            local.get $size
            local.get 3
            i32.store offset=8
            local.get 3
            i32.const 0
            i32.store offset=24
            local.get 3
            local.get $size
            i32.store offset=12
            local.get 3
            local.get 1
            i32.store offset=8
          end
          local.get 8
          i32.const 8
          i32.add
          local.set $size
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 5
            i32.load offset=28
            local.tee 1
            i32.const 2
            i32.shl
            local.tee 2
            i32.load offset=1871028
            local.get 5
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.const 1871028
              i32.add
              local.get $size
              i32.store
              local.get $size
              br_if 1 (;@4;)
              i32.const 1870728
              local.get 7
              i32.const -2
              local.get 1
              i32.rotl
              i32.and
              local.tee 7
              i32.store
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 5
              local.get 8
              i32.load offset=16
              i32.eq
              if  ;; label = @6
                local.get 8
                local.get $size
                i32.store offset=16
                br 1 (;@5;)
              end
              local.get 8
              local.get $size
              i32.store offset=20
            end
            local.get $size
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get $size
          local.get 8
          i32.store offset=24
          local.get 5
          i32.load offset=16
          local.tee 1
          if  ;; label = @4
            local.get $size
            local.get 1
            i32.store offset=16
            local.get 1
            local.get $size
            i32.store offset=24
          end
          local.get 5
          i32.load offset=20
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get $size
          local.get 1
          i32.store offset=20
          local.get 1
          local.get $size
          i32.store offset=24
        end
        block  ;; label = @3
          local.get 3
          i32.const 15
          i32.le_u
          if  ;; label = @4
            local.get 5
            local.get 3
            local.get 6
            i32.add
            local.tee $size
            i32.const 3
            i32.or
            i32.store offset=4
            local.get $size
            local.get 5
            i32.add
            local.tee $size
            local.get $size
            i32.load offset=4
            i32.const 1
            i32.or
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 5
          local.get 6
          i32.const 3
          i32.or
          i32.store offset=4
          local.get 5
          local.get 6
          i32.add
          local.tee 4
          local.get 3
          i32.const 1
          i32.or
          i32.store offset=4
          local.get 3
          local.get 4
          i32.add
          local.get 3
          i32.store
          local.get 3
          i32.const 255
          i32.le_u
          if  ;; label = @4
            local.get 3
            i32.const 248
            i32.and
            i32.const 1870764
            i32.add
            local.set $size
            block (result i32)  ;; label = @5
              i32.const 1870724
              i32.load
              local.tee 1
              i32.const 1
              local.get 3
              i32.const 3
              i32.shr_u
              i32.shl
              local.tee 2
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 1870724
                local.get 1
                local.get 2
                i32.or
                i32.store
                local.get $size
                br 1 (;@5;)
              end
              local.get $size
              i32.load offset=8
            end
            local.set 1
            local.get $size
            local.get 4
            i32.store offset=8
            local.get 1
            local.get 4
            i32.store offset=12
            local.get 4
            local.get $size
            i32.store offset=12
            local.get 4
            local.get 1
            i32.store offset=8
            br 1 (;@3;)
          end
          i32.const 31
          local.set $size
          local.get 3
          i32.const 16777215
          i32.le_u
          if  ;; label = @4
            local.get 3
            i32.const 38
            local.get 3
            i32.const 8
            i32.shr_u
            i32.clz
            local.tee $size
            i32.sub
            i32.shr_u
            i32.const 1
            i32.and
            local.get $size
            i32.const 1
            i32.shl
            i32.or
            i32.const 62
            i32.xor
            local.set $size
          end
          local.get 4
          local.get $size
          i32.store offset=28
          local.get 4
          i64.const 0
          i64.store offset=16 align=4
          local.get $size
          i32.const 2
          i32.shl
          i32.const 1871028
          i32.add
          local.set 1
          block  ;; label = @4
            block  ;; label = @5
              local.get 7
              i32.const 1
              local.get $size
              i32.shl
              local.tee 2
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 1870728
                local.get 2
                local.get 7
                i32.or
                i32.store
                local.get 1
                local.get 4
                i32.store
                local.get 4
                local.get 1
                i32.store offset=24
                br 1 (;@5;)
              end
              local.get 3
              i32.const 25
              local.get $size
              i32.const 1
              i32.shr_u
              i32.sub
              i32.const 0
              local.get $size
              i32.const 31
              i32.ne
              select
              i32.shl
              local.set $size
              local.get 1
              i32.load
              local.set 1
              loop  ;; label = @6
                local.get 1
                local.tee 2
                i32.load offset=4
                i32.const -8
                i32.and
                local.get 3
                i32.eq
                br_if 2 (;@4;)
                local.get $size
                i32.const 29
                i32.shr_u
                local.set 1
                local.get $size
                i32.const 1
                i32.shl
                local.set $size
                local.get 2
                local.get 1
                i32.const 4
                i32.and
                i32.add
                local.tee 7
                i32.load offset=16
                local.tee 1
                br_if 0 (;@6;)
              end
              local.get 7
              local.get 4
              i32.store offset=16
              local.get 4
              local.get 2
              i32.store offset=24
            end
            local.get 4
            local.get 4
            i32.store offset=12
            local.get 4
            local.get 4
            i32.store offset=8
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=8
          local.tee $size
          local.get 4
          i32.store offset=12
          local.get 2
          local.get 4
          i32.store offset=8
          local.get 4
          i32.const 0
          i32.store offset=24
          local.get 4
          local.get 2
          i32.store offset=12
          local.get 4
          local.get $size
          i32.store offset=8
        end
        local.get 5
        i32.const 8
        i32.add
        local.set $size
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 9
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 2
          i32.load offset=28
          local.tee 1
          i32.const 2
          i32.shl
          local.tee 5
          i32.load offset=1871028
          local.get 2
          i32.eq
          if  ;; label = @4
            local.get 5
            i32.const 1871028
            i32.add
            local.get $size
            i32.store
            local.get $size
            br_if 1 (;@3;)
            i32.const 1870728
            local.get 11
            i32.const -2
            local.get 1
            i32.rotl
            i32.and
            i32.store
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 2
            local.get 9
            i32.load offset=16
            i32.eq
            if  ;; label = @5
              local.get 9
              local.get $size
              i32.store offset=16
              br 1 (;@4;)
            end
            local.get 9
            local.get $size
            i32.store offset=20
          end
          local.get $size
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get $size
        local.get 9
        i32.store offset=24
        local.get 2
        i32.load offset=16
        local.tee 1
        if  ;; label = @3
          local.get $size
          local.get 1
          i32.store offset=16
          local.get 1
          local.get $size
          i32.store offset=24
        end
        local.get 2
        i32.load offset=20
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get $size
        local.get 1
        i32.store offset=20
        local.get 1
        local.get $size
        i32.store offset=24
      end
      block  ;; label = @2
        local.get 3
        i32.const 15
        i32.le_u
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 6
          i32.add
          local.tee $size
          i32.const 3
          i32.or
          i32.store offset=4
          local.get $size
          local.get 2
          i32.add
          local.tee $size
          local.get $size
          i32.load offset=4
          i32.const 1
          i32.or
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 2
        local.get 6
        i32.const 3
        i32.or
        i32.store offset=4
        local.get 2
        local.get 6
        i32.add
        local.tee 5
        local.get 3
        i32.const 1
        i32.or
        i32.store offset=4
        local.get 3
        local.get 5
        i32.add
        local.get 3
        i32.store
        local.get 8
        if  ;; label = @3
          local.get 8
          i32.const -8
          i32.and
          i32.const 1870764
          i32.add
          local.set $size
          i32.const 1870744
          i32.load
          local.set 1
          block (result i32)  ;; label = @4
            i32.const 1
            local.get 8
            i32.const 3
            i32.shr_u
            i32.shl
            local.tee 7
            local.get 4
            i32.and
            i32.eqz
            if  ;; label = @5
              i32.const 1870724
              local.get 4
              local.get 7
              i32.or
              i32.store
              local.get $size
              br 1 (;@4;)
            end
            local.get $size
            i32.load offset=8
          end
          local.set 4
          local.get $size
          local.get 1
          i32.store offset=8
          local.get 4
          local.get 1
          i32.store offset=12
          local.get 1
          local.get $size
          i32.store offset=12
          local.get 1
          local.get 4
          i32.store offset=8
        end
        i32.const 1870744
        local.get 5
        i32.store
        i32.const 1870732
        local.get 3
        i32.store
      end
      local.get 2
      i32.const 8
      i32.add
      local.set $size
    end
    local.get 10
    i32.const 16
    i32.add
    global.set 0
    local.get $size)

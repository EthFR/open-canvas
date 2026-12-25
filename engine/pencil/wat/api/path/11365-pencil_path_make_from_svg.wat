  ;; Function 11365
  ;; Exports: sh = pencil_path_make_from_svg
  (func $pencil_path_make_from_svg (type 3) (param $utf8 i32) (param $byteLength i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f32 f32 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 11
    global.set 0
    local.get 11
    i32.const 4
    i32.add
    local.set 4
    local.get 11
    local.get $utf8
    local.get $byteLength
    call $fn_592
    local.tee 15
    i32.load
    i32.const 8
    i32.add
    local.set $byteLength
    global.get 0
    i32.const 624
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 208
    i32.add
    call $fn_399
    local.set 8
    local.get 2
    i64.const 0
    i64.store offset=192
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=176
    local.get 2
    i32.const 0
    i32.store offset=172
    block  ;; label = @1
      block  ;; label = @2
        local.get $byteLength
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.const 176
        i32.add
        i32.const 8
        i32.or
        local.set 14
        block  ;; label = @3
          loop  ;; label = @4
            loop  ;; label = @5
              local.get $byteLength
              local.tee $utf8
              i32.const 1
              i32.add
              local.set $byteLength
              local.get $utf8
              i32.load8_s
              local.tee 3
              i32.const 1
              i32.sub
              i32.const 32
              i32.lt_u
              br_if 0 (;@5;)
            end
            local.get 3
            if  ;; label = @5
              local.get 9
              local.set 10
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
                                          block (result i32)  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 3
                                                  i32.const 48
                                                  i32.sub
                                                  i32.const 10
                                                  i32.lt_u
                                                  br_if 0 (;@23;)
                                                  local.get 3
                                                  i32.const 255
                                                  i32.and
                                                  i32.const 43
                                                  i32.sub
                                                  br_table 0 (;@23;) 1 (;@22;) 0 (;@23;) 0 (;@23;) 2 (;@21;)
                                                end
                                                local.get 10
                                                i32.const 255
                                                i32.and
                                                local.tee $byteLength
                                                i32.const 90
                                                i32.ne
                                                if  ;; label = @23
                                                  local.get 10
                                                  local.get $byteLength
                                                  br_if 3 (;@20;)
                                                  drop
                                                end
                                                local.get 4
                                                i32.const 0
                                                i32.store8 offset=8
                                                local.get 4
                                                i32.const 0
                                                i32.store8
                                                br 21 (;@1;)
                                              end
                                              loop  ;; label = @22
                                                local.get $utf8
                                                local.tee $byteLength
                                                i32.const 1
                                                i32.add
                                                local.set $utf8
                                                local.get $byteLength
                                                i32.load8_s
                                                local.tee 3
                                                i32.const 1
                                                i32.sub
                                                local.get 3
                                                i32.const 44
                                                i32.eq
                                                br_if 0 (;@22;)
                                                i32.const 32
                                                i32.lt_u
                                                br_if 0 (;@22;)
                                              end
                                              local.get $byteLength
                                              local.set $utf8
                                              local.get 10
                                              br 1 (;@20;)
                                            end
                                            local.get 3
                                            i32.const 32
                                            i32.sub
                                            local.get 3
                                            i32.const 97
                                            i32.sub
                                            local.set 7
                                            loop  ;; label = @21
                                              local.get $byteLength
                                              local.tee $utf8
                                              i32.const 1
                                              i32.add
                                              local.set $byteLength
                                              local.get $utf8
                                              i32.load8_s
                                              local.tee 5
                                              i32.const 1
                                              i32.sub
                                              local.get 5
                                              i32.const 44
                                              i32.eq
                                              br_if 0 (;@21;)
                                              i32.const 32
                                              i32.lt_u
                                              br_if 0 (;@21;)
                                            end
                                            local.get 3
                                            local.get 7
                                            i32.const 26
                                            i32.lt_u
                                            local.tee 7
                                            select
                                          end
                                          local.tee 9
                                          i32.const 255
                                          i32.and
                                          i32.const 65
                                          i32.sub
                                          br_table 10 (;@9;) 11 (;@8;) 4 (;@15;) 11 (;@8;) 11 (;@8;) 11 (;@8;) 11 (;@8;) 2 (;@17;) 11 (;@8;) 11 (;@8;) 11 (;@8;) 1 (;@18;) 0 (;@19;) 11 (;@8;) 11 (;@8;) 11 (;@8;) 7 (;@12;) 11 (;@8;) 5 (;@14;) 8 (;@11;) 11 (;@8;) 3 (;@16;) 11 (;@8;) 11 (;@8;) 11 (;@8;) 12 (;@7;) 11 (;@8;)
                                        end
                                        local.get $utf8
                                        local.get 2
                                        i32.const 176
                                        i32.add
                                        i32.const 2
                                        call $via_path_make_from_svg_1300
                                        local.set $byteLength
                                        local.get 7
                                        if  ;; label = @19
                                          local.get 2
                                          local.get 16
                                          local.get 2
                                          f32.load offset=176
                                          f32.add
                                          f32.store offset=176
                                          local.get 2
                                          local.get 17
                                          local.get 2
                                          f32.load offset=180
                                          f32.add
                                          f32.store offset=180
                                        end
                                        local.get 2
                                        local.get 2
                                        i64.load offset=176
                                        local.tee 22
                                        i64.store offset=160
                                        local.get 2
                                        local.get 22
                                        i64.store
                                        local.get 8
                                        local.get 2
                                        call $fn_463
                                        i32.const 76
                                        local.set 9
                                        local.get 2
                                        f32.load offset=176
                                        local.tee 18
                                        local.set 16
                                        local.get 2
                                        f32.load offset=180
                                        local.tee 19
                                        local.set 17
                                        local.get $byteLength
                                        br_if 14 (;@4;)
                                        br 16 (;@2;)
                                      end
                                      local.get $utf8
                                      local.get 2
                                      i32.const 176
                                      i32.add
                                      i32.const 2
                                      call $via_path_make_from_svg_1300
                                      local.set $byteLength
                                      local.get 7
                                      if  ;; label = @18
                                        local.get 2
                                        local.get 16
                                        local.get 2
                                        f32.load offset=176
                                        f32.add
                                        f32.store offset=176
                                        local.get 2
                                        local.get 17
                                        local.get 2
                                        f32.load offset=180
                                        f32.add
                                        f32.store offset=180
                                      end
                                      local.get 2
                                      local.get 2
                                      i64.load offset=176
                                      local.tee 22
                                      i64.store offset=152
                                      local.get 2
                                      local.get 22
                                      i64.store offset=8
                                      local.get 8
                                      local.get 2
                                      i32.const 8
                                      i32.add
                                      call $fn_325
                                      drop
                                      local.get 2
                                      f32.load offset=180
                                      local.set 17
                                      local.get 2
                                      f32.load offset=176
                                      local.set 16
                                      br 11 (;@6;)
                                    end
                                    block  ;; label = @17
                                      local.get $utf8
                                      local.get 2
                                      i32.const 172
                                      i32.add
                                      call $via_path_make_from_svg_2988
                                      local.tee $utf8
                                      i32.eqz
                                      if  ;; label = @18
                                        i32.const 0
                                        local.set $byteLength
                                        br 1 (;@17;)
                                      end
                                      local.get 7
                                      if  ;; label = @18
                                        local.get 2
                                        local.get 16
                                        local.get 2
                                        f32.load offset=172
                                        f32.add
                                        f32.store offset=172
                                      end
                                      loop  ;; label = @18
                                        local.get $utf8
                                        local.tee $byteLength
                                        i32.const 1
                                        i32.add
                                        local.set $utf8
                                        local.get $byteLength
                                        i32.load8_s
                                        local.tee 3
                                        i32.const 1
                                        i32.sub
                                        local.get 3
                                        i32.const 44
                                        i32.eq
                                        br_if 0 (;@18;)
                                        i32.const 32
                                        i32.lt_u
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 2
                                    f32.load offset=172
                                    local.set 16
                                    local.get 2
                                    local.get 17
                                    f32.store offset=620
                                    local.get 2
                                    local.get 16
                                    f32.store offset=616
                                    local.get 2
                                    local.get 2
                                    i64.load offset=616 align=4
                                    i64.store offset=16
                                    local.get 8
                                    local.get 2
                                    i32.const 16
                                    i32.add
                                    call $fn_325
                                    drop
                                    local.get 2
                                    f32.load offset=172
                                    local.set 16
                                    br 10 (;@6;)
                                  end
                                  block  ;; label = @16
                                    local.get $utf8
                                    local.get 2
                                    i32.const 172
                                    i32.add
                                    call $via_path_make_from_svg_2988
                                    local.tee $utf8
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set $byteLength
                                      br 1 (;@16;)
                                    end
                                    local.get 7
                                    if  ;; label = @17
                                      local.get 2
                                      local.get 17
                                      local.get 2
                                      f32.load offset=172
                                      f32.add
                                      f32.store offset=172
                                    end
                                    loop  ;; label = @17
                                      local.get $utf8
                                      local.tee $byteLength
                                      i32.const 1
                                      i32.add
                                      local.set $utf8
                                      local.get $byteLength
                                      i32.load8_s
                                      local.tee 3
                                      i32.const 1
                                      i32.sub
                                      local.get 3
                                      i32.const 44
                                      i32.eq
                                      br_if 0 (;@17;)
                                      i32.const 32
                                      i32.lt_u
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 2
                                  local.get 2
                                  f32.load offset=172
                                  f32.store offset=620
                                  local.get 2
                                  local.get 16
                                  f32.store offset=616
                                  local.get 2
                                  local.get 2
                                  i64.load offset=616 align=4
                                  i64.store offset=24
                                  local.get 8
                                  local.get 2
                                  i32.const 24
                                  i32.add
                                  call $fn_325
                                  drop
                                  local.get 2
                                  f32.load offset=172
                                  local.set 17
                                  br 9 (;@6;)
                                end
                                local.get $utf8
                                local.get 2
                                i32.const 176
                                i32.add
                                i32.const 6
                                call $via_path_make_from_svg_1300
                                local.set $byteLength
                                local.get 7
                                i32.eqz
                                br_if 1 (;@13;)
                                local.get 2
                                local.get 16
                                local.get 2
                                f32.load offset=176
                                f32.add
                                f32.store offset=176
                                local.get 2
                                local.get 17
                                local.get 2
                                f32.load offset=180
                                f32.add
                                f32.store offset=180
                                local.get 2
                                local.get 16
                                local.get 2
                                f32.load offset=184
                                f32.add
                                f32.store offset=184
                                local.get 2
                                local.get 17
                                local.get 2
                                f32.load offset=188
                                f32.add
                                f32.store offset=188
                                local.get 2
                                local.get 16
                                local.get 2
                                f32.load offset=192
                                f32.add
                                f32.store offset=192
                                local.get 2
                                local.get 17
                                local.get 2
                                f32.load offset=196
                                f32.add
                                f32.store offset=196
                                br 1 (;@13;)
                              end
                              local.get $utf8
                              local.get 14
                              i32.const 4
                              call $via_path_make_from_svg_1300
                              local.set $byteLength
                              local.get 7
                              if  ;; label = @14
                                local.get 2
                                local.get 16
                                local.get 2
                                f32.load offset=184
                                f32.add
                                f32.store offset=184
                                local.get 2
                                local.get 17
                                local.get 2
                                f32.load offset=188
                                f32.add
                                f32.store offset=188
                                local.get 2
                                local.get 16
                                local.get 2
                                f32.load offset=192
                                f32.add
                                f32.store offset=192
                                local.get 2
                                local.get 17
                                local.get 2
                                f32.load offset=196
                                f32.add
                                f32.store offset=196
                              end
                              local.get 2
                              local.get 17
                              f32.store offset=180
                              local.get 2
                              local.get 16
                              f32.store offset=176
                              local.get 10
                              i32.const 239
                              i32.and
                              i32.const 67
                              i32.ne
                              br_if 0 (;@13;)
                              local.get 2
                              local.get 17
                              local.get 20
                              local.get 17
                              f32.sub
                              f32.sub
                              f32.store offset=180
                              local.get 2
                              local.get 16
                              local.get 21
                              local.get 16
                              f32.sub
                              f32.sub
                              f32.store offset=176
                            end
                            local.get 2
                            local.get 2
                            i64.load offset=176
                            local.tee 22
                            i64.store offset=144
                            local.get 2
                            local.get 2
                            i64.load offset=184
                            local.tee 23
                            i64.store offset=136
                            local.get 2
                            local.get 2
                            i64.load offset=192
                            local.tee 24
                            i64.store offset=128
                            local.get 2
                            local.get 22
                            i64.store offset=48
                            local.get 2
                            local.get 23
                            i64.store offset=40
                            local.get 2
                            local.get 24
                            i64.store offset=32
                            local.get 8
                            local.get 2
                            i32.const 48
                            i32.add
                            local.get 2
                            i32.const 40
                            i32.add
                            local.get 2
                            i32.const 32
                            i32.add
                            call $fn_870
                            local.get 2
                            f32.load offset=196
                            local.set 17
                            local.get 2
                            f32.load offset=192
                            local.set 16
                            local.get 2
                            f32.load offset=188
                            local.set 20
                            local.get 2
                            f32.load offset=184
                            local.set 21
                            br 6 (;@6;)
                          end
                          local.get $utf8
                          local.get 2
                          i32.const 176
                          i32.add
                          i32.const 4
                          call $via_path_make_from_svg_1300
                          local.set $byteLength
                          local.get 7
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 2
                          local.get 16
                          local.get 2
                          f32.load offset=176
                          f32.add
                          f32.store offset=176
                          local.get 2
                          local.get 17
                          local.get 2
                          f32.load offset=180
                          f32.add
                          f32.store offset=180
                          local.get 2
                          local.get 16
                          local.get 2
                          f32.load offset=184
                          f32.add
                          f32.store offset=184
                          local.get 2
                          local.get 17
                          local.get 2
                          f32.load offset=188
                          f32.add
                          f32.store offset=188
                          br 1 (;@10;)
                        end
                        local.get $utf8
                        local.get 14
                        i32.const 2
                        call $via_path_make_from_svg_1300
                        local.set $byteLength
                        local.get 7
                        if  ;; label = @11
                          local.get 2
                          local.get 16
                          local.get 2
                          f32.load offset=184
                          f32.add
                          f32.store offset=184
                          local.get 2
                          local.get 17
                          local.get 2
                          f32.load offset=188
                          f32.add
                          f32.store offset=188
                        end
                        local.get 2
                        local.get 17
                        f32.store offset=180
                        local.get 2
                        local.get 16
                        f32.store offset=176
                        block  ;; label = @11
                          local.get 10
                          i32.const 255
                          i32.and
                          i32.const 81
                          i32.sub
                          br_table 0 (;@11;) 1 (;@10;) 1 (;@10;) 0 (;@11;) 1 (;@10;)
                        end
                        local.get 2
                        local.get 17
                        local.get 20
                        local.get 17
                        f32.sub
                        f32.sub
                        f32.store offset=180
                        local.get 2
                        local.get 16
                        local.get 21
                        local.get 16
                        f32.sub
                        f32.sub
                        f32.store offset=176
                      end
                      local.get 2
                      local.get 2
                      i64.load offset=176
                      local.tee 22
                      i64.store offset=120
                      local.get 2
                      local.get 2
                      i64.load offset=184
                      local.tee 23
                      i64.store offset=112
                      local.get 2
                      local.get 22
                      i64.store offset=64
                      local.get 2
                      local.get 23
                      i64.store offset=56
                      local.get 8
                      local.get 2
                      i32.const -64
                      i32.sub
                      local.get 2
                      i32.const 56
                      i32.add
                      call $fn_694
                      local.get 2
                      f32.load offset=188
                      local.set 17
                      local.get 2
                      f32.load offset=184
                      local.set 16
                      local.get 2
                      f32.load offset=180
                      local.set 20
                      local.get 2
                      f32.load offset=176
                      local.set 21
                      br 3 (;@6;)
                    end
                    i32.const 0
                    local.set $byteLength
                    local.get $utf8
                    local.get 2
                    i32.const 616
                    i32.add
                    i32.const 2
                    call $via_path_make_from_svg_1300
                    local.tee $utf8
                    i32.eqz
                    br_if 2 (;@6;)
                    loop  ;; label = @9
                      local.get $utf8
                      local.tee 3
                      i32.const 1
                      i32.add
                      local.set $utf8
                      local.get 3
                      i32.load8_s
                      local.tee 5
                      i32.const 1
                      i32.sub
                      local.get 5
                      i32.const 44
                      i32.eq
                      br_if 0 (;@9;)
                      i32.const 32
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                    local.get 3
                    local.get 2
                    i32.const 108
                    i32.add
                    call $via_path_make_from_svg_2988
                    local.tee 3
                    i32.eqz
                    br_if 2 (;@6;)
                    loop  ;; label = @9
                      local.get 3
                      local.tee $utf8
                      i32.const 1
                      i32.add
                      local.set 3
                      local.get $utf8
                      i32.load8_s
                      local.tee 5
                      i32.const 1
                      i32.sub
                      local.get 5
                      i32.const 44
                      i32.eq
                      br_if 0 (;@9;)
                      i32.const 32
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                    loop  ;; label = @9
                      local.get $utf8
                      local.tee 3
                      i32.const 1
                      i32.add
                      local.set $utf8
                      local.get 3
                      i32.load8_u
                      local.tee 5
                      i32.extend8_s
                      i32.const 1
                      i32.sub
                      local.get 5
                      i32.const 44
                      i32.eq
                      br_if 0 (;@9;)
                      i32.const 32
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                    local.get 5
                    i32.const 254
                    i32.and
                    i32.const 48
                    i32.ne
                    br_if 2 (;@6;)
                    loop  ;; label = @9
                      local.get 3
                      i32.load8_s offset=1
                      local.tee $utf8
                      i32.const 1
                      i32.sub
                      local.get 3
                      i32.const 1
                      i32.add
                      local.set 3
                      local.get $utf8
                      i32.const 44
                      i32.eq
                      br_if 0 (;@9;)
                      i32.const 32
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                    loop  ;; label = @9
                      local.get 3
                      local.tee $utf8
                      i32.const 1
                      i32.add
                      local.set 3
                      local.get $utf8
                      i32.load8_u
                      local.tee 6
                      i32.extend8_s
                      i32.const 1
                      i32.sub
                      local.get 6
                      i32.const 44
                      i32.eq
                      br_if 0 (;@9;)
                      i32.const 32
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                    local.get 6
                    i32.const 254
                    i32.and
                    i32.const 48
                    i32.ne
                    br_if 2 (;@6;)
                    loop  ;; label = @9
                      local.get $utf8
                      i32.load8_s offset=1
                      local.tee 12
                      i32.const 1
                      i32.sub
                      local.get $utf8
                      i32.const 1
                      i32.add
                      local.tee 3
                      local.set $utf8
                      local.get 12
                      i32.const 44
                      i32.eq
                      br_if 0 (;@9;)
                      i32.const 32
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                    loop  ;; label = @9
                      local.get 3
                      local.tee $utf8
                      i32.const 1
                      i32.add
                      local.set 3
                      local.get $utf8
                      i32.load8_s
                      local.tee 12
                      i32.const 1
                      i32.sub
                      local.get 12
                      i32.const 44
                      i32.eq
                      br_if 0 (;@9;)
                      i32.const 32
                      i32.lt_u
                      br_if 0 (;@9;)
                    end
                    local.get $utf8
                    local.get 2
                    i32.const 176
                    i32.add
                    i32.const 2
                    call $via_path_make_from_svg_1300
                    local.set $utf8
                    local.get 7
                    if  ;; label = @9
                      local.get 2
                      local.get 16
                      local.get 2
                      f32.load offset=176
                      f32.add
                      f32.store offset=176
                      local.get 2
                      local.get 17
                      local.get 2
                      f32.load offset=180
                      f32.add
                      f32.store offset=180
                    end
                    local.get $utf8
                    i32.eqz
                    br_if 2 (;@6;)
                    local.get 2
                    local.get 2
                    i64.load offset=616
                    local.tee 22
                    i64.store offset=96
                    local.get 2
                    local.get 2
                    i64.load offset=176
                    local.tee 23
                    i64.store offset=88
                    local.get 2
                    local.get 22
                    i64.store offset=80
                    local.get 2
                    local.get 23
                    i64.store offset=72
                    local.get 8
                    local.get 2
                    i32.const 80
                    i32.add
                    local.get 2
                    f32.load offset=108
                    local.get 5
                    i32.const 48
                    i32.ne
                    local.get 6
                    i32.const 48
                    i32.eq
                    local.get 2
                    i32.const 72
                    i32.add
                    call $fn_3486
                    local.get 8
                    i32.load offset=260
                    local.tee $byteLength
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 8
                    i32.load offset=256
                    local.get $byteLength
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee $byteLength
                    i32.const 4
                    i32.sub
                    f32.load
                    local.set 17
                    local.get $byteLength
                    i32.const 8
                    i32.sub
                    f32.load
                    local.set 16
                    local.get $utf8
                    local.set $byteLength
                    br 2 (;@6;)
                  end
                  local.get 4
                  i32.const 0
                  i32.store8 offset=8
                  local.get 4
                  i32.const 0
                  i32.store8
                  br 6 (;@1;)
                end
                local.get 8
                call $fn_725
                local.get 19
                local.set 17
                local.get 18
                local.set 16
                local.get $utf8
                local.set $byteLength
              end
              local.get 19
              local.get 17
              local.get 10
              i32.const 255
              i32.and
              local.tee $utf8
              select
              local.set 19
              local.get 18
              local.get 16
              local.get $utf8
              select
              local.set 18
              local.get $byteLength
              br_if 1 (;@4;)
              br 3 (;@2;)
            end
          end
          local.get 2
          i32.const 616
          i32.add
          local.tee $utf8
          local.get 8
          i32.const 0
          call $fn_391
          local.get $utf8
          i32.load
          local.set $byteLength
          local.get $utf8
          i32.const 0
          i32.store
          local.get 4
          local.get $byteLength
          i32.store
          local.get 4
          local.get $utf8
          i32.load16_u offset=4
          i32.store16 offset=4
          local.get 4
          i32.const 1
          i32.store8 offset=8
          local.get $utf8
          call $fn_217
          drop
          br 2 (;@1;)
        end
        unreachable
      end
      local.get 4
      i32.const 0
      i32.store8 offset=8
      local.get 4
      i32.const 0
      i32.store8
    end
    local.get 8
    call $fn_345
    drop
    local.get 2
    i32.const 624
    i32.add
    global.set 0
    local.get 15
    call $fn_209
    drop
    i32.const 0
    local.set $byteLength
    block  ;; label = @1
      local.get 11
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      i32.const 8
      call $allocate_or_abort_207
      local.set $byteLength
      local.get 4
      i32.load
      local.set $utf8
      local.get 4
      i32.const 0
      i32.store
      local.get $byteLength
      local.get $utf8
      i32.store
      local.get $byteLength
      local.get 4
      i32.load16_u offset=4
      i32.store16 offset=4
      local.get 11
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      call $fn_217
      drop
    end
    local.get 11
    i32.const 16
    i32.add
    global.set 0
    local.get $byteLength)

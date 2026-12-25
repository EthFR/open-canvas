  ;; Function 4500
  (func $fn_4500 (type 48) (param i32 f32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32)
    block  ;; label = @1
      local.get 3
      i32.const 9
      i32.le_s
      if  ;; label = @2
        local.get 3
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        local.get 3
        i32.add
        local.set 3
        local.get 0
        i32.const 16
        i32.add
        local.set 6
        local.get 0
        i32.load offset=16396
        local.set 5
        local.get 2
        local.set 4
        loop  ;; label = @3
          local.get 1
          local.get 6
          local.get 4
          local.get 2
          i32.sub
          local.tee 7
          i32.const 2
          i32.shl
          i32.add
          f32.load
          f32.add
          local.tee 14
          local.get 5
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.tee 8
          f32.load
          f32.lt
          if  ;; label = @4
            local.get 8
            local.get 14
            f32.store
            local.get 0
            i32.load offset=16400
            local.get 4
            i32.const 1
            i32.shl
            i32.add
            local.get 7
            i32.const 1
            i32.add
            i32.store16
          end
          local.get 4
          i32.const 1
          i32.add
          local.tee 4
          local.get 3
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=12
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.set 11
      local.get 0
      i32.const 16620
      i32.add
      local.set 12
      local.get 0
      i32.const 16404
      i32.add
      local.set 13
      local.get 0
      i32.load
      local.set 4
      loop  ;; label = @2
        local.get 11
        local.get 10
        i32.const 12
        i32.mul
        i32.add
        local.tee 5
        i32.load offset=4
        local.tee 6
        local.get 3
        i32.ge_s
        br_if 1 (;@1;)
        local.get 2
        local.get 6
        i32.add
        local.set 6
        local.get 1
        local.get 5
        f32.load
        f32.add
        local.set 14
        local.get 5
        i32.load offset=8
        local.tee 5
        local.get 3
        local.get 3
        local.get 5
        i32.gt_s
        select
        local.get 2
        i32.add
        local.set 8
        block  ;; label = @3
          local.get 4
          local.tee 7
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 7
                  local.tee 4
                  i32.load offset=4
                  local.tee 9
                  local.get 8
                  i32.ge_s
                  br_if 0 (;@7;)
                  local.get 4
                  i32.load offset=20
                  local.set 7
                  local.get 6
                  local.get 4
                  i32.load offset=8
                  local.tee 5
                  i32.ge_s
                  br_if 1 (;@6;)
                  local.get 4
                  f32.load
                  local.tee 15
                  local.get 14
                  f32.le
                  if  ;; label = @8
                    local.get 0
                    local.get 4
                    local.get 14
                    local.get 2
                    local.get 6
                    local.get 9
                    call $fn_3053
                    local.get 8
                    local.get 5
                    local.tee 6
                    i32.le_s
                    br_if 5 (;@3;)
                    br 2 (;@6;)
                  end
                  local.get 6
                  local.get 9
                  i32.le_s
                  if  ;; label = @8
                    local.get 5
                    local.get 8
                    i32.le_s
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=16
                        local.tee 5
                        if  ;; label = @11
                          local.get 5
                          local.get 7
                          i32.store offset=20
                          br 1 (;@10;)
                        end
                        local.get 0
                        local.get 7
                        i32.store
                      end
                      local.get 7
                      if  ;; label = @10
                        local.get 7
                        local.get 5
                        i32.store offset=16
                      end
                      local.get 0
                      i32.const 16648
                      i32.const 16648
                      i32.const 16644
                      local.get 4
                      local.get 12
                      i32.gt_u
                      select
                      local.get 4
                      local.get 13
                      i32.lt_u
                      select
                      i32.add
                      local.tee 5
                      i32.load
                      local.set 9
                      local.get 5
                      local.get 4
                      i32.store
                      local.get 4
                      local.get 9
                      i32.store offset=20
                      local.get 0
                      local.get 0
                      i32.load offset=4
                      i32.const 1
                      i32.sub
                      i32.store offset=4
                      br 3 (;@6;)
                    end
                    local.get 4
                    local.get 8
                    i32.store offset=4
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 6
                  i32.store offset=8
                  local.get 5
                  local.get 8
                  i32.le_s
                  br_if 1 (;@6;)
                  local.get 0
                  local.get 4
                  local.get 15
                  local.get 4
                  i32.load offset=12
                  local.get 8
                  local.get 5
                  call $fn_3053
                  local.get 4
                  i32.load offset=20
                  local.set 4
                end
                local.get 6
                local.set 5
                br 3 (;@3;)
              end
              local.get 7
              br_if 0 (;@5;)
            end
          end
          local.get 6
          local.set 5
          i32.const 0
          local.set 4
        end
        local.get 0
        local.get 4
        local.get 14
        local.get 2
        local.get 5
        local.get 8
        call $fn_3053
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 0
        i32.load offset=12
        i32.lt_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4501
  (func $fn_4501 (type 17) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 f32 f32 f32 i64 i64)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 12
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.mul
      local.tee 17
      i64.extend_i32_s
      local.tee 64
      i32.const 2
      call $via_image_encode_to_bytes_282
      local.tee 19
      i32.eqz
      br_if 0 (;@1;)
      i64.const 1
      i32.const 4356
      i32.const 4
      local.get 3
      i32.shl
      i32.const 4356
      i32.add
      local.get 3
      i32.const 0
      i32.le_s
      select
      call $via_image_encode_to_bytes_619
      local.set 16
      i64.const 1
      i32.const 16652
      call $via_image_encode_to_bytes_619
      local.set 10
      i32.const 0
      local.set 1
      block  ;; label = @2
        local.get 16
        i32.eqz
        br_if 0 (;@2;)
        local.get 10
        i32.eqz
        br_if 0 (;@2;)
        local.get 16
        local.get 16
        i32.const 3236
        i32.add
        i32.store offset=3232
        local.get 3
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          local.get 12
          i32.const 44
          i32.add
          local.get 3
          call $fn_1449
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 12
        i32.const 68
        i32.add
        local.get 5
        call $fn_1923
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 3
            call $fn_1926
            local.tee 7
            if  ;; label = @5
              local.get 7
              local.get 3
              call $fn_3054
              local.get 12
              i32.load offset=68
              local.tee 1
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 7
                  local.get 1
                  i32.const 5317
                  local.get 0
                  call $fn_2347
                  local.get 12
                  local.get 12
                  i32.load offset=68
                  i32.const 8
                  i32.add
                  local.tee 1
                  i32.store offset=68
                  local.get 12
                  i32.load offset=76
                  local.get 1
                  i32.eq
                  if  ;; label = @8
                    local.get 12
                    i32.const 68
                    i32.add
                    call $fn_1922
                    local.get 12
                    i32.load offset=68
                    local.set 1
                  end
                  local.get 1
                  br_if 0 (;@7;)
                end
              end
              local.get 16
              i32.load offset=3232
              local.set 13
              block  ;; label = @6
                block  ;; label = @7
                  i32.const 280
                  i32.const 1
                  local.get 7
                  i32.load offset=3236
                  local.tee 1
                  i32.shl
                  i32.const 280
                  i32.add
                  local.get 1
                  i32.const 0
                  i32.le_s
                  select
                  local.tee 8
                  i32.const 0
                  i32.gt_s
                  if  ;; label = @8
                    local.get 7
                    i32.load
                    local.set 14
                    local.get 8
                    i32.const 2147483644
                    i32.and
                    local.set 9
                    i32.const 0
                    local.set 1
                    loop  ;; label = @9
                      local.get 14
                      local.get 1
                      i32.const 2
                      i32.shl
                      i32.add
                      v128.load align=4
                      local.tee 58
                      local.get 56
                      i32x4.add
                      local.set 56
                      local.get 57
                      local.get 58
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      i32x4.ne
                      i32x4.sub
                      local.set 57
                      local.get 1
                      i32.const 4
                      i32.add
                      local.tee 1
                      local.get 9
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    local.get 57
                    local.get 57
                    local.get 56
                    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                    i32x4.add
                    local.tee 57
                    local.get 57
                    local.get 56
                    i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                    i32x4.add
                    i32x4.extract_lane 0
                    local.set 1
                    local.get 56
                    local.get 56
                    local.get 56
                    i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                    i32x4.add
                    local.tee 56
                    local.get 56
                    local.get 56
                    i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                    i32x4.add
                    i32x4.extract_lane 0
                    local.set 11
                    local.get 8
                    local.get 9
                    i32.ne
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 14
                        local.get 9
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        local.tee 15
                        local.get 11
                        i32.add
                        local.set 11
                        local.get 1
                        local.get 15
                        i32.const 0
                        i32.ne
                        i32.add
                        local.set 1
                        local.get 9
                        i32.const 1
                        i32.add
                        local.tee 9
                        local.get 8
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 1
                    i32.const 1
                    i32.gt_u
                    br_if 1 (;@7;)
                  end
                  local.get 8
                  i32.const 2
                  i32.shl
                  local.tee 1
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 13
                  i32.const 0
                  local.get 1
                  memory.fill
                  br 1 (;@6;)
                end
                block (result f32)  ;; label = @7
                  local.get 11
                  i32.const 255
                  i32.le_u
                  if  ;; label = @8
                    local.get 11
                    i32.const 2
                    i32.shl
                    i32.const 831056
                    i32.add
                    f32.load
                    br 1 (;@7;)
                  end
                  local.get 11
                  i32.const 1868088
                  i32.load
                  call_indirect (type 24)
                end
                local.set 60
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  block (result f32)  ;; label = @8
                    local.get 14
                    local.get 1
                    i32.const 2
                    i32.shl
                    local.tee 11
                    i32.add
                    i32.load
                    local.tee 9
                    i32.const 255
                    i32.le_u
                    if  ;; label = @9
                      local.get 9
                      i32.const 2
                      i32.shl
                      i32.const 831056
                      i32.add
                      f32.load
                      br 1 (;@8;)
                    end
                    local.get 9
                    i32.const 1868088
                    i32.load
                    call_indirect (type 24)
                  end
                  local.set 61
                  local.get 11
                  local.get 13
                  i32.add
                  local.get 60
                  local.get 61
                  f32.sub
                  f32.store
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 8
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 7
              i32.const 20
              i32.add
              local.set 9
              local.get 7
              i32.const 4
              i32.add
              local.set 8
              i32.const 0
              local.set 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.set 57
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.set 56
              loop  ;; label = @6
                local.get 9
                local.get 1
                i32.const 2
                i32.shl
                local.tee 11
                i32.add
                v128.load align=4
                local.tee 58
                local.get 8
                local.get 11
                i32.add
                v128.load align=4
                local.tee 59
                local.get 57
                i32x4.add
                i32x4.add
                local.set 57
                local.get 56
                local.get 59
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                i32x4.ne
                i32x4.sub
                local.get 58
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                i32x4.ne
                i32x4.sub
                local.set 56
                local.get 1
                i32.const 8
                i32.add
                local.tee 1
                i32.const 256
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 16
              i32.const 1024
              i32.add
              local.set 22
              block  ;; label = @6
                local.get 56
                local.get 56
                local.get 56
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                i32x4.add
                local.tee 56
                local.get 56
                local.get 56
                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                i32x4.add
                i32x4.extract_lane 0
                i32.const 1
                i32.le_u
                if  ;; label = @7
                  local.get 22
                  i32.const 0
                  i32.const 1024
                  memory.fill
                  br 1 (;@6;)
                end
                block (result f32)  ;; label = @7
                  local.get 57
                  local.get 57
                  local.get 56
                  i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                  i32x4.add
                  local.tee 56
                  local.get 56
                  local.get 56
                  i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                  i32x4.add
                  i32x4.extract_lane 0
                  local.tee 1
                  i32.const 255
                  i32.le_u
                  if  ;; label = @8
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.const 831056
                    i32.add
                    f32.load
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 1868088
                  i32.load
                  call_indirect (type 24)
                end
                local.set 60
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  block (result f32)  ;; label = @8
                    local.get 8
                    local.get 1
                    i32.const 2
                    i32.shl
                    local.tee 11
                    i32.add
                    i32.load
                    local.tee 9
                    i32.const 255
                    i32.le_u
                    if  ;; label = @9
                      local.get 9
                      i32.const 2
                      i32.shl
                      i32.const 831056
                      i32.add
                      f32.load
                      br 1 (;@8;)
                    end
                    local.get 9
                    i32.const 1868088
                    i32.load
                    call_indirect (type 24)
                  end
                  local.set 61
                  local.get 11
                  local.get 22
                  i32.add
                  local.get 60
                  local.get 61
                  f32.sub
                  f32.store
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  i32.const 256
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 7
              i32.const 1044
              i32.add
              local.set 9
              local.get 7
              i32.const 1028
              i32.add
              local.set 8
              i32.const 0
              local.set 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.set 57
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.set 56
              loop  ;; label = @6
                local.get 9
                local.get 1
                i32.const 2
                i32.shl
                local.tee 11
                i32.add
                v128.load align=4
                local.tee 58
                local.get 8
                local.get 11
                i32.add
                v128.load align=4
                local.tee 59
                local.get 57
                i32x4.add
                i32x4.add
                local.set 57
                local.get 56
                local.get 59
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                i32x4.ne
                i32x4.sub
                local.get 58
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                i32x4.ne
                i32x4.sub
                local.set 56
                local.get 1
                i32.const 8
                i32.add
                local.tee 1
                i32.const 256
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 16
              i32.const 2048
              i32.add
              local.set 25
              block  ;; label = @6
                local.get 56
                local.get 56
                local.get 56
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                i32x4.add
                local.tee 56
                local.get 56
                local.get 56
                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                i32x4.add
                i32x4.extract_lane 0
                i32.const 1
                i32.le_u
                if  ;; label = @7
                  local.get 25
                  i32.const 0
                  i32.const 1024
                  memory.fill
                  br 1 (;@6;)
                end
                block (result f32)  ;; label = @7
                  local.get 57
                  local.get 57
                  local.get 56
                  i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                  i32x4.add
                  local.tee 56
                  local.get 56
                  local.get 56
                  i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                  i32x4.add
                  i32x4.extract_lane 0
                  local.tee 1
                  i32.const 255
                  i32.le_u
                  if  ;; label = @8
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.const 831056
                    i32.add
                    f32.load
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 1868088
                  i32.load
                  call_indirect (type 24)
                end
                local.set 60
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  block (result f32)  ;; label = @8
                    local.get 8
                    local.get 1
                    i32.const 2
                    i32.shl
                    local.tee 11
                    i32.add
                    i32.load
                    local.tee 9
                    i32.const 255
                    i32.le_u
                    if  ;; label = @9
                      local.get 9
                      i32.const 2
                      i32.shl
                      i32.const 831056
                      i32.add
                      f32.load
                      br 1 (;@8;)
                    end
                    local.get 9
                    i32.const 1868088
                    i32.load
                    call_indirect (type 24)
                  end
                  local.set 61
                  local.get 11
                  local.get 25
                  i32.add
                  local.get 60
                  local.get 61
                  f32.sub
                  f32.store
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  i32.const 256
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 7
              i32.const 2068
              i32.add
              local.set 9
              local.get 7
              i32.const 2052
              i32.add
              local.set 8
              i32.const 0
              local.set 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.set 57
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.set 56
              loop  ;; label = @6
                local.get 9
                local.get 1
                i32.const 2
                i32.shl
                local.tee 11
                i32.add
                v128.load align=4
                local.tee 58
                local.get 8
                local.get 11
                i32.add
                v128.load align=4
                local.tee 59
                local.get 57
                i32x4.add
                i32x4.add
                local.set 57
                local.get 56
                local.get 59
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                i32x4.ne
                i32x4.sub
                local.get 58
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                i32x4.ne
                i32x4.sub
                local.set 56
                local.get 1
                i32.const 8
                i32.add
                local.tee 1
                i32.const 256
                i32.ne
                br_if 0 (;@6;)
              end
              block  ;; label = @6
                local.get 56
                local.get 56
                local.get 56
                i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                i32x4.add
                local.tee 56
                local.get 56
                local.get 56
                i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                i32x4.add
                i32x4.extract_lane 0
                i32.const 1
                i32.le_u
                if  ;; label = @7
                  local.get 16
                  i32.const 0
                  i32.const 1024
                  memory.fill
                  br 1 (;@6;)
                end
                block (result f32)  ;; label = @7
                  local.get 57
                  local.get 57
                  local.get 56
                  i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
                  i32x4.add
                  local.tee 56
                  local.get 56
                  local.get 56
                  i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
                  i32x4.add
                  i32x4.extract_lane 0
                  local.tee 1
                  i32.const 255
                  i32.le_u
                  if  ;; label = @8
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.const 831056
                    i32.add
                    f32.load
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 1868088
                  i32.load
                  call_indirect (type 24)
                end
                local.set 60
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  block (result f32)  ;; label = @8
                    local.get 8
                    local.get 1
                    i32.const 2
                    i32.shl
                    local.tee 11
                    i32.add
                    i32.load
                    local.tee 9
                    i32.const 255
                    i32.le_u
                    if  ;; label = @9
                      local.get 9
                      i32.const 2
                      i32.shl
                      i32.const 831056
                      i32.add
                      f32.load
                      br 1 (;@8;)
                    end
                    local.get 9
                    i32.const 1868088
                    i32.load
                    call_indirect (type 24)
                  end
                  local.set 61
                  local.get 11
                  local.get 16
                  i32.add
                  local.get 60
                  local.get 61
                  f32.sub
                  f32.store
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  i32.const 256
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 16
              i32.const 3072
              i32.add
              local.set 26
              block  ;; label = @6
                local.get 7
                i32.load offset=3080
                local.tee 1
                i32.const 0
                i32.ne
                local.get 7
                i32.load offset=3076
                local.tee 8
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3084
                local.tee 9
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3088
                local.tee 11
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3092
                local.tee 14
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3096
                local.tee 13
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3100
                local.tee 15
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3104
                local.tee 20
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3108
                local.tee 23
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3112
                local.tee 21
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3116
                local.tee 18
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3120
                local.tee 27
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3124
                local.tee 28
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3128
                local.tee 29
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3132
                local.tee 24
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3136
                local.tee 30
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3140
                local.tee 31
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3144
                local.tee 33
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3148
                local.tee 34
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3152
                local.tee 35
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3156
                local.tee 36
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3160
                local.tee 37
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3164
                local.tee 38
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3168
                local.tee 39
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3172
                local.tee 40
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3176
                local.tee 41
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3180
                local.tee 42
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3184
                local.tee 43
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3188
                local.tee 44
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3192
                local.tee 45
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3196
                local.tee 46
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3200
                local.tee 47
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3204
                local.tee 48
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3208
                local.tee 49
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3212
                local.tee 50
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3216
                local.tee 51
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3220
                local.tee 52
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3224
                local.tee 53
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3228
                local.tee 54
                i32.const 0
                i32.ne
                i32.add
                local.get 7
                i32.load offset=3232
                local.tee 55
                i32.const 0
                i32.ne
                i32.add
                i32.const 1
                i32.le_u
                if  ;; label = @7
                  local.get 26
                  i32.const 0
                  i32.const 160
                  memory.fill
                  br 1 (;@6;)
                end
                block (result f32)  ;; label = @7
                  local.get 1
                  local.get 8
                  i32.add
                  local.get 9
                  i32.add
                  local.get 11
                  i32.add
                  local.get 14
                  i32.add
                  local.get 13
                  i32.add
                  local.get 15
                  i32.add
                  local.get 20
                  i32.add
                  local.get 23
                  i32.add
                  local.get 21
                  i32.add
                  local.get 18
                  i32.add
                  local.get 27
                  i32.add
                  local.get 28
                  i32.add
                  local.get 29
                  i32.add
                  local.get 24
                  i32.add
                  local.get 30
                  i32.add
                  local.get 31
                  i32.add
                  local.get 33
                  i32.add
                  local.get 34
                  i32.add
                  local.get 35
                  i32.add
                  local.get 36
                  i32.add
                  local.get 37
                  i32.add
                  local.get 38
                  i32.add
                  local.get 39
                  i32.add
                  local.get 40
                  i32.add
                  local.get 41
                  i32.add
                  local.get 42
                  i32.add
                  local.get 43
                  i32.add
                  local.get 44
                  i32.add
                  local.get 45
                  i32.add
                  local.get 46
                  i32.add
                  local.get 47
                  i32.add
                  local.get 48
                  i32.add
                  local.get 49
                  i32.add
                  local.get 50
                  i32.add
                  local.get 51
                  i32.add
                  local.get 52
                  i32.add
                  local.get 53
                  i32.add
                  local.get 54
                  i32.add
                  local.get 55
                  i32.add
                  local.tee 1
                  i32.const 255
                  i32.le_u
                  if  ;; label = @8
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.const 831056
                    i32.add
                    f32.load
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const 1868088
                  i32.load
                  call_indirect (type 24)
                end
                local.set 60
                local.get 7
                i32.const 3076
                i32.add
                local.set 9
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  block (result f32)  ;; label = @8
                    local.get 9
                    local.get 1
                    i32.const 2
                    i32.shl
                    local.tee 11
                    i32.add
                    i32.load
                    local.tee 8
                    i32.const 255
                    i32.le_u
                    if  ;; label = @9
                      local.get 8
                      i32.const 2
                      i32.shl
                      i32.const 831056
                      i32.add
                      f32.load
                      br 1 (;@8;)
                    end
                    local.get 8
                    i32.const 1868088
                    i32.load
                    call_indirect (type 24)
                  end
                  local.set 61
                  local.get 11
                  local.get 26
                  i32.add
                  local.get 60
                  local.get 61
                  f32.sub
                  f32.store
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  i32.const 40
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 7
              call $free
              i32.const 0
              local.set 7
              local.get 10
              i32.const 0
              i32.store offset=8
              local.get 10
              i32.const 0
              i32.store offset=16396
              local.get 10
              i32.const 0
              i32.store offset=16648
              local.get 10
              local.get 10
              i32.const 16620
              i32.add
              local.tee 27
              i32.store offset=16644
              local.get 10
              local.get 10
              i32.const 16596
              i32.add
              i32.store offset=16640
              local.get 10
              local.get 10
              i32.const 16572
              i32.add
              i32.store offset=16616
              local.get 10
              local.get 10
              i32.const 16548
              i32.add
              i32.store offset=16592
              local.get 10
              local.get 10
              i32.const 16524
              i32.add
              i32.store offset=16568
              local.get 10
              local.get 10
              i32.const 16500
              i32.add
              i32.store offset=16544
              local.get 10
              local.get 10
              i32.const 16476
              i32.add
              i32.store offset=16520
              local.get 10
              local.get 10
              i32.const 16452
              i32.add
              i32.store offset=16496
              local.get 10
              local.get 10
              i32.const 16428
              i32.add
              i32.store offset=16472
              local.get 10
              local.get 10
              i32.const 16404
              i32.add
              local.tee 28
              i32.store offset=16448
              local.get 10
              i32.const 0
              i32.store offset=16424
              local.get 10
              local.get 19
              i32.store offset=16400
              local.get 10
              i64.const 0
              i64.store align=4
              i32.const 4095
              local.get 17
              local.get 17
              i32.const 4095
              i32.ge_s
              select
              local.set 11
              block  ;; label = @6
                local.get 17
                i32.const 0
                i32.le_s
                if  ;; label = @7
                  local.get 10
                  i32.const 1
                  i32.store offset=12
                  i64.const 1
                  local.set 63
                  br 1 (;@6;)
                end
                local.get 10
                i32.const 16
                i32.add
                local.set 8
                local.get 16
                i32.load offset=3232
                i32.const 1024
                i32.add
                local.set 9
                i32.const 0
                local.set 1
                loop  ;; label = @7
                  local.get 8
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 9
                  block (result i32)  ;; label = @8
                    local.get 1
                    i32.const 511
                    i32.le_u
                    if  ;; label = @9
                      local.get 1
                      i32.const 1
                      i32.shl
                      i32.const 833104
                      i32.add
                      local.tee 14
                      i32.load8_s offset=1
                      local.set 7
                      local.get 14
                      i32.load8_s
                      br 1 (;@8;)
                    end
                    local.get 1
                    i32.const 1
                    i32.sub
                    local.tee 7
                    i32.const 30
                    local.get 7
                    i32.clz
                    local.tee 14
                    i32.sub
                    local.tee 7
                    i32.shr_u
                    i32.const 1
                    i32.and
                    local.get 14
                    i32.const 1
                    i32.shl
                    i32.or
                    i32.const 62
                    i32.xor
                  end
                  i32.const 2
                  i32.shl
                  i32.add
                  f32.load
                  local.get 7
                  f32.convert_i32_s
                  f32.add
                  f32.store
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 11
                  i32.ne
                  br_if 0 (;@7;)
                end
                i32.const 1
                local.set 7
                local.get 10
                i32.const 1
                i32.store offset=12
                local.get 17
                i32.const 1
                i32.eq
                if  ;; label = @7
                  i64.const 1
                  local.set 63
                  i32.const 0
                  local.set 7
                  br 1 (;@6;)
                end
                local.get 11
                i32.const 1
                i32.sub
                local.tee 1
                i32.const 1
                i32.and
                local.set 14
                local.get 8
                f32.load
                local.set 60
                block  ;; label = @7
                  local.get 17
                  i32.const 2
                  i32.eq
                  if  ;; label = @8
                    i32.const 1
                    local.set 1
                    br 1 (;@7;)
                  end
                  local.get 1
                  i32.const -2
                  i32.and
                  local.set 13
                  i32.const 0
                  local.set 9
                  i32.const 1
                  local.set 1
                  loop  ;; label = @8
                    local.get 60
                    local.get 8
                    local.get 1
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 15
                    f32.load
                    local.tee 61
                    f32.ne
                    if  ;; label = @9
                      local.get 10
                      local.get 7
                      i32.const 1
                      i32.add
                      local.tee 7
                      i32.store offset=12
                    end
                    local.get 61
                    local.get 15
                    f32.load offset=4
                    local.tee 60
                    f32.ne
                    if  ;; label = @9
                      local.get 10
                      local.get 7
                      i32.const 1
                      i32.add
                      local.tee 7
                      i32.store offset=12
                    end
                    local.get 1
                    i32.const 2
                    i32.add
                    local.set 1
                    local.get 9
                    i32.const 2
                    i32.add
                    local.tee 9
                    local.get 13
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                block  ;; label = @7
                  local.get 14
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 8
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  f32.load
                  local.get 60
                  f32.eq
                  br_if 0 (;@7;)
                  local.get 10
                  local.get 7
                  i32.const 1
                  i32.add
                  local.tee 7
                  i32.store offset=12
                end
                local.get 7
                i64.extend_i32_u
                local.set 63
                i32.const 1
                local.set 7
              end
              local.get 10
              local.get 63
              i32.const 12
              call $via_image_encode_to_bytes_282
              local.tee 1
              i32.store offset=8
              local.get 1
              i32.eqz
              br_if 1 (;@4;)
              local.get 1
              i64.const 4294967296
              i64.store offset=4 align=4
              local.get 1
              local.get 10
              f32.load offset=16
              local.tee 60
              f32.store
              block  ;; label = @6
                local.get 7
                i32.eqz
                br_if 0 (;@6;)
                local.get 10
                i32.const 16
                i32.add
                local.set 9
                i32.const 1
                local.set 7
                local.get 11
                i32.const 1
                i32.sub
                local.tee 8
                i32.const 1
                i32.and
                local.get 17
                i32.const 2
                i32.ne
                if  ;; label = @7
                  local.get 8
                  i32.const -2
                  i32.and
                  local.set 13
                  i32.const 0
                  local.set 8
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 60
                      local.get 9
                      local.get 7
                      i32.const 2
                      i32.shl
                      i32.add
                      f32.load
                      local.tee 61
                      f32.eq
                      if  ;; label = @10
                        local.get 60
                        local.set 61
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 61
                      f32.store offset=12
                      local.get 1
                      local.get 7
                      i32.store offset=16
                      local.get 1
                      i32.const 12
                      i32.add
                      local.set 1
                    end
                    local.get 1
                    local.get 7
                    i32.const 1
                    i32.add
                    local.tee 11
                    i32.store offset=8
                    block  ;; label = @9
                      local.get 61
                      local.get 9
                      local.get 11
                      i32.const 2
                      i32.shl
                      i32.add
                      f32.load
                      local.tee 60
                      f32.eq
                      if  ;; label = @10
                        local.get 61
                        local.set 60
                        br 1 (;@9;)
                      end
                      local.get 1
                      local.get 60
                      f32.store offset=12
                      local.get 1
                      local.get 11
                      i32.store offset=16
                      local.get 1
                      i32.const 12
                      i32.add
                      local.set 1
                    end
                    local.get 1
                    local.get 7
                    i32.const 2
                    i32.add
                    local.tee 7
                    i32.store offset=8
                    local.get 8
                    i32.const 2
                    i32.add
                    local.tee 8
                    local.get 13
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                i32.eqz
                br_if 0 (;@6;)
                local.get 60
                local.get 9
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                f32.load
                local.tee 61
                f32.ne
                if (result i32)  ;; label = @7
                  local.get 1
                  local.get 61
                  f32.store offset=12
                  local.get 1
                  local.get 7
                  i32.store offset=16
                  local.get 1
                  i32.const 12
                  i32.add
                else
                  local.get 1
                end
                local.get 7
                i32.const 1
                i32.add
                i32.store offset=8
              end
              local.get 10
              local.get 64
              i32.const 4
              call $via_image_encode_to_bytes_282
              local.tee 8
              i32.store offset=16396
              local.get 8
              i32.eqz
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 17
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                i32.const 0
                local.set 1
                local.get 17
                i32.const 4
                i32.ge_u
                if  ;; label = @7
                  local.get 17
                  i32.const 2147483644
                  i32.and
                  local.set 1
                  i32.const 0
                  local.set 7
                  loop  ;; label = @8
                    local.get 8
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    v128.const i32x4 0x7f7fffff 0x7f7fffff 0x7f7fffff 0x7f7fffff
                    v128.store align=4
                    local.get 7
                    i32.const 4
                    i32.add
                    local.tee 7
                    local.get 1
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 1
                  local.get 17
                  i32.eq
                  br_if 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 8
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.const 2139095039
                  i32.store
                  local.get 1
                  i32.const 1
                  i32.add
                  local.tee 1
                  local.get 17
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 19
              i32.const 0
              i32.store16
              local.get 2
              i32.load
              local.set 1
              block (result f32)  ;; label = @6
                local.get 3
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 12
                  i32.load offset=44
                  local.get 1
                  i32.const 506832829
                  i32.mul
                  local.get 12
                  i32.load offset=48
                  i32.shr_u
                  local.tee 7
                  i32.const 2
                  i32.shl
                  i32.add
                  local.set 9
                  block  ;; label = @8
                    local.get 7
                    i32.const 0
                    i32.lt_s
                    br_if 0 (;@8;)
                    local.get 9
                    i32.load
                    local.get 1
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 16
                    i32.load offset=3232
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const 1120
                    i32.add
                    f32.load
                    f32.const 0x1.5c28f6p-1 (;=0.68;)
                    f32.mul
                    br 2 (;@6;)
                  end
                  local.get 9
                  local.get 1
                  i32.store
                end
                local.get 16
                local.get 1
                i32.const 22
                i32.shr_u
                i32.const 1020
                i32.and
                i32.add
                f32.load
                local.get 22
                local.get 1
                i32.const 14
                i32.shr_u
                i32.const 1020
                i32.and
                i32.add
                f32.load
                f32.add
                local.get 16
                i32.load offset=3232
                local.get 1
                i32.const 6
                i32.shr_u
                i32.const 1020
                i32.and
                i32.add
                f32.load
                f32.add
                local.get 25
                local.get 1
                i32.const 255
                i32.and
                i32.const 2
                i32.shl
                i32.add
                f32.load
                f32.add
                f32.const 0x1.a3d70ap-1 (;=0.82;)
                f32.mul
              end
              local.set 60
              local.get 60
              local.get 8
              f32.load
              f32.lt
              if  ;; label = @6
                local.get 8
                local.get 60
                f32.const 0x0p+0 (;=0;)
                f32.add
                f32.store
                local.get 19
                i32.const 1
                i32.store16
              end
              local.get 17
              i32.const 2
              i32.ge_s
              if  ;; label = @6
                f32.const -0x1p+0 (;=-1;)
                local.set 60
                i32.const -1
                local.set 8
                i32.const 0
                local.set 15
                i32.const 1
                local.set 9
                local.get 3
                i32.const 0
                i32.le_s
                local.set 29
                i32.const -1
                local.set 11
                i32.const -1
                local.set 14
                loop  ;; label = @7
                  local.get 11
                  local.set 1
                  local.get 4
                  i32.load
                  local.tee 21
                  local.get 9
                  i32.const 2
                  i32.shl
                  local.tee 23
                  i32.add
                  i32.load
                  local.set 13
                  local.get 2
                  local.get 23
                  i32.add
                  i32.load
                  local.set 7
                  local.get 13
                  i32.const 4095
                  i32.and
                  local.set 11
                  local.get 10
                  i32.load offset=16396
                  local.tee 20
                  local.get 9
                  i32.const 1
                  i32.sub
                  local.tee 24
                  i32.const 2
                  i32.shl
                  i32.add
                  f32.load
                  local.tee 61
                  block (result f32)  ;; label = @8
                    local.get 29
                    i32.eqz
                    if  ;; label = @9
                      local.get 7
                      i32.const 506832829
                      i32.mul
                      local.get 12
                      i32.load offset=48
                      i32.shr_u
                      local.tee 30
                      i32.const 2
                      i32.shl
                      local.tee 31
                      local.get 12
                      i32.load offset=44
                      i32.add
                      local.set 18
                      block  ;; label = @10
                        local.get 30
                        i32.const 0
                        i32.lt_s
                        br_if 0 (;@10;)
                        local.get 18
                        i32.load
                        local.get 7
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 16
                        i32.load offset=3232
                        local.get 31
                        i32.add
                        i32.const 1120
                        i32.add
                        f32.load
                        f32.const 0x1.5c28f6p-1 (;=0.68;)
                        f32.mul
                        br 2 (;@8;)
                      end
                      local.get 18
                      local.get 7
                      i32.store
                    end
                    local.get 16
                    local.get 7
                    i32.const 22
                    i32.shr_u
                    i32.const 1020
                    i32.and
                    i32.add
                    f32.load
                    local.get 22
                    local.get 7
                    i32.const 14
                    i32.shr_u
                    i32.const 1020
                    i32.and
                    i32.add
                    f32.load
                    f32.add
                    local.get 16
                    i32.load offset=3232
                    local.get 7
                    i32.const 6
                    i32.shr_u
                    i32.const 1020
                    i32.and
                    i32.add
                    f32.load
                    f32.add
                    local.get 25
                    local.get 7
                    i32.const 255
                    i32.and
                    i32.const 2
                    i32.shl
                    i32.add
                    f32.load
                    f32.add
                    f32.const 0x1.a3d70ap-1 (;=0.82;)
                    f32.mul
                  end
                  f32.add
                  local.tee 62
                  local.get 20
                  local.get 23
                  i32.add
                  local.tee 7
                  f32.load
                  f32.lt
                  if  ;; label = @8
                    local.get 7
                    local.get 62
                    f32.store
                    local.get 19
                    local.get 9
                    i32.const 1
                    i32.shl
                    i32.add
                    i32.const 1
                    i32.store16
                  end
                  local.get 14
                  local.set 7
                  local.get 13
                  i32.const 12
                  i32.shr_u
                  local.set 14
                  block  ;; label = @8
                    local.get 11
                    i32.const 2
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 7
                    local.get 14
                    i32.ne
                    if  ;; label = @9
                      local.get 10
                      local.get 61
                      local.get 26
                      block (result i32)  ;; label = @10
                        local.get 0
                        local.get 14
                        call $fn_4498
                        local.tee 1
                        i32.const 511
                        i32.le_s
                        if  ;; label = @11
                          local.get 1
                          i32.const 1
                          i32.shl
                          i32.const 833104
                          i32.add
                          local.tee 7
                          i32.load8_s offset=1
                          local.set 1
                          local.get 7
                          i32.load8_s
                          br 1 (;@10;)
                        end
                        local.get 1
                        i32.const 1
                        i32.sub
                        local.tee 1
                        i32.const 30
                        local.get 1
                        i32.clz
                        local.tee 7
                        i32.sub
                        local.tee 1
                        i32.shr_u
                        i32.const 1
                        i32.and
                        local.get 7
                        i32.const 1
                        i32.shl
                        i32.or
                        i32.const 62
                        i32.xor
                      end
                      i32.const 2
                      i32.shl
                      i32.add
                      f32.load
                      local.get 1
                      f32.convert_i32_s
                      f32.add
                      local.tee 60
                      f32.add
                      local.get 9
                      local.get 11
                      call $fn_4500
                      i32.const 1
                      local.set 8
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 9
                    i32.add
                    i32.const 2
                    i32.sub
                    local.get 15
                    local.get 8
                    select
                    local.set 15
                    i32.const 0
                    local.set 8
                    local.get 11
                    local.get 24
                    i32.add
                    local.get 15
                    i32.le_s
                    br_if 0 (;@8;)
                    block (result i32)  ;; label = @9
                      i32.const 0
                      local.get 15
                      local.get 9
                      local.tee 1
                      i32.lt_s
                      br_if 0 (;@9;)
                      drop
                      local.get 15
                      i32.const 1
                      i32.add
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 7
                          local.get 21
                          local.get 1
                          i32.const 1
                          i32.add
                          local.tee 13
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.tee 18
                          i32.const 12
                          i32.shr_u
                          i32.eq
                          if  ;; label = @12
                            local.get 1
                            local.get 15
                            i32.eq
                            local.get 13
                            local.set 1
                            i32.eqz
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                        end
                        local.get 21
                        local.get 1
                        i32.const 2
                        i32.shl
                        i32.add
                        i32.load
                        i32.const 4095
                        i32.and
                        br 1 (;@9;)
                      end
                      local.set 1
                      local.get 18
                      i32.const 4095
                      i32.and
                    end
                    local.set 21
                    local.get 1
                    i32.const 1
                    i32.sub
                    local.set 15
                    block  ;; label = @9
                      local.get 10
                      i32.load
                      local.tee 7
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 20
                      local.get 15
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 18
                      local.get 7
                      local.set 8
                      loop  ;; label = @10
                        local.get 1
                        local.get 8
                        local.tee 13
                        i32.load offset=4
                        i32.gt_s
                        if  ;; label = @11
                          local.get 8
                          i32.load offset=20
                          local.set 8
                          block  ;; label = @12
                            local.get 13
                            i32.load offset=8
                            local.get 1
                            i32.lt_s
                            br_if 0 (;@12;)
                            local.get 13
                            f32.load
                            local.tee 61
                            local.get 18
                            f32.load
                            f32.lt
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 13
                            i32.load offset=12
                            local.set 13
                            local.get 18
                            local.get 61
                            f32.store
                            local.get 10
                            i32.load offset=16400
                            local.get 15
                            i32.const 1
                            i32.shl
                            i32.add
                            local.get 15
                            local.get 13
                            i32.sub
                            i32.const 1
                            i32.add
                            i32.store16
                          end
                          local.get 8
                          br_if 1 (;@10;)
                        end
                      end
                      local.get 20
                      local.get 1
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 13
                      loop  ;; label = @10
                        local.get 7
                        local.tee 8
                        i32.load offset=4
                        local.get 1
                        i32.gt_s
                        br_if 1 (;@9;)
                        local.get 7
                        i32.load offset=20
                        local.set 7
                        block  ;; label = @11
                          local.get 8
                          i32.load offset=8
                          local.get 1
                          i32.le_s
                          br_if 0 (;@11;)
                          local.get 8
                          f32.load
                          local.tee 61
                          local.get 13
                          f32.load
                          f32.lt
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 8
                          i32.load offset=12
                          local.set 8
                          local.get 13
                          local.get 61
                          f32.store
                          local.get 10
                          i32.load offset=16400
                          local.get 1
                          i32.const 1
                          i32.shl
                          i32.add
                          local.get 1
                          local.get 8
                          i32.sub
                          i32.const 1
                          i32.add
                          i32.store16
                        end
                        local.get 7
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 10
                    local.get 60
                    local.get 20
                    local.get 15
                    i32.const 2
                    i32.shl
                    i32.add
                    f32.load
                    f32.add
                    local.get 1
                    local.get 21
                    call $fn_4500
                    local.get 15
                    local.get 21
                    i32.add
                    local.set 15
                    i32.const 0
                    local.set 8
                  end
                  block  ;; label = @8
                    local.get 10
                    i32.load
                    local.tee 7
                    i32.eqz
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 7
                      local.tee 1
                      i32.load offset=4
                      local.get 9
                      i32.gt_s
                      br_if 1 (;@8;)
                      local.get 1
                      i32.load offset=20
                      local.set 7
                      block  ;; label = @10
                        local.get 9
                        local.get 1
                        i32.load offset=8
                        i32.ge_s
                        if  ;; label = @11
                          block  ;; label = @12
                            local.get 1
                            i32.load offset=16
                            local.tee 13
                            if  ;; label = @13
                              local.get 13
                              local.get 7
                              i32.store offset=20
                              br 1 (;@12;)
                            end
                            local.get 10
                            local.get 7
                            i32.store
                          end
                          local.get 7
                          if  ;; label = @12
                            local.get 7
                            local.get 13
                            i32.store offset=16
                          end
                          local.get 10
                          i32.const 16648
                          i32.const 16648
                          i32.const 16644
                          local.get 1
                          local.get 27
                          i32.gt_u
                          select
                          local.get 1
                          local.get 28
                          i32.lt_u
                          select
                          i32.add
                          local.tee 13
                          i32.load
                          local.set 20
                          local.get 13
                          local.get 1
                          i32.store
                          local.get 1
                          local.get 20
                          i32.store offset=20
                          local.get 10
                          local.get 10
                          i32.load offset=4
                          i32.const 1
                          i32.sub
                          i32.store offset=4
                          br 1 (;@10;)
                        end
                        local.get 1
                        f32.load
                        local.tee 61
                        local.get 10
                        i32.load offset=16396
                        local.get 23
                        i32.add
                        local.tee 13
                        f32.load
                        f32.lt
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 1
                        i32.load offset=12
                        local.set 1
                        local.get 13
                        local.get 61
                        f32.store
                        local.get 10
                        i32.load offset=16400
                        local.get 9
                        i32.const 1
                        i32.shl
                        i32.add
                        local.get 9
                        local.get 1
                        i32.sub
                        i32.const 1
                        i32.add
                        i32.store16
                      end
                      local.get 7
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 9
                  i32.const 1
                  i32.add
                  local.tee 9
                  local.get 17
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 5
              i32.load offset=4
              i32.eqz
              br 2 (;@3;)
            end
            i32.const 0
            call $free
            i32.const 0
            br 1 (;@3;)
          end
          local.get 10
          call $fn_4499
          i32.const 0
        end
        local.set 1
        local.get 3
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 12
        i32.const 44
        i32.add
        call $fn_1304
      end
      local.get 10
      call $fn_4499
      local.get 16
      call $free
      local.get 10
      call $free
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 19
      local.get 17
      i32.const 1
      i32.shl
      i32.add
      local.tee 5
      local.set 0
      local.get 19
      local.get 5
      i32.const 2
      i32.sub
      local.tee 1
      i32.le_u
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.const 2
          i32.sub
          local.tee 0
          local.get 1
          i32.load16_u
          local.tee 7
          i32.store16
          local.get 1
          local.get 7
          i32.const 1
          i32.shl
          i32.sub
          local.tee 1
          local.get 19
          i32.ge_u
          br_if 0 (;@3;)
        end
      end
      local.get 5
      local.get 0
      i32.sub
      i32.const 1
      i32.shr_s
      local.set 11
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 12
                  i32.const 68
                  i32.add
                  local.get 3
                  call $fn_1449
                  br_if 1 (;@6;)
                  br 6 (;@1;)
                end
                local.get 6
                i32.load offset=12
                local.tee 1
                if  ;; label = @7
                  local.get 1
                  local.get 6
                  i32.load offset=16
                  i32.store
                end
                local.get 6
                local.get 6
                i32.const 8
                i32.add
                local.tee 1
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                local.get 1
                i32x4.replace_lane 1
                v128.load32_lane 2
                v128.store offset=8 align=4
                i32.const 0
                local.set 1
                local.get 11
                i32.const 0
                i32.gt_s
                br_if 1 (;@5;)
                local.get 6
                i32.load offset=4
                i32.eqz
                local.set 32
                br 5 (;@1;)
              end
              local.get 6
              i32.load offset=12
              local.tee 1
              if  ;; label = @6
                local.get 1
                local.get 6
                i32.load offset=16
                i32.store
              end
              local.get 6
              local.get 6
              i32.const 8
              i32.add
              local.tee 1
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              local.get 1
              i32x4.replace_lane 1
              v128.load32_lane 2
              v128.store offset=8 align=4
              i32.const 0
              local.set 9
              local.get 11
              i32.const 0
              i32.gt_s
              br_if 1 (;@4;)
              local.get 6
              i32.load offset=4
              i32.eqz
              local.set 32
              br 3 (;@2;)
            end
            i32.const 0
            local.set 7
            loop  ;; label = @5
              block  ;; label = @6
                local.get 0
                local.get 1
                i32.const 1
                i32.shl
                i32.add
                i32.load16_u
                local.tee 5
                i32.const 1
                i32.ne
                if  ;; label = @7
                  local.get 4
                  i32.load
                  local.get 7
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.set 8
                  local.get 12
                  i32.const 2
                  i32.store8 offset=44
                  local.get 12
                  local.get 5
                  i32.store16 offset=46
                  local.get 12
                  local.get 8
                  i32.const 12
                  i32.shr_u
                  i32.store offset=48
                  local.get 12
                  local.get 12
                  i64.load offset=44 align=4
                  i64.store offset=16
                  local.get 6
                  local.get 12
                  i32.const 16
                  i32.add
                  call $fn_2345
                  br 1 (;@6;)
                end
                local.get 12
                local.get 2
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                i64.load32_u
                i64.const 32
                i64.shl
                i64.const 65536
                i64.or
                local.tee 63
                i64.store offset=8
                local.get 12
                local.get 63
                i64.store offset=56
                local.get 6
                local.get 12
                i32.const 8
                i32.add
                call $fn_2345
              end
              local.get 5
              local.get 7
              i32.add
              local.set 7
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
            br 1 (;@3;)
          end
          i32.const 0
          local.set 7
          loop  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 9
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.tee 5
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 7
                i32.const 2
                i32.shl
                local.tee 1
                local.get 4
                i32.load
                i32.add
                i32.load
                local.set 8
                local.get 12
                i32.const 2
                i32.store8 offset=44
                local.get 12
                local.get 5
                i32.store16 offset=46
                local.get 12
                local.get 8
                i32.const 12
                i32.shr_u
                i32.store offset=48
                local.get 12
                local.get 12
                i64.load offset=44 align=4
                i64.store offset=32
                local.get 6
                local.get 12
                i32.const 32
                i32.add
                call $fn_2345
                local.get 5
                i32.eqz
                br_if 1 (;@5;)
                local.get 5
                i32.const 65534
                i32.and
                local.set 10
                local.get 5
                i32.const 1
                i32.and
                local.get 1
                local.get 2
                i32.add
                local.tee 13
                i32.const 4
                i32.add
                local.set 17
                i32.const 0
                local.set 1
                local.get 12
                i32.load offset=68
                local.set 14
                i32.const 0
                local.set 8
                loop  ;; label = @7
                  local.get 14
                  local.get 13
                  local.get 1
                  i32.const 2
                  i32.shl
                  local.tee 15
                  i32.add
                  i32.load
                  local.tee 22
                  i32.const 506832829
                  i32.mul
                  local.get 12
                  i32.load offset=72
                  i32.shr_u
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 22
                  i32.store
                  local.get 14
                  local.get 15
                  local.get 17
                  i32.add
                  i32.load
                  local.tee 15
                  i32.const 506832829
                  i32.mul
                  local.get 12
                  i32.load offset=72
                  i32.shr_u
                  i32.const 2
                  i32.shl
                  i32.add
                  local.get 15
                  i32.store
                  local.get 1
                  i32.const 2
                  i32.add
                  local.set 1
                  local.get 8
                  i32.const 2
                  i32.add
                  local.tee 8
                  local.get 10
                  i32.ne
                  br_if 0 (;@7;)
                end
                i32.eqz
                br_if 1 (;@5;)
                local.get 14
                local.get 13
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 1
                i32.const 506832829
                i32.mul
                local.get 12
                i32.load offset=72
                i32.shr_u
                i32.const 2
                i32.shl
                i32.add
                local.get 1
                i32.store
                br 1 (;@5;)
              end
              local.get 12
              block (result i64)  ;; label = @6
                local.get 12
                i32.load offset=68
                local.get 2
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                local.tee 14
                i32.load
                local.tee 8
                i32.const 506832829
                i32.mul
                local.get 12
                i32.load offset=72
                i32.shr_u
                local.tee 1
                i32.const 2
                i32.shl
                i32.add
                local.tee 13
                i32.load
                local.get 8
                i32.eq
                if  ;; label = @7
                  i64.const 65537
                  local.get 1
                  i32.const 0
                  i32.ge_s
                  br_if 1 (;@6;)
                  drop
                end
                local.get 13
                local.get 8
                i32.store
                local.get 14
                i32.load
                local.set 1
                i64.const 65536
              end
              local.get 1
              i64.extend_i32_u
              i64.const 32
              i64.shl
              i64.or
              local.tee 63
              i64.store offset=24
              local.get 12
              local.get 63
              i64.store offset=56
              local.get 6
              local.get 12
              i32.const 24
              i32.add
              call $fn_2345
            end
            local.get 5
            local.get 7
            i32.add
            local.set 7
            local.get 9
            i32.const 1
            i32.add
            local.tee 9
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 6
        i32.load offset=4
        i32.eqz
        local.set 32
        local.get 3
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
      end
      local.get 12
      i32.const 68
      i32.add
      call $fn_1304
    end
    local.get 19
    call $free
    local.get 12
    i32.const 80
    i32.add
    global.set 0
    local.get 32)
  ;; Function 4502
  (func $fn_4502 (type 0) (param i32)
    (local i32 i32 i32 f32 f32 f32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 2052
    i32.add
    i32.const 256
    local.get 1
    i32.const 12
    i32.add
    local.get 0
    i32.const 3263
    i32.add
    call $fn_1089
    local.set 4
    local.get 0
    i32.const 3076
    i32.add
    local.tee 2
    i32.const 40
    i32.const 0
    local.get 0
    i32.const 3264
    i32.add
    call $fn_1089
    local.set 5
    local.get 2
    i32.const 40
    i32.const 1868096
    i32.load
    call_indirect (type 3)
    local.set 2
    local.get 0
    local.get 0
    i32.load
    i32.const 280
    i32.const 1
    local.get 0
    i32.load offset=3236
    local.tee 3
    i32.shl
    i32.const 280
    i32.add
    local.get 3
    i32.const 0
    i32.le_s
    select
    i32.const 0
    local.get 0
    i32.const 3260
    i32.add
    call $fn_1089
    local.get 0
    i32.load
    i32.const 1024
    i32.add
    i32.const 24
    i32.const 1868096
    i32.load
    call_indirect (type 3)
    f32.convert_i32_u
    f32.add
    f32.store offset=3248
    local.get 0
    local.get 0
    i32.const 4
    i32.add
    i32.const 256
    local.get 1
    i32.const 8
    i32.add
    local.get 0
    i32.const 3261
    i32.add
    call $fn_1089
    f32.store offset=3252
    local.get 0
    local.get 0
    i32.const 1028
    i32.add
    i32.const 256
    local.get 1
    i32.const 4
    i32.add
    local.get 0
    i32.const 3262
    i32.add
    call $fn_1089
    local.tee 6
    f32.store offset=3256
    local.get 0
    local.get 5
    local.get 2
    f32.convert_i32_u
    f32.add
    local.get 4
    local.get 6
    local.get 0
    f32.load offset=3248
    local.get 0
    f32.load offset=3252
    f32.add
    f32.add
    f32.add
    f32.add
    f32.store offset=3244
    local.get 0
    i32.const -1
    local.get 1
    i32.load offset=4
    local.tee 0
    local.get 1
    i32.load offset=8
    local.tee 2
    i32.const 16
    i32.shl
    local.get 1
    i32.load offset=12
    local.tee 3
    i32.const 24
    i32.shl
    i32.or
    i32.or
    local.get 2
    local.get 3
    i32.or
    local.get 0
    i32.or
    i32.const -1
    i32.eq
    select
    i32.store offset=3240
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 4503
  (func $fn_4503 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      i32.const 4
      local.get 1
      i32.shl
      local.tee 2
      i32.const 4423
      i32.add
      i32.const 4423
      local.get 1
      i32.const 0
      i32.gt_s
      local.tee 7
      select
      local.get 0
      i32.mul
      i32.const 12
      i32.add
      i64.extend_i32_u
      i32.const 1
      call $via_image_encode_to_bytes_282
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      local.get 0
      i32.store offset=4
      local.get 6
      local.get 0
      i32.store
      local.get 6
      local.get 6
      i32.const 12
      i32.add
      local.tee 3
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      local.get 0
      i32.const 2
      i32.shl
      i32.add
      local.set 5
      local.get 0
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.const 4388
        i32.add
        i32.const 4388
        local.get 7
        select
        local.set 2
        local.get 0
        i32.const 2147483646
        i32.and
        local.set 9
        i32.const 0
        local.set 7
        loop  ;; label = @3
          local.get 3
          local.get 4
          i32.const 2
          i32.shl
          local.tee 8
          i32.add
          local.get 5
          i32.const 31
          i32.add
          i32.const -32
          i32.and
          local.tee 5
          i32.store
          local.get 6
          i32.load offset=8
          local.tee 3
          local.get 8
          i32.add
          i32.load
          local.get 5
          i32.const 3268
          i32.add
          i32.store
          local.get 3
          local.get 8
          i32.const 4
          i32.or
          local.tee 8
          i32.add
          local.get 2
          local.get 5
          i32.add
          i32.const 31
          i32.add
          i32.const -32
          i32.and
          local.tee 5
          i32.store
          local.get 6
          i32.load offset=8
          local.tee 3
          local.get 8
          i32.add
          i32.load
          local.get 5
          i32.const 3268
          i32.add
          i32.store
          local.get 4
          i32.const 2
          i32.add
          local.set 4
          local.get 2
          local.get 5
          i32.add
          local.set 5
          local.get 7
          i32.const 2
          i32.add
          local.tee 7
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 3
        local.get 4
        i32.const 2
        i32.shl
        local.tee 4
        i32.add
        local.get 5
        i32.const 31
        i32.add
        i32.const -32
        i32.and
        local.tee 5
        i32.store
        local.get 6
        i32.load offset=8
        local.get 4
        i32.add
        i32.load
        local.get 5
        i32.const 3268
        i32.add
        i32.store
      end
      i32.const 0
      local.set 5
      i32.const 0
      local.set 4
      local.get 0
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.const 2147483644
        i32.and
        local.set 8
        i32.const 0
        local.set 7
        loop  ;; label = @3
          local.get 4
          i32.const 2
          i32.shl
          local.tee 3
          local.get 6
          i32.load offset=8
          i32.add
          i32.load
          local.tee 2
          i64.const 0
          i64.store offset=3240 align=4
          local.get 2
          local.get 1
          i32.store offset=3236
          local.get 2
          i32.const 3248
          i32.add
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 2
          i32.const 3264
          i32.add
          i32.const 0
          i32.store8
          local.get 6
          i32.load offset=8
          local.get 3
          i32.add
          i32.load offset=4
          local.tee 2
          i64.const 0
          i64.store offset=3240 align=4
          local.get 2
          local.get 1
          i32.store offset=3236
          local.get 2
          i32.const 3248
          i32.add
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 2
          i32.const 3264
          i32.add
          i32.const 0
          i32.store8
          local.get 6
          i32.load offset=8
          local.get 3
          i32.add
          i32.load offset=8
          local.tee 2
          i64.const 0
          i64.store offset=3240 align=4
          local.get 2
          local.get 1
          i32.store offset=3236
          local.get 2
          i32.const 3248
          i32.add
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 2
          i32.const 3264
          i32.add
          i32.const 0
          i32.store8
          local.get 6
          i32.load offset=8
          local.get 3
          i32.add
          i32.load offset=12
          local.tee 3
          i64.const 0
          i64.store offset=3240 align=4
          local.get 3
          local.get 1
          i32.store offset=3236
          local.get 3
          i32.const 3248
          i32.add
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store align=4
          local.get 3
          i32.const 3264
          i32.add
          i32.const 0
          i32.store8
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 7
          i32.const 4
          i32.add
          local.tee 7
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 3
      i32.and
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 6
        i32.load offset=8
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 0
        i64.const 0
        i64.store offset=3240 align=4
        local.get 0
        local.get 1
        i32.store offset=3236
        local.get 0
        i32.const 3248
        i32.add
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store align=4
        local.get 0
        i32.const 3264
        i32.add
        i32.const 0
        i32.store8
        local.get 4
        i32.const 1
        i32.add
        local.set 4
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6)
  ;; Function 4504
  ;; Public source: VP8LEncDspInit | third_party/externals/libwebp/src/dsp/lossless_enc.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4504 (type 25)
    i32.const 1828008
    i32.load
    i32.const 1827888
    i32.load
    i32.ne
    if  ;; label = @1
      call $via_image_encode_to_bytes_1933
      i32.const 1868076
      i32.const 5287
      i32.store
      i32.const 1868072
      i32.const 5288
      i32.store
      i32.const 1868080
      i32.const 5289
      i32.store
      i32.const 1868084
      i32.const 5290
      i32.store
      i32.const 1868088
      i32.const 5291
      i32.store
      i32.const 1868092
      i32.const 5292
      i32.store
      i32.const 1868096
      i32.const 5293
      i32.store
      i32.const 1868100
      i32.const 5294
      i32.store
      i32.const 1868104
      i32.const 5295
      i32.store
      i32.const 1868108
      i32.const 5296
      i32.store
      i32.const 1868112
      i32.const 5297
      i32.store
      i32.const 1868064
      i32.const 5298
      i32.store
      i32.const 1868068
      i32.const 5299
      i32.store
      i32.const 1868116
      i32.const 5300
      i32.store
      i32.const 1868120
      i32.const 5301
      i32.store
      i32.const 1868188
      i32.const 5302
      i32.store
      i32.const 1868184
      i32.const 5302
      i32.store
      i32.const 1868180
      i32.const 5303
      i32.store
      i32.const 1868176
      i32.const 5304
      i32.store
      i32.const 1868172
      i32.const 5305
      i32.store
      i32.const 1868168
      i32.const 5306
      i32.store
      i32.const 1868164
      i32.const 5307
      i32.store
      i32.const 1868160
      i32.const 5308
      i32.store
      i32.const 1868156
      i32.const 5309
      i32.store
      i32.const 1868152
      i32.const 5310
      i32.store
      i32.const 1868148
      i32.const 5311
      i32.store
      i32.const 1868144
      i32.const 5312
      i32.store
      i32.const 1868140
      i32.const 5313
      i32.store
      i32.const 1868136
      i32.const 5314
      i32.store
      i32.const 1868132
      i32.const 5315
      i32.store
      i32.const 1868128
      i32.const 5302
      i32.store
      i32.const 1868252
      i32.const 5302
      i32.store
      i32.const 1868248
      i32.const 5302
      i32.store
      i32.const 1868244
      i32.const 5303
      i32.store
      i32.const 1868240
      i32.const 5304
      i32.store
      i32.const 1868236
      i32.const 5305
      i32.store
      i32.const 1868232
      i32.const 5306
      i32.store
      i32.const 1868228
      i32.const 5307
      i32.store
      i32.const 1868224
      i32.const 5308
      i32.store
      i32.const 1868220
      i32.const 5309
      i32.store
      i32.const 1868216
      i32.const 5310
      i32.store
      i32.const 1868212
      i32.const 5311
      i32.store
      i32.const 1868208
      i32.const 5312
      i32.store
      i32.const 1868204
      i32.const 5313
      i32.store
      i32.const 1868200
      i32.const 5314
      i32.store
      i32.const 1868196
      i32.const 5315
      i32.store
      i32.const 1868192
      i32.const 5302
      i32.store
      i32.const 1828008
      i32.const 1827888
      i32.load
      i32.store
    end)
  ;; Function 4505
  ;; Public source: VP8LBitWriterFinish | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4505 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 5
      local.get 0
      i32.load offset=8
      local.tee 2
      i32.sub
      local.tee 4
      i64.extend_i32_u
      local.get 0
      i32.load offset=4
      local.tee 6
      i32.const 7
      i32.add
      i32.const 3
      i32.shr_s
      i64.extend_i32_u
      i64.add
      local.tee 7
      i64.const 4294967296
      i64.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.tee 3
      local.get 2
      i32.sub
      local.set 1
      local.get 2
      local.get 3
      i32.ne
      local.get 7
      i32.wrap_i64
      local.tee 3
      local.get 1
      i32.le_u
      i32.and
      if (result i32)  ;; label = @2
        local.get 6
      else
        i64.const 1
        local.get 1
        i32.const 3
        i32.mul
        i32.const 1
        i32.shr_u
        local.tee 1
        local.get 3
        local.get 1
        local.get 3
        i32.gt_u
        select
        i32.const -1024
        i32.and
        i32.const 1024
        i32.add
        local.tee 3
        call $via_image_encode_to_bytes_282
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 2
          local.get 5
          i32.eq
          br_if 0 (;@3;)
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          i32.load offset=8
          local.get 4
          memory.copy
        end
        local.get 0
        i32.load offset=8
        call $free
        local.get 0
        local.get 1
        local.get 3
        i32.add
        i32.store offset=16
        local.get 0
        local.get 1
        local.get 4
        i32.add
        i32.store offset=12
        local.get 0
        local.get 1
        i32.store offset=8
        local.get 0
        i32.load offset=4
      end
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 0
        i32.load
        local.set 1
        loop  ;; label = @3
          local.get 0
          local.get 0
          i32.load offset=12
          local.tee 2
          i32.const 1
          i32.add
          i32.store offset=12
          local.get 2
          local.get 1
          i32.store8
          local.get 0
          local.get 0
          i32.load
          i32.const 8
          i32.shr_u
          local.tee 1
          i32.store
          local.get 0
          local.get 0
          i32.load offset=4
          local.tee 2
          i32.const 8
          i32.sub
          i32.store offset=4
          local.get 2
          i32.const 8
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      local.get 0
      i32.const 0
      i32.store offset=4
      local.get 0
      i32.load offset=8
      return
    end
    local.get 0
    i32.const 1
    i32.store offset=20
    local.get 0
    i32.load offset=8)
  ;; Function 4506
  ;; Public source: VP8LBitWriterReset | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  (func $fn_4506 (type 2) (param i32 i32)
    local.get 1
    local.get 0
    i32.load
    i32.store
    local.get 1
    local.get 0
    i32.load offset=4
    i32.store offset=4
    local.get 1
    local.get 1
    i32.load offset=8
    local.get 0
    i32.load offset=12
    local.get 0
    i32.load offset=8
    i32.sub
    i32.add
    i32.store offset=12
    local.get 1
    local.get 0
    i32.load offset=20
    i32.store offset=20)
  ;; Function 4507
  ;; Public source: VP8BitWriterAppend | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4507 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i64)
    local.get 0
    i32.load offset=12
    i32.const -8
    i32.eq
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 4
      i64.extend_i32_u
      local.get 2
      i64.extend_i32_u
      i64.add
      local.tee 6
      i64.const 4294967296
      i64.ge_u
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.store offset=28
        i32.const 0
        return
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 5
        local.get 6
        i32.wrap_i64
        local.tee 3
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.load offset=16
          local.set 3
          br 1 (;@2;)
        end
        i64.const 1
        i32.const 1024
        local.get 5
        i32.const 1
        i32.shl
        local.tee 4
        local.get 3
        local.get 3
        local.get 4
        i32.lt_u
        select
        local.tee 3
        local.get 3
        i32.const 1024
        i32.le_u
        select
        local.tee 5
        call $via_image_encode_to_bytes_282
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store offset=28
          i32.const 0
          return
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=20
          local.tee 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 4
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 0
          i32.load offset=16
          local.get 4
          memory.copy
        end
        local.get 0
        i32.load offset=16
        call $free
        local.get 0
        local.get 5
        i32.store offset=24
        local.get 0
        local.get 3
        i32.store offset=16
        local.get 0
        i32.load offset=20
        local.set 4
      end
      local.get 2
      if  ;; label = @2
        local.get 3
        local.get 4
        i32.add
        local.get 1
        local.get 2
        memory.copy
      end
      local.get 0
      local.get 0
      i32.load offset=20
      local.get 2
      i32.add
      i32.store offset=20
      i32.const 1
    else
      i32.const 0
    end)
  ;; Function 4508
  ;; Public source: VP8BitWriterFinish | third_party/externals/libwebp/src/utils/bit_writer_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4508 (type 0) (param i32)
    (local i32 i32 i32)
    i32.const 1
    i32.const 8
    local.get 0
    i32.load offset=12
    i32.sub
    i32.shl
    local.set 1
    loop  ;; label = @1
      local.get 1
      local.set 2
      local.get 0
      local.get 0
      i32.load
      i32.const 1
      i32.shr_s
      local.tee 3
      i32.store
      block  ;; label = @2
        local.get 3
        i32.const 126
        i32.gt_s
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=4
        i32.const 1
        i32.shl
        i32.store offset=4
        local.get 0
        local.get 0
        i32.load offset=12
        local.tee 1
        i32.const 1
        i32.add
        i32.store offset=12
        local.get 0
        local.get 3
        i32.const 830928
        i32.add
        i32.load8_u
        i32.store
        local.get 1
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 0
        call $via_image_encode_to_bytes_1306
      end
      local.get 2
      i32.const 1
      i32.shr_u
      local.set 1
      local.get 2
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
    end
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    call $via_image_encode_to_bytes_1306
    local.get 0
    i32.load offset=16
    drop)
  ;; Function 4509
  ;; Public source: VP8FiltersInit | third_party/externals/libwebp/src/dsp/filters.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4509 (type 25)
    (local i32)
    i32.const 1827888
    i32.load
    local.tee 0
    i32.const 1828004
    i32.load
    i32.ne
    if  ;; label = @1
      i32.const 1868060
      i32.const 5280
      i32.store
      i32.const 1868056
      i32.const 5281
      i32.store
      i32.const 1868052
      i32.const 5282
      i32.store
      i32.const 1868048
      i32.const 5283
      i32.store
      i32.const 1868044
      i32.const 5284
      i32.store
      i32.const 1868040
      i32.const 5285
      i32.store
      i32.const 1868036
      i32.const 5286
      i32.store
      i32.const 1868032
      i32.const 0
      i32.store
      i32.const 1828004
      local.get 0
      i32.store
    end)
  ;; Function 4510
  ;; Public source: VP8IteratorExport | third_party/externals/libwebp/src/enc/iterator_enc.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4510 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=24
      local.tee 3
      i32.load
      i32.load offset=64
      i32.eqz
      br_if 0 (;@1;)
      i32.const 16
      local.get 3
      i32.load offset=4
      local.tee 7
      i32.load offset=12
      local.get 0
      i32.load offset=4
      local.tee 5
      i32.const 4
      i32.shl
      i32.sub
      local.tee 3
      local.get 3
      i32.const 16
      i32.ge_s
      select
      local.set 1
      i32.const 16
      local.get 7
      i32.load offset=8
      local.get 0
      i32.load
      local.tee 9
      i32.const 4
      i32.shl
      i32.sub
      local.tee 8
      local.get 8
      i32.const 16
      i32.ge_s
      select
      local.set 4
      local.get 0
      i32.load offset=12
      local.set 8
      local.get 7
      i32.load offset=24
      local.set 11
      local.get 7
      i32.load offset=20
      local.get 7
      i32.load offset=32
      local.tee 12
      local.set 6
      local.get 3
      i32.const 0
      i32.gt_s
      if  ;; label = @2
        local.get 7
        i32.load offset=16
        local.get 7
        i32.load offset=28
        local.tee 6
        local.get 5
        i32.mul
        local.get 9
        i32.add
        i32.const 4
        i32.shl
        i32.add
        local.set 2
        local.get 1
        local.set 0
        local.get 8
        local.set 3
        loop  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 2
            local.get 3
            local.get 4
            memory.copy
          end
          local.get 3
          i32.const 32
          i32.add
          local.set 3
          local.get 2
          local.get 6
          i32.add
          local.set 2
          local.get 0
          i32.const 1
          i32.gt_u
          local.get 0
          i32.const 1
          i32.sub
          local.set 0
          br_if 0 (;@3;)
        end
        local.get 7
        i32.load offset=32
        local.set 6
      end
      local.get 1
      i32.const 1
      i32.add
      i32.const 1
      i32.shr_s
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 8
      i32.const 16
      i32.add
      local.set 2
      local.get 5
      local.get 12
      i32.mul
      local.get 9
      i32.add
      i32.const 3
      i32.shl
      local.tee 9
      i32.add
      local.set 1
      local.get 4
      i32.const 1
      i32.add
      i32.const 1
      i32.shr_s
      local.set 4
      block  ;; label = @2
        local.get 3
        i32.const 3
        i32.and
        local.tee 10
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.set 0
          br 1 (;@2;)
        end
        i32.const 0
        local.set 5
        local.get 3
        local.set 0
        loop  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 1
            local.get 2
            local.get 4
            memory.copy
          end
          local.get 2
          i32.const 32
          i32.add
          local.set 2
          local.get 1
          local.get 6
          i32.add
          local.set 1
          local.get 0
          i32.const 1
          i32.sub
          local.set 0
          local.get 5
          i32.const 1
          i32.add
          local.tee 5
          local.get 10
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        loop  ;; label = @3
          local.get 4
          i32.eqz
          local.tee 5
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 2
            local.get 4
            memory.copy
          end
          local.get 1
          local.get 6
          i32.add
          local.set 1
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.const 32
            i32.add
            local.get 4
            memory.copy
          end
          local.get 1
          local.get 6
          i32.add
          local.set 1
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.const -64
            i32.sub
            local.get 4
            memory.copy
          end
          local.get 1
          local.get 6
          i32.add
          local.set 1
          local.get 5
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.const 96
            i32.add
            local.get 4
            memory.copy
          end
          local.get 2
          i32.const 128
          i32.add
          local.set 2
          local.get 1
          local.get 6
          i32.add
          local.set 1
          local.get 0
          i32.const 5
          i32.sub
          local.get 0
          i32.const 4
          i32.sub
          local.set 0
          i32.const -2
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      local.get 8
      i32.const 24
      i32.add
      local.set 2
      local.get 9
      local.get 11
      i32.add
      local.set 1
      local.get 7
      i32.load offset=32
      local.set 0
      loop  ;; label = @2
        local.get 4
        if  ;; label = @3
          local.get 1
          local.get 2
          local.get 4
          memory.copy
        end
        local.get 2
        i32.const 32
        i32.add
        local.set 2
        local.get 0
        local.get 1
        i32.add
        local.set 1
        local.get 3
        i32.const 1
        i32.gt_u
        local.get 3
        i32.const 1
        i32.sub
        local.set 3
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4511
  ;; Public source: TTransform | third_party/externals/libwebp/src/dsp/enc.c | match: exact
  (func $fn_4511 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load16_u offset=6
    local.get 0
    i32.load8_u offset=98
    local.tee 4
    local.get 0
    i32.load8_u offset=96
    local.tee 2
    i32.add
    local.tee 3
    local.get 0
    i32.load8_u offset=99
    local.tee 10
    local.get 0
    i32.load8_u offset=97
    local.tee 8
    i32.add
    local.tee 5
    i32.sub
    local.tee 23
    local.get 0
    i32.load8_u offset=34
    local.tee 6
    local.get 0
    i32.load8_u offset=32
    local.tee 11
    i32.add
    local.tee 12
    local.get 0
    i32.load8_u offset=35
    local.tee 13
    local.get 0
    i32.load8_u offset=33
    local.tee 14
    i32.add
    local.tee 7
    i32.sub
    local.tee 24
    i32.add
    local.tee 25
    local.get 0
    i32.load8_u offset=66
    local.tee 15
    local.get 0
    i32.load8_u offset=64
    local.tee 16
    i32.add
    local.tee 17
    local.get 0
    i32.load8_u offset=67
    local.tee 18
    local.get 0
    i32.load8_u offset=65
    local.tee 19
    i32.add
    local.tee 20
    i32.sub
    local.tee 26
    local.get 0
    i32.load8_u offset=2
    local.tee 21
    local.get 0
    i32.load8_u
    local.tee 9
    i32.add
    local.tee 27
    local.get 0
    i32.load8_u offset=3
    local.tee 28
    local.get 0
    i32.load8_u offset=1
    local.tee 0
    i32.add
    local.tee 29
    i32.sub
    local.tee 30
    i32.add
    local.tee 31
    i32.add
    local.tee 22
    local.get 22
    i32.const 31
    i32.shr_s
    local.tee 22
    i32.xor
    local.get 22
    i32.sub
    i32.mul
    local.get 1
    i32.load16_u offset=4
    local.get 2
    local.get 4
    i32.sub
    local.tee 4
    local.get 8
    local.get 10
    i32.sub
    local.tee 2
    i32.sub
    local.tee 10
    local.get 11
    local.get 6
    i32.sub
    local.tee 8
    local.get 14
    local.get 13
    i32.sub
    local.tee 6
    i32.sub
    local.tee 11
    i32.add
    local.tee 13
    local.get 16
    local.get 15
    i32.sub
    local.tee 14
    local.get 19
    local.get 18
    i32.sub
    local.tee 15
    i32.sub
    local.tee 16
    local.get 9
    local.get 21
    i32.sub
    local.tee 18
    local.get 0
    local.get 28
    i32.sub
    local.tee 0
    i32.sub
    local.tee 19
    i32.add
    local.tee 21
    i32.add
    local.tee 9
    local.get 9
    i32.const 31
    i32.shr_s
    local.tee 9
    i32.xor
    local.get 9
    i32.sub
    i32.mul
    local.get 1
    i32.load16_u
    local.get 3
    local.get 5
    i32.add
    local.tee 3
    local.get 7
    local.get 12
    i32.add
    local.tee 5
    i32.add
    local.tee 12
    local.get 17
    local.get 20
    i32.add
    local.tee 7
    local.get 27
    local.get 29
    i32.add
    local.tee 17
    i32.add
    local.tee 20
    i32.add
    i32.mul
    local.get 1
    i32.load16_u offset=8
    local.get 5
    local.get 3
    i32.sub
    local.tee 3
    local.get 17
    local.get 7
    i32.sub
    local.tee 5
    i32.add
    local.tee 7
    local.get 7
    i32.const 31
    i32.shr_s
    local.tee 7
    i32.xor
    local.get 7
    i32.sub
    i32.mul
    i32.add
    local.get 1
    i32.load16_u offset=16
    local.get 5
    local.get 3
    i32.sub
    local.tee 3
    local.get 3
    i32.const 31
    i32.shr_s
    local.tee 3
    i32.xor
    local.get 3
    i32.sub
    i32.mul
    i32.add
    local.get 1
    i32.load16_u offset=24
    local.get 20
    local.get 12
    i32.sub
    local.tee 3
    local.get 3
    i32.const 31
    i32.shr_s
    local.tee 3
    i32.xor
    local.get 3
    i32.sub
    i32.mul
    i32.add
    local.get 1
    i32.load16_u offset=2
    local.get 2
    local.get 4
    i32.add
    local.tee 4
    local.get 6
    local.get 8
    i32.add
    local.tee 2
    i32.add
    local.tee 3
    local.get 14
    local.get 15
    i32.add
    local.tee 8
    local.get 0
    local.get 18
    i32.add
    local.tee 0
    i32.add
    local.tee 5
    i32.add
    local.tee 6
    local.get 6
    i32.const 31
    i32.shr_s
    local.tee 6
    i32.xor
    local.get 6
    i32.sub
    i32.mul
    i32.add
    local.get 1
    i32.load16_u offset=10
    local.get 2
    local.get 4
    i32.sub
    local.tee 4
    local.get 0
    local.get 8
    i32.sub
    local.tee 0
    i32.add
    local.tee 2
    local.get 2
    i32.const 31
    i32.shr_s
    local.tee 2
    i32.xor
    local.get 2
    i32.sub
    i32.mul
    i32.add
    local.get 1
    i32.load16_u offset=18
    local.get 0
    local.get 4
    i32.sub
    local.tee 0
    local.get 0
    i32.const 31
    i32.shr_s
    local.tee 0
    i32.xor
    local.get 0
    i32.sub
    i32.mul
    i32.add
    local.get 1
    i32.load16_u offset=26
    local.get 5
    local.get 3
    i32.sub
    local.tee 0
    local.get 0
    i32.const 31
    i32.shr_s
    local.tee 0
    i32.xor
    local.get 0
    i32.sub
    i32.mul
    i32.add
    i32.add
    local.get 1
    i32.load16_u offset=12
    local.get 11
    local.get 10
    i32.sub
    local.tee 0
    local.get 19
    local.get 16
    i32.sub
    local.tee 4
    i32.add
    local.tee 2
    local.get 2
    i32.const 31
    i32.shr_s
    local.tee 2
    i32.xor
    local.get 2
    i32.sub
    i32.mul
    i32.add
    local.get 1
    i32.load16_u offset=20
    local.get 4
    local.get 0
    i32.sub
    local.tee 0
    local.get 0
    i32.const 31
    i32.shr_s
    local.tee 0
    i32.xor
    local.get 0
    i32.sub
    i32.mul
    i32.add
    local.get 1
    i32.load16_u offset=28
    local.get 21
    local.get 13
    i32.sub
    local.tee 0
    local.get 0
    i32.const 31
    i32.shr_s
    local.tee 0
    i32.xor
    local.get 0
    i32.sub
    i32.mul
    i32.add
    i32.add
    local.get 1
    i32.load16_u offset=14
    local.get 24
    local.get 23
    i32.sub
    local.tee 0
    local.get 30
    local.get 26
    i32.sub
    local.tee 4
    i32.add
    local.tee 2
    local.get 2
    i32.const 31
    i32.shr_s
    local.tee 2
    i32.xor
    local.get 2
    i32.sub
    i32.mul
    i32.add
    local.get 1
    i32.load16_u offset=22
    local.get 4
    local.get 0
    i32.sub
    local.tee 0
    local.get 0
    i32.const 31
    i32.shr_s
    local.tee 0
    i32.xor
    local.get 0
    i32.sub
    i32.mul
    i32.add
    local.get 1
    i32.load16_u offset=30
    local.get 31
    local.get 25
    i32.sub
    local.tee 0
    local.get 0
    i32.const 31
    i32.shr_s
    local.tee 0
    i32.xor
    local.get 0
    i32.sub
    i32.mul
    i32.add)
  ;; Function 4512
  ;; Public source: ITransformOne | third_party/externals/libwebp/src/dsp/enc.c | match: likely
  (func $fn_4512 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u
    local.get 1
    i32.load16_s offset=10
    local.tee 4
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 4
    i32.add
    local.get 1
    i32.load16_s offset=26
    local.tee 6
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 18
    local.get 1
    i32.load16_s offset=18
    local.tee 9
    local.get 1
    i32.load16_s offset=2
    local.tee 15
    i32.add
    local.tee 19
    i32.add
    local.tee 3
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 3
    i32.add
    local.get 1
    i32.load16_s offset=14
    local.tee 7
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 7
    i32.add
    local.get 1
    i32.load16_s offset=30
    local.tee 8
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 20
    local.get 1
    i32.load16_s offset=22
    local.tee 16
    local.get 1
    i32.load16_s offset=6
    local.tee 10
    i32.add
    local.tee 21
    i32.add
    local.tee 5
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 22
    local.get 1
    i32.load16_s offset=8
    local.tee 11
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 11
    i32.add
    local.get 1
    i32.load16_s offset=24
    local.tee 12
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 23
    local.get 1
    i32.load16_s offset=16
    local.tee 24
    local.get 1
    i32.load16_s
    local.tee 25
    i32.add
    local.tee 26
    i32.add
    i32.const 4
    i32.add
    local.tee 27
    local.get 1
    i32.load16_s offset=12
    local.tee 13
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 13
    i32.add
    local.get 1
    i32.load16_s offset=28
    local.tee 14
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 28
    local.get 1
    i32.load16_s offset=20
    local.tee 29
    local.get 1
    i32.load16_s offset=4
    local.tee 30
    i32.add
    local.tee 31
    i32.add
    local.tee 1
    i32.add
    local.tee 32
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 17
    i32.const 0
    local.get 17
    i32.const 0
    i32.gt_s
    select
    local.tee 17
    local.get 17
    i32.const 255
    i32.ge_s
    select
    i32.store8
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=1
    local.get 3
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 5
    local.get 5
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 3
    local.get 27
    local.get 1
    i32.sub
    local.tee 1
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 5
    i32.const 0
    local.get 5
    i32.const 0
    i32.gt_s
    select
    local.tee 5
    local.get 5
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=1
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=2
    local.get 1
    local.get 3
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.tee 1
    local.get 1
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=2
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=3
    local.get 32
    local.get 22
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.tee 1
    local.get 1
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=3
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=32
    local.get 4
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 6
    local.get 6
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 6
    local.get 15
    local.get 9
    i32.sub
    local.tee 3
    i32.add
    local.tee 1
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 1
    i32.add
    local.get 7
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 8
    local.get 8
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 7
    local.get 10
    local.get 16
    i32.sub
    local.tee 8
    i32.add
    local.tee 4
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 5
    local.get 11
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 12
    local.get 12
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 11
    local.get 25
    local.get 24
    i32.sub
    local.tee 12
    i32.add
    i32.const 4
    i32.add
    local.tee 9
    local.get 13
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 14
    local.get 14
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 13
    local.get 30
    local.get 29
    i32.sub
    local.tee 14
    i32.add
    local.tee 15
    i32.add
    local.tee 16
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 10
    i32.const 0
    local.get 10
    i32.const 0
    i32.gt_s
    select
    local.tee 10
    local.get 10
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=32
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=33
    local.get 1
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 4
    local.get 4
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 1
    local.get 9
    local.get 15
    i32.sub
    local.tee 4
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 9
    i32.const 0
    local.get 9
    i32.const 0
    i32.gt_s
    select
    local.tee 9
    local.get 9
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=33
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=34
    local.get 4
    local.get 1
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.tee 1
    local.get 1
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=34
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=35
    local.get 16
    local.get 5
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.tee 1
    local.get 1
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=35
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=64
    local.get 3
    local.get 6
    i32.sub
    local.tee 1
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 1
    i32.add
    local.get 8
    local.get 7
    i32.sub
    local.tee 4
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 6
    local.get 12
    local.get 11
    i32.sub
    i32.const 4
    i32.add
    local.tee 3
    local.get 14
    local.get 13
    i32.sub
    local.tee 7
    i32.add
    local.tee 8
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 5
    i32.const 0
    local.get 5
    i32.const 0
    i32.gt_s
    select
    local.tee 5
    local.get 5
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=64
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=65
    local.get 1
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 4
    local.get 4
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 1
    local.get 3
    local.get 7
    i32.sub
    local.tee 4
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.tee 3
    local.get 3
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=65
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=66
    local.get 4
    local.get 1
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.tee 1
    local.get 1
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=66
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=67
    local.get 8
    local.get 6
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.tee 1
    local.get 1
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=67
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=96
    local.get 19
    local.get 18
    i32.sub
    local.tee 1
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 1
    i32.add
    local.get 21
    local.get 20
    i32.sub
    local.tee 4
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 6
    local.get 26
    local.get 23
    i32.sub
    i32.const 4
    i32.add
    local.tee 3
    local.get 31
    local.get 28
    i32.sub
    local.tee 7
    i32.add
    local.tee 8
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 5
    i32.const 0
    local.get 5
    i32.const 0
    i32.gt_s
    select
    local.tee 5
    local.get 5
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=96
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=97
    local.get 1
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 4
    local.get 4
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 1
    local.get 3
    local.get 7
    i32.sub
    local.tee 4
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.tee 3
    local.get 3
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=97
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=98
    local.get 4
    local.get 1
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 1
    i32.const 0
    local.get 1
    i32.const 0
    i32.gt_s
    select
    local.tee 1
    local.get 1
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=98
    local.get 2
    i32.const 255
    local.get 0
    i32.load8_u offset=99
    local.get 8
    local.get 6
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.tee 0
    local.get 0
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=99)
  ;; Function 4513
  ;; Public source: GetMBSSIM | third_party/externals/libwebp/src/enc/filter_enc.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4513 (type 92) (param i32 i32) (result f64)
    (local i32 i32 i32 f64)
    i32.const 3
    local.set 2
    loop  ;; label = @1
      local.get 5
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      i32.const 3
      local.get 2
      i32.const 16
      i32.const 16
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      i32.const 4
      local.get 2
      i32.const 16
      i32.const 16
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      i32.const 5
      local.get 2
      i32.const 16
      i32.const 16
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      i32.const 6
      local.get 2
      i32.const 16
      i32.const 16
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      i32.const 7
      local.get 2
      i32.const 16
      i32.const 16
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      i32.const 8
      local.get 2
      i32.const 16
      i32.const 16
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      i32.const 9
      local.get 2
      i32.const 16
      i32.const 16
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      i32.const 10
      local.get 2
      i32.const 16
      i32.const 16
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      i32.const 11
      local.get 2
      i32.const 16
      i32.const 16
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      i32.const 12
      local.get 2
      i32.const 16
      i32.const 16
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.set 5
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      i32.const 13
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 1
    i32.const 24
    i32.add
    local.set 3
    local.get 0
    i32.const 24
    i32.add
    local.set 4
    local.get 1
    i32.const 16
    i32.add
    local.set 1
    local.get 0
    i32.const 16
    i32.add
    local.set 0
    i32.const 1
    local.set 2
    loop  ;; label = @1
      local.get 5
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      local.get 2
      i32.const 1
      i32.const 8
      i32.const 8
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 4
      i32.const 32
      local.get 3
      i32.const 32
      local.get 2
      i32.const 1
      i32.const 8
      i32.const 8
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      local.get 2
      i32.const 2
      i32.const 8
      i32.const 8
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 4
      i32.const 32
      local.get 3
      i32.const 32
      local.get 2
      i32.const 2
      i32.const 8
      i32.const 8
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      local.get 2
      i32.const 3
      i32.const 8
      i32.const 8
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 4
      i32.const 32
      local.get 3
      i32.const 32
      local.get 2
      i32.const 3
      i32.const 8
      i32.const 8
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      local.get 2
      i32.const 4
      i32.const 8
      i32.const 8
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 4
      i32.const 32
      local.get 3
      i32.const 32
      local.get 2
      i32.const 4
      i32.const 8
      i32.const 8
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      local.get 2
      i32.const 5
      i32.const 8
      i32.const 8
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 4
      i32.const 32
      local.get 3
      i32.const 32
      local.get 2
      i32.const 5
      i32.const 8
      i32.const 8
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 0
      i32.const 32
      local.get 1
      i32.const 32
      local.get 2
      i32.const 6
      i32.const 8
      i32.const 8
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.get 4
      i32.const 32
      local.get 3
      i32.const 32
      local.get 2
      i32.const 6
      i32.const 8
      i32.const 8
      i32.const 1866952
      i32.load
      call_indirect (type 40)
      f64.add
      local.set 5
      local.get 2
      i32.const 1
      i32.add
      local.tee 2
      i32.const 7
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 5)
  ;; Function 4514
  ;; Public source: VP8StoreFilterStats | third_party/externals/libwebp/src/enc/filter_enc.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4514 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64)
    block  ;; label = @1
      local.get 0
      i32.load offset=28
      i32.load8_u
      local.tee 2
      i32.const 19
      i32.and
      i32.const 17
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=280
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.get 2
      i32.const 5
      i32.shr_u
      i32.const 3
      i32.and
      local.tee 2
      i32.const 744
      i32.mul
      i32.add
      local.tee 1
      i32.load offset=1088
      local.set 5
      local.get 1
      i32.load offset=1092
      local.set 8
      local.get 0
      i32.load offset=8
      local.get 0
      i32.load offset=12
      call $via_image_encode_to_bytes_4513
      local.set 13
      local.get 2
      i32.const 9
      i32.shl
      local.tee 9
      local.get 0
      i32.load offset=280
      i32.add
      local.tee 2
      local.get 13
      local.get 2
      f64.load
      f64.add
      f64.store
      local.get 5
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      i32.const 4
      i32.const 1
      local.get 5
      i32.const 1
      i32.gt_s
      select
      local.set 10
      i32.const 0
      local.get 5
      i32.sub
      local.set 7
      loop  ;; label = @2
        local.get 7
        local.get 8
        i32.add
        local.tee 2
        i32.const -64
        i32.add
        i32.const -63
        i32.ge_u
        if  ;; label = @3
          local.get 2
          local.set 1
          local.get 0
          i32.load offset=24
          local.tee 4
          i32.load
          i32.load offset=36
          local.tee 3
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            local.get 1
            i32.const 2
            i32.const 1
            local.get 3
            i32.const 4
            i32.gt_u
            select
            i32.shr_u
            local.tee 1
            i32.const 9
            local.get 3
            i32.sub
            local.tee 3
            local.get 1
            local.get 3
            i32.lt_s
            select
            local.set 1
          end
          local.get 0
          i32.load offset=16
          local.tee 3
          local.get 0
          i32.load offset=12
          i32.const 512
          memory.copy
          i32.const 1
          local.get 1
          local.get 1
          i32.const 1
          i32.le_s
          select
          local.tee 6
          local.get 2
          i32.const 1
          i32.shl
          i32.add
          local.set 1
          block  ;; label = @4
            local.get 4
            i32.load offset=8
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.const 32
              local.get 1
              i32.const 1867148
              i32.load
              call_indirect (type 4)
              local.get 3
              i32.const 32
              local.get 1
              i32.const 1867144
              i32.load
              call_indirect (type 4)
              br 1 (;@4;)
            end
            local.get 3
            i32.const 32
            local.get 1
            local.get 6
            i32.const 2
            local.get 2
            i32.const 14
            i32.gt_u
            local.get 2
            i32.const 39
            i32.gt_u
            select
            local.tee 4
            i32.const 1867124
            i32.load
            call_indirect (type 9)
            local.get 3
            i32.const 16
            i32.add
            local.tee 11
            local.get 3
            i32.const 24
            i32.add
            local.tee 12
            i32.const 32
            local.get 1
            local.get 6
            local.get 4
            i32.const 1867132
            i32.load
            call_indirect (type 11)
            local.get 3
            i32.const 32
            local.get 1
            local.get 6
            local.get 4
            i32.const 1867120
            i32.load
            call_indirect (type 9)
            local.get 11
            local.get 12
            i32.const 32
            local.get 1
            local.get 6
            local.get 4
            i32.const 1867128
            i32.load
            call_indirect (type 11)
          end
          local.get 0
          i32.load offset=8
          local.get 0
          i32.load offset=16
          call $via_image_encode_to_bytes_4513
          local.set 13
          local.get 0
          i32.load offset=280
          local.get 9
          i32.add
          local.get 2
          i32.const 3
          i32.shl
          i32.add
          local.tee 2
          local.get 13
          local.get 2
          f64.load
          f64.add
          f64.store
        end
        local.get 7
        local.get 10
        i32.add
        local.tee 7
        local.get 5
        i32.le_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4515
  ;; Public source: VP8InitFilter | third_party/externals/libwebp/src/enc/filter_enc.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4515 (type 0) (param i32)
    local.get 0
    i32.load offset=280
    local.tee 0
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.const 2048
      memory.fill
      i32.const 1827888
      i32.load
      local.tee 0
      i32.const 1827972
      i32.load
      i32.ne
      if  ;; label = @2
        i32.const 1866948
        i32.const 5212
        i32.store
        i32.const 1866952
        i32.const 5213
        i32.store
        i32.const 1866956
        i32.const 5214
        i32.store
        i32.const 1827972
        local.get 0
        i32.store
      end
    end)
  ;; Function 4516
  ;; Public source: TransformOne_C | third_party/externals/libwebp/src/dsp/dec.c | match: likely
  (func $fn_4516 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u
    local.get 0
    i32.load16_s offset=10
    local.tee 3
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 3
    i32.add
    local.get 0
    i32.load16_s offset=26
    local.tee 5
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 17
    local.get 0
    i32.load16_s offset=18
    local.tee 8
    local.get 0
    i32.load16_s offset=2
    local.tee 14
    i32.add
    local.tee 18
    i32.add
    local.tee 2
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 2
    i32.add
    local.get 0
    i32.load16_s offset=14
    local.tee 6
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 6
    i32.add
    local.get 0
    i32.load16_s offset=30
    local.tee 7
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 19
    local.get 0
    i32.load16_s offset=22
    local.tee 15
    local.get 0
    i32.load16_s offset=6
    local.tee 9
    i32.add
    local.tee 20
    i32.add
    local.tee 4
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 21
    local.get 0
    i32.load16_s offset=8
    local.tee 10
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 10
    i32.add
    local.get 0
    i32.load16_s offset=24
    local.tee 11
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 22
    local.get 0
    i32.load16_s offset=16
    local.tee 23
    local.get 0
    i32.load16_s
    local.tee 24
    i32.add
    local.tee 25
    i32.add
    i32.const 4
    i32.add
    local.tee 26
    local.get 0
    i32.load16_s offset=12
    local.tee 12
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 12
    i32.add
    local.get 0
    i32.load16_s offset=28
    local.tee 13
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 27
    local.get 0
    i32.load16_s offset=20
    local.tee 28
    local.get 0
    i32.load16_s offset=4
    local.tee 29
    i32.add
    local.tee 30
    i32.add
    local.tee 0
    i32.add
    local.tee 31
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 16
    i32.const 0
    local.get 16
    i32.const 0
    i32.gt_s
    select
    local.tee 16
    local.get 16
    i32.const 255
    i32.ge_s
    select
    i32.store8
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=1
    local.get 2
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 4
    local.get 4
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 2
    local.get 26
    local.get 0
    i32.sub
    local.tee 0
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 4
    i32.const 0
    local.get 4
    i32.const 0
    i32.gt_s
    select
    local.tee 4
    local.get 4
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=1
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=2
    local.get 0
    local.get 2
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.tee 0
    local.get 0
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=2
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=3
    local.get 31
    local.get 21
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.tee 0
    local.get 0
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=3
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=32
    local.get 3
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 5
    local.get 5
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 5
    local.get 14
    local.get 8
    i32.sub
    local.tee 2
    i32.add
    local.tee 0
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 0
    i32.add
    local.get 6
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 7
    local.get 7
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 6
    local.get 9
    local.get 15
    i32.sub
    local.tee 7
    i32.add
    local.tee 3
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 4
    local.get 10
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 11
    local.get 11
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 10
    local.get 24
    local.get 23
    i32.sub
    local.tee 11
    i32.add
    i32.const 4
    i32.add
    local.tee 8
    local.get 12
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 13
    local.get 13
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 12
    local.get 29
    local.get 28
    i32.sub
    local.tee 13
    i32.add
    local.tee 14
    i32.add
    local.tee 15
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 9
    i32.const 0
    local.get 9
    i32.const 0
    i32.gt_s
    select
    local.tee 9
    local.get 9
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=32
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=33
    local.get 0
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 3
    local.get 3
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 0
    local.get 8
    local.get 14
    i32.sub
    local.tee 3
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 8
    i32.const 0
    local.get 8
    i32.const 0
    i32.gt_s
    select
    local.tee 8
    local.get 8
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=33
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=34
    local.get 3
    local.get 0
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.tee 0
    local.get 0
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=34
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=35
    local.get 15
    local.get 4
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.tee 0
    local.get 0
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=35
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=64
    local.get 2
    local.get 5
    i32.sub
    local.tee 0
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 0
    i32.add
    local.get 7
    local.get 6
    i32.sub
    local.tee 3
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 5
    local.get 11
    local.get 10
    i32.sub
    i32.const 4
    i32.add
    local.tee 2
    local.get 13
    local.get 12
    i32.sub
    local.tee 6
    i32.add
    local.tee 7
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 4
    i32.const 0
    local.get 4
    i32.const 0
    i32.gt_s
    select
    local.tee 4
    local.get 4
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=64
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=65
    local.get 0
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 3
    local.get 3
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 0
    local.get 2
    local.get 6
    i32.sub
    local.tee 3
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=65
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=66
    local.get 3
    local.get 0
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.tee 0
    local.get 0
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=66
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=67
    local.get 7
    local.get 5
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.tee 0
    local.get 0
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=67
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=96
    local.get 18
    local.get 17
    i32.sub
    local.tee 0
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 0
    i32.add
    local.get 20
    local.get 19
    i32.sub
    local.tee 3
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    local.tee 5
    local.get 25
    local.get 22
    i32.sub
    i32.const 4
    i32.add
    local.tee 2
    local.get 30
    local.get 27
    i32.sub
    local.tee 6
    i32.add
    local.tee 7
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 4
    i32.const 0
    local.get 4
    i32.const 0
    i32.gt_s
    select
    local.tee 4
    local.get 4
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=96
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=97
    local.get 0
    i32.const 35468
    i32.mul
    i32.const 16
    i32.shr_s
    local.get 3
    local.get 3
    i32.const 20091
    i32.mul
    i32.const 16
    i32.shr_s
    i32.add
    i32.sub
    local.tee 0
    local.get 2
    local.get 6
    i32.sub
    local.tee 3
    i32.add
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.tee 2
    local.get 2
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=97
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=98
    local.get 3
    local.get 0
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.tee 0
    local.get 0
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=98
    local.get 1
    i32.const 255
    local.get 1
    i32.load8_u offset=99
    local.get 7
    local.get 5
    i32.sub
    i32.const 3
    i32.shr_s
    i32.add
    local.tee 0
    i32.const 0
    local.get 0
    i32.const 0
    i32.gt_s
    select
    local.tee 0
    local.get 0
    i32.const 255
    i32.ge_s
    select
    i32.store8 offset=99)
  ;; Function 4517
  ;; Public source: VP8DspInit | third_party/externals/libwebp/src/dsp/dec.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4517 (type 25)
    i32.const 1827992
    i32.load
    i32.const 1827888
    i32.load
    i32.ne
    if  ;; label = @1
      i32.const 1867084
      i32.const 5215
      i32.store
      i32.const 1866960
      i32.const 5216
      i32.store
      i32.const 1867096
      i32.const 5217
      i32.store
      i32.const 1867088
      i32.const 5218
      i32.store
      i32.const 1867092
      i32.const 5219
      i32.store
      i32.const 1867100
      i32.const 5220
      i32.store
      i32.const 1867104
      i32.const 5221
      i32.store
      i32.const 1867120
      i32.const 5222
      i32.store
      i32.const 1867108
      i32.const 5223
      i32.store
      i32.const 1867112
      i32.const 5224
      i32.store
      i32.const 1867128
      i32.const 5225
      i32.store
      i32.const 1867136
      i32.const 5226
      i32.store
      i32.const 1867140
      i32.const 5227
      i32.store
      i32.const 1867144
      i32.const 5228
      i32.store
      i32.const 1867148
      i32.const 5229
      i32.store
      i32.const 1867124
      i32.const 5230
      i32.store
      i32.const 1867116
      i32.const 5231
      i32.store
      i32.const 1867132
      i32.const 5232
      i32.store
      i32.const 1867032
      i32.const 5233
      i32.store
      i32.const 1867024
      i32.const 5234
      i32.store
      i32.const 1867016
      i32.const 5235
      i32.store
      i32.const 1867012
      i32.const 5236
      i32.store
      i32.const 1867008
      i32.const 5237
      i32.store
      i32.const 1867044
      i32.const 5238
      i32.store
      i32.const 1867040
      i32.const 5239
      i32.store
      i32.const 1867036
      i32.const 5240
      i32.store
      i32.const 1867028
      i32.const 5241
      i32.store
      i32.const 1867020
      i32.const 5242
      i32.store
      i32.const 1867000
      i32.const 5243
      i32.store
      i32.const 1866996
      i32.const 5244
      i32.store
      i32.const 1866992
      i32.const 5245
      i32.store
      i32.const 1866988
      i32.const 5246
      i32.store
      i32.const 1866984
      i32.const 5247
      i32.store
      i32.const 1866980
      i32.const 5248
      i32.store
      i32.const 1866976
      i32.const 5249
      i32.store
      i32.const 1867080
      i32.const 5250
      i32.store
      i32.const 1867076
      i32.const 5251
      i32.store
      i32.const 1867072
      i32.const 5252
      i32.store
      i32.const 1867068
      i32.const 5253
      i32.store
      i32.const 1867064
      i32.const 5254
      i32.store
      i32.const 1867060
      i32.const 5255
      i32.store
      i32.const 1867056
      i32.const 5256
      i32.store
      i32.const 1867152
      i32.const 5257
      i32.store
      i32.const 1827992
      i32.const 1827888
      i32.load
      i32.store
    end)
  ;; Function 4518
  ;; Public source: Launch | third_party/externals/libwebp/src/utils/thread_utils.c | match: exact
  ;; Initial table slot: 5209, 5210
  (func $fn_4518 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=8
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      local.get 1
      call_indirect (type 3)
      local.set 1
      local.get 0
      local.get 0
      i32.load offset=20
      local.get 1
      i32.eqz
      i32.or
      i32.store offset=20
    end)
  ;; Function 4519
  ;; Public source: ConvertRowsToUV | third_party/externals/libwebp/src/enc/picture_csp_enc.c | match: close
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4519 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 3
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 4
      i32.const 8
      i32.add
      local.set 9
      loop  ;; label = @2
        local.get 4
        i32.load offset=228
        local.set 5
        local.get 0
        i32.load16_u offset=4
        local.set 8
        local.get 0
        i32.load16_u
        local.set 11
        local.get 0
        i32.load16_u offset=2
        local.set 12
        local.get 9
        local.get 4
        i32.load
        i32.const 2
        i32.shl
        i32.add
        local.tee 6
        local.get 6
        i32.load
        local.get 9
        local.get 4
        i32.load offset=4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.sub
        local.tee 6
        i32.const 2147483647
        i32.and
        i32.store
        local.get 4
        local.get 4
        i32.load
        i32.const 1
        i32.add
        local.tee 7
        i32.const 0
        local.get 7
        i32.const 55
        i32.ne
        select
        i32.store
        local.get 4
        local.get 4
        i32.load offset=4
        i32.const 1
        i32.add
        local.tee 7
        i32.const 0
        local.get 7
        i32.const 55
        i32.ne
        select
        i32.store offset=4
        local.get 1
        local.get 10
        i32.add
        i32.const 255
        local.get 11
        i32.const -9719
        i32.mul
        local.get 12
        i32.const -19081
        i32.mul
        i32.add
        local.get 8
        i32.const 28800
        i32.mul
        i32.add
        local.get 5
        local.get 6
        i32.const 1
        i32.shl
        i32.const 14
        i32.shr_s
        i32.mul
        i32.const 8
        i32.shr_s
        i32.add
        i32.const 33685504
        i32.add
        i32.const 18
        i32.shr_s
        local.tee 5
        i32.const 0
        local.get 5
        i32.const 0
        i32.gt_s
        select
        local.tee 5
        local.get 5
        i32.const 255
        i32.ge_s
        select
        i32.store8
        local.get 4
        i32.load offset=228
        local.set 5
        local.get 9
        local.get 4
        i32.load
        i32.const 2
        i32.shl
        i32.add
        local.tee 6
        local.get 6
        i32.load
        local.get 9
        local.get 4
        i32.load offset=4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        i32.sub
        local.tee 6
        i32.const 2147483647
        i32.and
        i32.store
        local.get 4
        local.get 4
        i32.load
        i32.const 1
        i32.add
        local.tee 7
        i32.const 0
        local.get 7
        i32.const 55
        i32.ne
        select
        i32.store
        local.get 4
        local.get 4
        i32.load offset=4
        i32.const 1
        i32.add
        local.tee 7
        i32.const 0
        local.get 7
        i32.const 55
        i32.ne
        select
        i32.store offset=4
        local.get 2
        local.get 10
        i32.add
        i32.const 255
        local.get 11
        i32.const 28800
        i32.mul
        local.get 12
        i32.const -24116
        i32.mul
        i32.add
        local.get 8
        i32.const -4684
        i32.mul
        i32.add
        local.get 5
        local.get 6
        i32.const 1
        i32.shl
        i32.const 14
        i32.shr_s
        i32.mul
        i32.const 8
        i32.shr_s
        i32.add
        i32.const 33685504
        i32.add
        i32.const 18
        i32.shr_s
        local.tee 8
        i32.const 0
        local.get 8
        i32.const 0
        i32.gt_s
        select
        local.tee 8
        local.get 8
        i32.const 255
        i32.ge_s
        select
        i32.store8
        local.get 0
        i32.const 8
        i32.add
        local.set 0
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4520
  ;; Public source: AccumulateRGBA | third_party/externals/libwebp/src/enc/picture_csp_enc.c | match: close
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4520 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 6
      i32.const 1
      i32.shr_s
      local.tee 18
      i32.const 0
      i32.le_s
      if  ;; label = @2
        br 1 (;@1;)
      end
      local.get 4
      i32.const 4
      i32.add
      local.set 11
      loop  ;; label = @2
        block  ;; label = @3
          local.get 3
          local.get 8
          i32.add
          local.tee 7
          local.get 4
          i32.add
          i32.load8_u
          local.tee 10
          local.get 7
          i32.load8_u
          local.tee 14
          i32.add
          local.get 7
          i32.load8_u offset=4
          local.tee 12
          i32.add
          local.get 7
          i32.const 4
          i32.add
          local.get 4
          i32.add
          i32.load8_u
          local.tee 7
          i32.add
          local.tee 16
          i32.const 1020
          i32.ne
          i32.const 0
          local.get 16
          select
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 8
            i32.add
            local.tee 7
            i32.load8_u offset=4
            i32.const 1
            i32.shl
            i32.const 1866304
            i32.add
            i32.load16_u
            local.get 7
            i32.load8_u
            i32.const 1
            i32.shl
            i32.const 1866304
            i32.add
            i32.load16_u
            i32.add
            local.get 4
            local.get 7
            i32.add
            i32.load8_u
            i32.const 1
            i32.shl
            i32.const 1866304
            i32.add
            i32.load16_u
            i32.add
            local.get 7
            local.get 11
            i32.add
            i32.load8_u
            i32.const 1
            i32.shl
            i32.const 1866304
            i32.add
            i32.load16_u
            i32.add
            local.tee 7
            i32.const 511
            i32.and
            local.tee 10
            local.get 7
            i32.const 7
            i32.shr_u
            i32.const 4092
            i32.and
            i32.const 1866816
            i32.add
            local.tee 7
            i32.load offset=4
            i32.mul
            local.get 7
            i32.load
            i32.const 512
            local.get 10
            i32.sub
            i32.mul
            i32.add
            i32.const -64
            i32.sub
            local.set 15
            local.get 0
            local.get 8
            i32.add
            local.tee 7
            i32.load8_u offset=4
            i32.const 1
            i32.shl
            i32.const 1866304
            i32.add
            i32.load16_u
            local.get 7
            i32.load8_u
            i32.const 1
            i32.shl
            i32.const 1866304
            i32.add
            i32.load16_u
            i32.add
            local.get 4
            local.get 7
            i32.add
            i32.load8_u
            i32.const 1
            i32.shl
            i32.const 1866304
            i32.add
            i32.load16_u
            i32.add
            local.get 7
            local.get 11
            i32.add
            i32.load8_u
            i32.const 1
            i32.shl
            i32.const 1866304
            i32.add
            i32.load16_u
            i32.add
            local.tee 7
            i32.const 511
            i32.and
            local.tee 10
            local.get 7
            i32.const 7
            i32.shr_u
            i32.const 4092
            i32.and
            i32.const 1866816
            i32.add
            local.tee 7
            i32.load offset=4
            i32.mul
            local.get 7
            i32.load
            i32.const 512
            local.get 10
            i32.sub
            i32.mul
            i32.add
            i32.const -64
            i32.sub
            local.set 9
            local.get 2
            local.get 8
            i32.add
            local.tee 7
            i32.load8_u offset=4
            i32.const 1
            i32.shl
            i32.const 1866304
            i32.add
            i32.load16_u
            local.get 7
            i32.load8_u
            i32.const 1
            i32.shl
            i32.const 1866304
            i32.add
            i32.load16_u
            i32.add
            local.get 4
            local.get 7
            i32.add
            i32.load8_u
            i32.const 1
            i32.shl
            i32.const 1866304
            i32.add
            i32.load16_u
            i32.add
            local.get 7
            local.get 11
            i32.add
            i32.load8_u
            i32.const 1
            i32.shl
            i32.const 1866304
            i32.add
            i32.load16_u
            i32.add
            local.tee 7
            i32.const 9
            i32.shr_u
            local.set 10
            br 1 (;@3;)
          end
          local.get 16
          i32.const 2
          i32.shl
          i32.const 814704
          i32.add
          i32.load
          local.tee 17
          local.get 1
          local.get 8
          i32.add
          local.tee 9
          i32.load8_u offset=4
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          local.get 12
          i32.mul
          local.get 9
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          local.get 14
          i32.mul
          i32.add
          local.get 4
          local.get 9
          i32.add
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          local.get 10
          i32.mul
          i32.add
          local.get 9
          local.get 11
          i32.add
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          local.get 7
          i32.mul
          i32.add
          i32.mul
          local.tee 9
          i32.const 17
          i32.shr_u
          i32.const 511
          i32.and
          local.tee 15
          local.get 9
          i32.const 24
          i32.shr_u
          i32.const 252
          i32.and
          i32.const 1866816
          i32.add
          local.tee 9
          i32.load offset=4
          i32.mul
          local.get 9
          i32.load
          i32.const 512
          local.get 15
          i32.sub
          i32.mul
          i32.add
          i32.const -64
          i32.sub
          local.set 15
          local.get 0
          local.get 8
          i32.add
          local.tee 9
          i32.load8_u offset=4
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          local.get 12
          i32.mul
          local.get 9
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          local.get 14
          i32.mul
          i32.add
          local.get 4
          local.get 9
          i32.add
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          local.get 10
          i32.mul
          i32.add
          local.get 9
          local.get 11
          i32.add
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          local.get 7
          i32.mul
          i32.add
          local.get 17
          i32.mul
          local.tee 9
          i32.const 17
          i32.shr_u
          i32.const 511
          i32.and
          local.tee 19
          local.get 9
          i32.const 24
          i32.shr_u
          i32.const 252
          i32.and
          i32.const 1866816
          i32.add
          local.tee 9
          i32.load offset=4
          i32.mul
          local.get 9
          i32.load
          i32.const 512
          local.get 19
          i32.sub
          i32.mul
          i32.add
          i32.const -64
          i32.sub
          local.set 9
          local.get 12
          local.get 2
          local.get 8
          i32.add
          local.tee 12
          i32.load8_u offset=4
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          i32.mul
          local.get 12
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          local.get 14
          i32.mul
          i32.add
          local.get 4
          local.get 12
          i32.add
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          local.get 10
          i32.mul
          i32.add
          local.get 11
          local.get 12
          i32.add
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          local.get 7
          i32.mul
          i32.add
          local.get 17
          i32.mul
          local.tee 7
          i32.const 26
          i32.shr_u
          local.set 10
          local.get 7
          i32.const 17
          i32.shr_u
          local.set 7
        end
        local.get 10
        i32.const 2
        i32.shl
        i32.const 1866816
        i32.add
        local.tee 10
        i32.load offset=4
        local.set 14
        local.get 10
        i32.load
        local.set 10
        local.get 5
        local.get 16
        i32.store16 offset=6
        local.get 5
        local.get 15
        i32.const 7
        i32.shr_u
        i32.store16 offset=2
        local.get 5
        local.get 9
        i32.const 7
        i32.shr_u
        i32.store16
        local.get 5
        local.get 14
        local.get 7
        i32.const 511
        i32.and
        local.tee 7
        i32.mul
        local.get 10
        i32.const 512
        local.get 7
        i32.sub
        i32.mul
        i32.add
        i32.const -64
        i32.sub
        i32.const 7
        i32.shr_u
        i32.store16 offset=4
        local.get 5
        i32.const 8
        i32.add
        local.set 5
        local.get 8
        i32.const 8
        i32.add
        local.set 8
        local.get 13
        i32.const 1
        i32.add
        local.tee 13
        local.get 18
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 6
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 3
      local.get 8
      i32.add
      local.tee 6
      local.get 4
      i32.add
      i32.load8_u
      local.tee 3
      local.get 6
      i32.load8_u
      local.tee 6
      i32.add
      local.tee 11
      i32.const 1
      i32.shl
      local.set 10
      block  ;; label = @2
        local.get 11
        i32.const 510
        i32.ne
        i32.const 0
        local.get 11
        select
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 8
          i32.add
          local.tee 1
          local.get 4
          i32.add
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          local.get 1
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          i32.add
          local.tee 1
          i32.const 1
          i32.shl
          i32.const 510
          i32.and
          local.tee 3
          local.get 1
          i32.const 6
          i32.shr_u
          i32.const 2044
          i32.and
          i32.const 1866816
          i32.add
          local.tee 1
          i32.load offset=4
          i32.mul
          local.get 1
          i32.load
          i32.const 512
          local.get 3
          i32.sub
          i32.mul
          i32.add
          i32.const -64
          i32.sub
          local.set 13
          local.get 0
          local.get 8
          i32.add
          local.tee 0
          local.get 4
          i32.add
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          local.get 0
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          i32.add
          local.tee 0
          i32.const 1
          i32.shl
          i32.const 510
          i32.and
          local.tee 1
          local.get 0
          i32.const 6
          i32.shr_u
          i32.const 2044
          i32.and
          i32.const 1866816
          i32.add
          local.tee 0
          i32.load offset=4
          i32.mul
          local.get 0
          i32.load
          i32.const 512
          local.get 1
          i32.sub
          i32.mul
          i32.add
          i32.const -64
          i32.sub
          local.set 0
          local.get 2
          local.get 8
          i32.add
          local.tee 1
          local.get 4
          i32.add
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          local.get 1
          i32.load8_u
          i32.const 1
          i32.shl
          i32.const 1866304
          i32.add
          i32.load16_u
          i32.add
          local.tee 1
          i32.const 8
          i32.shr_u
          local.set 8
          local.get 1
          i32.const 1
          i32.shl
          i32.const 510
          i32.and
          local.set 7
          br 1 (;@2;)
        end
        local.get 1
        local.get 8
        i32.add
        local.tee 1
        local.get 4
        i32.add
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        local.get 3
        i32.mul
        local.get 1
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        local.get 6
        i32.mul
        i32.add
        local.get 10
        i32.const 2
        i32.shl
        i32.const 814704
        i32.add
        i32.load
        local.tee 1
        i32.mul
        local.tee 11
        i32.const 16
        i32.shr_u
        i32.const 511
        i32.and
        local.tee 7
        local.get 11
        i32.const 23
        i32.shr_u
        i32.const 252
        i32.and
        i32.const 1866816
        i32.add
        local.tee 11
        i32.load offset=4
        i32.mul
        local.get 11
        i32.load
        i32.const 512
        local.get 7
        i32.sub
        i32.mul
        i32.add
        i32.const -64
        i32.sub
        local.set 13
        local.get 0
        local.get 8
        i32.add
        local.tee 0
        local.get 4
        i32.add
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        local.get 3
        i32.mul
        local.get 0
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        local.get 6
        i32.mul
        i32.add
        local.get 1
        i32.mul
        local.tee 0
        i32.const 16
        i32.shr_u
        i32.const 511
        i32.and
        local.tee 11
        local.get 0
        i32.const 23
        i32.shr_u
        i32.const 252
        i32.and
        i32.const 1866816
        i32.add
        local.tee 0
        i32.load offset=4
        i32.mul
        local.get 0
        i32.load
        i32.const 512
        local.get 11
        i32.sub
        i32.mul
        i32.add
        i32.const -64
        i32.sub
        local.set 0
        local.get 1
        local.get 2
        local.get 8
        i32.add
        local.tee 1
        local.get 4
        i32.add
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        local.get 3
        i32.mul
        local.get 1
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        local.get 6
        i32.mul
        i32.add
        i32.mul
        local.tee 1
        i32.const 16
        i32.shr_u
        i32.const 511
        i32.and
        local.set 7
        local.get 1
        i32.const 25
        i32.shr_u
        i32.const 63
        i32.and
        local.set 8
      end
      local.get 8
      i32.const 2
      i32.shl
      i32.const 1866816
      i32.add
      local.tee 1
      i32.load offset=4
      local.set 2
      local.get 1
      i32.load
      local.set 1
      local.get 5
      local.get 10
      i32.store16 offset=6
      local.get 5
      local.get 13
      i32.const 7
      i32.shr_u
      i32.store16 offset=2
      local.get 5
      local.get 0
      i32.const 7
      i32.shr_u
      i32.store16
      local.get 5
      local.get 2
      local.get 7
      i32.mul
      local.get 1
      i32.const 512
      local.get 7
      i32.sub
      i32.mul
      i32.add
      i32.const -64
      i32.sub
      i32.const 7
      i32.shr_u
      i32.store16 offset=4
    end)
  ;; Function 4521
  ;; Public source: AccumulateRGB | third_party/externals/libwebp/src/enc/picture_csp_enc.c | match: close
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4521 (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 5
    i32.const 1
    i32.shr_s
    local.tee 10
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 3
      i32.const 4
      i32.add
      local.set 9
      loop  ;; label = @2
        local.get 4
        local.get 0
        local.get 7
        i32.add
        local.tee 6
        i32.load8_u offset=4
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        local.get 6
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        i32.add
        local.get 3
        local.get 6
        i32.add
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        i32.add
        local.get 6
        local.get 9
        i32.add
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        i32.add
        local.tee 6
        i32.const 511
        i32.and
        local.tee 8
        local.get 6
        i32.const 7
        i32.shr_u
        i32.const 4092
        i32.and
        i32.const 1866816
        i32.add
        local.tee 6
        i32.load offset=4
        i32.mul
        local.get 6
        i32.load
        i32.const 512
        local.get 8
        i32.sub
        i32.mul
        i32.add
        i32.const -64
        i32.sub
        i32.const 7
        i32.shr_u
        i32.store16
        local.get 4
        local.get 1
        local.get 7
        i32.add
        local.tee 6
        i32.load8_u offset=4
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        local.get 6
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        i32.add
        local.get 3
        local.get 6
        i32.add
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        i32.add
        local.get 6
        local.get 9
        i32.add
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        i32.add
        local.tee 6
        i32.const 511
        i32.and
        local.tee 8
        local.get 6
        i32.const 7
        i32.shr_u
        i32.const 4092
        i32.and
        i32.const 1866816
        i32.add
        local.tee 6
        i32.load offset=4
        i32.mul
        local.get 6
        i32.load
        i32.const 512
        local.get 8
        i32.sub
        i32.mul
        i32.add
        i32.const -64
        i32.sub
        i32.const 7
        i32.shr_u
        i32.store16 offset=2
        local.get 4
        local.get 2
        local.get 7
        i32.add
        local.tee 6
        i32.load8_u offset=4
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        local.get 6
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        i32.add
        local.get 3
        local.get 6
        i32.add
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        i32.add
        local.get 6
        local.get 9
        i32.add
        i32.load8_u
        i32.const 1
        i32.shl
        i32.const 1866304
        i32.add
        i32.load16_u
        i32.add
        local.tee 6
        i32.const 511
        i32.and
        local.tee 8
        local.get 6
        i32.const 7
        i32.shr_u
        i32.const 4092
        i32.and
        i32.const 1866816
        i32.add
        local.tee 6
        i32.load offset=4
        i32.mul
        local.get 6
        i32.load
        i32.const 512
        local.get 8
        i32.sub
        i32.mul
        i32.add
        i32.const -64
        i32.sub
        i32.const 7
        i32.shr_u
        i32.store16 offset=4
        local.get 4
        i32.const 8
        i32.add
        local.set 4
        local.get 7
        i32.const 8
        i32.add
        local.set 7
        local.get 11
        i32.const 1
        i32.add
        local.tee 11
        local.get 10
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 5
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 4
      local.get 0
      local.get 7
      i32.add
      local.tee 0
      local.get 3
      i32.add
      i32.load8_u
      i32.const 1
      i32.shl
      i32.const 1866304
      i32.add
      i32.load16_u
      local.get 0
      i32.load8_u
      i32.const 1
      i32.shl
      i32.const 1866304
      i32.add
      i32.load16_u
      i32.add
      local.tee 0
      i32.const 1
      i32.shl
      i32.const 510
      i32.and
      local.tee 5
      local.get 0
      i32.const 6
      i32.shr_u
      i32.const 2044
      i32.and
      i32.const 1866816
      i32.add
      local.tee 0
      i32.load offset=4
      i32.mul
      local.get 0
      i32.load
      i32.const 512
      local.get 5
      i32.sub
      i32.mul
      i32.add
      i32.const -64
      i32.sub
      i32.const 7
      i32.shr_u
      i32.store16
      local.get 4
      local.get 1
      local.get 7
      i32.add
      local.tee 0
      local.get 3
      i32.add
      i32.load8_u
      i32.const 1
      i32.shl
      i32.const 1866304
      i32.add
      i32.load16_u
      local.get 0
      i32.load8_u
      i32.const 1
      i32.shl
      i32.const 1866304
      i32.add
      i32.load16_u
      i32.add
      local.tee 0
      i32.const 1
      i32.shl
      i32.const 510
      i32.and
      local.tee 1
      local.get 0
      i32.const 6
      i32.shr_u
      i32.const 2044
      i32.and
      i32.const 1866816
      i32.add
      local.tee 0
      i32.load offset=4
      i32.mul
      local.get 0
      i32.load
      i32.const 512
      local.get 1
      i32.sub
      i32.mul
      i32.add
      i32.const -64
      i32.sub
      i32.const 7
      i32.shr_u
      i32.store16 offset=2
      local.get 4
      local.get 2
      local.get 7
      i32.add
      local.tee 0
      local.get 3
      i32.add
      i32.load8_u
      i32.const 1
      i32.shl
      i32.const 1866304
      i32.add
      i32.load16_u
      local.get 0
      i32.load8_u
      i32.const 1
      i32.shl
      i32.const 1866304
      i32.add
      i32.load16_u
      i32.add
      local.tee 0
      i32.const 1
      i32.shl
      i32.const 510
      i32.and
      local.tee 1
      local.get 0
      i32.const 6
      i32.shr_u
      i32.const 2044
      i32.and
      i32.const 1866816
      i32.add
      local.tee 0
      i32.load offset=4
      i32.mul
      local.get 0
      i32.load
      i32.const 512
      local.get 1
      i32.sub
      i32.mul
      i32.add
      i32.const -64
      i32.sub
      i32.const 7
      i32.shr_u
      i32.store16 offset=4
    end)
  ;; Function 4522
  ;; Public source: WebPPictureHasTransparency | third_party/externals/libwebp/src/enc/picture_csp_enc.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4522 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      if  ;; label = @2
        local.get 0
        i32.load offset=52
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=56
        local.get 0
        i32.load offset=12
        local.set 2
        local.get 0
        i32.load offset=8
        local.set 0
        call $via_image_encode_to_bytes_1009
        local.get 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        i32.const 2
        i32.shl
        local.set 3
        local.get 1
        i32.const 3
        i32.add
        local.set 1
        loop  ;; label = @3
          local.get 1
          local.get 0
          i32.const 1859668
          i32.load
          call_indirect (type 3)
          if  ;; label = @4
            i32.const 1
            return
          end
          local.get 1
          local.get 3
          i32.add
          local.set 1
          local.get 2
          i32.const 1
          i32.gt_s
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=36
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=40
      local.set 3
      local.get 0
      i32.load offset=8
      local.set 4
      local.get 0
      i32.load offset=12
      local.set 2
      call $via_image_encode_to_bytes_1009
      local.get 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        local.get 4
        i32.const 1859664
        i32.load
        call_indirect (type 3)
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 1
        local.get 3
        i32.add
        local.set 1
        local.get 2
        i32.const 1
        i32.gt_s
        local.get 2
        i32.const 1
        i32.sub
        local.set 2
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 4523
  ;; Public source: WebPInitConvertARGBToYUV | third_party/externals/libwebp/src/dsp/yuv.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4523 (type 25)
    (local i32)
    i32.const 1827888
    i32.load
    local.tee 0
    i32.const 1827940
    i32.load
    i32.ne
    if  ;; label = @1
      i32.const 1866292
      i32.const 5201
      i32.store
      i32.const 1866288
      i32.const 5202
      i32.store
      i32.const 1866276
      i32.const 5203
      i32.store
      i32.const 1866280
      i32.const 5204
      i32.store
      i32.const 1866284
      i32.const 5205
      i32.store
      i32.const 1827940
      local.get 0
      i32.store
    end)
  ;; Function 4524
  ;; Public source: VP8InitRandom | third_party/externals/libwebp/src/utils/random_utils.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4524 (type 20) (param i32 f32)
    local.get 0
    i32.const 8
    i32.add
    i32.const 814480
    i32.const 220
    memory.copy
    local.get 0
    i64.const 133143986176
    i64.store align=4
    local.get 0
    i32.const 0
    i32.const 256
    local.get 1
    f32.const 0x1p+8 (;=256;)
    f32.mul
    i32.trunc_sat_f32_u
    local.get 1
    f32.const 0x1p+0 (;=1;)
    f32.gt
    select
    local.get 1
    f32.const 0x0p+0 (;=0;)
    f32.lt
    select
    i32.store offset=228)
  ;; Function 4525
  ;; Public source: UpdateChroma | third_party/externals/libwebp/sharpyuv/sharpyuv.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4525 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 1
    local.get 3
    local.get 3
    i32.const 1
    i32.le_s
    select
    local.set 12
    local.get 3
    i32.const 1
    i32.shl
    local.tee 10
    i32.const 1
    i32.or
    i32.const 1
    i32.shl
    local.set 11
    local.get 3
    i32.const 2
    i32.shl
    local.tee 13
    i32.const 1
    i32.or
    i32.const 1
    i32.shl
    local.set 3
    loop  ;; label = @1
      local.get 1
      i32.load16_u offset=2
      local.set 5
      local.get 1
      i32.load16_u
      local.set 8
      local.get 0
      i32.load16_u offset=2
      local.set 6
      local.get 0
      i32.load16_u
      local.get 4
      call $via_image_encode_to_bytes_572
      local.get 6
      local.get 4
      call $via_image_encode_to_bytes_572
      i32.add
      local.get 8
      local.get 4
      call $via_image_encode_to_bytes_572
      i32.add
      local.get 5
      local.get 4
      call $via_image_encode_to_bytes_572
      i32.add
      i32.const 2
      i32.add
      i32.const 2
      i32.shr_u
      local.get 4
      call $via_image_encode_to_bytes_1453
      local.set 5
      local.get 1
      local.get 11
      i32.add
      i32.load16_u
      local.set 6
      local.get 1
      local.get 10
      i32.const 1
      i32.shl
      local.tee 8
      i32.add
      i32.load16_u
      local.set 7
      local.get 0
      local.get 11
      i32.add
      i32.load16_u
      local.set 9
      local.get 0
      local.get 8
      i32.add
      i32.load16_u
      local.get 4
      call $via_image_encode_to_bytes_572
      local.get 9
      local.get 4
      call $via_image_encode_to_bytes_572
      i32.add
      local.get 7
      local.get 4
      call $via_image_encode_to_bytes_572
      i32.add
      local.get 6
      local.get 4
      call $via_image_encode_to_bytes_572
      i32.add
      i32.const 2
      i32.add
      i32.const 2
      i32.shr_u
      local.get 4
      call $via_image_encode_to_bytes_1453
      local.set 6
      local.get 1
      local.get 3
      i32.add
      i32.load16_u
      local.set 7
      local.get 1
      local.get 13
      i32.const 1
      i32.shl
      local.tee 9
      i32.add
      i32.load16_u
      local.set 14
      local.get 0
      local.get 3
      i32.add
      i32.load16_u
      local.set 15
      local.get 2
      local.get 5
      local.get 5
      i64.extend_i32_u
      i64.const 13933
      i64.mul
      local.get 6
      i64.extend_i32_u
      i64.const 46871
      i64.mul
      i64.add
      local.get 0
      local.get 9
      i32.add
      i32.load16_u
      local.get 4
      call $via_image_encode_to_bytes_572
      local.get 15
      local.get 4
      call $via_image_encode_to_bytes_572
      i32.add
      local.get 14
      local.get 4
      call $via_image_encode_to_bytes_572
      i32.add
      local.get 7
      local.get 4
      call $via_image_encode_to_bytes_572
      i32.add
      i32.const 2
      i32.add
      i32.const 2
      i32.shr_u
      local.get 4
      call $via_image_encode_to_bytes_1453
      local.tee 7
      i64.extend_i32_u
      i64.const 4732
      i64.mul
      i64.add
      i64.const 32768
      i64.add
      i64.const 16
      i64.shr_u
      i32.wrap_i64
      local.tee 5
      i32.sub
      i32.store16
      local.get 2
      local.get 10
      i32.add
      local.get 6
      local.get 5
      i32.sub
      i32.store16
      local.get 2
      local.get 8
      i32.add
      local.get 7
      local.get 5
      i32.sub
      i32.store16
      local.get 1
      i32.const 4
      i32.add
      local.set 1
      local.get 0
      i32.const 4
      i32.add
      local.set 0
      local.get 2
      i32.const 2
      i32.add
      local.set 2
      local.get 16
      i32.const 1
      i32.add
      local.tee 16
      local.get 12
      i32.ne
      br_if 0 (;@1;)
    end)
  ;; Function 4526
  ;; Public source: ImportOneRow | third_party/externals/libwebp/sharpyuv/sharpyuv.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4526 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 3
    i32.const 1
    i32.add
    local.tee 8
    i32.const -2
    i32.and
    local.tee 9
    i32.const 2
    i32.shl
    local.set 10
    i32.const 1
    local.get 3
    local.get 3
    i32.const 1
    i32.le_s
    select
    local.set 11
    block  ;; label = @1
      local.get 3
      i32.const 48
      i32.lt_s
      br_if 0 (;@1;)
    end
    loop  ;; label = @1
      local.get 4
      local.get 5
      i32.const 1
      i32.shl
      i32.add
      local.tee 6
      local.get 0
      local.get 5
      i32.const 2
      i32.shl
      local.tee 7
      i32.add
      i32.load8_u
      i32.const 2
      i32.shl
      i32.store16
      local.get 6
      local.get 9
      i32.const 1
      i32.shl
      local.tee 12
      i32.add
      local.get 1
      local.get 7
      i32.add
      i32.load8_u
      i32.const 2
      i32.shl
      i32.store16
      local.get 6
      local.get 10
      i32.add
      local.get 2
      local.get 7
      i32.add
      i32.load8_u
      i32.const 2
      i32.shl
      i32.store16
      local.get 5
      i32.const 1
      i32.add
      local.tee 5
      local.get 11
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 3
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 4
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      local.tee 0
      local.get 0
      i32.const 2
      i32.sub
      i32.load16_u
      i32.store16
      local.get 0
      local.get 12
      i32.add
      local.tee 1
      local.get 1
      i32.const 2
      i32.sub
      i32.load16_u
      i32.store16
      local.get 0
      local.get 8
      i32.const 2
      i32.shl
      i32.add
      local.tee 0
      local.get 0
      i32.const 2
      i32.sub
      i32.load16_u
      i32.store16
    end)
  ;; Function 4527
  ;; Public source: SharpYuvInitGammaTables | third_party/externals/libwebp/sharpyuv/sharpyuv_gamma.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4527 (type 25)
    (local i32 f64)
    i32.const 1860036
    i32.load
    i32.eqz
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.const 2
        i32.shl
        i32.const 1860048
        i32.add
        block (result f64)  ;; label = @3
          local.get 0
          f64.convert_i32_u
          f64.const 0x1p-10 (;=0.000976562;)
          f64.mul
          local.tee 1
          f64.const 0x1.4cc54fb6d1a6ep-4 (;=0.0812429;)
          f64.le
          if  ;; label = @4
            local.get 1
            f64.const 0x1.2p+2 (;=4.5;)
            f64.div
            br 1 (;@3;)
          end
          local.get 1
          f64.const 0x1.96b844fbe3d2bp-4 (;=0.0992968;)
          f64.add
          f64.const 0x1.d1c09536e448ep-1 (;=0.909672;)
          f64.mul
          f64.const 0x1.1c71c71c71c72p+1 (;=2.22222;)
          call $via_image_encode_to_bytes_334
        end
        f64.const 0x1p+16 (;=65536;)
        f64.mul
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        i32.trunc_sat_f64_u
        i32.store
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        i32.const 1025
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 1864148
      i32.const 1864144
      i32.load
      i32.store
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 0
        i32.const 2
        i32.shl
        i32.const 1864160
        i32.add
        block (result f64)  ;; label = @3
          local.get 0
          f64.convert_i32_u
          f64.const 0x1p-9 (;=0.00195312;)
          f64.mul
          local.tee 1
          f64.const 0x1.27cbd51448945p-6 (;=0.018054;)
          f64.le
          if  ;; label = @4
            local.get 1
            f64.const 0x1.2p+2 (;=4.5;)
            f64.mul
            br 1 (;@3;)
          end
          local.get 1
          f64.const 0x1.cccccccccccccp-2 (;=0.45;)
          call $via_image_encode_to_bytes_334
          f64.const 0x1.196b844fbe3d3p+0 (;=1.0993;)
          f64.mul
          f64.const -0x1.96b844fbe3d2bp-4 (;=-0.0992968;)
          f64.add
        end
        f64.const 0x1p+16 (;=65536;)
        f64.mul
        f64.const 0x1p-1 (;=0.5;)
        f64.add
        i32.trunc_sat_f64_u
        i32.store
        local.get 0
        i32.const 1
        i32.add
        local.tee 0
        i32.const 513
        i32.ne
        br_if 0 (;@2;)
      end
      i32.const 1860036
      i32.const 1
      i32.store
      i32.const 1866212
      i32.const 1866208
      i32.load
      i32.store
    end)
  ;; Function 4528
  ;; Initial table slot: 302, 304
  (func $fn_4528 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.get 13
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.get 5
    f32x4.abs
    local.tee 12
    v128.const i32x4 0x3b800000 0x3b800000 0x3b800000 0x3b800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
    v128.and
    local.get 12
    i32x4.trunc_sat_f32x4_s
    i32.const 8
    i32x4.shl
    v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
    v128.and
    v128.or
    local.get 12
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    i32.const 16
    i32x4.shl
    v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
    v128.and
    v128.or
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 5
    v128.const i32x4 0xc3800000 0xc3800000 0xc3800000 0xc3800000
    f32x4.mul
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 12
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    i32.const 24
    i32x4.shl
    v128.or
    v128.store align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 4529
  ;; Public source: VP8LConvertFromBGRA | third_party/externals/libwebp/src/dsp/lossless.c | match: close
  (func $fn_4529 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32)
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
                                        local.get 2
                                        br_table 0 (;@18;) 1 (;@17;) 3 (;@15;) 4 (;@14;) 6 (;@12;) 8 (;@10;) 10 (;@8;) 2 (;@16;) 5 (;@13;) 7 (;@11;) 9 (;@9;) 16 (;@2;)
                                      end
                                      local.get 0
                                      local.get 1
                                      local.get 3
                                      i32.const 1859804
                                      i32.load
                                      call_indirect (type 4)
                                      return
                                    end
                                    local.get 0
                                    local.get 1
                                    local.get 3
                                    i32.const 1859808
                                    i32.load
                                    call_indirect (type 4)
                                    return
                                  end
                                  local.get 0
                                  local.get 1
                                  local.get 3
                                  i32.const 1859808
                                  i32.load
                                  call_indirect (type 4)
                                  br 14 (;@1;)
                                end
                                local.get 0
                                local.get 1
                                local.get 3
                                i32.const 1859812
                                i32.load
                                call_indirect (type 4)
                                return
                              end
                              local.get 1
                              i32.const 2
                              i32.shl
                              local.tee 1
                              i32.eqz
                              br_if 11 (;@2;)
                              local.get 3
                              local.get 0
                              local.get 1
                              memory.copy
                              return
                            end
                            local.get 1
                            i32.const 2
                            i32.shl
                            local.tee 2
                            if  ;; label = @13
                              local.get 3
                              local.get 0
                              local.get 2
                              memory.copy
                            end
                            br 11 (;@1;)
                          end
                          local.get 1
                          i32.const 0
                          i32.le_s
                          br_if 9 (;@2;)
                          local.get 0
                          i32.const -1
                          i32.xor
                          local.get 0
                          local.get 1
                          i32.const 2
                          i32.shl
                          i32.add
                          local.tee 1
                          local.get 0
                          i32.const 4
                          i32.add
                          local.tee 2
                          local.get 1
                          local.get 2
                          i32.gt_u
                          select
                          i32.add
                          local.tee 2
                          i32.const 12
                          i32.lt_u
                          br_if 7 (;@4;)
                          local.get 3
                          local.get 0
                          i32.sub
                          i32.const 16
                          i32.lt_u
                          br_if 7 (;@4;)
                          local.get 3
                          local.get 2
                          i32.const 2
                          i32.shr_u
                          i32.const 1
                          i32.add
                          local.tee 7
                          i32.const 2147483644
                          i32.and
                          local.tee 6
                          i32.const 2
                          i32.shl
                          local.tee 2
                          i32.add
                          local.set 4
                          local.get 0
                          local.get 2
                          i32.add
                          local.set 2
                          loop  ;; label = @12
                            local.get 3
                            local.get 5
                            i32.const 2
                            i32.shl
                            local.tee 8
                            i32.add
                            local.get 0
                            local.get 8
                            i32.add
                            v128.load align=4
                            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                            i8x16.shuffle 3 2 1 0 7 6 5 4 11 10 9 8 15 14 13 12
                            v128.store align=1
                            local.get 5
                            i32.const 4
                            i32.add
                            local.tee 5
                            local.get 6
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 6
                          local.get 7
                          i32.eq
                          br_if 9 (;@2;)
                          br 8 (;@3;)
                        end
                        local.get 1
                        i32.const 0
                        i32.le_s
                        br_if 5 (;@5;)
                        local.get 0
                        i32.const -1
                        i32.xor
                        local.get 0
                        local.get 1
                        i32.const 2
                        i32.shl
                        i32.add
                        local.tee 6
                        local.get 0
                        i32.const 4
                        i32.add
                        local.tee 2
                        local.get 2
                        local.get 6
                        i32.lt_u
                        select
                        i32.add
                        local.tee 2
                        i32.const 12
                        i32.lt_u
                        br_if 3 (;@7;)
                        local.get 3
                        local.get 0
                        i32.sub
                        i32.const 16
                        i32.lt_u
                        br_if 3 (;@7;)
                        local.get 3
                        local.get 2
                        i32.const 2
                        i32.shr_u
                        i32.const 1
                        i32.add
                        local.tee 8
                        i32.const 2147483644
                        i32.and
                        local.tee 7
                        i32.const 2
                        i32.shl
                        local.tee 2
                        i32.add
                        local.set 4
                        local.get 0
                        local.get 2
                        i32.add
                        local.set 2
                        loop  ;; label = @11
                          local.get 3
                          local.get 5
                          i32.const 2
                          i32.shl
                          local.tee 9
                          i32.add
                          local.get 0
                          local.get 9
                          i32.add
                          v128.load align=4
                          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                          i8x16.shuffle 3 2 1 0 7 6 5 4 11 10 9 8 15 14 13 12
                          v128.store align=1
                          local.get 5
                          i32.const 4
                          i32.add
                          local.tee 5
                          local.get 7
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 7
                        local.get 8
                        i32.eq
                        br_if 5 (;@5;)
                        br 4 (;@6;)
                      end
                      local.get 0
                      local.get 1
                      local.get 3
                      i32.const 1859816
                      i32.load
                      call_indirect (type 4)
                      return
                    end
                    local.get 0
                    local.get 1
                    local.get 3
                    i32.const 1859816
                    i32.load
                    call_indirect (type 4)
                    local.get 3
                    local.get 1
                    i32.const 1
                    i32.const 0
                    i32.const 1859640
                    i32.load
                    call_indirect (type 6)
                    return
                  end
                  local.get 0
                  local.get 1
                  local.get 3
                  i32.const 1859820
                  i32.load
                  call_indirect (type 4)
                  br 5 (;@2;)
                end
                local.get 0
                local.set 2
                local.get 3
                local.set 4
              end
              loop  ;; label = @6
                local.get 4
                local.get 2
                i32.load
                local.tee 0
                i32.const 24
                i32.shl
                local.get 0
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 0
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 0
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                i32.store align=1
                local.get 4
                i32.const 4
                i32.add
                local.set 4
                local.get 2
                i32.const 4
                i32.add
                local.tee 2
                local.get 6
                i32.lt_u
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.const 1
            local.get 1
            i32.const 1
            i32.const 0
            i32.const 1859636
            i32.load
            call_indirect (type 9)
            return
          end
          local.get 0
          local.set 2
          local.get 3
          local.set 4
        end
        loop  ;; label = @3
          local.get 4
          local.get 2
          i32.load
          local.tee 0
          i32.const 24
          i32.shl
          local.get 0
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 0
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 0
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          i32.store align=1
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 1
          i32.lt_u
          br_if 0 (;@3;)
        end
      end
      return
    end
    local.get 3
    i32.const 0
    local.get 1
    i32.const 1
    i32.const 0
    i32.const 1859636
    i32.load
    call_indirect (type 9))
  ;; Function 4530
  ;; Initial table slot: 301, 303
  (func $fn_4530 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128 i32)
    local.get 0
    i32.load offset=4
    local.tee 13
    i32.load
    local.get 13
    i32.load offset=4
    local.get 2
    i32.mul
    i32.const 2
    i32.shl
    i32.add
    local.get 1
    i32.const 2
    i32.shl
    i32.add
    local.get 4
    f32x4.abs
    local.tee 12
    v128.const i32x4 0x3b800000 0x3b800000 0x3b800000 0x3b800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x000000ff 0x000000ff 0x000000ff 0x000000ff
    v128.and
    local.get 12
    i32x4.trunc_sat_f32x4_s
    i32.const 8
    i32x4.shl
    v128.const i32x4 0x0000ff00 0x0000ff00 0x0000ff00 0x0000ff00
    v128.and
    v128.or
    local.get 12
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    i32x4.trunc_sat_f32x4_s
    i32.const 16
    i32x4.shl
    v128.const i32x4 0x00ff0000 0x00ff0000 0x00ff0000 0x00ff0000
    v128.and
    v128.or
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    local.get 4
    v128.const i32x4 0xc3800000 0xc3800000 0xc3800000 0xc3800000
    f32x4.mul
    v128.const i32x4 0x43800000 0x43800000 0x43800000 0x43800000
    f32x4.mul
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.mul
    local.tee 12
    f32x4.add
    local.get 12
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    f32x4.lt
    v128.bitselect
    local.tee 12
    f32x4.nearest
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    local.get 12
    v128.const i32x4 0x437f0000 0x437f0000 0x437f0000 0x437f0000
    f32x4.lt
    v128.bitselect
    i32x4.trunc_sat_f32x4_u
    i32.const 24
    i32x4.shl
    v128.or
    v128.store align=4
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    local.get 5
    local.get 6
    local.get 7
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 4531
  ;; Public source: VP8LPredictor13_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5153
  (func $fn_4531 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.load
    local.tee 2
    local.get 0
    i32.load
    local.tee 0
    i32.xor
    i32.const 1
    i32.shr_u
    i32.const 2139062143
    i32.and
    local.get 0
    local.get 2
    i32.and
    i32.add
    local.tee 0
    i32.const 24
    i32.shr_u
    local.tee 2
    local.get 2
    local.get 1
    i32.const 4
    i32.sub
    i32.load
    local.tee 1
    i32.const 24
    i32.shr_u
    i32.sub
    i32.const 2
    i32.div_s
    i32.extend16_s
    i32.add
    local.tee 2
    local.get 2
    i32.const -1
    i32.xor
    i32.const 24
    i32.shr_u
    local.get 2
    i32.const 256
    i32.lt_u
    select
    i32.const 24
    i32.shl
    local.get 0
    i32.const 255
    i32.and
    local.tee 2
    local.get 2
    local.get 1
    i32.const 255
    i32.and
    i32.sub
    i32.const 2
    i32.div_s
    i32.extend16_s
    i32.add
    local.tee 2
    local.get 2
    i32.const -1
    i32.xor
    i32.const 24
    i32.shr_u
    local.get 2
    i32.const 256
    i32.lt_u
    select
    i32.add
    local.get 0
    i32.const 16
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 2
    local.get 2
    local.get 1
    i32.const 16
    i32.shr_u
    i32.const 255
    i32.and
    i32.sub
    i32.const 2
    i32.div_s
    i32.extend16_s
    i32.add
    local.tee 2
    local.get 2
    i32.const -1
    i32.xor
    i32.const 24
    i32.shr_u
    local.get 2
    i32.const 256
    i32.lt_u
    select
    i32.const 16
    i32.shl
    i32.add
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 0
    local.get 0
    local.get 1
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    i32.sub
    i32.const 2
    i32.div_s
    i32.extend16_s
    i32.add
    local.tee 0
    local.get 0
    i32.const -1
    i32.xor
    i32.const 24
    i32.shr_u
    local.get 0
    i32.const 256
    i32.lt_u
    select
    i32.const 8
    i32.shl
    i32.add)
  ;; Function 4532
  ;; Public source: VP8LPredictor12_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5154
  (func $fn_4532 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.load
    local.tee 3
    i32.const 24
    i32.shr_u
    local.get 0
    i32.load
    local.tee 0
    i32.const 24
    i32.shr_u
    i32.add
    local.get 1
    i32.const 4
    i32.sub
    i32.load
    local.tee 1
    i32.const 24
    i32.shr_u
    i32.sub
    local.tee 2
    local.get 2
    i32.const -1
    i32.xor
    i32.const 24
    i32.shr_u
    local.get 2
    i32.const 256
    i32.lt_u
    select
    i32.const 24
    i32.shl
    local.get 3
    i32.const 255
    i32.and
    local.get 0
    i32.const 255
    i32.and
    i32.add
    local.get 1
    i32.const 255
    i32.and
    i32.sub
    local.tee 2
    local.get 2
    i32.const -1
    i32.xor
    i32.const 24
    i32.shr_u
    local.get 2
    i32.const 256
    i32.lt_u
    select
    i32.add
    local.get 3
    i32.const 16
    i32.shr_u
    i32.const 255
    i32.and
    local.get 0
    i32.const 16
    i32.shr_u
    i32.const 255
    i32.and
    i32.add
    local.get 1
    i32.const 16
    i32.shr_u
    i32.const 255
    i32.and
    i32.sub
    local.tee 2
    local.get 2
    i32.const -1
    i32.xor
    i32.const 24
    i32.shr_u
    local.get 2
    i32.const 256
    i32.lt_u
    select
    i32.const 16
    i32.shl
    i32.add
    local.get 3
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    i32.add
    local.get 1
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    i32.sub
    local.tee 0
    local.get 0
    i32.const -1
    i32.xor
    i32.const 24
    i32.shr_u
    local.get 0
    i32.const 256
    i32.lt_u
    select
    i32.const 8
    i32.shl
    i32.add)
  ;; Function 4533
  ;; Public source: VP8LPredictor11_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5155
  (func $fn_4533 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.tee 4
    local.get 0
    i32.load
    local.tee 0
    local.get 0
    i32.const 255
    i32.and
    local.get 1
    i32.const 4
    i32.sub
    i32.load
    local.tee 1
    i32.const 255
    i32.and
    local.tee 2
    i32.sub
    local.tee 3
    local.get 3
    i32.const 31
    i32.shr_s
    local.tee 3
    i32.xor
    local.get 3
    i32.sub
    local.get 0
    i32.const 24
    i32.shr_u
    local.get 1
    i32.const 24
    i32.shr_u
    local.tee 3
    i32.sub
    local.tee 5
    local.get 5
    i32.const 31
    i32.shr_s
    local.tee 5
    i32.xor
    local.get 5
    i32.sub
    i32.add
    local.get 0
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.get 1
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 5
    i32.sub
    local.tee 6
    local.get 6
    i32.const 31
    i32.shr_s
    local.tee 6
    i32.xor
    local.get 6
    i32.sub
    i32.add
    local.get 4
    i32.const 24
    i32.shr_u
    local.get 3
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
    i32.const 255
    i32.and
    local.get 2
    i32.sub
    local.tee 2
    local.get 2
    i32.const 31
    i32.shr_s
    local.tee 2
    i32.xor
    local.get 2
    i32.sub
    i32.add
    local.get 4
    i32.const 8
    i32.shr_u
    i32.const 255
    i32.and
    local.get 5
    i32.sub
    local.tee 2
    local.get 2
    i32.const 31
    i32.shr_s
    local.tee 2
    i32.xor
    local.get 2
    i32.sub
    i32.add
    local.get 4
    i32.const 16
    i32.shr_u
    i32.const 255
    i32.and
    local.get 1
    i32.const 16
    i32.shr_u
    i32.const 255
    i32.and
    local.tee 1
    i32.sub
    local.tee 4
    local.get 4
    i32.const 31
    i32.shr_s
    local.tee 4
    i32.xor
    local.get 4
    i32.sub
    i32.add
    i32.sub
    local.get 0
    i32.const 16
    i32.shr_u
    i32.const 255
    i32.and
    local.get 1
    i32.sub
    local.tee 0
    local.get 0
    i32.const 31
    i32.shr_s
    local.tee 0
    i32.xor
    local.get 0
    i32.sub
    i32.add
    i32.const 0
    i32.le_s
    select)
  ;; Function 4534
  ;; Public source: VP8LPredictor10_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5156
  (func $fn_4534 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    local.get 1
    i32.load offset=4
    local.tee 2
    local.get 1
    i32.load
    local.tee 3
    i32.xor
    i32.const 1
    i32.shr_u
    i32.const 2139062143
    i32.and
    local.get 2
    local.get 3
    i32.and
    i32.add
    local.tee 2
    local.get 1
    i32.const 4
    i32.sub
    i32.load
    local.tee 1
    local.get 0
    i32.load
    local.tee 0
    i32.xor
    i32.const 1
    i32.shr_u
    i32.const 2139062143
    i32.and
    local.get 0
    local.get 1
    i32.and
    i32.add
    local.tee 0
    i32.xor
    i32.const 1
    i32.shr_u
    i32.const 2139062143
    i32.and
    local.get 0
    local.get 2
    i32.and
    i32.add)
  ;; Function 4535
  ;; Public source: VP8LPredictor5_C | third_party/externals/libwebp/src/dsp/lossless.c | match: exact
  ;; Initial table slot: 5161
  (func $fn_4535 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    i32.load offset=4
    local.tee 2
    local.get 0
    i32.load
    local.tee 0
    i32.xor
    i32.const 1
    i32.shr_u
    i32.const 2139062143
    i32.and
    local.get 0
    local.get 2
    i32.and
    i32.add
    local.tee 0
    local.get 1
    i32.load
    local.tee 1
    i32.xor
    i32.const 1
    i32.shr_u
    i32.const 2139062143
    i32.and
    local.get 0
    local.get 1
    i32.and
    i32.add)
  ;; Function 4536
  (func $fn_4536 (type 25)
    (local i32)
    i32.const 1827888
    i32.load
    local.tee 0
    i32.const 1827900
    i32.load
    i32.ne
    if  ;; label = @1
      i32.const 1859712
      i32.const 5138
      i32.store
      i32.const 1859708
      i32.const 5139
      i32.store
      i32.const 1859692
      i32.const 5138
      i32.store
      i32.const 1859684
      i32.const 5139
      i32.store
      i32.const 1859720
      i32.const 5140
      i32.store
      i32.const 1859716
      i32.const 5141
      i32.store
      i32.const 1859704
      i32.const 5142
      i32.store
      i32.const 1859700
      i32.const 5140
      i32.store
      i32.const 1859696
      i32.const 5141
      i32.store
      i32.const 1859688
      i32.const 5143
      i32.store
      i32.const 1859680
      i32.const 5144
      i32.store
      i32.const 1827900
      local.get 0
      i32.store
    end)
  ;; Function 4537
  ;; Public source: WebPMultRows | third_party/externals/libwebp/src/dsp/alpha_processing.c | match: exact
  (func $fn_4537 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.and
      local.get 5
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 5
        i32.const 2147483646
        i32.and
        local.set 8
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 0
          local.get 2
          local.get 4
          local.get 6
          i32.const 1859632
          i32.load
          call_indirect (type 6)
          local.get 0
          local.get 1
          i32.add
          local.tee 0
          local.get 2
          local.get 3
          i32.add
          local.tee 2
          local.get 4
          local.get 6
          i32.const 1859632
          i32.load
          call_indirect (type 6)
          local.get 2
          local.get 3
          i32.add
          local.set 2
          local.get 0
          local.get 1
          i32.add
          local.set 0
          local.get 5
          i32.const 2
          i32.add
          local.tee 5
          local.get 8
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      local.get 4
      local.get 6
      i32.const 1859632
      i32.load
      call_indirect (type 6)
    end)
  ;; Function 4538
  ;; Public source: WebPMultARGBRows | third_party/externals/libwebp/src/dsp/alpha_processing.c | match: exact
  (func $fn_4538 (type 6) (param i32 i32 i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 3
      i32.const 4
      i32.ge_u
      if  ;; label = @2
        local.get 3
        i32.const 2147483644
        i32.and
        local.set 4
        loop  ;; label = @3
          local.get 0
          local.get 2
          i32.const 0
          i32.const 1859628
          i32.load
          call_indirect (type 4)
          local.get 0
          local.get 1
          i32.add
          local.tee 0
          local.get 2
          i32.const 0
          i32.const 1859628
          i32.load
          call_indirect (type 4)
          local.get 0
          local.get 1
          i32.add
          local.tee 0
          local.get 2
          i32.const 0
          i32.const 1859628
          i32.load
          call_indirect (type 4)
          local.get 0
          local.get 1
          i32.add
          local.tee 0
          local.get 2
          i32.const 0
          i32.const 1859628
          i32.load
          call_indirect (type 4)
          local.get 0
          local.get 1
          i32.add
          local.set 0
          local.get 5
          i32.const 4
          i32.add
          local.tee 5
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      i32.const 3
      i32.and
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 0
        local.get 2
        i32.const 0
        i32.const 1859628
        i32.load
        call_indirect (type 4)
        local.get 0
        local.get 1
        i32.add
        local.set 0
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4539
  ;; Public source: WebPValidateConfig | third_party/externals/libwebp/src/enc/config_enc.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4539 (type 1) (param i32) (result i32)
    (local i32 i32 i32 f32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=4
      local.tee 4
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      local.get 4
      f32.const 0x1.9p+6 (;=100;)
      f32.gt
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=20
      f32.const 0x0p+0 (;=0;)
      f32.lt
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      i32.const 6
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      i32.const 5
      i32.sub
      i32.const -4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      i32.const 100
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      i32.const 100
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      i32.const 7
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=40
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=44
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=60
      i32.const 11
      i32.sub
      i32.const -10
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=108
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=112
      local.tee 3
      i32.const 100
      i32.gt_s
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=64
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=68
      i32.const 7
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=72
      i32.const 3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=76
      i32.const 100
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=48
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=52
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=56
      i32.const 100
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=92
      i32.const 100
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=12
      i32.const 3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=80
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=88
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=96
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=100
      i32.const 1
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=104
      i32.const 2
      i32.lt_u
      local.set 1
    end
    local.get 1)
  ;; Function 4540
  ;; Public source: WebPConfigInitInternal | third_party/externals/libwebp/src/enc/config_enc.c | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4540 (type 60) (param i32 f32) (result i32)
    (local i32)
    local.get 0
    if (result i32)  ;; label = @1
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 0
      local.get 1
      f32.store offset=4
      local.get 0
      i32.const 100
      i32.store offset=112
      local.get 0
      v128.const i32x4 0x00000004 0x00000032 0x0000003c 0x00000000
      v128.store offset=24 align=4
      local.get 0
      v128.const i32x4 0x00000064 0x00000001 0x00000000 0x00000000
      v128.store offset=56 align=4
      local.get 0
      v128.const i32x4 0x00000001 0x00000000 0x00000001 0x00000001
      v128.store offset=40 align=4
      local.get 0
      i64.const 0
      i64.store offset=104 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000064 0x00000000 0x00000000
      v128.store offset=88 align=4
      local.get 0
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=72 align=4
      local.get 0
      i64.const 4
      i64.store offset=8 align=4
      local.get 0
      i32.const 0
      i32.store
      local.get 0
      call $via_image_encode_to_bytes_4539
    else
      i32.const 0
    end)
  ;; Function 4541
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4541 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 12
    global.set 0
    local.get 12
    i32.const 0
    i32.store offset=12
    local.get 12
    i64.const 0
    i64.store offset=4 align=4
    local.get 12
    i32.const 4
    i32.add
    local.set 6
    local.get 2
    i32.load offset=12
    local.set 3
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 3
    if  ;; label = @1
      local.get 4
      i32.const 0
      i32.store offset=28
      local.get 4
      i64.const 0
      i64.store offset=20 align=4
      local.get 4
      i32.const 908872
      i32.store offset=16
      local.get 4
      i32.const 16
      i32.add
      local.tee 5
      i32.const 814192
      i32.const 29
      call $fn_396
      drop
      local.get 5
      local.get 3
      i32.load offset=12
      local.get 3
      i32.load offset=16
      call $fn_396
      drop
      local.get 4
      i32.const 12
      i32.add
      local.get 5
      call $fn_492
      block  ;; label = @2
        local.get 6
        i32.load offset=4
        local.tee 3
        local.get 6
        i32.load offset=8
        i32.lt_u
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.load offset=12
          i32.store offset=4
          local.get 3
          i32.const 225
          i32.store8
          local.get 6
          local.get 3
          i32.const 8
          i32.add
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 6
        i32.const 814224
        local.get 4
        i32.const 12
        i32.add
        call $via_image_encode_to_bytes_3065
        local.set 5
        local.get 4
        i32.load offset=12
        local.set 3
        local.get 6
        local.get 5
        i32.store offset=4
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=4
        local.tee 5
        if  ;; label = @3
          local.get 3
          i32.load offset=12
          local.get 3
          i32.load offset=8
          local.get 5
          call_indirect (type 2)
        end
        local.get 3
        call $free
      end
      local.get 4
      i32.const 16
      i32.add
      call $fn_341
      drop
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 1
    i32.load offset=8
    local.set 3
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 28
    i32.add
    local.get 3
    local.get 2
    i32.load offset=16
    call $via_image_encode_to_bytes_3081
    block  ;; label = @1
      local.get 4
      i32.load offset=28
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 0
      i32.store offset=24
      local.get 4
      i64.const 0
      i64.store offset=16 align=4
      local.get 4
      i32.const 908872
      i32.store offset=12
      local.get 4
      i32.const 12
      i32.add
      local.tee 3
      i32.const 814170
      i32.const 12
      call $fn_396
      drop
      local.get 4
      i32.const 1
      i32.store8 offset=8
      local.get 3
      local.get 4
      i32.const 8
      i32.add
      local.tee 5
      i32.const 1
      local.get 4
      i32.load offset=12
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 4
      i32.const 1
      i32.store8 offset=8
      local.get 3
      local.get 5
      i32.const 1
      local.get 4
      i32.load offset=12
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 3
      local.get 4
      i32.load offset=28
      local.tee 7
      i32.load offset=12
      local.get 7
      i32.load offset=16
      call $fn_396
      drop
      local.get 5
      local.get 3
      call $fn_492
      block  ;; label = @2
        local.get 6
        i32.load offset=4
        local.tee 3
        local.get 6
        i32.load offset=8
        i32.lt_u
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.load offset=8
          i32.store offset=4
          local.get 3
          i32.const 226
          i32.store8
          local.get 6
          local.get 3
          i32.const 8
          i32.add
          i32.store offset=4
          br 1 (;@2;)
        end
        local.get 6
        i32.const 814184
        local.get 4
        i32.const 8
        i32.add
        call $via_image_encode_to_bytes_3065
        local.set 5
        local.get 4
        i32.load offset=8
        local.set 3
        local.get 6
        local.get 5
        i32.store offset=4
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=4
        local.tee 5
        if  ;; label = @3
          local.get 3
          i32.load offset=12
          local.get 3
          i32.load offset=8
          local.get 5
          call_indirect (type 2)
        end
        local.get 3
        call $free
      end
      local.get 4
      i32.const 12
      i32.add
      call $fn_341
      drop
      local.get 4
      i32.load offset=28
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=4
      local.tee 5
      if  ;; label = @2
        local.get 3
        i32.load offset=12
        local.get 3
        i32.load offset=8
        local.get 5
        call_indirect (type 2)
      end
      local.get 3
      call $free
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 2
    i32.load8_u offset=24
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 2
      i32.load offset=20
      local.set 3
      global.get 0
      i32.const -64
      i32.add
      local.tee 4
      global.set 0
      block  ;; label = @2
        local.get 3
        i32.const 9
        i32.sub
        i32.const -9
        i32.le_u
        if  ;; label = @3
          i32.const 120760
          i32.const 0
          call $fn_423
          br 1 (;@2;)
        end
        local.get 4
        i32.const 0
        i32.store8 offset=60
        local.get 4
        i32.const 0
        i32.store8 offset=56
        local.get 4
        i32.const 0
        i32.store8 offset=52
        local.get 4
        i32.const 0
        i32.store8 offset=48
        local.get 4
        i32.const 0
        i32.store8 offset=44
        local.get 4
        i32.const 0
        i32.store8 offset=40
        local.get 4
        i32.const 0
        i32.store8 offset=36
        local.get 4
        i32.const 0
        i32.store8 offset=32
        local.get 4
        i32.const 0
        i32.store8 offset=30
        local.get 4
        i32.const 0
        i32.store8 offset=28
        local.get 4
        i32.const 0
        i32.store8 offset=24
        local.get 4
        i32.const 0
        i32.store8 offset=20
        local.get 4
        i32.const 1
        i32.store8 offset=16
        local.get 4
        local.get 3
        i32.store offset=12
        local.get 4
        i32.const 8
        i32.add
        local.set 7
        global.get 0
        i32.const 48
        i32.sub
        local.tee 3
        global.set 0
        block  ;; label = @3
          local.get 4
          i32.const 12
          i32.add
          local.tee 5
          i32.load8_u offset=12
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 7
            i32.const 0
            i32.store
            br 1 (;@3;)
          end
          local.get 3
          i32.const 0
          i32.store offset=40
          local.get 3
          i64.const 0
          i64.store offset=32 align=4
          local.get 3
          i32.const 908872
          i32.store offset=28
          local.get 3
          i32.const 0
          i32.store offset=24
          local.get 3
          i64.const 0
          i64.store offset=16 align=4
          local.get 3
          i32.const 908872
          i32.store offset=12
          block  ;; label = @4
            local.get 3
            i32.const 28
            i32.add
            i32.const 814152
            i32.const 4
            call $fn_396
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            local.get 3
            i32.const 134217728
            i32.store offset=44
            local.get 3
            i32.const 28
            i32.add
            local.get 3
            i32.const 44
            i32.add
            i32.const 4
            local.get 3
            i32.load offset=28
            i32.load offset=8
            call_indirect (type 5)
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            local.get 3
            local.get 5
            i32.load8_u offset=32
            local.get 5
            i32.load8_u offset=24
            local.get 5
            i32.load8_u offset=18
            local.get 5
            i32.load8_u offset=4
            i32.add
            i32.add
            i32.add
            i32.const 15
            i32.and
            local.get 5
            i32.load8_u offset=48
            local.get 5
            i32.load8_u offset=40
            i32.add
            local.tee 13
            i32.const 3
            i32.and
            local.tee 17
            i32.const 0
            i32.ne
            i32.add
            local.tee 9
            i32.const 12
            i32.mul
            i32.const 14
            i32.add
            local.tee 18
            local.get 13
            i32.const 12
            i32.mul
            i32.const 6
            i32.add
            i32.const 0
            local.get 17
            select
            i32.const 254
            i32.and
            i32.add
            local.tee 8
            i32.store offset=8
            local.get 3
            local.get 9
            i32.const 8
            i32.shl
            i32.store16 offset=44
            local.get 3
            i32.const 28
            i32.add
            local.tee 9
            local.get 3
            i32.const 44
            i32.add
            local.tee 10
            i32.const 2
            local.get 3
            i32.load offset=28
            i32.load offset=8
            call_indirect (type 5)
            drop
            block  ;; label = @5
              local.get 5
              i32.load8_u offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              i32.load16_u
              local.set 11
              local.get 3
              i32.const 4609
              i32.store16 offset=44
              local.get 9
              local.get 10
              i32.const 2
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 14
              local.get 3
              i32.const 768
              i32.store16 offset=44
              local.get 9
              local.get 10
              i32.const 2
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 15
              local.get 3
              i32.const 16777216
              i32.store offset=44
              local.get 9
              local.get 10
              i32.const 4
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 16
              local.get 3
              local.get 11
              i32.const 8
              i32.shl
              local.get 11
              i32.const 8
              i32.shr_u
              i32.or
              i32.store16 offset=44
              local.get 9
              local.get 10
              i32.const 2
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 11
              local.get 3
              i32.const 0
              i32.store16 offset=44
              local.get 9
              local.get 10
              i32.const 2
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 9
              block  ;; label = @6
                local.get 14
                i32.eqz
                br_if 0 (;@6;)
                local.get 15
                i32.eqz
                br_if 0 (;@6;)
                local.get 16
                i32.eqz
                br_if 0 (;@6;)
                local.get 11
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                br_if 1 (;@5;)
              end
              local.get 7
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 5
              i32.load8_u offset=18
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              i32.load16_u offset=16
              local.set 11
              local.get 3
              i32.const 10241
              i32.store16 offset=44
              local.get 3
              i32.const 28
              i32.add
              local.tee 9
              local.get 3
              i32.const 44
              i32.add
              local.tee 10
              i32.const 2
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 14
              local.get 3
              i32.const 768
              i32.store16 offset=44
              local.get 9
              local.get 10
              i32.const 2
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 15
              local.get 3
              i32.const 16777216
              i32.store offset=44
              local.get 9
              local.get 10
              i32.const 4
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 16
              local.get 3
              local.get 11
              i32.const 8
              i32.shl
              local.get 11
              i32.const 8
              i32.shr_u
              i32.or
              i32.store16 offset=44
              local.get 9
              local.get 10
              i32.const 2
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 11
              local.get 3
              i32.const 0
              i32.store16 offset=44
              local.get 9
              local.get 10
              i32.const 2
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 9
              block  ;; label = @6
                local.get 14
                i32.eqz
                br_if 0 (;@6;)
                local.get 15
                i32.eqz
                br_if 0 (;@6;)
                local.get 16
                i32.eqz
                br_if 0 (;@6;)
                local.get 11
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                br_if 1 (;@5;)
              end
              local.get 7
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 5
              i32.load8_u offset=24
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              f32.load offset=20
              local.set 20
              local.get 3
              i32.const 6657
              i32.store16 offset=44
              local.get 3
              i32.const 28
              i32.add
              local.tee 10
              local.get 3
              i32.const 44
              i32.add
              local.tee 9
              i32.const 2
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 11
              local.get 3
              i32.const 1280
              i32.store16 offset=44
              local.get 10
              local.get 9
              i32.const 2
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 14
              local.get 3
              i32.const 16777216
              i32.store offset=44
              local.get 10
              local.get 9
              i32.const 4
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 15
              local.get 3
              local.get 8
              i32.const 24
              i32.shl
              local.get 8
              i32.const 1792
              i32.and
              i32.const 8
              i32.shl
              i32.or
              i32.store offset=44
              local.get 10
              local.get 9
              i32.const 4
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 16
              local.get 3
              local.get 8
              i32.const 8
              i32.add
              local.tee 8
              i32.store offset=8
              local.get 3
              local.get 20
              i32.trunc_sat_f32_u
              local.tee 10
              i32.const 24
              i32.shl
              local.get 10
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 10
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 10
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store offset=44
              local.get 3
              i32.const 12
              i32.add
              local.tee 10
              local.get 9
              i32.const 4
              local.get 3
              i32.load offset=12
              i32.load offset=8
              call_indirect (type 5)
              local.set 19
              local.get 3
              i32.const 16777216
              i32.store offset=44
              local.get 10
              local.get 9
              i32.const 4
              local.get 3
              i32.load offset=12
              i32.load offset=8
              call_indirect (type 5)
              local.set 9
              block  ;; label = @6
                local.get 11
                i32.eqz
                br_if 0 (;@6;)
                local.get 14
                i32.eqz
                br_if 0 (;@6;)
                local.get 15
                i32.eqz
                br_if 0 (;@6;)
                local.get 16
                i32.eqz
                br_if 0 (;@6;)
                local.get 19
                i32.eqz
                br_if 0 (;@6;)
                local.get 9
                br_if 1 (;@5;)
              end
              local.get 7
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 5
              i32.load8_u offset=32
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              f32.load offset=28
              local.set 20
              local.get 3
              i32.const 6913
              i32.store16 offset=44
              local.get 3
              i32.const 28
              i32.add
              local.tee 10
              local.get 3
              i32.const 44
              i32.add
              local.tee 9
              i32.const 2
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 11
              local.get 3
              i32.const 1280
              i32.store16 offset=44
              local.get 10
              local.get 9
              i32.const 2
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 14
              local.get 3
              i32.const 16777216
              i32.store offset=44
              local.get 10
              local.get 9
              i32.const 4
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 15
              local.get 3
              local.get 8
              i32.const 24
              i32.shl
              local.get 8
              i32.const 3840
              i32.and
              i32.const 8
              i32.shl
              i32.or
              i32.store offset=44
              local.get 10
              local.get 9
              i32.const 4
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              local.set 10
              local.get 3
              local.get 8
              i32.const 8
              i32.add
              i32.store offset=8
              local.get 3
              local.get 20
              i32.trunc_sat_f32_u
              local.tee 8
              i32.const 24
              i32.shl
              local.get 8
              i32.const 65280
              i32.and
              i32.const 8
              i32.shl
              i32.or
              local.get 8
              i32.const 8
              i32.shr_u
              i32.const 65280
              i32.and
              local.get 8
              i32.const 24
              i32.shr_u
              i32.or
              i32.or
              i32.store offset=44
              local.get 3
              i32.const 12
              i32.add
              local.tee 8
              local.get 9
              i32.const 4
              local.get 3
              i32.load offset=12
              i32.load offset=8
              call_indirect (type 5)
              local.set 16
              local.get 3
              i32.const 16777216
              i32.store offset=44
              local.get 8
              local.get 9
              i32.const 4
              local.get 3
              i32.load offset=12
              i32.load offset=8
              call_indirect (type 5)
              local.set 8
              block  ;; label = @6
                local.get 11
                i32.eqz
                br_if 0 (;@6;)
                local.get 14
                i32.eqz
                br_if 0 (;@6;)
                local.get 15
                i32.eqz
                br_if 0 (;@6;)
                local.get 10
                i32.eqz
                br_if 0 (;@6;)
                local.get 16
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                br_if 1 (;@5;)
              end
              local.get 7
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 13
              i32.const 255
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              i32.const 34665
              local.get 18
              local.get 3
              i32.const 8
              i32.add
              local.get 3
              i32.const 28
              i32.add
              local.get 3
              i32.const 12
              i32.add
              call $via_image_encode_to_bytes_3066
              br_if 0 (;@5;)
              local.get 7
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            local.get 3
            i32.const 0
            i32.store offset=44
            local.get 3
            i32.const 28
            i32.add
            local.get 3
            i32.const 44
            i32.add
            i32.const 4
            local.get 3
            i32.load offset=28
            i32.load offset=8
            call_indirect (type 5)
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 13
              i32.const 255
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              local.get 17
              i32.const 8
              i32.shl
              i32.store16 offset=44
              local.get 3
              i32.const 28
              i32.add
              local.get 3
              i32.const 44
              i32.add
              i32.const 2
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              i32.eqz
              if  ;; label = @6
                local.get 7
                i32.const 0
                i32.store
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 5
                i32.load8_u offset=40
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                i32.const 40962
                local.get 5
                i32.load offset=36
                local.get 3
                i32.const 8
                i32.add
                local.get 3
                i32.const 28
                i32.add
                local.get 3
                i32.const 12
                i32.add
                call $via_image_encode_to_bytes_3066
                br_if 0 (;@6;)
                local.get 7
                i32.const 0
                i32.store
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 5
                i32.load8_u offset=48
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                i32.const 40963
                local.get 5
                i32.load offset=44
                local.get 3
                i32.const 8
                i32.add
                local.get 3
                i32.const 28
                i32.add
                local.get 3
                i32.const 12
                i32.add
                call $via_image_encode_to_bytes_3066
                br_if 0 (;@6;)
                local.get 7
                i32.const 0
                i32.store
                br 2 (;@4;)
              end
              local.get 3
              i32.const 0
              i32.store offset=44
              local.get 3
              i32.const 28
              i32.add
              local.get 3
              i32.const 44
              i32.add
              i32.const 4
              local.get 3
              i32.load offset=28
              i32.load offset=8
              call_indirect (type 5)
              br_if 0 (;@5;)
              local.get 7
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            local.get 3
            i32.const 12
            i32.add
            local.get 3
            i32.const 28
            i32.add
            call $via_image_encode_to_bytes_2531
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.const 0
              i32.store
              br 1 (;@4;)
            end
            local.get 7
            local.get 3
            i32.const 28
            i32.add
            call $fn_492
          end
          local.get 3
          i32.const 12
          i32.add
          call $fn_341
          drop
          local.get 3
          i32.const 28
          i32.add
          call $fn_341
          drop
        end
        local.get 3
        i32.const 48
        i32.add
        global.set 0
        local.get 4
        i32.load offset=8
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 0
        i32.store offset=24
        local.get 4
        i64.const 0
        i64.store offset=16 align=4
        local.get 4
        i32.const 908872
        i32.store offset=12
        local.get 5
        i32.const 814228
        i32.const 5
        call $fn_396
        drop
        local.get 4
        i32.const 0
        i32.store8 offset=4
        local.get 5
        local.get 4
        i32.const 4
        i32.add
        local.tee 3
        i32.const 1
        local.get 4
        i32.load offset=12
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 5
        local.get 4
        i32.load offset=8
        local.tee 7
        i32.load offset=12
        local.get 7
        i32.load offset=16
        call $fn_396
        drop
        local.get 3
        local.get 5
        call $fn_492
        block  ;; label = @3
          local.get 6
          i32.load offset=4
          local.tee 3
          local.get 6
          i32.load offset=8
          i32.lt_u
          if  ;; label = @4
            local.get 3
            local.get 4
            i32.load offset=4
            i32.store offset=4
            local.get 3
            i32.const 225
            i32.store8
            local.get 6
            local.get 3
            i32.const 8
            i32.add
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 6
          i32.const 814236
          local.get 4
          i32.const 4
          i32.add
          call $via_image_encode_to_bytes_3065
          local.set 5
          local.get 4
          i32.load offset=4
          local.set 3
          local.get 6
          local.get 5
          i32.store offset=4
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.const -1
          i32.atomic.rmw.add
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=4
          local.tee 5
          if  ;; label = @4
            local.get 3
            i32.load offset=12
            local.get 3
            i32.load offset=8
            local.get 5
            call_indirect (type 2)
          end
          local.get 3
          call $free
        end
        local.get 4
        i32.const 12
        i32.add
        call $fn_341
        drop
        local.get 4
        i32.load offset=8
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=4
        local.tee 5
        if  ;; label = @3
          local.get 3
          i32.load offset=12
          local.get 3
          i32.load offset=8
          local.get 5
          call_indirect (type 2)
        end
        local.get 3
        call $free
      end
      local.get 4
      i32.const -64
      i32.sub
      global.set 0
    end
    block (result i32)  ;; label = @1
      local.get 12
      i32.const 4
      i32.add
      local.set 10
      i32.const 0
      local.set 5
      i32.const 0
      local.set 8
      i32.const 0
      local.set 9
      global.get 0
      i32.const 176
      i32.sub
      local.tee 7
      global.set 0
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.load offset=20
          local.tee 6
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=24
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 6
          i32.const 536870911
          i32.gt_u
          br_if 0 (;@3;)
          local.get 3
          i32.const 536870911
          i32.gt_u
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=12
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=16
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.set 13
          i32.const 1871220
          i32.const 0
          i32.store
          i32.const 5107
          local.get 1
          i32.const 8
          i32.add
          local.tee 17
          call $host_a
          local.set 11
          i32.const 1871220
          i32.load
          local.set 3
          i32.const 1871220
          i32.const 0
          i32.store
          i32.const -1
          local.set 8
          block  ;; label = @4
            local.get 3
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1871224
            i32.load
            local.tee 4
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load
            local.get 7
            i32.const 172
            i32.add
            i32.eq
            if (result i32)  ;; label = @5
              local.get 3
              i32.load offset=4
            else
              i32.const 0
            end
            local.tee 8
            i32.eqz
            br_if 2 (;@2;)
            local.get 4
            global.set 1
          end
          block (result i32)  ;; label = @4
            global.get 1
            local.get 8
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
            drop
            local.get 11
            i64.extend_i32_s
            local.get 6
            i64.extend_i32_u
            i64.mul
            local.tee 21
            i64.const 2147483647
            i64.le_u
            if  ;; label = @5
              i32.const 0
              local.set 8
              local.get 13
              local.get 21
              i32.wrap_i64
              i32.lt_u
              br_if 2 (;@3;)
            end
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const 4873
            i32.const 1624
            call $host_a
            local.set 5
            i32.const 1871220
            i32.load
            local.set 3
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const -1
            local.set 6
            block  ;; label = @5
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1871224
              i32.load
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load
              local.get 7
              i32.const 172
              i32.add
              i32.eq
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=4
              else
                i32.const 0
              end
              local.tee 6
              i32.eqz
              br_if 3 (;@2;)
              local.get 4
              global.set 1
            end
            global.get 1
            local.get 6
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
            drop
            local.get 5
            i32.const 376
            i32.add
            local.tee 8
            i32.const 0
            i32.const 148
            memory.fill
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const 5108
            local.get 5
            i32.const 524
            i32.add
            local.get 0
            call $host_f
            local.set 0
            i32.const 1871220
            i32.load
            local.set 3
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const -1
            local.set 6
            block  ;; label = @5
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1871224
              i32.load
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load
              local.get 7
              i32.const 172
              i32.add
              i32.eq
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=4
              else
                i32.const 0
              end
              local.tee 6
              i32.eqz
              br_if 3 (;@2;)
              local.get 4
              global.set 1
            end
            global.get 1
            local.get 6
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
            drop
            local.get 5
            i32.const 0
            i32.store8 offset=1620
            local.get 5
            i32.const 0
            i32.store8 offset=1616
            local.get 5
            i32.const 0
            i32.store8 offset=1596
            local.get 5
            i32.const 0
            i32.store8 offset=1592
            local.get 5
            i32.const 0
            i32.store8 offset=1572
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const 5109
            local.get 8
            call $host_a
            local.set 13
            i32.const 1871220
            i32.load
            local.set 3
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const -1
            local.set 6
            block  ;; label = @5
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1871224
              i32.load
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load
              local.get 7
              i32.const 172
              i32.add
              i32.eq
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=4
              else
                i32.const 0
              end
              local.tee 6
              i32.eqz
              br_if 3 (;@2;)
              local.get 4
              global.set 1
            end
            local.get 5
            i32.const 1620
            i32.add
            local.set 9
            global.get 1
            local.get 6
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
            drop
            local.get 5
            i32.const 5110
            i32.store offset=376
            local.get 5
            local.get 13
            i32.store
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const 5111
            local.get 5
            i32.const 62
            i32.const 376
            call $host_g
            i32.const 1871220
            i32.load
            local.set 3
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const -1
            local.set 6
            block  ;; label = @5
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1871224
              i32.load
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load
              local.get 7
              i32.const 172
              i32.add
              i32.eq
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=4
              else
                i32.const 0
              end
              local.tee 6
              i32.eqz
              br_if 3 (;@2;)
              local.get 4
              global.set 1
            end
            global.get 1
            local.get 6
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
            drop
            local.get 5
            local.get 0
            i32.store offset=24
            local.get 7
            local.get 8
            i32.store offset=12
            local.get 5
            local.get 5
            i32.load offset=516
            i32.store offset=520
            local.get 5
            local.get 5
            i64.load offset=508 align=4
            i64.store offset=512 align=4
            local.get 5
            local.get 7
            i32.const 16
            i32.add
            i32.store offset=508
            local.get 7
            i32.const 1
            i32.store offset=20
            local.get 7
            local.get 7
            i32.const 172
            i32.add
            i32.store offset=16
            i32.const 0
          end
          local.set 3
          loop  ;; label = @4
            i32.const 0
            local.set 8
            block (result i32)  ;; label = @5
              local.get 5
              local.get 3
              br_if 0 (;@5;)
              drop
              i32.const 1871220
              i32.const 0
              i32.store
              i32.const 5112
              local.get 5
              local.get 17
              local.get 2
              local.get 10
              call $host_h
              local.set 0
              i32.const 1871220
              i32.load
              local.set 3
              i32.const 1871220
              i32.const 0
              i32.store
              i32.const -1
              local.set 6
              block  ;; label = @6
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1871224
                i32.load
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.load
                local.get 7
                i32.const 172
                i32.add
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 3
                  i32.load offset=4
                else
                  i32.const 0
                end
                local.tee 6
                i32.eqz
                br_if 4 (;@2;)
                local.get 4
                global.set 1
              end
              global.get 1
              local.set 3
              local.get 6
              i32.const 1
              i32.eq
              br_if 1 (;@4;)
              local.get 5
              local.get 0
              i32.eqz
              br_if 0 (;@5;)
              drop
              i32.const 1871220
              i32.const 0
              i32.store
              i32.const 4873
              i32.const 176
              call $host_a
              local.set 8
              i32.const 1871220
              i32.load
              local.set 3
              i32.const 1871220
              i32.const 0
              i32.store
              i32.const -1
              local.set 6
              block  ;; label = @6
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1871224
                i32.load
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.load
                local.get 7
                i32.const 172
                i32.add
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 3
                  i32.load offset=4
                else
                  i32.const 0
                end
                local.tee 6
                i32.eqz
                br_if 4 (;@2;)
                local.get 4
                global.set 1
              end
              global.get 1
              local.set 3
              local.get 6
              i32.const 1
              i32.eq
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 9
                i32.load8_u
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.set 0
                  local.get 8
                  i32.const 0
                  i32.store offset=8
                  local.get 8
                  local.get 1
                  i32.store offset=4
                  br 1 (;@6;)
                end
                local.get 1
                i32.load offset=20
                local.get 5
                i32.load offset=36
                i32.const 0
                local.set 0
                local.get 8
                i32.const 0
                i32.store offset=8
                local.get 8
                local.get 1
                i32.store offset=4
                i32.mul
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const 5113
                local.get 3
                i32.const 1
                call $host_f
                local.set 0
                i32.const 1871220
                i32.load
                local.set 3
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const -1
                local.set 6
                block  ;; label = @7
                  local.get 3
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 1871224
                  i32.load
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 3
                  i32.load
                  local.get 7
                  i32.const 172
                  i32.add
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 3
                    i32.load offset=4
                  else
                    i32.const 0
                  end
                  local.tee 6
                  i32.eqz
                  br_if 5 (;@2;)
                  local.get 4
                  global.set 1
                end
                global.get 1
                local.set 3
                local.get 6
                i32.const 1
                i32.eq
                br_if 2 (;@4;)
              end
              local.get 8
              i32.const 0
              i32.store8 offset=172
              local.get 8
              i32.const 0
              i32.store8 offset=20
              local.get 8
              local.get 5
              i32.store offset=16
              local.get 8
              local.get 0
              i32.store offset=12
              local.get 8
              i32.const 1827876
              i32.store
              i32.const 0
            end
            local.set 6
            local.get 7
            i32.load offset=12
            local.tee 0
            i64.load offset=136 align=4
            local.set 21
            local.get 0
            local.get 0
            i32.load offset=144
            i32.store offset=140
            local.get 0
            local.get 21
            i64.store offset=132 align=4
            local.get 0
            i32.const 0
            i32.store offset=144
            local.get 6
            i32.eqz
            br_if 1 (;@3;)
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const 5114
            local.get 6
            call $host_c
            i32.const 1871220
            i32.load
            local.set 3
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const -1
            local.set 0
            block  ;; label = @5
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1871224
              i32.load
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load
              local.get 7
              i32.const 172
              i32.add
              i32.eq
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=4
              else
                i32.const 0
              end
              local.tee 0
              i32.eqz
              br_if 3 (;@2;)
              local.get 4
              global.set 1
            end
            global.get 1
            local.set 3
            local.get 0
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
            local.get 6
            i32.load8_u offset=1616
            i32.const 1
            i32.eq
            if  ;; label = @5
              i32.const 1871220
              i32.const 0
              i32.store
              i32.const 4902
              local.get 6
              i32.const 1596
              i32.add
              call $host_a
              drop
              i32.const 1871220
              i32.load
              local.set 3
              i32.const 1871220
              i32.const 0
              i32.store
              i32.const -1
              local.set 0
              block  ;; label = @6
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1871224
                i32.load
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.load
                local.get 7
                i32.const 172
                i32.add
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 3
                  i32.load offset=4
                else
                  i32.const 0
                end
                local.tee 0
                i32.eqz
                br_if 4 (;@2;)
                local.get 4
                global.set 1
              end
              global.get 1
              local.set 3
              local.get 0
              i32.const 1
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 6
            i32.load8_u offset=1592
            i32.const 1
            i32.eq
            if  ;; label = @5
              i32.const 1871220
              i32.const 0
              i32.store
              i32.const 4902
              local.get 6
              i32.const 1572
              i32.add
              call $host_a
              drop
              i32.const 1871220
              i32.load
              local.set 3
              i32.const 1871220
              i32.const 0
              i32.store
              i32.const -1
              local.set 0
              block  ;; label = @6
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1871224
                i32.load
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.load
                local.get 7
                i32.const 172
                i32.add
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 3
                  i32.load offset=4
                else
                  i32.const 0
                end
                local.tee 0
                i32.eqz
                br_if 4 (;@2;)
                local.get 4
                global.set 1
              end
              global.get 1
              local.set 3
              local.get 0
              i32.const 1
              i32.eq
              br_if 1 (;@4;)
            end
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const 4880
            local.get 6
            i32.const 1624
            call $host_d
            i32.const 1871220
            i32.load
            local.set 3
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const -1
            local.set 6
            block  ;; label = @5
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1871224
              i32.load
              local.tee 4
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.load
              local.get 7
              i32.const 172
              i32.add
              i32.eq
              if (result i32)  ;; label = @6
                local.get 3
                i32.load offset=4
              else
                i32.const 0
              end
              local.tee 6
              i32.eqz
              br_if 3 (;@2;)
              local.get 4
              global.set 1
            end
            global.get 1
            local.set 3
            local.get 6
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
          end
        end
        local.get 7
        i32.const 176
        i32.add
        global.set 0
        local.get 8
        br 1 (;@1;)
      end
      local.get 3
      local.get 4
      call $via_image_encode_to_bytes_484
      unreachable
    end
    local.get 12
    i32.load offset=4
    local.tee 0
    if  ;; label = @1
      local.get 0
      local.tee 1
      local.get 12
      i32.load offset=8
      local.tee 2
      i32.ne
      if  ;; label = @2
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
            i32.atomic.rmw.add
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=4
            local.tee 4
            if  ;; label = @5
              local.get 1
              i32.load offset=12
              local.get 1
              i32.load offset=8
              local.get 4
              call_indirect (type 2)
            end
            local.get 1
            call $free
          end
          local.get 0
          local.get 2
          i32.const 8
          i32.sub
          local.tee 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 12
        i32.load offset=4
        local.set 1
      end
      local.get 12
      local.get 0
      i32.store offset=8
      local.get 12
      i32.load offset=12
      drop
      local.get 1
      call $free
    end
    local.get 12
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 4542
  ;; Initial table slot: 5122
  (func $fn_4542 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 1827876
    i32.store
    local.get 0
    i32.load8_u offset=172
    i32.const 1
    i32.eq
    if  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=132
        local.tee 2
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
        local.tee 1
        if  ;; label = @3
          local.get 2
          i32.load offset=12
          local.get 2
          i32.load offset=8
          local.get 1
          call_indirect (type 2)
        end
        local.get 2
        call $free
      end
      local.get 0
      i32.const 112
      i32.add
      call $fn_211
      drop
      local.get 0
      i32.const 84
      i32.add
      call $fn_211
      drop
      local.get 0
      i32.const 56
      i32.add
      call $fn_211
      drop
      local.get 0
      i32.const 28
      i32.add
      call $fn_211
      drop
    end
    local.get 0
    i32.load offset=16
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 2
      if  ;; label = @2
        local.get 1
        local.get 2
        i32.load offset=40
        call_indirect (type 0)
      end
      local.get 1
      i32.const 0
      i32.store offset=20
      local.get 1
      i32.const 0
      i32.store offset=4
      local.get 1
      i32.load8_u offset=1616
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 1596
        i32.add
        call $fn_211
        drop
      end
      local.get 1
      i32.load8_u offset=1592
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 1572
        i32.add
        call $fn_211
        drop
      end
      local.get 1
      call $free
    end
    local.get 0
    i32.load offset=12
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i32.const 1827236
    i32.store
    local.get 1
    if  ;; label = @1
      local.get 1
      call $free_if_nonzero_208
    end
    local.get 0)
  ;; Function 4543
  (func $fn_4543 (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load
    local.tee 7
    i32.load offset=12
    local.tee 10
    local.get 0
    i32.load offset=8
    i32.add
    local.get 1
    i32.const 12
    i32.mul
    i32.add
    i32.const 2
    i32.add
    local.set 6
    block (result i32)  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=4
          local.tee 11
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 6
            i32.load16_u offset=2 align=1
            local.tee 0
            i32.const 1
            i32.sub
            i32.const 65535
            i32.and
            i32.const 12
            i32.lt_u
            br_if 1 (;@3;)
            i32.const 0
            return
          end
          local.get 6
          i32.load16_u offset=2 align=1
          local.tee 0
          i32.const 8
          i32.shl
          local.get 0
          i32.const 8
          i32.shr_u
          i32.or
          local.tee 0
          i32.const 1
          i32.sub
          i32.const 65535
          i32.and
          i32.const 12
          i32.lt_u
          br_if 1 (;@2;)
          i32.const 0
          return
        end
        local.get 6
        i32.load offset=4 align=1
        local.set 8
        local.get 6
        i32.load16_u align=1
        br 1 (;@1;)
      end
      local.get 6
      i32.load offset=4 align=1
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
      local.set 8
      local.get 6
      i32.load16_u align=1
    end
    drop
    local.get 6
    i32.const 8
    i32.add
    local.set 1
    block  ;; label = @1
      local.get 0
      i32.extend16_s
      i32.const 2
      i32.shl
      i32.const 814100
      i32.add
      i32.load
      local.get 8
      i32.mul
      local.tee 9
      i32.const 5
      i32.ge_u
      if  ;; label = @2
        i32.const 0
        local.set 1
        block (result i32)  ;; label = @3
          local.get 11
          if  ;; label = @4
            local.get 6
            i32.load offset=8 align=1
            br 1 (;@3;)
          end
          local.get 6
          i32.load offset=8 align=1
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
        end
        local.tee 6
        local.get 7
        i32.load offset=16
        local.tee 7
        i32.gt_u
        br_if 1 (;@1;)
        local.get 7
        local.get 6
        i32.sub
        local.get 9
        i32.lt_u
        br_if 1 (;@1;)
        local.get 6
        local.get 10
        i32.add
        local.set 1
      end
      local.get 2
      if  ;; label = @2
        local.get 2
        local.get 0
        i32.store16
      end
      local.get 3
      if  ;; label = @2
        local.get 3
        local.get 8
        i32.store
      end
      local.get 4
      if  ;; label = @2
        local.get 4
        local.get 1
        i32.store
      end
      i32.const 1
      local.set 1
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      local.get 9
      i32.store
    end
    local.get 1)
  ;; Function 4544
  ;; Initial table slot: 5109
  (func $fn_4544 (type 1) (param i32) (result i32)
    local.get 0
    i32.const 20
    i32.add
    i32.const 0
    i32.const 112
    memory.fill
    local.get 0
    i32.const 129
    i32.store offset=116
    local.get 0
    i32.const 1827344
    i32.store offset=112
    local.get 0
    i32.const 5102
    i32.store offset=16
    local.get 0
    i32.const 5103
    i32.store offset=12
    local.get 0
    i32.const 5104
    i32.store offset=8
    local.get 0
    i32.const 5105
    i32.store offset=4
    local.get 0
    i32.const 5106
    i32.store
    local.get 0)
  ;; Function 4545
  ;; Public source: finish_pass | third_party/externals/libjpeg-turbo/src/jcarith.c | match: close
  ;; Initial table slot: 5069
  (func $fn_4545 (type 0) (param i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=364
    local.tee 3
    local.get 3
    i32.load offset=16
    local.tee 2
    local.get 3
    i32.load offset=20
    i32.add
    i32.const 1
    i32.sub
    i32.const -65536
    i32.and
    local.tee 1
    i32.const 32768
    i32.or
    local.get 1
    local.get 1
    local.get 2
    i32.lt_s
    select
    local.get 3
    i32.load offset=32
    i32.shl
    local.tee 2
    i32.store offset=16
    local.get 3
    i32.load offset=36
    local.set 1
    block  ;; label = @1
      local.get 2
      i32.const 134217728
      i32.ge_u
      if  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          local.get 3
          i32.load offset=28
          if  ;; label = @4
            loop  ;; label = @5
              local.get 0
              i32.load offset=24
              local.tee 1
              local.get 1
              i32.load
              local.tee 2
              i32.const 1
              i32.add
              i32.store
              local.get 2
              i32.const 0
              i32.store8
              local.get 1
              local.get 1
              i32.load offset=4
              i32.const 1
              i32.sub
              local.tee 2
              i32.store offset=4
              block  ;; label = @6
                local.get 2
                br_if 0 (;@6;)
                local.get 0
                local.get 1
                i32.load offset=12
                call_indirect (type 1)
                br_if 0 (;@6;)
                local.get 0
                i32.load
                local.tee 1
                i32.const 24
                i32.store offset=20
                local.get 0
                local.get 1
                i32.load
                call_indirect (type 0)
              end
              local.get 3
              local.get 3
              i32.load offset=28
              i32.const 1
              i32.sub
              local.tee 1
              i32.store offset=28
              local.get 1
              br_if 0 (;@5;)
            end
            local.get 3
            i32.load offset=36
            local.set 1
          end
          local.get 0
          i32.load offset=24
          local.tee 2
          local.get 2
          i32.load
          local.tee 4
          i32.const 1
          i32.add
          i32.store
          local.get 4
          local.get 1
          i32.const 1
          i32.add
          i32.store8
          local.get 2
          local.get 2
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 1
          i32.store offset=4
          block  ;; label = @4
            local.get 1
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.load offset=12
            call_indirect (type 1)
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.tee 1
            i32.const 24
            i32.store offset=20
            local.get 0
            local.get 1
            i32.load
            call_indirect (type 0)
          end
          local.get 3
          i32.load offset=36
          i32.const 254
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=24
          local.tee 1
          local.get 1
          i32.load
          local.tee 2
          i32.const 1
          i32.add
          i32.store
          local.get 2
          i32.const 0
          i32.store8
          local.get 1
          local.get 1
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 2
          i32.store offset=4
          local.get 2
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.load offset=12
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.tee 1
          i32.const 24
          i32.store offset=20
          local.get 0
          local.get 1
          i32.load
          call_indirect (type 0)
        end
        local.get 3
        i32.load offset=24
        local.set 1
        local.get 3
        i32.const 0
        i32.store offset=24
        local.get 3
        local.get 1
        local.get 3
        i32.load offset=28
        i32.add
        i32.store offset=28
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load offset=28
          i32.const 1
          i32.add
          i32.store offset=28
          br 1 (;@2;)
        end
        local.get 1
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=28
        if  ;; label = @3
          loop  ;; label = @4
            local.get 0
            i32.load offset=24
            local.tee 1
            local.get 1
            i32.load
            local.tee 2
            i32.const 1
            i32.add
            i32.store
            local.get 2
            i32.const 0
            i32.store8
            local.get 1
            local.get 1
            i32.load offset=4
            i32.const 1
            i32.sub
            local.tee 2
            i32.store offset=4
            block  ;; label = @5
              local.get 2
              br_if 0 (;@5;)
              local.get 0
              local.get 1
              i32.load offset=12
              call_indirect (type 1)
              br_if 0 (;@5;)
              local.get 0
              i32.load
              local.tee 1
              i32.const 24
              i32.store offset=20
              local.get 0
              local.get 1
              i32.load
              call_indirect (type 0)
            end
            local.get 3
            local.get 3
            i32.load offset=28
            i32.const 1
            i32.sub
            local.tee 1
            i32.store offset=28
            local.get 1
            br_if 0 (;@4;)
          end
          local.get 3
          i32.load offset=36
          local.set 1
        end
        local.get 0
        i32.load offset=24
        local.tee 2
        local.get 2
        i32.load
        local.tee 4
        i32.const 1
        i32.add
        i32.store
        local.get 4
        local.get 1
        i32.store8
        local.get 2
        local.get 2
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 1
        i32.store offset=4
        local.get 1
        br_if 0 (;@2;)
        local.get 0
        local.get 2
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 3
      i32.load offset=24
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=28
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load offset=24
          local.tee 1
          local.get 1
          i32.load
          local.tee 2
          i32.const 1
          i32.add
          i32.store
          local.get 2
          i32.const 0
          i32.store8
          local.get 1
          local.get 1
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 2
          i32.store offset=4
          block  ;; label = @4
            local.get 2
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.load offset=12
            call_indirect (type 1)
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.tee 1
            i32.const 24
            i32.store offset=20
            local.get 0
            local.get 1
            i32.load
            call_indirect (type 0)
          end
          local.get 3
          local.get 3
          i32.load offset=28
          i32.const 1
          i32.sub
          local.tee 1
          i32.store offset=28
          local.get 1
          br_if 0 (;@3;)
        end
      end
      loop  ;; label = @2
        local.get 0
        i32.load offset=24
        local.tee 1
        local.get 1
        i32.load
        local.tee 2
        i32.const 1
        i32.add
        i32.store
        local.get 2
        i32.const 255
        i32.store8
        local.get 1
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 2
        i32.store offset=4
        block  ;; label = @3
          local.get 2
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.load offset=12
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.tee 1
          i32.const 24
          i32.store offset=20
          local.get 0
          local.get 1
          i32.load
          call_indirect (type 0)
        end
        local.get 0
        i32.load offset=24
        local.tee 1
        local.get 1
        i32.load
        local.tee 2
        i32.const 1
        i32.add
        i32.store
        local.get 2
        i32.const 0
        i32.store8
        local.get 1
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 2
        i32.store offset=4
        block  ;; label = @3
          local.get 2
          br_if 0 (;@3;)
          local.get 0
          local.get 1
          i32.load offset=12
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.tee 1
          i32.const 24
          i32.store offset=20
          local.get 0
          local.get 1
          i32.load
          call_indirect (type 0)
        end
        local.get 3
        local.get 3
        i32.load offset=24
        i32.const 1
        i32.sub
        local.tee 1
        i32.store offset=24
        local.get 1
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 3
      i32.load offset=16
      local.tee 2
      i32.const 134215680
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=28
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          i32.load offset=24
          local.tee 1
          local.get 1
          i32.load
          local.tee 2
          i32.const 1
          i32.add
          i32.store
          local.get 2
          i32.const 0
          i32.store8
          local.get 1
          local.get 1
          i32.load offset=4
          i32.const 1
          i32.sub
          local.tee 2
          i32.store offset=4
          block  ;; label = @4
            local.get 2
            br_if 0 (;@4;)
            local.get 0
            local.get 1
            i32.load offset=12
            call_indirect (type 1)
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.tee 1
            i32.const 24
            i32.store offset=20
            local.get 0
            local.get 1
            i32.load
            call_indirect (type 0)
          end
          local.get 3
          local.get 3
          i32.load offset=28
          i32.const 1
          i32.sub
          local.tee 1
          i32.store offset=28
          local.get 1
          br_if 0 (;@3;)
        end
        local.get 3
        i32.load offset=16
        local.set 2
      end
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 4
      i32.const 1
      i32.add
      i32.store
      local.get 4
      local.get 2
      i32.const 19
      i32.shr_u
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      block  ;; label = @2
        local.get 3
        i32.load offset=16
        i32.const 133693440
        i32.and
        i32.const 133693440
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=24
        local.tee 1
        local.get 1
        i32.load
        local.tee 2
        i32.const 1
        i32.add
        i32.store
        local.get 2
        i32.const 0
        i32.store8
        local.get 1
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 2
        i32.store offset=4
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 3
      i32.load offset=16
      local.tee 2
      i32.const 522240
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 1
      local.get 1
      i32.load
      local.tee 4
      i32.const 1
      i32.add
      i32.store
      local.get 4
      local.get 2
      i32.const 11
      i32.shr_u
      i32.store8
      local.get 1
      local.get 1
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 2
      i32.store offset=4
      block  ;; label = @2
        local.get 2
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.load offset=12
        call_indirect (type 1)
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.tee 1
        i32.const 24
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
      end
      local.get 3
      i32.load offset=16
      i32.const 522240
      i32.and
      i32.const 522240
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=24
      local.tee 3
      local.get 3
      i32.load
      local.tee 1
      i32.const 1
      i32.add
      i32.store
      local.get 1
      i32.const 0
      i32.store8
      local.get 3
      local.get 3
      i32.load offset=4
      i32.const 1
      i32.sub
      local.tee 1
      i32.store offset=4
      local.get 1
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 3
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 3
      i32.load
      call_indirect (type 0)
    end)
  ;; Function 4546
  ;; Public source: quantize_float | third_party/externals/libjpeg-turbo/src/jcdctmgr.c | match: exact
  ;; Initial table slot: 5058, 5067
  (func $fn_4546 (type 4) (param i32 i32 i32)
    local.get 0
    local.get 2
    v128.load align=4
    local.get 1
    v128.load align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane align=2 0
    local.get 0
    local.get 2
    v128.load offset=16 align=4
    local.get 1
    v128.load offset=16 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=8 align=2 0
    local.get 0
    local.get 2
    v128.load offset=32 align=4
    local.get 1
    v128.load offset=32 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=16 align=2 0
    local.get 0
    local.get 2
    v128.load offset=48 align=4
    local.get 1
    v128.load offset=48 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=24 align=2 0
    local.get 0
    local.get 2
    v128.load offset=64 align=4
    local.get 1
    v128.load offset=64 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=32 align=2 0
    local.get 0
    local.get 2
    v128.load offset=80 align=4
    local.get 1
    v128.load offset=80 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=40 align=2 0
    local.get 0
    local.get 2
    v128.load offset=96 align=4
    local.get 1
    v128.load offset=96 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=48 align=2 0
    local.get 0
    local.get 2
    v128.load offset=112 align=4
    local.get 1
    v128.load offset=112 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=56 align=2 0
    local.get 0
    local.get 2
    v128.load offset=128 align=4
    local.get 1
    v128.load offset=128 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=64 align=2 0
    local.get 0
    local.get 2
    v128.load offset=144 align=4
    local.get 1
    v128.load offset=144 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=72 align=2 0
    local.get 0
    local.get 2
    v128.load offset=160 align=4
    local.get 1
    v128.load offset=160 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=80 align=2 0
    local.get 0
    local.get 2
    v128.load offset=176 align=4
    local.get 1
    v128.load offset=176 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=88 align=2 0
    local.get 0
    local.get 2
    v128.load offset=192 align=4
    local.get 1
    v128.load offset=192 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=96 align=2 0
    local.get 0
    local.get 2
    v128.load offset=208 align=4
    local.get 1
    v128.load offset=208 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=104 align=2 0
    local.get 0
    local.get 2
    v128.load offset=224 align=4
    local.get 1
    v128.load offset=224 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=112 align=2 0
    local.get 0
    local.get 2
    v128.load offset=240 align=4
    local.get 1
    v128.load offset=240 align=4
    f32x4.mul
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    f32x4.add
    i32x4.trunc_sat_f32x4_s
    v128.const i32x4 0x46800100 0x46800100 0x46800100 0x46800100
    i8x16.shuffle 0 1 4 5 8 9 12 13 0 1 0 1 0 1 0 1
    v128.const i32x4 0xc000c000 0xc000c000 0xc000c000 0xc000c000
    i16x8.add
    v128.store64_lane offset=120 align=2 0)
  ;; Function 4547
  ;; Public source: forward_DCT_float | third_party/externals/libjpeg-turbo/src/jcdctmgr.c | match: exact
  ;; Initial table slot: 5057, 5066
  (func $fn_4547 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      local.get 0
      i32.load offset=360
      local.tee 2
      local.get 1
      i32.load offset=16
      i32.const 2
      i32.shl
      i32.add
      i32.load offset=56
      local.set 1
      local.get 2
      i32.load offset=72
      local.set 0
      local.get 2
      i32.load offset=52
      local.set 7
      local.get 2
      i32.load offset=48
      local.set 8
      local.get 2
      i32.load offset=44
      local.set 9
      local.get 6
      i32.const 1
      i32.and
      i32.const 0
      local.set 2
      local.get 6
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 3
        i32.const 128
        i32.add
        local.set 11
        local.get 6
        i32.const -2
        i32.and
        local.set 12
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 4
          local.get 5
          local.get 0
          local.get 8
          call_indirect (type 4)
          local.get 0
          local.get 9
          call_indirect (type 0)
          local.get 3
          local.get 2
          i32.const 7
          i32.shl
          local.tee 13
          i32.add
          local.get 1
          local.get 0
          local.get 7
          call_indirect (type 4)
          local.get 4
          local.get 5
          i32.const 8
          i32.add
          local.get 0
          local.get 8
          call_indirect (type 4)
          local.get 0
          local.get 9
          call_indirect (type 0)
          local.get 11
          local.get 13
          i32.add
          local.get 1
          local.get 0
          local.get 7
          call_indirect (type 4)
          local.get 5
          i32.const 16
          i32.add
          local.set 5
          local.get 2
          i32.const 2
          i32.add
          local.set 2
          local.get 6
          i32.const 2
          i32.add
          local.tee 6
          local.get 12
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 5
      local.get 0
      local.get 8
      call_indirect (type 4)
      local.get 0
      local.get 9
      call_indirect (type 0)
      local.get 3
      local.get 2
      i32.const 7
      i32.shl
      i32.add
      local.get 1
      local.get 0
      local.get 7
      call_indirect (type 4)
    end)
  ;; Function 4548
  ;; Public source: portable::check_decal_mask(SkRasterPipelineStage*, unsigned long, unsigned long, std::byte*, float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4], float vector[4]) | src/core/SkOpts.cpp | match: exact
  ;; Initial table slot: 289, 435
  (func $fn_4548 (type 7) (param i32 i32 i32 i32 v128 v128 v128 v128 v128 v128 v128 v128)
    (local v128)
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    local.get 2
    local.get 3
    local.get 0
    i32.load offset=4
    v128.load align=1
    local.tee 12
    local.get 4
    v128.and
    local.get 12
    local.get 5
    v128.and
    local.get 12
    local.get 6
    v128.and
    local.get 12
    local.get 7
    v128.and
    local.get 8
    local.get 9
    local.get 10
    local.get 11
    local.get 0
    i32.load offset=8
    call_indirect (type 7))
  ;; Function 4549
  ;; Public source: forward_DCT | third_party/externals/libjpeg-turbo/src/jcdctmgr.c | match: exact
  ;; Initial table slot: 5053, 5063
  (func $fn_4549 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 4
      i32.const 2
      i32.shl
      i32.add
      local.set 4
      local.get 0
      i32.load offset=360
      local.tee 2
      local.get 1
      i32.load offset=16
      i32.const 2
      i32.shl
      i32.add
      i32.load offset=24
      local.set 1
      local.get 2
      i32.load offset=40
      local.set 0
      local.get 2
      i32.load offset=20
      local.set 7
      local.get 2
      i32.load offset=16
      local.set 8
      local.get 2
      i32.load offset=12
      local.set 9
      local.get 6
      i32.const 1
      i32.and
      i32.const 0
      local.set 2
      local.get 6
      i32.const 1
      i32.ne
      if  ;; label = @2
        local.get 3
        i32.const 128
        i32.add
        local.set 11
        local.get 6
        i32.const -2
        i32.and
        local.set 12
        i32.const 0
        local.set 6
        loop  ;; label = @3
          local.get 4
          local.get 5
          local.get 0
          local.get 8
          call_indirect (type 4)
          local.get 0
          local.get 9
          call_indirect (type 0)
          local.get 3
          local.get 2
          i32.const 7
          i32.shl
          local.tee 13
          i32.add
          local.get 1
          local.get 0
          local.get 7
          call_indirect (type 4)
          local.get 4
          local.get 5
          i32.const 8
          i32.add
          local.get 0
          local.get 8
          call_indirect (type 4)
          local.get 0
          local.get 9
          call_indirect (type 0)
          local.get 11
          local.get 13
          i32.add
          local.get 1
          local.get 0
          local.get 7
          call_indirect (type 4)
          local.get 5
          i32.const 16
          i32.add
          local.set 5
          local.get 2
          i32.const 2
          i32.add
          local.set 2
          local.get 6
          i32.const 2
          i32.add
          local.tee 6
          local.get 12
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 5
      local.get 0
      local.get 8
      call_indirect (type 4)
      local.get 0
      local.get 9
      call_indirect (type 0)
      local.get 3
      local.get 2
      i32.const 7
      i32.shl
      i32.add
      local.get 1
      local.get 0
      local.get 7
      call_indirect (type 4)
    end)
  ;; Function 4550
  ;; Public source: jpeg_fdct_ifast | third_party/externals/libjpeg-turbo/src/jfdctfst.c | match: exact
  ;; Initial table slot: 5052, 5062
  (func $fn_4550 (type 0) (param i32)
    (local v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 v128 i32 i32)
    loop  ;; label = @1
      local.get 0
      local.get 20
      i32.const 5
      i32.shl
      i32.add
      local.tee 19
      local.get 19
      v128.load offset=16 align=4
      local.tee 1
      local.get 19
      v128.load offset=48 align=4
      local.tee 2
      i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
      local.get 19
      v128.load offset=80 align=4
      local.tee 4
      local.get 19
      v128.load offset=112 align=4
      local.tee 5
      i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      local.tee 10
      local.get 19
      v128.load align=4
      local.tee 6
      local.get 19
      v128.load offset=32 align=4
      local.tee 3
      i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
      local.get 19
      v128.load offset=64 align=4
      local.tee 7
      local.get 19
      v128.load offset=96 align=4
      local.tee 8
      i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      local.tee 11
      i32x4.add
      local.tee 12
      local.get 1
      local.get 2
      i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
      local.get 4
      local.get 5
      i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      local.tee 9
      local.get 6
      local.get 3
      i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
      local.get 7
      local.get 8
      i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      local.tee 13
      i32x4.add
      local.tee 14
      i32x4.add
      local.tee 15
      local.get 1
      local.get 2
      i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
      local.get 4
      local.get 5
      i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      local.tee 16
      local.get 6
      local.get 3
      i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
      local.get 7
      local.get 8
      i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      local.tee 17
      i32x4.add
      local.tee 18
      local.get 1
      local.get 2
      i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
      local.get 4
      local.get 5
      i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      local.tee 2
      local.get 6
      local.get 3
      i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
      local.get 7
      local.get 8
      i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      local.tee 4
      i32x4.add
      local.tee 6
      i32x4.add
      local.tee 3
      i32x4.add
      local.tee 1
      local.get 11
      local.get 10
      i32x4.sub
      local.get 17
      local.get 16
      i32x4.sub
      local.tee 7
      i32x4.add
      local.tee 8
      local.get 4
      local.get 2
      i32x4.sub
      local.tee 2
      local.get 13
      local.get 9
      i32x4.sub
      local.tee 5
      i32x4.add
      local.tee 4
      i32x4.sub
      v128.const i32x4 0x00000062 0x00000062 0x00000062 0x00000062
      i32x4.mul
      i32.const 8
      i32x4.shr_s
      local.tee 10
      local.get 4
      v128.const i32x4 0x0000014e 0x0000014e 0x0000014e 0x0000014e
      i32x4.mul
      i32.const 8
      i32x4.shr_s
      i32x4.add
      local.tee 11
      local.get 7
      local.get 2
      i32x4.add
      v128.const i32x4 0x000000b5 0x000000b5 0x000000b5 0x000000b5
      i32x4.mul
      i32.const 8
      i32x4.shr_s
      local.tee 9
      local.get 5
      i32x4.add
      local.tee 13
      i32x4.add
      local.tee 2
      i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
      local.get 6
      local.get 18
      i32x4.sub
      local.get 14
      local.get 12
      i32x4.sub
      local.tee 7
      i32x4.add
      v128.const i32x4 0x000000b5 0x000000b5 0x000000b5 0x000000b5
      i32x4.mul
      i32.const 8
      i32x4.shr_s
      local.tee 12
      local.get 7
      i32x4.add
      local.tee 4
      local.get 5
      local.get 9
      i32x4.sub
      local.tee 9
      local.get 10
      local.get 8
      v128.const i32x4 0x0000008b 0x0000008b 0x0000008b 0x0000008b
      i32x4.mul
      i32.const 8
      i32x4.shr_s
      i32x4.add
      local.tee 8
      i32x4.sub
      local.tee 5
      i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      v128.store offset=96 align=4
      local.get 19
      local.get 15
      local.get 3
      i32x4.sub
      local.tee 6
      local.get 8
      local.get 9
      i32x4.add
      local.tee 3
      i8x16.shuffle 12 13 14 15 28 29 30 31 0 1 2 3 0 1 2 3
      local.get 7
      local.get 12
      i32x4.sub
      local.tee 7
      local.get 13
      local.get 11
      i32x4.sub
      local.tee 8
      i8x16.shuffle 0 1 2 3 0 1 2 3 12 13 14 15 28 29 30 31
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      v128.store offset=112 align=4
      local.get 19
      local.get 1
      local.get 2
      i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
      local.get 4
      local.get 5
      i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      v128.store offset=64 align=4
      local.get 19
      local.get 6
      local.get 3
      i8x16.shuffle 8 9 10 11 24 25 26 27 0 1 2 3 0 1 2 3
      local.get 7
      local.get 8
      i8x16.shuffle 0 1 2 3 0 1 2 3 8 9 10 11 24 25 26 27
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      v128.store offset=80 align=4
      local.get 19
      local.get 1
      local.get 2
      i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
      local.get 4
      local.get 5
      i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      v128.store offset=32 align=4
      local.get 19
      local.get 6
      local.get 3
      i8x16.shuffle 4 5 6 7 20 21 22 23 0 1 2 3 0 1 2 3
      local.get 7
      local.get 8
      i8x16.shuffle 0 1 2 3 0 1 2 3 4 5 6 7 20 21 22 23
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      v128.store offset=48 align=4
      local.get 19
      local.get 1
      local.get 2
      i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
      local.get 4
      local.get 5
      i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      v128.store align=4
      local.get 19
      local.get 6
      local.get 3
      i8x16.shuffle 0 1 2 3 16 17 18 19 0 1 2 3 0 1 2 3
      local.get 7
      local.get 8
      i8x16.shuffle 0 1 2 3 0 1 2 3 0 1 2 3 16 17 18 19
      i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
      v128.store offset=16 align=4
      local.get 20
      i32.const 4
      i32.add
      local.tee 20
      i32.const 8
      i32.ne
      br_if 0 (;@1;)
    end
    local.get 0
    local.get 0
    v128.load offset=128 align=4
    local.tee 2
    local.get 0
    v128.load offset=96 align=4
    local.tee 4
    i32x4.add
    local.tee 1
    local.get 0
    v128.load offset=224 align=4
    local.tee 5
    local.get 0
    v128.load align=4
    local.tee 6
    i32x4.add
    local.tee 3
    i32x4.add
    local.tee 7
    local.get 0
    v128.load offset=160 align=4
    local.tee 8
    local.get 0
    v128.load offset=64 align=4
    local.tee 10
    i32x4.add
    local.tee 11
    local.get 0
    v128.load offset=192 align=4
    local.tee 12
    local.get 0
    v128.load offset=32 align=4
    local.tee 9
    i32x4.add
    local.tee 13
    i32x4.add
    local.tee 14
    i32x4.sub
    v128.store offset=128 align=4
    local.get 0
    local.get 7
    local.get 14
    i32x4.add
    v128.store align=4
    local.get 0
    local.get 3
    local.get 1
    i32x4.sub
    local.tee 1
    local.get 1
    local.get 13
    local.get 11
    i32x4.sub
    i32x4.add
    v128.const i32x4 0x000000b5 0x000000b5 0x000000b5 0x000000b5
    i32x4.mul
    i32.const 8
    i32x4.shr_s
    local.tee 3
    i32x4.sub
    v128.store offset=192 align=4
    local.get 0
    local.get 3
    local.get 1
    i32x4.add
    v128.store offset=64 align=4
    local.get 0
    local.get 4
    local.get 2
    i32x4.sub
    local.get 10
    local.get 8
    i32x4.sub
    local.tee 2
    i32x4.add
    local.tee 4
    local.get 9
    local.get 12
    i32x4.sub
    local.tee 3
    local.get 6
    local.get 5
    i32x4.sub
    local.tee 1
    i32x4.add
    local.tee 5
    i32x4.sub
    v128.const i32x4 0x00000062 0x00000062 0x00000062 0x00000062
    i32x4.mul
    i32.const 8
    i32x4.shr_s
    local.tee 6
    local.get 4
    v128.const i32x4 0x0000008b 0x0000008b 0x0000008b 0x0000008b
    i32x4.mul
    i32.const 8
    i32x4.shr_s
    i32x4.add
    local.tee 4
    local.get 1
    local.get 2
    local.get 3
    i32x4.add
    v128.const i32x4 0x000000b5 0x000000b5 0x000000b5 0x000000b5
    i32x4.mul
    i32.const 8
    i32x4.shr_s
    local.tee 2
    i32x4.sub
    local.tee 3
    i32x4.add
    v128.store offset=160 align=4
    local.get 0
    local.get 3
    local.get 4
    i32x4.sub
    v128.store offset=96 align=4
    local.get 0
    local.get 2
    local.get 1
    i32x4.add
    local.tee 1
    local.get 6
    local.get 5
    v128.const i32x4 0x0000014e 0x0000014e 0x0000014e 0x0000014e
    i32x4.mul
    i32.const 8
    i32x4.shr_s
    i32x4.add
    local.tee 2
    i32x4.sub
    v128.store offset=224 align=4
    local.get 0
    local.get 2
    local.get 1
    i32x4.add
    v128.store offset=32 align=4
    local.get 0
    local.get 0
    v128.load offset=144 align=4
    local.tee 2
    local.get 0
    v128.load offset=112 align=4
    local.tee 4
    i32x4.add
    local.tee 1
    local.get 0
    v128.load offset=240 align=4
    local.tee 5
    local.get 0
    v128.load offset=16 align=4
    local.tee 6
    i32x4.add
    local.tee 3
    i32x4.add
    local.tee 7
    local.get 0
    v128.load offset=176 align=4
    local.tee 8
    local.get 0
    v128.load offset=80 align=4
    local.tee 10
    i32x4.add
    local.tee 11
    local.get 0
    v128.load offset=208 align=4
    local.tee 12
    local.get 0
    v128.load offset=48 align=4
    local.tee 9
    i32x4.add
    local.tee 13
    i32x4.add
    local.tee 14
    i32x4.add
    v128.store offset=16 align=4
    local.get 0
    local.get 7
    local.get 14
    i32x4.sub
    v128.store offset=144 align=4
    local.get 0
    local.get 3
    local.get 1
    i32x4.sub
    local.tee 1
    local.get 1
    local.get 13
    local.get 11
    i32x4.sub
    i32x4.add
    v128.const i32x4 0x000000b5 0x000000b5 0x000000b5 0x000000b5
    i32x4.mul
    i32.const 8
    i32x4.shr_s
    local.tee 3
    i32x4.sub
    v128.store offset=208 align=4
    local.get 0
    local.get 3
    local.get 1
    i32x4.add
    v128.store offset=80 align=4
    local.get 0
    local.get 4
    local.get 2
    i32x4.sub
    local.get 10
    local.get 8
    i32x4.sub
    local.tee 2
    i32x4.add
    local.tee 4
    local.get 9
    local.get 12
    i32x4.sub
    local.tee 3
    local.get 6
    local.get 5
    i32x4.sub
    local.tee 1
    i32x4.add
    local.tee 5
    i32x4.sub
    v128.const i32x4 0x00000062 0x00000062 0x00000062 0x00000062
    i32x4.mul
    i32.const 8
    i32x4.shr_s
    local.tee 6
    local.get 4
    v128.const i32x4 0x0000008b 0x0000008b 0x0000008b 0x0000008b
    i32x4.mul
    i32.const 8
    i32x4.shr_s
    i32x4.add
    local.tee 4
    local.get 1
    local.get 2
    local.get 3
    i32x4.add
    v128.const i32x4 0x000000b5 0x000000b5 0x000000b5 0x000000b5
    i32x4.mul
    i32.const 8
    i32x4.shr_s
    local.tee 2
    i32x4.sub
    local.tee 3
    i32x4.add
    v128.store offset=176 align=4
    local.get 0
    local.get 3
    local.get 4
    i32x4.sub
    v128.store offset=112 align=4
    local.get 0
    local.get 2
    local.get 1
    i32x4.add
    local.tee 1
    local.get 6
    local.get 5
    v128.const i32x4 0x0000014e 0x0000014e 0x0000014e 0x0000014e
    i32x4.mul
    i32.const 8
    i32x4.shr_s
    i32x4.add
    local.tee 2
    i32x4.sub
    v128.store offset=240 align=4
    local.get 0
    local.get 2
    local.get 1
    i32x4.add
    v128.store offset=48 align=4)
  ;; Function 4551
  ;; Public source: compress_first_pass | match: likely
  ;; Initial table slot: 5044, 5048
  (func $fn_4551 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 0
    i32.load offset=60
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=240
      i32.const 1
      i32.sub
      local.set 13
      local.get 0
      i32.load offset=344
      local.tee 11
      i32.const 152
      i32.add
      local.set 14
      local.get 0
      i32.load offset=68
      local.set 4
      loop  ;; label = @2
        local.get 0
        local.get 14
        local.get 6
        i32.const 2
        i32.shl
        local.tee 2
        i32.add
        i32.load
        local.get 4
        i32.load offset=12
        local.tee 5
        local.get 11
        i32.load offset=16
        i32.mul
        local.get 5
        i32.const 1
        local.get 0
        i32.load offset=4
        i32.load offset=28
        call_indirect (type 10)
        local.set 9
        block  ;; label = @3
          block (result i32)  ;; label = @4
            local.get 13
            local.get 11
            i32.load offset=16
            i32.gt_u
            if  ;; label = @5
              local.get 4
              i32.load offset=12
              br 1 (;@4;)
            end
            local.get 4
            i32.load offset=32
            local.get 4
            i32.load offset=12
            local.tee 5
            i32.rem_u
            local.tee 3
            local.get 5
            local.get 3
            select
          end
          local.tee 5
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 4
          i32.load offset=28
          i32.const 1
          i32.shl
          local.set 3
          local.get 1
          local.get 2
          i32.add
          local.set 10
          i32.const 0
          local.set 2
          local.get 5
          i32.const 1
          i32.ne
          if  ;; label = @4
            local.get 5
            i32.const 2147483646
            i32.and
            local.set 15
            i32.const 0
            local.set 12
            loop  ;; label = @5
              local.get 2
              i32.const 2
              i32.shl
              local.set 7
              local.get 3
              i32.eqz
              local.tee 16
              i32.eqz
              if  ;; label = @6
                local.get 7
                local.get 9
                i32.add
                i32.load
                local.get 10
                i32.load
                local.get 7
                i32.add
                i32.load
                local.get 3
                memory.copy
              end
              local.get 16
              i32.eqz
              if  ;; label = @6
                local.get 9
                local.get 7
                i32.const 4
                i32.or
                local.tee 7
                i32.add
                i32.load
                local.get 10
                i32.load
                local.get 7
                i32.add
                i32.load
                local.get 3
                memory.copy
              end
              local.get 2
              i32.const 2
              i32.add
              local.set 2
              local.get 12
              i32.const 2
              i32.add
              local.tee 12
              local.get 15
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 5
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          local.get 9
          local.get 2
          i32.const 2
          i32.shl
          local.tee 2
          i32.add
          i32.load
          local.get 10
          i32.load
          local.get 2
          i32.add
          i32.load
          local.get 3
          memory.copy
        end
        local.get 4
        i32.const 84
        i32.add
        local.set 4
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 0
        i32.load offset=60
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=244
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=344
      local.tee 1
      i32.const 152
      i32.add
      local.set 4
      local.get 0
      i32.const 248
      i32.add
      local.set 5
      i32.const 0
      local.set 2
      loop  ;; label = @2
        local.get 8
        local.get 5
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 3
        i32.load offset=4
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        local.get 0
        local.get 4
        local.get 6
        i32.add
        i32.load
        local.get 3
        i32.load offset=12
        local.tee 3
        local.get 1
        i32.load offset=16
        i32.mul
        local.get 3
        i32.const 0
        local.get 0
        i32.load offset=4
        i32.load offset=28
        call_indirect (type 10)
        i32.store
        local.get 2
        i32.const 1
        i32.add
        local.tee 2
        local.get 0
        i32.load offset=244
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 8
    call $fn_1678
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 4552
  ;; Initial table slot: 5008, 5019
  (func $fn_4552 (type 6) (param i32 i32 i32 i32)
    local.get 3
    i32.const 1
    i32.shl
    local.tee 0
    if  ;; label = @1
      local.get 2
      local.get 1
      local.get 0
      memory.copy
    end)
  ;; Function 4553
  ;; Public source: fullsize_downsample | match: likely
  ;; Initial table slot: 4968, 4987
  (func $fn_4553 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.load offset=332
    i32.load offset=20
    local.set 5
    local.get 2
    i32.const 0
    local.get 3
    i32.const 0
    local.get 0
    i32.load offset=236
    local.get 0
    i32.load offset=28
    call $fn_850
    block  ;; label = @1
      local.get 0
      i32.load offset=236
      local.tee 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=28
      i32.const 0
      i32.const 3
      local.get 5
      select
      i32.shl
      local.get 0
      i32.load offset=28
      local.tee 9
      i32.sub
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 7
      i32.and
      local.set 10
      local.get 2
      i32.const 2147483640
      i32.and
      local.tee 7
      i32.const 1
      i32.shl
      local.set 11
      local.get 2
      i32.const 8
      i32.lt_u
      local.set 12
      loop  ;; label = @2
        local.get 3
        local.get 6
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 9
        i32.const 1
        i32.shl
        i32.add
        local.tee 5
        i32.const 2
        i32.sub
        i32.load16_u
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            local.get 12
            if  ;; label = @5
              local.get 5
              local.set 1
              local.get 2
              local.set 0
              br 1 (;@4;)
            end
            local.get 5
            local.get 11
            i32.add
            local.set 1
            local.get 4
            i16x8.splat
            local.set 13
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 5
              local.get 0
              i32.const 1
              i32.shl
              i32.add
              local.get 13
              v128.store align=2
              local.get 0
              i32.const 8
              i32.add
              local.tee 0
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 10
            local.set 0
            local.get 2
            local.get 7
            i32.eq
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 4
          i32.store16
          local.get 0
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          i32.store16 offset=2
          local.get 0
          i32.const 2
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          i32.store16 offset=4
          local.get 0
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          i32.store16 offset=6
          local.get 0
          i32.const 4
          i32.eq
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          i32.store16 offset=8
          local.get 0
          i32.const 6
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          i32.store16 offset=10
          local.get 0
          i32.const 7
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          i32.store16 offset=12
        end
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 8
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4554
  ;; Public source: rgb_rgb_convert | match: likely
  ;; Initial table slot: 4962, 4981
  (func $fn_4554 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=40
                    i32.const 6
                    i32.sub
                    br_table 0 (;@8;) 6 (;@2;) 5 (;@3;) 4 (;@4;) 3 (;@5;) 2 (;@6;) 6 (;@2;) 4 (;@4;) 3 (;@5;) 2 (;@6;) 1 (;@7;)
                  end
                  local.get 4
                  i32.const 0
                  i32.le_s
                  br_if 6 (;@1;)
                  local.get 0
                  i32.load offset=28
                  local.tee 5
                  i32.const 1
                  i32.and
                  local.set 14
                  local.get 5
                  i32.const 6
                  i32.mul
                  local.set 15
                  local.get 5
                  i32.const 1
                  i32.shl
                  local.set 12
                  local.get 5
                  i32.const -8
                  i32.and
                  local.tee 13
                  i32.const 6
                  i32.mul
                  local.set 16
                  local.get 2
                  i32.load offset=8
                  local.set 17
                  local.get 2
                  i32.load offset=4
                  local.set 18
                  local.get 2
                  i32.load
                  local.set 19
                  local.get 5
                  i32.const 16
                  i32.lt_u
                  local.set 20
                  loop  ;; label = @8
                    local.get 4
                    local.set 9
                    block  ;; label = @9
                      local.get 5
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 17
                      local.get 3
                      i32.const 2
                      i32.shl
                      local.tee 0
                      i32.add
                      i32.load
                      local.set 6
                      local.get 0
                      local.get 18
                      i32.add
                      i32.load
                      local.set 7
                      local.get 0
                      local.get 19
                      i32.add
                      i32.load
                      local.set 8
                      local.get 1
                      i32.load
                      local.set 4
                      i32.const 0
                      local.set 2
                      block  ;; label = @10
                        local.get 20
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 8
                        local.get 7
                        local.get 12
                        i32.add
                        local.tee 0
                        i32.lt_u
                        local.get 7
                        local.get 8
                        local.get 12
                        i32.add
                        local.tee 10
                        i32.lt_u
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 6
                        local.get 10
                        i32.lt_u
                        local.get 8
                        local.get 6
                        local.get 12
                        i32.add
                        local.tee 11
                        i32.lt_u
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 4
                        local.get 10
                        i32.lt_u
                        local.get 8
                        local.get 4
                        local.get 15
                        i32.add
                        local.tee 10
                        i32.lt_u
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 7
                        local.get 11
                        i32.lt_u
                        local.get 0
                        local.get 6
                        i32.gt_u
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 7
                        local.get 10
                        i32.lt_u
                        local.get 0
                        local.get 4
                        i32.gt_u
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 6
                        local.get 10
                        i32.lt_u
                        local.get 4
                        local.get 11
                        i32.lt_u
                        i32.and
                        if  ;; label = @11
                          local.get 4
                          local.set 0
                          br 1 (;@10;)
                        end
                        local.get 4
                        local.get 16
                        i32.add
                        local.set 0
                        loop  ;; label = @11
                          local.get 8
                          local.get 2
                          i32.const 1
                          i32.shl
                          local.tee 10
                          i32.add
                          local.get 4
                          local.get 2
                          i32.const 6
                          i32.mul
                          i32.add
                          local.tee 11
                          v128.load align=2
                          local.tee 21
                          local.get 11
                          v128.load offset=16 align=2
                          local.tee 22
                          i8x16.shuffle 0 1 6 7 12 13 18 19 24 25 30 31 0 1 0 1
                          local.get 11
                          v128.load offset=32 align=2
                          local.tee 23
                          i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 20 21 26 27
                          v128.store align=2
                          local.get 7
                          local.get 10
                          i32.add
                          local.get 21
                          local.get 22
                          i8x16.shuffle 2 3 8 9 14 15 20 21 26 27 0 1 0 1 0 1
                          local.get 23
                          i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 16 17 22 23 28 29
                          v128.store align=2
                          local.get 6
                          local.get 10
                          i32.add
                          local.get 21
                          local.get 22
                          i8x16.shuffle 4 5 10 11 16 17 22 23 28 29 0 1 0 1 0 1
                          local.get 23
                          i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 18 19 24 25 30 31
                          v128.store align=2
                          local.get 2
                          i32.const 8
                          i32.add
                          local.tee 2
                          local.get 13
                          i32.ne
                          br_if 0 (;@11;)
                        end
                        local.get 13
                        local.tee 2
                        local.get 5
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 2
                      i32.const 1
                      i32.or
                      local.set 4
                      local.get 14
                      if  ;; label = @10
                        local.get 8
                        local.get 2
                        i32.const 1
                        i32.shl
                        local.tee 2
                        i32.add
                        local.get 0
                        i32.load16_u
                        i32.store16
                        local.get 2
                        local.get 7
                        i32.add
                        local.get 0
                        i32.load16_u offset=2
                        i32.store16
                        local.get 2
                        local.get 6
                        i32.add
                        local.get 0
                        i32.load16_u offset=4
                        i32.store16
                        local.get 4
                        local.set 2
                        local.get 0
                        i32.const 6
                        i32.add
                        local.set 0
                      end
                      local.get 4
                      local.get 5
                      i32.eq
                      br_if 0 (;@9;)
                      loop  ;; label = @10
                        local.get 8
                        local.get 2
                        i32.const 1
                        i32.shl
                        local.tee 4
                        i32.add
                        local.get 0
                        i32.load16_u
                        i32.store16
                        local.get 4
                        local.get 7
                        i32.add
                        local.get 0
                        i32.load16_u offset=2
                        i32.store16
                        local.get 4
                        local.get 6
                        i32.add
                        local.get 0
                        i32.load16_u offset=4
                        i32.store16
                        local.get 8
                        local.get 4
                        i32.const 2
                        i32.add
                        local.tee 4
                        i32.add
                        local.get 0
                        i32.load16_u offset=6
                        i32.store16
                        local.get 4
                        local.get 7
                        i32.add
                        local.get 0
                        i32.load16_u offset=8
                        i32.store16
                        local.get 4
                        local.get 6
                        i32.add
                        local.get 0
                        i32.load16_u offset=10
                        i32.store16
                        local.get 0
                        i32.const 12
                        i32.add
                        local.set 0
                        local.get 2
                        i32.const 2
                        i32.add
                        local.tee 2
                        local.get 5
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 1
                    i32.const 4
                    i32.add
                    local.set 1
                    local.get 9
                    i32.const 1
                    i32.sub
                    local.set 4
                    local.get 9
                    i32.const 2
                    i32.ge_u
                    br_if 0 (;@8;)
                  end
                  br 6 (;@1;)
                end
                local.get 4
                i32.const 0
                i32.le_s
                br_if 5 (;@1;)
                local.get 0
                i32.load offset=28
                local.tee 5
                i32.const 1
                i32.and
                local.set 14
                local.get 5
                i32.const 6
                i32.mul
                local.set 15
                local.get 5
                i32.const 1
                i32.shl
                local.set 12
                local.get 5
                i32.const -8
                i32.and
                local.tee 13
                i32.const 6
                i32.mul
                local.set 16
                local.get 2
                i32.load offset=8
                local.set 17
                local.get 2
                i32.load offset=4
                local.set 18
                local.get 2
                i32.load
                local.set 19
                local.get 5
                i32.const 16
                i32.lt_u
                local.set 20
                loop  ;; label = @7
                  local.get 4
                  local.set 9
                  block  ;; label = @8
                    local.get 5
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 17
                    local.get 3
                    i32.const 2
                    i32.shl
                    local.tee 0
                    i32.add
                    i32.load
                    local.set 6
                    local.get 0
                    local.get 18
                    i32.add
                    i32.load
                    local.set 7
                    local.get 0
                    local.get 19
                    i32.add
                    i32.load
                    local.set 8
                    local.get 1
                    i32.load
                    local.set 4
                    i32.const 0
                    local.set 2
                    block  ;; label = @9
                      local.get 20
                      if  ;; label = @10
                        local.get 4
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 8
                      local.get 7
                      local.get 12
                      i32.add
                      local.tee 0
                      i32.lt_u
                      local.get 7
                      local.get 8
                      local.get 12
                      i32.add
                      local.tee 10
                      i32.lt_u
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 6
                      local.get 10
                      i32.lt_u
                      local.get 8
                      local.get 6
                      local.get 12
                      i32.add
                      local.tee 11
                      i32.lt_u
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 4
                      local.get 10
                      i32.lt_u
                      local.get 8
                      local.get 4
                      local.get 15
                      i32.add
                      local.tee 10
                      i32.lt_u
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 7
                      local.get 11
                      i32.lt_u
                      local.get 0
                      local.get 6
                      i32.gt_u
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 7
                      local.get 10
                      i32.lt_u
                      local.get 0
                      local.get 4
                      i32.gt_u
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 6
                      local.get 10
                      i32.lt_u
                      local.get 4
                      local.get 11
                      i32.lt_u
                      i32.and
                      if  ;; label = @10
                        local.get 4
                        local.set 0
                        br 1 (;@9;)
                      end
                      local.get 4
                      local.get 16
                      i32.add
                      local.set 0
                      loop  ;; label = @10
                        local.get 8
                        local.get 2
                        i32.const 1
                        i32.shl
                        local.tee 10
                        i32.add
                        local.get 4
                        local.get 2
                        i32.const 6
                        i32.mul
                        i32.add
                        local.tee 11
                        v128.load align=2
                        local.tee 21
                        local.get 11
                        v128.load offset=16 align=2
                        local.tee 22
                        i8x16.shuffle 0 1 6 7 12 13 18 19 24 25 30 31 0 1 0 1
                        local.get 11
                        v128.load offset=32 align=2
                        local.tee 23
                        i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 20 21 26 27
                        v128.store align=2
                        local.get 7
                        local.get 10
                        i32.add
                        local.get 21
                        local.get 22
                        i8x16.shuffle 2 3 8 9 14 15 20 21 26 27 0 1 0 1 0 1
                        local.get 23
                        i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 16 17 22 23 28 29
                        v128.store align=2
                        local.get 6
                        local.get 10
                        i32.add
                        local.get 21
                        local.get 22
                        i8x16.shuffle 4 5 10 11 16 17 22 23 28 29 0 1 0 1 0 1
                        local.get 23
                        i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 18 19 24 25 30 31
                        v128.store align=2
                        local.get 2
                        i32.const 8
                        i32.add
                        local.tee 2
                        local.get 13
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 13
                      local.tee 2
                      local.get 5
                      i32.eq
                      br_if 1 (;@8;)
                    end
                    local.get 2
                    i32.const 1
                    i32.or
                    local.set 4
                    local.get 14
                    if  ;; label = @9
                      local.get 8
                      local.get 2
                      i32.const 1
                      i32.shl
                      local.tee 2
                      i32.add
                      local.get 0
                      i32.load16_u
                      i32.store16
                      local.get 2
                      local.get 7
                      i32.add
                      local.get 0
                      i32.load16_u offset=2
                      i32.store16
                      local.get 2
                      local.get 6
                      i32.add
                      local.get 0
                      i32.load16_u offset=4
                      i32.store16
                      local.get 4
                      local.set 2
                      local.get 0
                      i32.const 6
                      i32.add
                      local.set 0
                    end
                    local.get 4
                    local.get 5
                    i32.eq
                    br_if 0 (;@8;)
                    loop  ;; label = @9
                      local.get 8
                      local.get 2
                      i32.const 1
                      i32.shl
                      local.tee 4
                      i32.add
                      local.get 0
                      i32.load16_u
                      i32.store16
                      local.get 4
                      local.get 7
                      i32.add
                      local.get 0
                      i32.load16_u offset=2
                      i32.store16
                      local.get 4
                      local.get 6
                      i32.add
                      local.get 0
                      i32.load16_u offset=4
                      i32.store16
                      local.get 8
                      local.get 4
                      i32.const 2
                      i32.add
                      local.tee 4
                      i32.add
                      local.get 0
                      i32.load16_u offset=6
                      i32.store16
                      local.get 4
                      local.get 7
                      i32.add
                      local.get 0
                      i32.load16_u offset=8
                      i32.store16
                      local.get 4
                      local.get 6
                      i32.add
                      local.get 0
                      i32.load16_u offset=10
                      i32.store16
                      local.get 0
                      i32.const 12
                      i32.add
                      local.set 0
                      local.get 2
                      i32.const 2
                      i32.add
                      local.tee 2
                      local.get 5
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 1
                  local.get 9
                  i32.const 1
                  i32.sub
                  local.set 4
                  local.get 9
                  i32.const 2
                  i32.ge_u
                  br_if 0 (;@7;)
                end
                br 5 (;@1;)
              end
              local.get 4
              i32.const 0
              i32.le_s
              br_if 4 (;@1;)
              local.get 0
              i32.load offset=28
              local.tee 5
              i32.eqz
              br_if 4 (;@1;)
              local.get 2
              i32.load offset=8
              local.set 15
              local.get 2
              i32.load offset=4
              local.set 16
              local.get 2
              i32.load
              local.set 17
              local.get 5
              i32.const 3
              i32.shl
              local.set 18
              local.get 5
              i32.const 1
              i32.shl
              local.set 12
              local.get 5
              local.get 5
              i32.const 7
              i32.and
              local.tee 0
              i32.const 8
              local.get 0
              select
              i32.sub
              local.tee 13
              i32.const 3
              i32.shl
              local.set 19
              local.get 5
              i32.const 17
              i32.lt_u
              local.set 20
              loop  ;; label = @6
                local.get 15
                local.get 3
                i32.const 2
                i32.shl
                local.tee 0
                i32.add
                i32.load
                local.set 6
                local.get 0
                local.get 16
                i32.add
                i32.load
                local.set 7
                local.get 0
                local.get 17
                i32.add
                i32.load
                local.set 8
                local.get 1
                i32.load
                local.set 0
                i32.const 0
                local.set 2
                block  ;; label = @7
                  local.get 20
                  br_if 0 (;@7;)
                  local.get 8
                  local.get 7
                  local.get 12
                  i32.add
                  local.tee 10
                  i32.lt_u
                  local.get 7
                  local.get 8
                  local.get 12
                  i32.add
                  local.tee 9
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 9
                  i32.lt_u
                  local.get 8
                  local.get 6
                  local.get 12
                  i32.add
                  local.tee 11
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 8
                  local.get 0
                  local.get 18
                  i32.add
                  local.tee 14
                  i32.lt_u
                  local.get 9
                  local.get 0
                  i32.const 2
                  i32.add
                  local.tee 9
                  i32.gt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 11
                  i32.lt_u
                  local.get 6
                  local.get 10
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 7
                  local.get 14
                  i32.lt_u
                  local.get 9
                  local.get 10
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 6
                  local.get 14
                  i32.lt_u
                  local.get 9
                  local.get 11
                  i32.lt_u
                  i32.and
                  br_if 0 (;@7;)
                  local.get 0
                  local.get 19
                  i32.add
                  local.set 0
                  loop  ;; label = @8
                    local.get 8
                    local.get 2
                    i32.const 1
                    i32.shl
                    local.tee 11
                    i32.add
                    local.get 9
                    local.get 2
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 10
                    v128.load align=2
                    local.tee 21
                    local.get 10
                    v128.load offset=16 align=2
                    local.tee 22
                    i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
                    local.get 10
                    v128.load offset=32 align=2
                    local.tee 23
                    local.get 10
                    v128.load offset=48 align=2
                    local.tee 24
                    i8x16.shuffle 0 1 0 1 0 1 0 1 0 1 8 9 16 17 24 25
                    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                    v128.store align=2
                    local.get 7
                    local.get 11
                    i32.add
                    local.get 21
                    local.get 22
                    i8x16.shuffle 2 3 10 11 18 19 26 27 0 1 0 1 0 1 0 1
                    local.get 23
                    local.get 24
                    i8x16.shuffle 0 1 0 1 0 1 0 1 2 3 10 11 18 19 26 27
                    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                    v128.store align=2
                    local.get 6
                    local.get 11
                    i32.add
                    local.get 21
                    local.get 22
                    i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
                    local.get 23
                    local.get 24
                    i8x16.shuffle 0 1 0 1 0 1 0 1 4 5 12 13 20 21 28 29
                    i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                    v128.store align=2
                    local.get 2
                    i32.const 8
                    i32.add
                    local.tee 2
                    local.get 13
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 13
                  local.set 2
                end
                local.get 2
                i32.const 1
                i32.add
                local.set 9
                local.get 5
                local.get 2
                i32.sub
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 8
                  local.get 2
                  i32.const 1
                  i32.shl
                  local.tee 2
                  i32.add
                  local.get 0
                  i32.load16_u offset=2
                  i32.store16
                  local.get 2
                  local.get 7
                  i32.add
                  local.get 0
                  i32.load16_u offset=4
                  i32.store16
                  local.get 2
                  local.get 6
                  i32.add
                  local.get 0
                  i32.load16_u offset=6
                  i32.store16
                  local.get 9
                  local.set 2
                  local.get 0
                  i32.const 8
                  i32.add
                  local.set 0
                end
                local.get 5
                local.get 9
                i32.ne
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 8
                    local.get 2
                    i32.const 1
                    i32.shl
                    local.tee 9
                    i32.add
                    local.get 0
                    i32.load16_u offset=2
                    i32.store16
                    local.get 7
                    local.get 9
                    i32.add
                    local.get 0
                    i32.load16_u offset=4
                    i32.store16
                    local.get 6
                    local.get 9
                    i32.add
                    local.get 0
                    i32.load16_u offset=6
                    i32.store16
                    local.get 8
                    local.get 9
                    i32.const 2
                    i32.add
                    local.tee 9
                    i32.add
                    local.get 0
                    i32.load16_u offset=10
                    i32.store16
                    local.get 7
                    local.get 9
                    i32.add
                    local.get 0
                    i32.load16_u offset=12
                    i32.store16
                    local.get 6
                    local.get 9
                    i32.add
                    local.get 0
                    i32.load16_u offset=14
                    i32.store16
                    local.get 0
                    i32.const 16
                    i32.add
                    local.set 0
                    local.get 2
                    i32.const 2
                    i32.add
                    local.tee 2
                    local.get 5
                    i32.ne
                    br_if 0 (;@8;)
                  end
                end
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                local.get 1
                i32.const 4
                i32.add
                local.set 1
                local.get 4
                i32.const 1
                i32.gt_u
                local.get 4
                i32.const 1
                i32.sub
                local.set 4
                br_if 0 (;@6;)
              end
              br 4 (;@1;)
            end
            local.get 4
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            i32.load offset=28
            local.tee 5
            i32.eqz
            br_if 3 (;@1;)
            local.get 2
            i32.load offset=8
            local.set 15
            local.get 2
            i32.load offset=4
            local.set 16
            local.get 2
            i32.load
            local.set 17
            local.get 5
            i32.const 3
            i32.shl
            local.set 18
            local.get 5
            i32.const 1
            i32.shl
            local.set 12
            local.get 5
            local.get 5
            i32.const 7
            i32.and
            local.tee 0
            i32.const 8
            local.get 0
            select
            i32.sub
            local.tee 13
            i32.const 3
            i32.shl
            local.set 19
            local.get 5
            i32.const 17
            i32.lt_u
            local.set 20
            loop  ;; label = @5
              local.get 15
              local.get 3
              i32.const 2
              i32.shl
              local.tee 0
              i32.add
              i32.load
              local.set 6
              local.get 0
              local.get 16
              i32.add
              i32.load
              local.set 7
              local.get 0
              local.get 17
              i32.add
              i32.load
              local.set 8
              local.get 1
              i32.load
              local.set 0
              i32.const 0
              local.set 2
              block  ;; label = @6
                local.get 20
                br_if 0 (;@6;)
                local.get 8
                local.get 7
                local.get 12
                i32.add
                local.tee 10
                i32.lt_u
                local.get 7
                local.get 8
                local.get 12
                i32.add
                local.tee 9
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
                local.get 6
                local.get 9
                i32.lt_u
                local.get 8
                local.get 6
                local.get 12
                i32.add
                local.tee 11
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
                local.get 8
                local.get 0
                local.get 18
                i32.add
                local.tee 14
                i32.lt_u
                local.get 9
                local.get 0
                i32.const 2
                i32.add
                local.tee 9
                i32.gt_u
                i32.and
                br_if 0 (;@6;)
                local.get 7
                local.get 11
                i32.lt_u
                local.get 6
                local.get 10
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
                local.get 7
                local.get 14
                i32.lt_u
                local.get 9
                local.get 10
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
                local.get 6
                local.get 14
                i32.lt_u
                local.get 9
                local.get 11
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
                local.get 0
                local.get 19
                i32.add
                local.set 0
                loop  ;; label = @7
                  local.get 8
                  local.get 2
                  i32.const 1
                  i32.shl
                  local.tee 11
                  i32.add
                  local.get 9
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 10
                  v128.load align=2
                  local.tee 21
                  local.get 10
                  v128.load offset=16 align=2
                  local.tee 22
                  i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
                  local.get 10
                  v128.load offset=32 align=2
                  local.tee 23
                  local.get 10
                  v128.load offset=48 align=2
                  local.tee 24
                  i8x16.shuffle 0 1 0 1 0 1 0 1 4 5 12 13 20 21 28 29
                  i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                  v128.store align=2
                  local.get 7
                  local.get 11
                  i32.add
                  local.get 21
                  local.get 22
                  i8x16.shuffle 2 3 10 11 18 19 26 27 0 1 0 1 0 1 0 1
                  local.get 23
                  local.get 24
                  i8x16.shuffle 0 1 0 1 0 1 0 1 2 3 10 11 18 19 26 27
                  i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                  v128.store align=2
                  local.get 6
                  local.get 11
                  i32.add
                  local.get 21
                  local.get 22
                  i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
                  local.get 23
                  local.get 24
                  i8x16.shuffle 0 1 0 1 0 1 0 1 0 1 8 9 16 17 24 25
                  i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                  v128.store align=2
                  local.get 2
                  i32.const 8
                  i32.add
                  local.tee 2
                  local.get 13
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 13
                local.set 2
              end
              local.get 2
              i32.const 1
              i32.add
              local.set 9
              local.get 5
              local.get 2
              i32.sub
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 8
                local.get 2
                i32.const 1
                i32.shl
                local.tee 2
                i32.add
                local.get 0
                i32.load16_u offset=6
                i32.store16
                local.get 2
                local.get 7
                i32.add
                local.get 0
                i32.load16_u offset=4
                i32.store16
                local.get 2
                local.get 6
                i32.add
                local.get 0
                i32.load16_u offset=2
                i32.store16
                local.get 9
                local.set 2
                local.get 0
                i32.const 8
                i32.add
                local.set 0
              end
              local.get 5
              local.get 9
              i32.ne
              if  ;; label = @6
                loop  ;; label = @7
                  local.get 8
                  local.get 2
                  i32.const 1
                  i32.shl
                  local.tee 9
                  i32.add
                  local.get 0
                  i32.load16_u offset=6
                  i32.store16
                  local.get 7
                  local.get 9
                  i32.add
                  local.get 0
                  i32.load16_u offset=4
                  i32.store16
                  local.get 6
                  local.get 9
                  i32.add
                  local.get 0
                  i32.load16_u offset=2
                  i32.store16
                  local.get 8
                  local.get 9
                  i32.const 2
                  i32.add
                  local.tee 9
                  i32.add
                  local.get 0
                  i32.load16_u offset=14
                  i32.store16
                  local.get 7
                  local.get 9
                  i32.add
                  local.get 0
                  i32.load16_u offset=12
                  i32.store16
                  local.get 6
                  local.get 9
                  i32.add
                  local.get 0
                  i32.load16_u offset=10
                  i32.store16
                  local.get 0
                  i32.const 16
                  i32.add
                  local.set 0
                  local.get 2
                  i32.const 2
                  i32.add
                  local.tee 2
                  local.get 5
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              local.get 1
              i32.const 4
              i32.add
              local.set 1
              local.get 4
              i32.const 1
              i32.gt_u
              local.get 4
              i32.const 1
              i32.sub
              local.set 4
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          local.get 4
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=28
          local.tee 5
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=8
          local.set 14
          local.get 2
          i32.load offset=4
          local.set 15
          local.get 2
          i32.load
          local.set 16
          local.get 5
          i32.const 3
          i32.shl
          local.set 17
          local.get 5
          i32.const 1
          i32.shl
          local.set 12
          local.get 5
          local.get 5
          i32.const 7
          i32.and
          local.tee 0
          i32.const 8
          local.get 0
          select
          i32.sub
          local.tee 13
          i32.const 3
          i32.shl
          local.set 18
          local.get 5
          i32.const 17
          i32.lt_u
          local.set 19
          loop  ;; label = @4
            local.get 14
            local.get 3
            i32.const 2
            i32.shl
            local.tee 0
            i32.add
            i32.load
            local.set 6
            local.get 0
            local.get 15
            i32.add
            i32.load
            local.set 7
            local.get 0
            local.get 16
            i32.add
            i32.load
            local.set 8
            local.get 1
            i32.load
            local.set 0
            i32.const 0
            local.set 2
            block  ;; label = @5
              local.get 19
              br_if 0 (;@5;)
              local.get 8
              local.get 7
              local.get 12
              i32.add
              local.tee 9
              i32.lt_u
              local.get 7
              local.get 8
              local.get 12
              i32.add
              local.tee 10
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 6
              local.get 10
              i32.lt_u
              local.get 8
              local.get 6
              local.get 12
              i32.add
              local.tee 11
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 0
              local.get 10
              i32.lt_u
              local.get 8
              local.get 0
              local.get 17
              i32.add
              i32.const 2
              i32.sub
              local.tee 10
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 7
              local.get 11
              i32.lt_u
              local.get 6
              local.get 9
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 7
              local.get 10
              i32.lt_u
              local.get 0
              local.get 9
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 6
              local.get 10
              i32.lt_u
              local.get 0
              local.get 11
              i32.lt_u
              i32.and
              br_if 0 (;@5;)
              local.get 0
              local.get 18
              i32.add
              loop  ;; label = @6
                local.get 8
                local.get 2
                i32.const 1
                i32.shl
                local.tee 11
                i32.add
                local.get 0
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                local.tee 10
                v128.load align=2
                local.tee 21
                local.get 10
                v128.load offset=16 align=2
                local.tee 22
                i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
                local.get 10
                v128.load offset=32 align=2
                local.tee 23
                local.get 10
                v128.load offset=48 align=2
                local.tee 24
                i8x16.shuffle 0 1 0 1 0 1 0 1 4 5 12 13 20 21 28 29
                i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                v128.store align=2
                local.get 7
                local.get 11
                i32.add
                local.get 21
                local.get 22
                i8x16.shuffle 2 3 10 11 18 19 26 27 0 1 0 1 0 1 0 1
                local.get 23
                local.get 24
                i8x16.shuffle 0 1 0 1 0 1 0 1 2 3 10 11 18 19 26 27
                i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                v128.store align=2
                local.get 6
                local.get 11
                i32.add
                local.get 21
                local.get 22
                i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
                local.get 23
                local.get 24
                i8x16.shuffle 0 1 0 1 0 1 0 1 0 1 8 9 16 17 24 25
                i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                v128.store align=2
                local.get 2
                i32.const 8
                i32.add
                local.tee 2
                local.get 13
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 13
              local.set 2
              local.set 0
            end
            local.get 2
            i32.const 1
            i32.add
            local.set 9
            local.get 5
            local.get 2
            i32.sub
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 8
              local.get 2
              i32.const 1
              i32.shl
              local.tee 2
              i32.add
              local.get 0
              i32.load16_u offset=4
              i32.store16
              local.get 2
              local.get 7
              i32.add
              local.get 0
              i32.load16_u offset=2
              i32.store16
              local.get 2
              local.get 6
              i32.add
              local.get 0
              i32.load16_u
              i32.store16
              local.get 9
              local.set 2
              local.get 0
              i32.const 8
              i32.add
              local.set 0
            end
            local.get 5
            local.get 9
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                local.get 8
                local.get 2
                i32.const 1
                i32.shl
                local.tee 9
                i32.add
                local.get 0
                i32.load16_u offset=4
                i32.store16
                local.get 7
                local.get 9
                i32.add
                local.get 0
                i32.load16_u offset=2
                i32.store16
                local.get 6
                local.get 9
                i32.add
                local.get 0
                i32.load16_u
                i32.store16
                local.get 8
                local.get 9
                i32.const 2
                i32.add
                local.tee 9
                i32.add
                local.get 0
                i32.load16_u offset=12
                i32.store16
                local.get 7
                local.get 9
                i32.add
                local.get 0
                i32.load16_u offset=10
                i32.store16
                local.get 6
                local.get 9
                i32.add
                local.get 0
                i32.load16_u offset=8
                i32.store16
                local.get 0
                i32.const 16
                i32.add
                local.set 0
                local.get 2
                i32.const 2
                i32.add
                local.tee 2
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            local.get 4
            i32.const 1
            i32.gt_u
            local.get 4
            i32.const 1
            i32.sub
            local.set 4
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=28
        local.tee 5
        i32.const 1
        i32.and
        local.set 14
        local.get 5
        i32.const 6
        i32.mul
        local.set 15
        local.get 5
        i32.const 1
        i32.shl
        local.set 12
        local.get 5
        i32.const -8
        i32.and
        local.tee 13
        i32.const 6
        i32.mul
        local.set 16
        local.get 2
        i32.load offset=8
        local.set 17
        local.get 2
        i32.load offset=4
        local.set 18
        local.get 2
        i32.load
        local.set 19
        local.get 5
        i32.const 16
        i32.lt_u
        local.set 20
        loop  ;; label = @3
          local.get 4
          local.set 9
          block  ;; label = @4
            local.get 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 17
            local.get 3
            i32.const 2
            i32.shl
            local.tee 0
            i32.add
            i32.load
            local.set 6
            local.get 0
            local.get 18
            i32.add
            i32.load
            local.set 7
            local.get 0
            local.get 19
            i32.add
            i32.load
            local.set 8
            local.get 1
            i32.load
            local.set 4
            i32.const 0
            local.set 2
            block  ;; label = @5
              local.get 20
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 8
              local.get 7
              local.get 12
              i32.add
              local.tee 0
              i32.lt_u
              local.get 7
              local.get 8
              local.get 12
              i32.add
              local.tee 10
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 6
              local.get 10
              i32.lt_u
              local.get 8
              local.get 6
              local.get 12
              i32.add
              local.tee 11
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 4
              local.get 10
              i32.lt_u
              local.get 8
              local.get 4
              local.get 15
              i32.add
              local.tee 10
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 7
              local.get 11
              i32.lt_u
              local.get 0
              local.get 6
              i32.gt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 7
              local.get 10
              i32.lt_u
              local.get 0
              local.get 4
              i32.gt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 6
              local.get 10
              i32.lt_u
              local.get 4
              local.get 11
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 4
                local.set 0
                br 1 (;@5;)
              end
              local.get 4
              local.get 16
              i32.add
              local.set 0
              loop  ;; label = @6
                local.get 8
                local.get 2
                i32.const 1
                i32.shl
                local.tee 10
                i32.add
                local.get 4
                local.get 2
                i32.const 6
                i32.mul
                i32.add
                local.tee 11
                v128.load align=2
                local.tee 21
                local.get 11
                v128.load offset=16 align=2
                local.tee 22
                i8x16.shuffle 4 5 10 11 16 17 22 23 28 29 0 1 0 1 0 1
                local.get 11
                v128.load offset=32 align=2
                local.tee 23
                i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 18 19 24 25 30 31
                v128.store align=2
                local.get 7
                local.get 10
                i32.add
                local.get 21
                local.get 22
                i8x16.shuffle 2 3 8 9 14 15 20 21 26 27 0 1 0 1 0 1
                local.get 23
                i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 16 17 22 23 28 29
                v128.store align=2
                local.get 6
                local.get 10
                i32.add
                local.get 21
                local.get 22
                i8x16.shuffle 0 1 6 7 12 13 18 19 24 25 30 31 0 1 0 1
                local.get 23
                i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 20 21 26 27
                v128.store align=2
                local.get 2
                i32.const 8
                i32.add
                local.tee 2
                local.get 13
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 13
              local.tee 2
              local.get 5
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 2
            i32.const 1
            i32.or
            local.set 4
            local.get 14
            if  ;; label = @5
              local.get 8
              local.get 2
              i32.const 1
              i32.shl
              local.tee 2
              i32.add
              local.get 0
              i32.load16_u offset=4
              i32.store16
              local.get 2
              local.get 7
              i32.add
              local.get 0
              i32.load16_u offset=2
              i32.store16
              local.get 2
              local.get 6
              i32.add
              local.get 0
              i32.load16_u
              i32.store16
              local.get 4
              local.set 2
              local.get 0
              i32.const 6
              i32.add
              local.set 0
            end
            local.get 4
            local.get 5
            i32.eq
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 8
              local.get 2
              i32.const 1
              i32.shl
              local.tee 4
              i32.add
              local.get 0
              i32.load16_u offset=4
              i32.store16
              local.get 4
              local.get 7
              i32.add
              local.get 0
              i32.load16_u offset=2
              i32.store16
              local.get 4
              local.get 6
              i32.add
              local.get 0
              i32.load16_u
              i32.store16
              local.get 8
              local.get 4
              i32.const 2
              i32.add
              local.tee 4
              i32.add
              local.get 0
              i32.load16_u offset=10
              i32.store16
              local.get 4
              local.get 7
              i32.add
              local.get 0
              i32.load16_u offset=8
              i32.store16
              local.get 4
              local.get 6
              i32.add
              local.get 0
              i32.load16_u offset=6
              i32.store16
              local.get 0
              i32.const 12
              i32.add
              local.set 0
              local.get 2
              i32.const 2
              i32.add
              local.tee 2
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 9
          i32.const 1
          i32.sub
          local.set 4
          local.get 9
          i32.const 2
          i32.ge_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 5
      i32.const 3
      i32.shl
      local.set 14
      local.get 5
      i32.const 1
      i32.shl
      local.set 12
      local.get 5
      local.get 5
      i32.const 7
      i32.and
      local.tee 0
      i32.const 8
      local.get 0
      select
      i32.sub
      local.tee 13
      i32.const 3
      i32.shl
      local.set 15
      local.get 2
      i32.load offset=8
      local.set 16
      local.get 2
      i32.load offset=4
      local.set 17
      local.get 2
      i32.load
      local.set 18
      local.get 5
      i32.const 17
      i32.lt_u
      local.set 19
      loop  ;; label = @2
        local.get 4
        local.set 9
        block  ;; label = @3
          local.get 5
          i32.eqz
          br_if 0 (;@3;)
          local.get 16
          local.get 3
          i32.const 2
          i32.shl
          local.tee 0
          i32.add
          i32.load
          local.set 6
          local.get 0
          local.get 17
          i32.add
          i32.load
          local.set 7
          local.get 0
          local.get 18
          i32.add
          i32.load
          local.set 8
          local.get 1
          i32.load
          local.set 0
          i32.const 0
          local.set 2
          block  ;; label = @4
            local.get 19
            br_if 0 (;@4;)
            local.get 8
            local.get 7
            local.get 12
            i32.add
            local.tee 4
            i32.lt_u
            local.get 7
            local.get 8
            local.get 12
            i32.add
            local.tee 10
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 6
            local.get 10
            i32.lt_u
            local.get 8
            local.get 6
            local.get 12
            i32.add
            local.tee 11
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 10
            i32.lt_u
            local.get 8
            local.get 0
            local.get 14
            i32.add
            i32.const 2
            i32.sub
            local.tee 10
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 7
            local.get 11
            i32.lt_u
            local.get 4
            local.get 6
            i32.gt_u
            i32.and
            br_if 0 (;@4;)
            local.get 7
            local.get 10
            i32.lt_u
            local.get 0
            local.get 4
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 6
            local.get 10
            i32.lt_u
            local.get 0
            local.get 11
            i32.lt_u
            i32.and
            br_if 0 (;@4;)
            local.get 0
            local.get 15
            i32.add
            loop  ;; label = @5
              local.get 8
              local.get 2
              i32.const 1
              i32.shl
              local.tee 11
              i32.add
              local.get 0
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              local.tee 10
              v128.load align=2
              local.tee 21
              local.get 10
              v128.load offset=16 align=2
              local.tee 22
              i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
              local.get 10
              v128.load offset=32 align=2
              local.tee 23
              local.get 10
              v128.load offset=48 align=2
              local.tee 24
              i8x16.shuffle 0 1 0 1 0 1 0 1 0 1 8 9 16 17 24 25
              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
              v128.store align=2
              local.get 7
              local.get 11
              i32.add
              local.get 21
              local.get 22
              i8x16.shuffle 2 3 10 11 18 19 26 27 0 1 0 1 0 1 0 1
              local.get 23
              local.get 24
              i8x16.shuffle 0 1 0 1 0 1 0 1 2 3 10 11 18 19 26 27
              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
              v128.store align=2
              local.get 6
              local.get 11
              i32.add
              local.get 21
              local.get 22
              i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
              local.get 23
              local.get 24
              i8x16.shuffle 0 1 0 1 0 1 0 1 4 5 12 13 20 21 28 29
              i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
              v128.store align=2
              local.get 2
              i32.const 8
              i32.add
              local.tee 2
              local.get 13
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 13
            local.set 2
            local.set 0
          end
          local.get 2
          i32.const 1
          i32.add
          local.set 4
          local.get 5
          local.get 2
          i32.sub
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 8
            local.get 2
            i32.const 1
            i32.shl
            local.tee 2
            i32.add
            local.get 0
            i32.load16_u
            i32.store16
            local.get 2
            local.get 7
            i32.add
            local.get 0
            i32.load16_u offset=2
            i32.store16
            local.get 2
            local.get 6
            i32.add
            local.get 0
            i32.load16_u offset=4
            i32.store16
            local.get 4
            local.set 2
            local.get 0
            i32.const 8
            i32.add
            local.set 0
          end
          local.get 4
          local.get 5
          i32.eq
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 8
            local.get 2
            i32.const 1
            i32.shl
            local.tee 4
            i32.add
            local.get 0
            i32.load16_u
            i32.store16
            local.get 4
            local.get 7
            i32.add
            local.get 0
            i32.load16_u offset=2
            i32.store16
            local.get 4
            local.get 6
            i32.add
            local.get 0
            i32.load16_u offset=4
            i32.store16
            local.get 8
            local.get 4
            i32.const 2
            i32.add
            local.tee 4
            i32.add
            local.get 0
            i32.load16_u offset=8
            i32.store16
            local.get 4
            local.get 7
            i32.add
            local.get 0
            i32.load16_u offset=10
            i32.store16
            local.get 4
            local.get 6
            i32.add
            local.get 0
            i32.load16_u offset=12
            i32.store16
            local.get 0
            i32.const 16
            i32.add
            local.set 0
            local.get 2
            i32.const 2
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 9
        i32.const 1
        i32.sub
        local.set 4
        local.get 9
        i32.const 2
        i32.ge_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4555
  ;; Public source: null_convert | match: likely
  ;; Initial table slot: 4961, 4980
  (func $fn_4555 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128)
    local.get 0
    i32.load offset=28
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=60
            local.tee 9
            i32.const 3
            i32.sub
            br_table 1 (;@3;) 0 (;@4;) 2 (;@2;)
          end
          local.get 4
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 7
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          i32.load offset=12
          local.set 16
          local.get 2
          i32.load offset=8
          local.set 17
          local.get 2
          i32.load offset=4
          local.set 18
          local.get 2
          i32.load
          local.set 19
          local.get 7
          i32.const 1
          i32.and
          local.set 20
          local.get 7
          i32.const 3
          i32.shl
          local.set 21
          local.get 7
          i32.const 1
          i32.shl
          local.set 11
          local.get 7
          i32.const -8
          i32.and
          local.tee 14
          i32.const 3
          i32.shl
          local.set 22
          local.get 7
          i32.const 24
          i32.lt_u
          local.set 23
          loop  ;; label = @4
            local.get 4
            local.set 15
            local.get 16
            local.get 3
            i32.const 2
            i32.shl
            local.tee 0
            i32.add
            i32.load
            local.set 4
            local.get 0
            local.get 17
            i32.add
            i32.load
            local.set 8
            local.get 0
            local.get 18
            i32.add
            i32.load
            local.set 9
            local.get 0
            local.get 19
            i32.add
            i32.load
            local.set 10
            local.get 1
            i32.load
            local.set 2
            i32.const 0
            local.set 5
            block  ;; label = @5
              block  ;; label = @6
                local.get 23
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 10
                local.get 9
                local.get 11
                i32.add
                local.tee 0
                i32.lt_u
                local.get 9
                local.get 10
                local.get 11
                i32.add
                local.tee 6
                i32.lt_u
                i32.and
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 10
                local.get 8
                local.get 11
                i32.add
                local.tee 12
                i32.lt_u
                local.get 6
                local.get 8
                i32.gt_u
                i32.and
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 4
                local.get 6
                i32.lt_u
                local.get 10
                local.get 4
                local.get 11
                i32.add
                local.tee 13
                i32.lt_u
                i32.and
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 2
                local.get 6
                i32.lt_u
                local.get 10
                local.get 2
                local.get 21
                i32.add
                local.tee 6
                i32.lt_u
                i32.and
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 9
                local.get 12
                i32.lt_u
                local.get 0
                local.get 8
                i32.gt_u
                i32.and
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 9
                local.get 13
                i32.lt_u
                local.get 0
                local.get 4
                i32.gt_u
                i32.and
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 6
                local.get 9
                i32.gt_u
                local.get 0
                local.get 2
                i32.gt_u
                i32.and
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 8
                local.get 13
                i32.lt_u
                local.get 4
                local.get 12
                i32.lt_u
                i32.and
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 2
                local.get 12
                i32.lt_u
                local.get 6
                local.get 8
                i32.gt_u
                i32.and
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 4
                local.get 6
                i32.lt_u
                local.get 2
                local.get 13
                i32.lt_u
                i32.and
                if  ;; label = @7
                  local.get 2
                  local.set 0
                  br 1 (;@6;)
                end
                local.get 2
                local.get 22
                i32.add
                local.set 0
                i32.const 0
                local.set 6
                loop  ;; label = @7
                  local.get 10
                  local.get 6
                  i32.const 1
                  i32.shl
                  local.tee 5
                  i32.add
                  local.get 2
                  local.get 6
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 12
                  v128.load align=2
                  local.tee 24
                  local.get 12
                  v128.load offset=16 align=2
                  local.tee 25
                  i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
                  local.get 12
                  v128.load offset=32 align=2
                  local.tee 26
                  local.get 12
                  v128.load offset=48 align=2
                  local.tee 27
                  i8x16.shuffle 0 1 0 1 0 1 0 1 0 1 8 9 16 17 24 25
                  i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                  v128.store align=2
                  local.get 5
                  local.get 9
                  i32.add
                  local.get 24
                  local.get 25
                  i8x16.shuffle 2 3 10 11 18 19 26 27 0 1 0 1 0 1 0 1
                  local.get 26
                  local.get 27
                  i8x16.shuffle 0 1 0 1 0 1 0 1 2 3 10 11 18 19 26 27
                  i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                  v128.store align=2
                  local.get 5
                  local.get 8
                  i32.add
                  local.get 24
                  local.get 25
                  i8x16.shuffle 4 5 12 13 20 21 28 29 0 1 0 1 0 1 0 1
                  local.get 26
                  local.get 27
                  i8x16.shuffle 0 1 0 1 0 1 0 1 4 5 12 13 20 21 28 29
                  i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                  v128.store align=2
                  local.get 4
                  local.get 5
                  i32.add
                  local.get 24
                  local.get 25
                  i8x16.shuffle 6 7 14 15 22 23 30 31 0 1 0 1 0 1 0 1
                  local.get 26
                  local.get 27
                  i8x16.shuffle 0 1 0 1 0 1 0 1 6 7 14 15 22 23 30 31
                  i8x16.shuffle 0 1 2 3 4 5 6 7 24 25 26 27 28 29 30 31
                  v128.store align=2
                  local.get 6
                  i32.const 8
                  i32.add
                  local.tee 6
                  local.get 14
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 14
                local.tee 5
                local.get 7
                i32.eq
                br_if 1 (;@5;)
              end
              local.get 5
              i32.const 1
              i32.or
              local.set 2
              local.get 20
              if  ;; label = @6
                local.get 10
                local.get 5
                i32.const 1
                i32.shl
                local.tee 5
                i32.add
                local.get 0
                i32.load16_u
                i32.store16
                local.get 5
                local.get 9
                i32.add
                local.get 0
                i32.load16_u offset=2
                i32.store16
                local.get 5
                local.get 8
                i32.add
                local.get 0
                i32.load16_u offset=4
                i32.store16
                local.get 4
                local.get 5
                i32.add
                local.get 0
                i32.load16_u offset=6
                i32.store16
                local.get 2
                local.set 5
                local.get 0
                i32.const 8
                i32.add
                local.set 0
              end
              local.get 2
              local.get 7
              i32.eq
              br_if 0 (;@5;)
              loop  ;; label = @6
                local.get 10
                local.get 5
                i32.const 1
                i32.shl
                local.tee 2
                i32.add
                local.get 0
                i32.load16_u
                i32.store16
                local.get 2
                local.get 9
                i32.add
                local.get 0
                i32.load16_u offset=2
                i32.store16
                local.get 2
                local.get 8
                i32.add
                local.get 0
                i32.load16_u offset=4
                i32.store16
                local.get 2
                local.get 4
                i32.add
                local.get 0
                i32.load16_u offset=6
                i32.store16
                local.get 10
                local.get 2
                i32.const 2
                i32.add
                local.tee 2
                i32.add
                local.get 0
                i32.load16_u offset=8
                i32.store16
                local.get 2
                local.get 9
                i32.add
                local.get 0
                i32.load16_u offset=10
                i32.store16
                local.get 2
                local.get 8
                i32.add
                local.get 0
                i32.load16_u offset=12
                i32.store16
                local.get 2
                local.get 4
                i32.add
                local.get 0
                i32.load16_u offset=14
                i32.store16
                local.get 0
                i32.const 16
                i32.add
                local.set 0
                local.get 5
                i32.const 2
                i32.add
                local.tee 5
                local.get 7
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 15
            i32.const 1
            i32.sub
            local.set 4
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            local.get 15
            i32.const 1
            i32.gt_u
            br_if 0 (;@4;)
          end
          br 2 (;@1;)
        end
        local.get 4
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 7
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=8
        local.set 12
        local.get 2
        i32.load offset=4
        local.set 13
        local.get 2
        i32.load
        local.set 16
        local.get 7
        i32.const 1
        i32.and
        local.set 17
        local.get 7
        i32.const 6
        i32.mul
        local.set 18
        local.get 7
        i32.const 1
        i32.shl
        local.set 10
        local.get 7
        i32.const -8
        i32.and
        local.tee 14
        i32.const 6
        i32.mul
        local.set 19
        local.get 7
        i32.const 16
        i32.lt_u
        local.set 20
        loop  ;; label = @3
          local.get 4
          local.set 15
          local.get 12
          local.get 3
          i32.const 2
          i32.shl
          local.tee 0
          i32.add
          i32.load
          local.set 4
          local.get 0
          local.get 13
          i32.add
          i32.load
          local.set 8
          local.get 0
          local.get 16
          i32.add
          i32.load
          local.set 9
          local.get 1
          i32.load
          local.set 2
          i32.const 0
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              local.get 20
              if  ;; label = @6
                local.get 2
                local.set 0
                br 1 (;@5;)
              end
              local.get 9
              local.get 8
              local.get 10
              i32.add
              local.tee 0
              i32.lt_u
              local.get 8
              local.get 9
              local.get 10
              i32.add
              local.tee 6
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 2
                local.set 0
                br 1 (;@5;)
              end
              local.get 4
              local.get 6
              i32.lt_u
              local.get 9
              local.get 4
              local.get 10
              i32.add
              local.tee 11
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 2
                local.set 0
                br 1 (;@5;)
              end
              local.get 2
              local.get 6
              i32.lt_u
              local.get 9
              local.get 2
              local.get 18
              i32.add
              local.tee 6
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 2
                local.set 0
                br 1 (;@5;)
              end
              local.get 8
              local.get 11
              i32.lt_u
              local.get 0
              local.get 4
              i32.gt_u
              i32.and
              if  ;; label = @6
                local.get 2
                local.set 0
                br 1 (;@5;)
              end
              local.get 6
              local.get 8
              i32.gt_u
              local.get 0
              local.get 2
              i32.gt_u
              i32.and
              if  ;; label = @6
                local.get 2
                local.set 0
                br 1 (;@5;)
              end
              local.get 4
              local.get 6
              i32.lt_u
              local.get 2
              local.get 11
              i32.lt_u
              i32.and
              if  ;; label = @6
                local.get 2
                local.set 0
                br 1 (;@5;)
              end
              local.get 2
              local.get 19
              i32.add
              local.set 0
              i32.const 0
              local.set 6
              loop  ;; label = @6
                local.get 9
                local.get 6
                i32.const 1
                i32.shl
                local.tee 5
                i32.add
                local.get 2
                local.get 6
                i32.const 6
                i32.mul
                i32.add
                local.tee 11
                v128.load align=2
                local.tee 24
                local.get 11
                v128.load offset=16 align=2
                local.tee 25
                i8x16.shuffle 0 1 6 7 12 13 18 19 24 25 30 31 0 1 0 1
                local.get 11
                v128.load offset=32 align=2
                local.tee 26
                i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 10 11 20 21 26 27
                v128.store align=2
                local.get 5
                local.get 8
                i32.add
                local.get 24
                local.get 25
                i8x16.shuffle 2 3 8 9 14 15 20 21 26 27 0 1 0 1 0 1
                local.get 26
                i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 16 17 22 23 28 29
                v128.store align=2
                local.get 4
                local.get 5
                i32.add
                local.get 24
                local.get 25
                i8x16.shuffle 4 5 10 11 16 17 22 23 28 29 0 1 0 1 0 1
                local.get 26
                i8x16.shuffle 0 1 2 3 4 5 6 7 8 9 18 19 24 25 30 31
                v128.store align=2
                local.get 6
                i32.const 8
                i32.add
                local.tee 6
                local.get 14
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 14
              local.tee 5
              local.get 7
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 5
            i32.const 1
            i32.or
            local.set 2
            local.get 17
            if  ;; label = @5
              local.get 9
              local.get 5
              i32.const 1
              i32.shl
              local.tee 5
              i32.add
              local.get 0
              i32.load16_u
              i32.store16
              local.get 5
              local.get 8
              i32.add
              local.get 0
              i32.load16_u offset=2
              i32.store16
              local.get 4
              local.get 5
              i32.add
              local.get 0
              i32.load16_u offset=4
              i32.store16
              local.get 2
              local.set 5
              local.get 0
              i32.const 6
              i32.add
              local.set 0
            end
            local.get 2
            local.get 7
            i32.eq
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 9
              local.get 5
              i32.const 1
              i32.shl
              local.tee 2
              i32.add
              local.get 0
              i32.load16_u
              i32.store16
              local.get 2
              local.get 8
              i32.add
              local.get 0
              i32.load16_u offset=2
              i32.store16
              local.get 2
              local.get 4
              i32.add
              local.get 0
              i32.load16_u offset=4
              i32.store16
              local.get 9
              local.get 2
              i32.const 2
              i32.add
              local.tee 2
              i32.add
              local.get 0
              i32.load16_u offset=6
              i32.store16
              local.get 2
              local.get 8
              i32.add
              local.get 0
              i32.load16_u offset=8
              i32.store16
              local.get 2
              local.get 4
              i32.add
              local.get 0
              i32.load16_u offset=10
              i32.store16
              local.get 0
              i32.const 12
              i32.add
              local.set 0
              local.get 5
              i32.const 2
              i32.add
              local.tee 5
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 15
          i32.const 1
          i32.sub
          local.set 4
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 15
          i32.const 1
          i32.gt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 9
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const -4
      i32.and
      local.set 16
      local.get 7
      i32.const 3
      i32.and
      local.set 12
      local.get 7
      i32.const 1
      i32.sub
      i32.const 3
      i32.lt_u
      local.set 17
      loop  ;; label = @2
        local.get 4
        i32.const 1
        i32.sub
        local.get 1
        i32.load
        local.set 15
        i32.const 0
        local.set 7
        loop  ;; label = @3
          local.get 2
          local.get 7
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 8
          i32.const 0
          local.set 0
          local.get 15
          local.set 6
          local.get 17
          i32.eqz
          if  ;; label = @4
            local.get 8
            i32.const 6
            i32.add
            local.set 18
            local.get 8
            i32.const 4
            i32.add
            local.set 19
            local.get 8
            i32.const 2
            i32.add
            local.set 20
            i32.const 0
            local.set 13
            loop  ;; label = @5
              local.get 8
              local.get 0
              i32.const 1
              i32.shl
              local.tee 5
              i32.add
              local.get 6
              local.get 7
              i32.const 1
              i32.shl
              local.tee 10
              i32.add
              i32.load16_u
              i32.store16
              local.get 5
              local.get 20
              i32.add
              local.get 6
              local.get 9
              i32.const 1
              i32.shl
              local.tee 11
              i32.add
              local.tee 6
              local.get 10
              i32.add
              i32.load16_u
              i32.store16
              local.get 5
              local.get 19
              i32.add
              local.get 6
              local.get 11
              i32.add
              local.tee 6
              local.get 10
              i32.add
              i32.load16_u
              i32.store16
              local.get 5
              local.get 18
              i32.add
              local.get 6
              local.get 11
              i32.add
              local.tee 5
              local.get 10
              i32.add
              i32.load16_u
              i32.store16
              local.get 5
              local.get 11
              i32.add
              local.set 6
              local.get 0
              i32.const 4
              i32.add
              local.set 0
              local.get 13
              i32.const 4
              i32.add
              local.tee 13
              local.get 16
              i32.ne
              br_if 0 (;@5;)
            end
          end
          i32.const 0
          local.set 5
          local.get 12
          if  ;; label = @4
            loop  ;; label = @5
              local.get 8
              local.get 0
              i32.const 1
              i32.shl
              i32.add
              local.get 6
              local.get 7
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              i32.store16
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 6
              local.get 9
              i32.const 1
              i32.shl
              i32.add
              local.set 6
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 4
        i32.const 1
        i32.gt_s
        local.set 0
        local.set 4
        local.get 0
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4556
  ;; Public source: grayscale_convert | match: likely
  ;; Initial table slot: 4958, 4977
  (func $fn_4556 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=28
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      local.set 8
      local.get 2
      i32.load
      local.set 12
      local.get 5
      i32.const -4
      i32.and
      local.set 13
      local.get 5
      i32.const 3
      i32.and
      local.set 9
      local.get 5
      i32.const 4
      i32.lt_u
      local.set 14
      loop  ;; label = @2
        local.get 12
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.set 5
        local.get 1
        i32.load
        local.set 0
        i32.const 0
        local.set 10
        block  ;; label = @3
          local.get 14
          if  ;; label = @4
            i32.const 0
            local.set 2
            br 1 (;@3;)
          end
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
          i32.const 0
          local.set 2
          i32.const 0
          local.set 11
          loop  ;; label = @4
            local.get 5
            local.get 2
            i32.const 1
            i32.shl
            local.tee 6
            i32.add
            local.get 0
            i32.load16_u
            i32.store16
            local.get 6
            local.get 17
            i32.add
            local.get 0
            local.get 8
            i32.const 1
            i32.shl
            local.tee 7
            i32.add
            local.tee 0
            i32.load16_u
            i32.store16
            local.get 6
            local.get 16
            i32.add
            local.get 0
            local.get 7
            i32.add
            local.tee 0
            i32.load16_u
            i32.store16
            local.get 6
            local.get 15
            i32.add
            local.get 0
            local.get 7
            i32.add
            local.tee 0
            i32.load16_u
            i32.store16
            local.get 0
            local.get 7
            i32.add
            local.set 0
            local.get 2
            i32.const 4
            i32.add
            local.set 2
            local.get 11
            i32.const 4
            i32.add
            local.tee 11
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 9
        if  ;; label = @3
          loop  ;; label = @4
            local.get 5
            local.get 2
            i32.const 1
            i32.shl
            i32.add
            local.get 0
            i32.load16_u
            i32.store16
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            local.get 0
            local.get 8
            i32.const 1
            i32.shl
            i32.add
            local.set 0
            local.get 10
            i32.const 1
            i32.add
            local.tee 10
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 3
        i32.const 1
        i32.add
        local.set 3
        local.get 1
        i32.const 4
        i32.add
        local.set 1
        local.get 4
        i32.const 1
        i32.gt_u
        local.get 4
        i32.const 1
        i32.sub
        local.set 4
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4557
  ;; Public source: jpeg_destroy_compress | third_party/externals/libjpeg-turbo/src/jcapimin.c | match: likely
  ;; Initial table slot: 5114, 5794
  (func $fn_4557 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.load offset=40
      call_indirect (type 0)
    end
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i32.const 0
    i32.store offset=4)
  ;; Function 4558
  ;; Public source: emit_sof | third_party/externals/libjpeg-turbo/src/jcmarker.c | match: exact
  (func $fn_4558 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=24
    local.tee 2
    local.get 2
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    i32.const 255
    i32.store8
    local.get 2
    local.get 2
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 3
    i32.store offset=4
    block  ;; label = @1
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 2
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 2
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    local.tee 2
    local.get 2
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 1
    i32.store8
    local.get 2
    local.get 2
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 1
    i32.store offset=4
    block  ;; label = @1
      local.get 1
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=60
    local.set 2
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.const 3
    i32.mul
    i32.const 8
    i32.add
    local.tee 2
    i32.const 8
    i32.shr_u
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 3
    i32.store offset=4
    block  ;; label = @1
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=32
      i32.const 65535
      i32.le_s
      if  ;; label = @2
        local.get 0
        i32.load offset=28
        i32.const 65536
        i32.lt_s
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load
      i64.const 281470681743401
      i64.store offset=20 align=4
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=56
    local.set 2
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=32
    local.set 2
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.const 8
    i32.shr_u
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 3
    i32.store offset=4
    block  ;; label = @1
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=28
    local.set 2
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.const 8
    i32.shr_u
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 3
    i32.store offset=4
    block  ;; label = @1
      local.get 3
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=60
    local.set 2
    local.get 0
    i32.load offset=24
    local.tee 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 1
    i32.add
    i32.store
    local.get 3
    local.get 2
    i32.store8
    local.get 1
    local.get 1
    i32.load offset=4
    i32.const 1
    i32.sub
    local.tee 2
    i32.store offset=4
    block  ;; label = @1
      local.get 2
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      i32.load offset=12
      call_indirect (type 1)
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 1
      i32.const 24
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load
      call_indirect (type 0)
    end
    local.get 0
    i32.load offset=60
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      i32.load offset=68
      local.set 1
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 1
        i32.load
        local.set 4
        local.get 0
        i32.load offset=24
        local.tee 2
        local.get 2
        i32.load
        local.tee 5
        i32.const 1
        i32.add
        i32.store
        local.get 5
        local.get 4
        i32.store8
        local.get 2
        local.get 2
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 4
        i32.store offset=4
        block  ;; label = @3
          local.get 4
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.load offset=12
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.tee 2
          i32.const 24
          i32.store offset=20
          local.get 0
          local.get 2
          i32.load
          call_indirect (type 0)
        end
        local.get 1
        i32.load offset=12
        local.set 4
        local.get 1
        i32.load offset=8
        local.set 5
        local.get 0
        i32.load offset=24
        local.tee 2
        local.get 2
        i32.load
        local.tee 6
        i32.const 1
        i32.add
        i32.store
        local.get 6
        local.get 4
        local.get 5
        i32.const 4
        i32.shl
        i32.add
        i32.store8
        local.get 2
        local.get 2
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 4
        i32.store offset=4
        block  ;; label = @3
          local.get 4
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.load offset=12
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.tee 2
          i32.const 24
          i32.store offset=20
          local.get 0
          local.get 2
          i32.load
          call_indirect (type 0)
        end
        local.get 1
        i32.load offset=16
        local.set 4
        local.get 0
        i32.load offset=24
        local.tee 2
        local.get 2
        i32.load
        local.tee 5
        i32.const 1
        i32.add
        i32.store
        local.get 5
        local.get 4
        i32.store8
        local.get 2
        local.get 2
        i32.load offset=4
        i32.const 1
        i32.sub
        local.tee 4
        i32.store offset=4
        block  ;; label = @3
          local.get 4
          br_if 0 (;@3;)
          local.get 0
          local.get 2
          i32.load offset=12
          call_indirect (type 1)
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.tee 2
          i32.const 24
          i32.store offset=20
          local.get 0
          local.get 2
          i32.load
          call_indirect (type 0)
        end
        local.get 1
        i32.const 84
        i32.add
        local.set 1
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=60
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4559
  ;; Public source: do_sarray_io | third_party/externals/libjpeg-turbo/src/jmemmgr.c | match: exact
  (func $fn_4559 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=16
      local.tee 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.get 0
      i32.const 212
      i32.const 56
      local.get 0
      i32.load offset=16
      select
      i32.add
      i32.load
      local.tee 4
      i32.const 8
      i32.gt_s
      local.tee 3
      i32.shl
      local.tee 7
      local.get 1
      i32.load offset=24
      i32.mul
      local.set 6
      local.get 1
      i32.const 48
      i32.add
      local.set 8
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=20
        local.set 4
        i32.const 0
        local.set 3
        local.get 2
        i32.eqz
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 5
            local.get 3
            i32.sub
            local.tee 2
            local.get 2
            local.get 4
            i32.gt_s
            select
            local.tee 2
            local.get 1
            i32.load offset=28
            local.get 1
            i32.load offset=24
            local.get 3
            i32.add
            local.tee 4
            i32.sub
            local.tee 5
            local.get 2
            local.get 5
            i32.lt_s
            select
            local.tee 2
            local.get 1
            i32.load offset=4
            local.get 4
            i32.sub
            local.tee 4
            local.get 2
            local.get 4
            i32.lt_s
            select
            local.tee 2
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 0
            local.get 8
            local.get 1
            i32.load
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.get 6
            local.get 2
            local.get 7
            i32.mul
            local.tee 2
            local.get 1
            i32.load offset=48
            call_indirect (type 9)
            local.get 2
            local.get 6
            i32.add
            local.set 6
            local.get 1
            i32.load offset=20
            local.tee 4
            local.get 3
            i32.add
            local.tee 3
            local.get 1
            i32.load offset=16
            local.tee 5
            i32.lt_s
            br_if 0 (;@4;)
            br 3 (;@1;)
          end
          unreachable
        end
        loop  ;; label = @3
          local.get 4
          local.get 5
          local.get 3
          i32.sub
          local.tee 2
          local.get 2
          local.get 4
          i32.gt_s
          select
          local.tee 2
          local.get 1
          i32.load offset=28
          local.get 1
          i32.load offset=24
          local.get 3
          i32.add
          local.tee 4
          i32.sub
          local.tee 5
          local.get 2
          local.get 5
          i32.lt_s
          select
          local.tee 2
          local.get 1
          i32.load offset=4
          local.get 4
          i32.sub
          local.tee 4
          local.get 2
          local.get 4
          i32.lt_s
          select
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          local.get 8
          local.get 1
          i32.load
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 6
          local.get 2
          local.get 7
          i32.mul
          local.tee 2
          local.get 1
          i32.load offset=52
          call_indirect (type 9)
          local.get 2
          local.get 6
          i32.add
          local.set 6
          local.get 1
          i32.load offset=20
          local.tee 4
          local.get 3
          i32.add
          local.tee 3
          local.get 1
          i32.load offset=16
          local.tee 5
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 1
      i32.load offset=20
      local.set 3
      local.get 4
      i32.const 12
      i32.le_u
      if  ;; label = @2
        i32.const 0
        local.set 4
        local.get 1
        i32.const 52
        i32.const 48
        local.get 2
        select
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 3
          local.get 5
          local.get 4
          i32.sub
          local.tee 5
          local.get 3
          local.get 5
          i32.lt_s
          select
          local.tee 3
          local.get 1
          i32.load offset=28
          local.get 1
          i32.load offset=24
          local.get 4
          i32.add
          local.tee 5
          i32.sub
          local.tee 9
          local.get 3
          local.get 9
          i32.lt_s
          select
          local.tee 3
          local.get 1
          i32.load offset=4
          local.get 5
          i32.sub
          local.tee 5
          local.get 3
          local.get 5
          i32.lt_s
          select
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          local.get 8
          local.get 1
          i32.load
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 6
          local.get 3
          local.get 7
          i32.mul
          local.tee 3
          local.get 2
          i32.load
          call_indirect (type 9)
          local.get 3
          local.get 6
          i32.add
          local.set 6
          local.get 1
          i32.load offset=20
          local.tee 3
          local.get 4
          i32.add
          local.tee 4
          local.get 1
          i32.load offset=16
          local.tee 5
          i32.lt_s
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      i32.const 0
      local.set 4
      local.get 2
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          local.get 5
          local.get 4
          i32.sub
          local.tee 2
          local.get 2
          local.get 3
          i32.gt_s
          select
          local.tee 2
          local.get 1
          i32.load offset=28
          local.get 1
          i32.load offset=24
          local.get 4
          i32.add
          local.tee 3
          i32.sub
          local.tee 5
          local.get 2
          local.get 5
          i32.lt_s
          select
          local.tee 2
          local.get 1
          i32.load offset=4
          local.get 3
          i32.sub
          local.tee 3
          local.get 2
          local.get 3
          i32.lt_s
          select
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 0
          local.get 8
          local.get 1
          i32.load
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.get 6
          local.get 2
          local.get 7
          i32.mul
          local.tee 2
          local.get 1
          i32.load offset=48
          call_indirect (type 9)
          local.get 2
          local.get 6
          i32.add
          local.set 6
          local.get 1
          i32.load offset=20
          local.tee 3
          local.get 4
          i32.add
          local.tee 4
          local.get 1
          i32.load offset=16
          local.tee 5
          i32.lt_s
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      loop  ;; label = @2
        local.get 3
        local.get 5
        local.get 4
        i32.sub
        local.tee 2
        local.get 2
        local.get 3
        i32.gt_s
        select
        local.tee 2
        local.get 1
        i32.load offset=28
        local.get 1
        i32.load offset=24
        local.get 4
        i32.add
        local.tee 3
        i32.sub
        local.tee 5
        local.get 2
        local.get 5
        i32.lt_s
        select
        local.tee 2
        local.get 1
        i32.load offset=4
        local.get 3
        i32.sub
        local.tee 3
        local.get 2
        local.get 3
        i32.lt_s
        select
        local.tee 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        local.get 8
        local.get 1
        i32.load
        local.get 4
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 6
        local.get 2
        local.get 7
        i32.mul
        local.tee 2
        local.get 1
        i32.load offset=52
        call_indirect (type 9)
        local.get 2
        local.get 6
        i32.add
        local.set 6
        local.get 1
        i32.load offset=20
        local.tee 3
        local.get 4
        i32.add
        local.tee 4
        local.get 1
        i32.load offset=16
        local.tee 5
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4560
  ;; Public source: alloc_sarray | third_party/externals/libjpeg-turbo/src/jmemmgr.c | match: exact
  ;; Initial table slot: 4925
  (func $fn_4560 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.const 212
    i32.const 56
    local.get 0
    i32.load offset=16
    select
    i32.add
    i32.load
    local.set 6
    local.get 0
    i32.load offset=4
    local.get 2
    i32.const 1000000001
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load
      i64.const 38654705718
      i64.store offset=20 align=4
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    i32.const 999999988
    local.get 2
    i32.const 16
    local.get 6
    i32.const 8
    i32.gt_s
    local.tee 5
    i32.shr_u
    local.tee 7
    i32.add
    i32.const 1
    i32.sub
    i32.const 0
    local.get 7
    i32.sub
    i32.and
    local.tee 10
    local.get 5
    i32.shl
    local.tee 7
    i32.div_u
    local.set 2
    local.get 7
    i32.const 999999989
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.load
      local.tee 7
      i32.const 70
      i32.store offset=20
      local.get 0
      local.get 7
      i32.load
      call_indirect (type 0)
    end
    local.get 2
    local.get 3
    local.get 2
    local.get 3
    i32.lt_s
    select
    local.tee 2
    i32.store offset=80
    block  ;; label = @1
      local.get 5
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 3
        i32.const 2
        i32.shl
        call $fn_1454
        local.set 7
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
        local.get 7
        i32.const 12
        i32.add
        local.set 9
        local.get 7
        i32.const 8
        i32.add
        local.set 11
        local.get 7
        i32.const 4
        i32.add
        local.set 12
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          local.get 3
          local.get 5
          i32.sub
          local.tee 6
          local.get 2
          local.get 6
          i32.lt_u
          select
          local.tee 2
          local.get 10
          i32.mul
          call $fn_1939
          local.set 4
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            i32.const 0
            local.set 8
            local.get 2
            local.set 6
            local.get 2
            i32.const 3
            i32.and
            local.tee 13
            if  ;; label = @5
              loop  ;; label = @6
                local.get 7
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                local.get 4
                i32.store
                local.get 6
                i32.const 1
                i32.sub
                local.set 6
                local.get 4
                local.get 10
                i32.add
                local.set 4
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 8
                i32.const 1
                i32.add
                local.tee 8
                local.get 13
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 2
            i32.const 4
            i32.lt_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 7
              local.get 5
              i32.const 2
              i32.shl
              local.tee 8
              i32.add
              local.get 4
              i32.store
              local.get 8
              local.get 12
              i32.add
              local.get 4
              local.get 10
              i32.add
              local.tee 4
              i32.store
              local.get 8
              local.get 11
              i32.add
              local.get 4
              local.get 10
              i32.add
              local.tee 4
              i32.store
              local.get 8
              local.get 9
              i32.add
              local.get 4
              local.get 10
              i32.add
              local.tee 4
              i32.store
              local.get 5
              i32.const 4
              i32.add
              local.set 5
              local.get 4
              local.get 10
              i32.add
              local.set 4
              local.get 6
              i32.const 4
              i32.sub
              local.tee 6
              br_if 0 (;@5;)
            end
          end
          local.get 3
          local.get 5
          i32.gt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 3
      i32.const 2
      i32.shl
      call $fn_1454
      local.set 7
      local.get 6
      i32.const 12
      i32.le_u
      if  ;; label = @2
        local.get 3
        i32.eqz
        br_if 1 (;@1;)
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
        i32.const 0
        local.set 5
        loop  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          local.get 3
          local.get 5
          i32.sub
          local.tee 6
          local.get 2
          local.get 6
          i32.lt_u
          select
          local.tee 2
          local.get 10
          i32.mul
          i32.const 1
          i32.shl
          call $fn_1939
          local.set 4
          block  ;; label = @4
            local.get 2
            i32.eqz
            br_if 0 (;@4;)
            i32.const 0
            local.set 8
            local.get 2
            local.set 6
            local.get 2
            i32.const 3
            i32.and
            local.tee 9
            if  ;; label = @5
              loop  ;; label = @6
                local.get 7
                local.get 5
                i32.const 2
                i32.shl
                i32.add
                local.get 4
                i32.store
                local.get 6
                i32.const 1
                i32.sub
                local.set 6
                local.get 5
                i32.const 1
                i32.add
                local.set 5
                local.get 4
                local.get 10
                i32.const 1
                i32.shl
                i32.add
                local.set 4
                local.get 8
                i32.const 1
                i32.add
                local.tee 8
                local.get 9
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 2
            i32.const 4
            i32.lt_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 7
              local.get 5
              i32.const 2
              i32.shl
              local.tee 8
              i32.add
              local.get 4
              i32.store
              local.get 8
              local.get 13
              i32.add
              local.get 4
              local.get 10
              i32.const 1
              i32.shl
              local.tee 9
              i32.add
              local.tee 4
              i32.store
              local.get 8
              local.get 12
              i32.add
              local.get 4
              local.get 9
              i32.add
              local.tee 4
              i32.store
              local.get 8
              local.get 11
              i32.add
              local.get 4
              local.get 9
              i32.add
              local.tee 4
              i32.store
              local.get 4
              local.get 9
              i32.add
              local.set 4
              local.get 5
              i32.const 4
              i32.add
              local.set 5
              local.get 6
              i32.const 4
              i32.sub
              local.tee 6
              br_if 0 (;@5;)
            end
          end
          local.get 3
          local.get 5
          i32.gt_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 3
      i32.eqz
      br_if 0 (;@1;)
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
      i32.const 0
      local.set 5
      loop  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 5
        i32.sub
        local.tee 6
        local.get 2
        local.get 6
        i32.lt_u
        select
        local.tee 2
        local.get 10
        i32.mul
        i32.const 1
        i32.shl
        call $fn_1939
        local.set 4
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          i32.const 0
          local.set 8
          local.get 2
          local.set 6
          local.get 2
          i32.const 3
          i32.and
          local.tee 9
          if  ;; label = @4
            loop  ;; label = @5
              local.get 7
              local.get 5
              i32.const 2
              i32.shl
              i32.add
              local.get 4
              i32.store
              local.get 6
              i32.const 1
              i32.sub
              local.set 6
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 4
              local.get 10
              i32.const 1
              i32.shl
              i32.add
              local.set 4
              local.get 8
              i32.const 1
              i32.add
              local.tee 8
              local.get 9
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 2
          i32.const 4
          i32.lt_u
          br_if 0 (;@3;)
          loop  ;; label = @4
            local.get 7
            local.get 5
            i32.const 2
            i32.shl
            local.tee 8
            i32.add
            local.get 4
            i32.store
            local.get 8
            local.get 13
            i32.add
            local.get 4
            local.get 10
            i32.const 1
            i32.shl
            local.tee 9
            i32.add
            local.tee 4
            i32.store
            local.get 8
            local.get 12
            i32.add
            local.get 4
            local.get 9
            i32.add
            local.tee 4
            i32.store
            local.get 8
            local.get 11
            i32.add
            local.get 4
            local.get 9
            i32.add
            local.tee 4
            i32.store
            local.get 4
            local.get 9
            i32.add
            local.set 4
            local.get 5
            i32.const 4
            i32.add
            local.set 5
            local.get 6
            i32.const 4
            i32.sub
            local.tee 6
            br_if 0 (;@4;)
          end
        end
        local.get 3
        local.get 5
        i32.gt_u
        br_if 0 (;@2;)
      end
    end
    local.get 7)
  ;; Function 4561
  ;; Public source: jinit_memory_mgr | third_party/externals/libjpeg-turbo/src/jmemmgr.c | match: likely
  (func $fn_4561 (type 0) (param i32)
    (local i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 2
    i32.const 0
    i32.store offset=60
    i32.const 84
    call $malloc
    local.tee 1
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load
      i64.const 54
      i64.store offset=20 align=4
      local.get 0
      local.get 0
      i32.load
      i32.load
      call_indirect (type 0)
    end
    local.get 1
    i32.const 1000000000
    i32.store offset=48
    local.get 1
    i64.const 0
    i64.store offset=52 align=4
    local.get 1
    i32.const 0
    i32.store offset=44
    local.get 1
    i32.const 84
    i32.store offset=76
    local.get 1
    i32.const 4917
    i32.store offset=40
    local.get 1
    i32.const 4918
    i32.store offset=36
    local.get 1
    i32.const 4919
    i32.store offset=32
    local.get 1
    i32.const 4920
    i32.store offset=28
    local.get 1
    i32.const 4921
    i32.store offset=24
    local.get 1
    i32.const 4922
    i32.store offset=20
    local.get 1
    i32.const 4923
    i32.store offset=16
    local.get 1
    i32.const 4924
    i32.store offset=12
    local.get 1
    i32.const 4925
    i32.store offset=8
    local.get 1
    i32.const 4926
    i32.store offset=4
    local.get 1
    i32.const 4927
    i32.store
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=60 align=4
    local.get 0
    local.get 1
    i32.store offset=4
    block  ;; label = @1
      i32.const 76065
      call $fn_988
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      call $fn_218
      i32.const 30
      i32.sub
      i32.const -31
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      i32.const 16
      i32.add
      local.get 0
      i32.const 30
      call $fn_1576
      local.tee 0
      i32.load8_u
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const 120
      i32.store8 offset=15
      local.get 2
      local.get 2
      i32.const 60
      i32.add
      i32.store
      local.get 2
      local.get 2
      i32.const 15
      i32.add
      i32.store offset=4
      local.get 0
      i32.const 69003
      local.get 2
      call $via_make_webgl_gr_context_464
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.load offset=60
      local.tee 0
      i32.const 1000
      i32.mul
      local.get 0
      local.get 2
      i32.load8_u offset=15
      i32.const 223
      i32.and
      i32.const 77
      i32.eq
      select
      i32.const 1000
      i32.mul
      i32.store offset=44
    end
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 4562
  ;; Public source: jpeg_default_colorspace | third_party/externals/libjpeg-turbo/src/jcparam.c | match: exact
  (func $fn_4562 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load offset=40
                      br_table 5 (;@4;) 0 (;@9;) 1 (;@8;) 2 (;@7;) 3 (;@6;) 4 (;@5;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 6 (;@3;)
                    end
                    local.get 0
                    i32.load offset=20
                    local.tee 1
                    i32.const 100
                    i32.ne
                    if  ;; label = @9
                      local.get 0
                      i32.load
                      local.tee 2
                      local.get 1
                      i32.store offset=24
                      local.get 2
                      i32.const 20
                      i32.store offset=20
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load
                      call_indirect (type 0)
                    end
                    local.get 0
                    i32.const 0
                    i32.store offset=220
                    local.get 0
                    i64.const 4294967297
                    i64.store offset=60 align=4
                    local.get 0
                    i32.const 1
                    i32.store offset=208
                    local.get 0
                    i32.load offset=68
                    local.tee 0
                    i32.const 0
                    i32.store offset=24
                    local.get 0
                    v128.const i32x4 0x00000001 0x00000001 0x00000000 0x00000000
                    v128.store offset=8 align=4
                    local.get 0
                    i32.const 1
                    i32.store
                    return
                  end
                  local.get 0
                  i32.load offset=20
                  local.set 1
                  local.get 0
                  i32.load offset=332
                  i32.load offset=20
                  if  ;; label = @8
                    local.get 1
                    i32.const 100
                    i32.ne
                    if  ;; label = @9
                      local.get 0
                      i32.load
                      local.tee 2
                      local.get 1
                      i32.store offset=24
                      local.get 2
                      i32.const 20
                      i32.store offset=20
                      local.get 0
                      local.get 0
                      i32.load
                      i32.load
                      call_indirect (type 0)
                    end
                    local.get 0
                    i32.const 1
                    i32.store offset=220
                    local.get 0
                    i32.const 0
                    i32.store offset=208
                    local.get 0
                    i64.const 8589934595
                    i64.store offset=60 align=4
                    local.get 0
                    i32.load offset=68
                    local.tee 0
                    i32.const 0
                    i32.store offset=192
                    local.get 0
                    v128.const i32x4 0x00000001 0x00000001 0x00000000 0x00000000
                    v128.store offset=176 align=4
                    local.get 0
                    i32.const 66
                    i32.store offset=168
                    local.get 0
                    i32.const 0
                    i32.store offset=108
                    local.get 0
                    v128.const i32x4 0x00000001 0x00000001 0x00000000 0x00000000
                    v128.store offset=92 align=4
                    local.get 0
                    i32.const 71
                    i32.store offset=84
                    local.get 0
                    i32.const 0
                    i32.store offset=24
                    local.get 0
                    v128.const i32x4 0x00000001 0x00000001 0x00000000 0x00000000
                    v128.store offset=8 align=4
                    local.get 0
                    i32.const 82
                    i32.store
                    return
                  end
                  local.get 1
                  i32.const 100
                  i32.ne
                  if  ;; label = @8
                    local.get 0
                    i32.load
                    local.tee 2
                    local.get 1
                    i32.store offset=24
                    local.get 2
                    i32.const 20
                    i32.store offset=20
                    local.get 0
                    local.get 0
                    i32.load
                    i32.load
                    call_indirect (type 0)
                  end
                  br 5 (;@2;)
                end
                local.get 0
                i32.load offset=20
                local.tee 1
                i32.const 100
                i32.ne
                if  ;; label = @7
                  local.get 0
                  i32.load
                  local.tee 2
                  local.get 1
                  i32.store offset=24
                  local.get 2
                  i32.const 20
                  i32.store offset=20
                  local.get 0
                  local.get 0
                  i32.load
                  i32.load
                  call_indirect (type 0)
                end
                br 4 (;@2;)
              end
              local.get 0
              i32.load offset=20
              local.tee 1
              i32.const 100
              i32.ne
              if  ;; label = @6
                local.get 0
                i32.load
                local.tee 2
                local.get 1
                i32.store offset=24
                local.get 2
                i32.const 20
                i32.store offset=20
                local.get 0
                local.get 0
                i32.load
                i32.load
                call_indirect (type 0)
              end
              local.get 0
              i32.const 1
              i32.store offset=220
              local.get 0
              i32.const 0
              i32.store offset=208
              local.get 0
              i64.const 17179869188
              i64.store offset=60 align=4
              local.get 0
              i32.load offset=68
              local.tee 0
              i32.const 0
              i32.store offset=276
              local.get 0
              v128.const i32x4 0x00000001 0x00000001 0x00000000 0x00000000
              v128.store offset=260 align=4
              local.get 0
              i32.const 75
              i32.store offset=252
              local.get 0
              i32.const 0
              i32.store offset=192
              local.get 0
              v128.const i32x4 0x00000001 0x00000001 0x00000000 0x00000000
              v128.store offset=176 align=4
              local.get 0
              i32.const 89
              i32.store offset=168
              local.get 0
              i32.const 0
              i32.store offset=108
              local.get 0
              v128.const i32x4 0x00000001 0x00000001 0x00000000 0x00000000
              v128.store offset=92 align=4
              local.get 0
              i32.const 77
              i32.store offset=84
              local.get 0
              i32.const 0
              i32.store offset=24
              local.get 0
              v128.const i32x4 0x00000001 0x00000001 0x00000000 0x00000000
              v128.store offset=8 align=4
              local.get 0
              i32.const 67
              i32.store
              return
            end
            local.get 0
            i32.load offset=20
            local.tee 1
            i32.const 100
            i32.ne
            if  ;; label = @5
              local.get 0
              i32.load
              local.tee 2
              local.get 1
              i32.store offset=24
              local.get 2
              i32.const 20
              i32.store offset=20
              local.get 0
              local.get 0
              i32.load
              i32.load
              call_indirect (type 0)
            end
            local.get 0
            i32.const 1
            i32.store offset=220
            local.get 0
            i32.const 0
            i32.store offset=208
            local.get 0
            i64.const 21474836484
            i64.store offset=60 align=4
            local.get 0
            i32.load offset=68
            local.tee 0
            i32.const 0
            i32.store offset=276
            local.get 0
            v128.const i32x4 0x00000002 0x00000002 0x00000000 0x00000000
            v128.store offset=260 align=4
            local.get 0
            i32.const 4
            i32.store offset=252
            local.get 0
            i32.const 1
            i32.store offset=192
            br 3 (;@1;)
          end
          local.get 0
          i32.load offset=20
          local.tee 1
          i32.const 100
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.load
            local.tee 2
            local.get 1
            i32.store offset=24
            local.get 2
            i32.const 20
            i32.store offset=20
            local.get 0
            local.get 0
            i32.load
            i32.load
            call_indirect (type 0)
          end
          i32.const 0
          local.set 1
          local.get 0
          i32.const 0
          i32.store offset=220
          local.get 0
          i32.const 0
          i32.store offset=208
          local.get 0
          i32.const 0
          i32.store offset=64
          local.get 0
          local.get 0
          i32.load offset=36
          local.tee 2
          i32.store offset=60
          block  ;; label = @4
            local.get 2
            i32.const 11
            i32.sub
            i32.const -11
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.load
              local.tee 4
              local.get 2
              i32.store offset=24
              local.get 4
              i32.const 26
              i32.store offset=20
              local.get 0
              i32.load
              i32.const 10
              i32.store offset=28
              local.get 0
              local.get 0
              i32.load
              i32.load
              call_indirect (type 0)
              local.get 0
              i32.load offset=60
              local.tee 2
              i32.const 0
              i32.le_s
              br_if 1 (;@4;)
            end
            local.get 0
            i32.load offset=68
            local.set 0
            local.get 2
            i32.const 1
            i32.sub
            i32.const 3
            i32.ge_u
            if  ;; label = @5
              local.get 2
              i32.const -4
              i32.and
              local.set 6
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 0
                local.get 1
                i32.const 84
                i32.mul
                i32.add
                local.tee 3
                i32.const 0
                i32.store offset=24
                local.get 3
                v128.const i32x4 0x00000001 0x00000001 0x00000000 0x00000000
                v128.store offset=8 align=4
                local.get 3
                local.get 1
                i32.store
                local.get 0
                local.get 1
                i32.const 1
                i32.or
                local.tee 5
                i32.const 84
                i32.mul
                i32.add
                local.tee 3
                i32.const 0
                i32.store offset=24
                local.get 3
                v128.const i32x4 0x00000001 0x00000001 0x00000000 0x00000000
                v128.store offset=8 align=4
                local.get 3
                local.get 5
                i32.store
                local.get 0
                local.get 1
                i32.const 2
                i32.or
                local.tee 5
                i32.const 84
                i32.mul
                i32.add
                local.tee 3
                i32.const 0
                i32.store offset=24
                local.get 3
                v128.const i32x4 0x00000001 0x00000001 0x00000000 0x00000000
                v128.store offset=8 align=4
                local.get 3
                local.get 5
                i32.store
                local.get 0
                local.get 1
                i32.const 3
                i32.or
                local.tee 5
                i32.const 84
                i32.mul
                i32.add
                local.tee 3
                i32.const 0
                i32.store offset=24
                local.get 3
                v128.const i32x4 0x00000001 0x00000001 0x00000000 0x00000000
                v128.store offset=8 align=4
                local.get 3
                local.get 5
                i32.store
                local.get 1
                i32.const 4
                i32.add
                local.set 1
                local.get 4
                i32.const 4
                i32.add
                local.tee 4
                local.get 6
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 2
            i32.const 3
            i32.and
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            i32.const 0
            local.set 4
            loop  ;; label = @5
              local.get 0
              local.get 1
              i32.const 84
              i32.mul
              i32.add
              local.tee 2
              i32.const 0
              i32.store offset=24
              local.get 2
              v128.const i32x4 0x00000001 0x00000001 0x00000000 0x00000000
              v128.store offset=8 align=4
              local.get 2
              local.get 1
              i32.store
              local.get 1
              i32.const 1
              i32.add
              local.set 1
              local.get 4
              i32.const 1
              i32.add
              local.tee 4
              local.get 3
              i32.ne
              br_if 0 (;@5;)
            end
          end
          return
        end
        local.get 0
        i32.load
        local.tee 1
        i32.const 9
        i32.store offset=20
        local.get 0
        local.get 1
        i32.load
        call_indirect (type 0)
        return
      end
      local.get 0
      i32.const 0
      i32.store offset=220
      local.get 0
      i64.const 12884901891
      i64.store offset=60 align=4
      local.get 0
      i32.const 1
      i32.store offset=208
      local.get 0
      i32.load offset=68
      local.tee 0
      i32.const 1
      i32.store offset=192
    end
    local.get 0
    v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
    v128.store offset=176 align=4
    local.get 0
    i32.const 3
    i32.store offset=168
    local.get 0
    i32.const 1
    i32.store offset=108
    local.get 0
    v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
    v128.store offset=92 align=4
    local.get 0
    i32.const 2
    i32.store offset=84
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    v128.const i32x4 0x00000002 0x00000002 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 0
    i32.const 1
    i32.store)
  ;; Function 4563
  ;; Public source: jpeg_abort | third_party/externals/libjpeg-turbo/src/jcomapi.c | match: exact
  (func $fn_4563 (type 0) (param i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 0
      i32.const 1
      local.get 1
      i32.load offset=36
      call_indirect (type 2)
      local.get 0
      i32.load offset=16
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=304
        local.get 0
        i32.const 200
        i32.store offset=20
        local.get 0
        i32.load offset=420
        i32.const 0
        i32.store offset=112
        return
      end
      local.get 0
      i32.const 100
      i32.store offset=20
    end)
  ;; Function 4564
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Initial table slot: 4898
  ;; Direct callers in the API: pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4564 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 208
    i32.sub
    local.tee 15
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=20
        local.tee 12
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=24
        local.tee 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 12
        i32.const 536870911
        i32.gt_u
        br_if 0 (;@2;)
        local.get 6
        i32.const 536870911
        i32.gt_u
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=12
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=16
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4
        local.set 3
        local.get 1
        i32.const 8
        i32.add
        local.tee 9
        i32.load offset=4
        local.tee 6
        i32.const 30
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        local.get 6
        i32.const 2
        i32.shl
        i32.const 129996
        i32.add
        i64.load32_s
        local.get 12
        i64.extend_i32_u
        i64.mul
        local.tee 19
        i64.const 2147483647
        i64.le_u
        local.get 3
        local.get 19
        i32.wrap_i64
        i32.lt_u
        i32.and
        br_if 0 (;@2;)
        i32.const 105318
        i32.const 0
        i32.const 4904
        i32.const 0
        call $via_image_encode_to_bytes_5581
        local.tee 3
        if  ;; label = @3
          local.get 3
          i32.const 0
          i32.store offset=324
          local.get 3
          v128.const i32x4 0x00002000 0xffffffff 0x00000008 0x0000000f
          v128.store offset=284 align=4
          local.get 3
          i64.const 34359738383
          i64.store offset=316 align=4
          local.get 3
          v128.const i32x4 0x00000008 0x00000001 0xffffffff 0x00000008
          v128.store offset=300 align=4
          local.get 3
          local.get 3
          i32.load offset=212
          i32.const 2097152
          i32.or
          i32.store offset=212
          local.get 3
          i32.const 0
          i32.const 0
          call $via_image_encode_to_bytes_5608
        end
        local.get 15
        local.get 3
        i32.store offset=8
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        call $via_image_encode_to_bytes_5580
        local.tee 6
        i32.eqz
        if  ;; label = @3
          local.get 15
          i32.const 8
          i32.add
          i32.const 0
          call $via_image_encode_to_bytes_3482
          br 1 (;@2;)
        end
        local.get 3
        local.get 0
        i32.const 4905
        call $via_image_encode_to_bytes_5608
        i32.const 12
        call $allocate_or_abort_207
        local.tee 11
        i32.const 0
        i32.store offset=8
        local.get 11
        local.get 6
        i32.store offset=4
        local.get 11
        local.get 3
        i32.store
        local.get 15
        local.get 11
        i32.store offset=204
        local.get 15
        i32.const 8
        i32.add
        local.tee 0
        local.get 9
        call $via_image_encode_to_bytes_4565
        block  ;; label = @3
          local.get 15
          i32.load8_u offset=200
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          block (result i32)  ;; label = @4
            local.get 0
            local.set 16
            local.get 2
            local.set 13
            global.get 0
            i32.const 48
            i32.sub
            local.tee 7
            global.set 0
            local.get 11
            i32.load
            local.set 0
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const 1793
            local.get 0
            i32.const 1735
            i32.const 156
            call $host_b
            local.set 0
            i32.const 1871220
            i32.load
            local.set 3
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const -1
            local.set 10
            block  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1871224
                i32.load
                local.tee 8
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.load
                local.get 7
                i32.const 44
                i32.add
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 3
                  i32.load offset=4
                else
                  i32.const 0
                end
                local.tee 10
                i32.eqz
                br_if 1 (;@5;)
                local.get 8
                global.set 1
              end
              global.get 1
              local.set 3
              local.get 10
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.store offset=4
                local.get 0
                local.get 7
                i32.const 44
                i32.add
                i32.store
                i32.const 0
                local.set 3
              end
              loop  ;; label = @6
                block  ;; label = @7
                  i32.const 0
                  local.set 8
                  local.get 3
                  br_if 0 (;@7;)
                  i32.const 2
                  local.set 10
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 16
                          i32.load offset=56
                          br_table 1 (;@10;) 2 (;@9;) 4 (;@7;) 4 (;@7;) 4 (;@7;) 3 (;@8;) 0 (;@11;) 4 (;@7;)
                        end
                        local.get 16
                        i32.load offset=32
                        i32.const 1
                        i32.ne
                        if  ;; label = @11
                          local.get 16
                          i32.load offset=28
                          local.set 0
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          i32.const 4867
                          local.get 0
                          call $host_a
                          i32.const 1871220
                          i32.load
                          local.set 3
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          i32.const -1
                          local.set 10
                          block  ;; label = @12
                            local.get 3
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 1871224
                            i32.load
                            local.tee 8
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 3
                            i32.load
                            local.get 7
                            i32.const 44
                            i32.add
                            i32.eq
                            if (result i32)  ;; label = @13
                              local.get 3
                              i32.load offset=4
                            else
                              i32.const 0
                            end
                            local.tee 10
                            i32.eqz
                            br_if 7 (;@5;)
                            local.get 8
                            global.set 1
                          end
                          global.get 1
                          local.set 3
                          local.get 10
                          i32.const 1
                          i32.eq
                          br_if 5 (;@6;)
                          i32.const 6
                          local.set 10
                          i32.eqz
                          br_if 3 (;@8;)
                        end
                        i32.const 2
                        local.set 10
                        br 2 (;@8;)
                      end
                      i32.const 0
                      local.set 10
                      br 1 (;@8;)
                    end
                    i32.const 4
                    local.set 10
                  end
                  local.get 7
                  i32.const 34
                  i32.add
                  local.set 0
                  local.get 7
                  i32.const 33
                  i32.add
                  local.set 2
                  local.get 7
                  i32.const 32
                  i32.add
                  local.set 6
                  i32.const -1
                  local.set 4
                  i32.const 4
                  local.set 12
                  i32.const 1
                  local.set 14
                  i32.const 8
                  local.set 8
                  i32.const 3
                  local.set 3
                  i32.const 0
                  local.set 17
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block (result i32)  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        block  ;; label = @19
                                          block  ;; label = @20
                                            local.get 9
                                            i32.load offset=4
                                            i32.const 1
                                            i32.sub
                                            br_table 10 (;@10;) 4 (;@16;) 3 (;@17;) 8 (;@12;) 2 (;@18;) 8 (;@12;) 5 (;@15;) 5 (;@15;) 6 (;@14;) 6 (;@14;) 6 (;@14;) 7 (;@13;) 12 (;@8;) 11 (;@9;) 0 (;@20;) 0 (;@20;) 1 (;@19;) 0 (;@20;) 12 (;@8;) 12 (;@8;) 12 (;@8;) 12 (;@8;) 12 (;@8;) 12 (;@8;) 12 (;@8;) 12 (;@8;) 12 (;@8;) 12 (;@8;) 2 (;@18;) 12 (;@8;)
                                          end
                                          local.get 7
                                          i32.const 4112
                                          i32.store16 offset=31 align=1
                                          i32.const 16
                                          local.set 14
                                          local.get 2
                                          local.set 0
                                          i32.const 16
                                          local.set 8
                                          br 9 (;@10;)
                                        end
                                        i32.const 16
                                        local.set 14
                                        local.get 7
                                        i32.const 16
                                        i32.store8 offset=31
                                        i32.const 2
                                        local.set 12
                                        local.get 6
                                        local.set 0
                                        i32.const 16
                                        local.set 8
                                        br 8 (;@10;)
                                      end
                                      i32.const 8
                                      local.set 14
                                      local.get 7
                                      i32.const 8
                                      i32.store8 offset=31
                                      i32.const 2
                                      local.set 12
                                      local.get 6
                                      br 6 (;@11;)
                                    end
                                    local.get 7
                                    i32.const 1028
                                    i32.store16 offset=31 align=1
                                    i32.const 4
                                    local.set 14
                                    local.get 2
                                    local.set 0
                                    i32.const 4
                                    local.set 8
                                    br 6 (;@10;)
                                  end
                                  i32.const 5
                                  local.set 8
                                  local.get 7
                                  i32.const 5
                                  i32.store8 offset=31
                                  i32.const 2
                                  local.set 12
                                  i32.const 6
                                  local.set 14
                                  local.get 6
                                  local.set 0
                                  br 5 (;@10;)
                                end
                                local.get 7
                                i32.const 2570
                                i32.store16 offset=31 align=1
                                i32.const 2
                                local.set 8
                                i32.const 10
                                local.set 14
                                local.get 2
                                local.set 0
                                br 4 (;@10;)
                              end
                              i32.const 10
                              local.set 14
                              local.get 7
                              i32.const 10
                              i32.store8 offset=31
                              i32.const 2
                              local.set 12
                              local.get 6
                              local.set 0
                              i32.const 10
                              local.set 8
                              br 3 (;@10;)
                            end
                            local.get 7
                            i32.const 2570
                            i32.store16 offset=31 align=1
                            i32.const 10
                            local.set 14
                            local.get 2
                            local.set 0
                            i32.const 10
                            local.set 8
                            br 2 (;@10;)
                          end
                          local.get 7
                          i32.const 2056
                          i32.store16 offset=31 align=1
                          i32.const 8
                          local.set 14
                          local.get 2
                        end
                        local.set 0
                      end
                      local.get 0
                      local.get 14
                      i32.store8
                      local.get 12
                      local.set 3
                    end
                    local.get 7
                    i32.const 31
                    i32.add
                    local.get 3
                    i32.add
                    local.get 8
                    i32.store8
                    i32.const 1
                    local.set 17
                  end
                  local.get 16
                  i32.load8_u offset=64
                  local.set 12
                  local.get 9
                  i32.load offset=16
                  local.set 3
                  local.get 9
                  i32.load offset=12
                  local.set 6
                  local.get 11
                  i32.load offset=4
                  local.set 2
                  local.get 11
                  i32.load
                  local.set 0
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const 4868
                  local.get 0
                  local.get 2
                  local.get 6
                  local.get 3
                  local.get 12
                  local.get 10
                  i32.const 0
                  i32.const 0
                  i32.const 0
                  call $host_Rc
                  i32.const 1871220
                  i32.load
                  local.set 3
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  block  ;; label = @8
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871224
                    i32.load
                    local.tee 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load
                    local.get 7
                    i32.const 44
                    i32.add
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 3
                      i32.load offset=4
                    else
                      i32.const 0
                    end
                    local.tee 4
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 8
                    global.set 1
                  end
                  global.get 1
                  local.set 3
                  local.get 4
                  i32.const 1
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 17
                  if  ;; label = @8
                    local.get 11
                    i32.load offset=4
                    local.set 2
                    local.get 11
                    i32.load
                    local.set 0
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const 4869
                    local.get 0
                    local.get 2
                    local.get 7
                    i32.const 31
                    i32.add
                    call $host_g
                    i32.const 1871220
                    i32.load
                    local.set 3
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const -1
                    local.set 10
                    block  ;; label = @9
                      local.get 3
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871224
                      i32.load
                      local.tee 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load
                      local.get 7
                      i32.const 44
                      i32.add
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 3
                        i32.load offset=4
                      else
                        i32.const 0
                      end
                      local.tee 10
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 8
                      global.set 1
                    end
                    global.get 1
                    local.set 3
                    local.get 10
                    i32.const 1
                    i32.eq
                    br_if 2 (;@6;)
                  end
                  local.get 11
                  i32.load
                  local.set 2
                  local.get 13
                  i32.load
                  local.set 0
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const 4870
                  local.get 2
                  i32.const 0
                  local.get 0
                  i32.const 248
                  i32.and
                  call $host_g
                  i32.const 1871220
                  i32.load
                  local.set 3
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const -1
                  local.set 10
                  block  ;; label = @8
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871224
                    i32.load
                    local.tee 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load
                    local.get 7
                    i32.const 44
                    i32.add
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 3
                      i32.load offset=4
                    else
                      i32.const 0
                    end
                    local.tee 10
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 8
                    global.set 1
                  end
                  global.get 1
                  local.set 3
                  local.get 10
                  i32.const 1
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 11
                  i32.load
                  local.set 0
                  local.get 13
                  i32.load offset=4
                  local.set 2
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const 4871
                  local.get 0
                  i32.const 9
                  local.get 2
                  i32.const 0
                  local.get 2
                  i32.const 0
                  i32.gt_s
                  select
                  local.tee 0
                  local.get 0
                  i32.const 9
                  i32.ge_s
                  select
                  call $host_d
                  i32.const 1871220
                  i32.load
                  local.set 3
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const -1
                  local.set 10
                  block  ;; label = @8
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871224
                    i32.load
                    local.tee 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load
                    local.get 7
                    i32.const 44
                    i32.add
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 3
                      i32.load offset=4
                    else
                      i32.const 0
                    end
                    local.tee 10
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 8
                    global.set 1
                  end
                  i32.const 1
                  local.set 8
                  global.get 1
                  local.set 3
                  local.get 10
                  i32.const 1
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 13
                  i32.load offset=8
                  local.tee 0
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=8
                  local.tee 6
                  i32.const 1
                  i32.and
                  if  ;; label = @8
                    i32.const 0
                    local.set 8
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 6
                    i32.eqz
                    if  ;; label = @9
                      i32.const 0
                      local.set 14
                      local.get 7
                      i32.const 0
                      i32.store offset=24
                      local.get 7
                      i64.const 0
                      i64.store offset=16 align=4
                      i32.const 0
                      local.set 5
                      i32.const 0
                      local.set 12
                      br 1 (;@8;)
                    end
                    local.get 6
                    i32.const 153391690
                    i32.ge_u
                    if  ;; label = @9
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const 4872
                      call $host_k
                      i32.const 1871220
                      i32.load
                      local.set 3
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      block  ;; label = @10
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1871224
                        i32.load
                        local.tee 8
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.load
                        local.get 7
                        i32.const 44
                        i32.add
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 3
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 8
                        global.set 1
                      end
                      global.get 1
                      local.set 3
                      br 3 (;@6;)
                    end
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const 4873
                    local.get 6
                    i32.const 28
                    i32.mul
                    local.tee 2
                    call $host_a
                    local.set 14
                    i32.const 1871220
                    i32.load
                    local.set 3
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const -1
                    local.set 10
                    block  ;; label = @9
                      local.get 3
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871224
                      i32.load
                      local.tee 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load
                      local.get 7
                      i32.const 44
                      i32.add
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 3
                        i32.load offset=4
                      else
                        i32.const 0
                      end
                      local.tee 10
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 8
                      global.set 1
                    end
                    global.get 1
                    local.set 3
                    local.get 10
                    i32.const 1
                    i32.eq
                    br_if 2 (;@6;)
                    i32.const 0
                    local.set 10
                    local.get 2
                    i32.const 28
                    i32.sub
                    local.tee 2
                    local.get 2
                    i32.const 28
                    i32.rem_u
                    i32.sub
                    i32.const 28
                    i32.add
                    local.tee 2
                    if  ;; label = @9
                      local.get 14
                      i32.const 0
                      local.get 2
                      memory.fill
                    end
                    local.get 7
                    i32.const 0
                    i32.store offset=24
                    local.get 7
                    i64.const 0
                    i64.store offset=16 align=4
                    local.get 2
                    local.get 14
                    i32.add
                    local.set 5
                    local.get 14
                    local.get 6
                    i32.const 28
                    i32.mul
                    i32.add
                    local.set 12
                    loop  ;; label = @9
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const 4874
                      local.get 0
                      local.get 10
                      i32.const 1
                      i32.shl
                      local.tee 6
                      local.get 7
                      i32.const 36
                      i32.add
                      call $host_b
                      local.set 2
                      i32.const 1871220
                      i32.load
                      local.set 3
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const -1
                      local.set 0
                      block  ;; label = @10
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1871224
                        i32.load
                        local.tee 8
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.load
                        local.get 7
                        i32.const 44
                        i32.add
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 3
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        local.tee 0
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 8
                        global.set 1
                      end
                      global.get 1
                      local.set 3
                      local.get 0
                      i32.const 1
                      i32.eq
                      br_if 3 (;@6;)
                      local.get 7
                      local.get 2
                      i32.store offset=12
                      local.get 13
                      i32.load offset=8
                      local.set 0
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const 4874
                      local.get 0
                      local.get 6
                      i32.const 1
                      i32.or
                      local.get 7
                      i32.const 40
                      i32.add
                      call $host_b
                      local.set 6
                      i32.const 1871220
                      i32.load
                      local.set 3
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const -1
                      local.set 0
                      block  ;; label = @10
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1871224
                        i32.load
                        local.tee 8
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.load
                        local.get 7
                        i32.const 44
                        i32.add
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 3
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        local.tee 0
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 8
                        global.set 1
                      end
                      global.get 1
                      local.set 3
                      local.get 0
                      i32.const 1
                      i32.eq
                      br_if 3 (;@6;)
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const 4875
                      local.get 7
                      i32.load offset=12
                      local.tee 0
                      call $host_a
                      i32.const 1871220
                      i32.load
                      local.set 3
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const -1
                      local.set 4
                      block  ;; label = @10
                        local.get 3
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1871224
                        i32.load
                        local.tee 8
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 3
                        i32.load
                        local.get 7
                        i32.const 44
                        i32.add
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 3
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        local.tee 4
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 8
                        global.set 1
                      end
                      global.get 1
                      local.set 3
                      local.get 4
                      i32.const 1
                      i32.eq
                      br_if 3 (;@6;)
                      i32.const 80
                      i32.ge_u
                      if  ;; label = @10
                        local.get 7
                        i32.const 79
                        i32.store offset=8
                        block  ;; label = @11
                          local.get 7
                          i32.load offset=20
                          local.tee 2
                          local.get 7
                          i32.load offset=24
                          i32.lt_u
                          if  ;; label = @12
                            i32.const 1871220
                            i32.const 0
                            i32.store
                            i32.const 4876
                            local.get 2
                            local.get 0
                            i32.const 79
                            call $host_b
                            i32.const 1871220
                            i32.load
                            local.set 3
                            i32.const 1871220
                            i32.const 0
                            i32.store
                            i32.const -1
                            local.set 0
                            block  ;; label = @13
                              local.get 3
                              i32.eqz
                              br_if 0 (;@13;)
                              i32.const 1871224
                              i32.load
                              local.tee 8
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 3
                              i32.load
                              local.get 7
                              i32.const 44
                              i32.add
                              i32.eq
                              if (result i32)  ;; label = @14
                                local.get 3
                                i32.load offset=4
                              else
                                i32.const 0
                              end
                              local.tee 0
                              i32.eqz
                              br_if 8 (;@5;)
                              local.get 8
                              global.set 1
                            end
                            global.get 1
                            local.set 3
                            local.get 0
                            i32.const 1
                            i32.eq
                            br_if 6 (;@6;)
                            i32.const 4
                            i32.add
                            local.set 0
                            br 1 (;@11;)
                          end
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          i32.const 4877
                          local.get 7
                          i32.const 16
                          i32.add
                          local.get 7
                          i32.const 12
                          i32.add
                          local.get 7
                          i32.const 8
                          i32.add
                          call $host_b
                          local.set 0
                          i32.const 1871220
                          i32.load
                          local.set 3
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          i32.const -1
                          local.set 4
                          block  ;; label = @12
                            local.get 3
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 1871224
                            i32.load
                            local.tee 8
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 3
                            i32.load
                            local.get 7
                            i32.const 44
                            i32.add
                            i32.eq
                            if (result i32)  ;; label = @13
                              local.get 3
                              i32.load offset=4
                            else
                              i32.const 0
                            end
                            local.tee 4
                            i32.eqz
                            br_if 7 (;@5;)
                            local.get 8
                            global.set 1
                          end
                          global.get 1
                          local.set 3
                          local.get 4
                          i32.const 1
                          i32.eq
                          br_if 5 (;@6;)
                        end
                        local.get 7
                        local.get 0
                        i32.store offset=20
                        local.get 0
                        i32.const 4
                        i32.sub
                        i32.load
                        i32.const 8
                        i32.add
                        local.set 0
                      end
                      local.get 14
                      local.get 10
                      i32.const 28
                      i32.mul
                      i32.add
                      local.tee 2
                      local.get 6
                      i32.store offset=8
                      local.get 2
                      local.get 0
                      i32.store offset=4
                      local.get 2
                      i32.const -1
                      i32.store
                      local.get 10
                      i32.const 1
                      i32.add
                      local.tee 10
                      local.get 13
                      i32.load offset=8
                      local.tee 0
                      i32.load offset=8
                      i32.const 2
                      i32.div_s
                      i32.lt_s
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 11
                  i32.load offset=4
                  local.set 2
                  local.get 11
                  i32.load
                  local.set 0
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const 4878
                  local.get 0
                  local.get 2
                  local.get 14
                  local.get 5
                  local.get 14
                  i32.sub
                  i32.const 28
                  i32.div_s
                  call $host_e
                  i32.const 1871220
                  i32.load
                  local.set 3
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const -1
                  local.set 10
                  block  ;; label = @8
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871224
                    i32.load
                    local.tee 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load
                    local.get 7
                    i32.const 44
                    i32.add
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 3
                      i32.load offset=4
                    else
                      i32.const 0
                    end
                    local.tee 10
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 8
                    global.set 1
                  end
                  global.get 1
                  local.set 3
                  local.get 10
                  i32.const 1
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 7
                  i32.load offset=16
                  local.tee 2
                  if  ;; label = @8
                    local.get 2
                    local.tee 3
                    local.get 7
                    i32.load offset=20
                    local.tee 10
                    i32.ne
                    if  ;; label = @9
                      loop  ;; label = @10
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const 4879
                        local.get 10
                        i32.const 4
                        i32.sub
                        call $host_a
                        local.set 10
                        i32.const 1871220
                        i32.load
                        local.set 3
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const -1
                        local.set 0
                        block  ;; label = @11
                          local.get 3
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1871224
                          i32.load
                          local.tee 8
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 3
                          i32.load
                          local.get 7
                          i32.const 44
                          i32.add
                          i32.eq
                          if (result i32)  ;; label = @12
                            local.get 3
                            i32.load offset=4
                          else
                            i32.const 0
                          end
                          local.tee 0
                          i32.eqz
                          br_if 6 (;@5;)
                          local.get 8
                          global.set 1
                        end
                        global.get 1
                        local.set 3
                        local.get 0
                        i32.const 1
                        i32.eq
                        br_if 4 (;@6;)
                        local.get 2
                        local.get 10
                        i32.ne
                        br_if 0 (;@10;)
                      end
                      local.get 7
                      i32.load offset=16
                      local.set 3
                    end
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    local.get 7
                    local.get 2
                    i32.store offset=20
                    i32.const 4880
                    local.get 3
                    local.get 7
                    i32.load offset=24
                    local.get 3
                    i32.sub
                    call $host_d
                    i32.const 1871220
                    i32.load
                    local.set 3
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const -1
                    local.set 10
                    block  ;; label = @9
                      local.get 3
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871224
                      i32.load
                      local.tee 8
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.load
                      local.get 7
                      i32.const 44
                      i32.add
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 3
                        i32.load offset=4
                      else
                        i32.const 0
                      end
                      local.tee 10
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 8
                      global.set 1
                    end
                    global.get 1
                    local.set 3
                    local.get 10
                    i32.const 1
                    i32.eq
                    br_if 2 (;@6;)
                  end
                  local.get 14
                  i32.eqz
                  if  ;; label = @8
                    i32.const 1
                    local.set 8
                    br 1 (;@7;)
                  end
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const 4880
                  local.get 14
                  local.get 12
                  local.get 14
                  i32.sub
                  call $host_d
                  i32.const 1871220
                  i32.load
                  local.set 3
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const -1
                  local.set 10
                  block  ;; label = @8
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871224
                    i32.load
                    local.tee 8
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load
                    local.get 7
                    i32.const 44
                    i32.add
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 3
                      i32.load offset=4
                    else
                      i32.const 0
                    end
                    local.tee 10
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 8
                    global.set 1
                  end
                  i32.const 1
                  local.set 8
                  global.get 1
                  local.set 3
                  local.get 10
                  i32.const 1
                  i32.eq
                  br_if 1 (;@6;)
                end
              end
              local.get 7
              i32.const 48
              i32.add
              global.set 0
              local.get 8
              br 1 (;@4;)
            end
            local.get 3
            local.get 8
            call $via_image_encode_to_bytes_484
            unreachable
          end
          i32.eqz
          br_if 0 (;@3;)
          global.get 0
          i32.const 16
          i32.sub
          local.tee 4
          global.set 0
          local.get 11
          i32.load
          local.set 0
          i32.const 1871220
          i32.const 0
          i32.store
          i32.const 1793
          local.get 0
          i32.const 1735
          i32.const 156
          call $host_b
          local.set 2
          i32.const 1871220
          i32.load
          local.set 0
          i32.const 1871220
          i32.const 0
          i32.store
          i32.const -1
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1871224
                i32.load
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load
                local.get 4
                i32.const 12
                i32.add
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 0
                  i32.load offset=4
                else
                  i32.const 0
                end
                local.tee 5
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                global.set 1
              end
              global.get 1
              local.set 0
              local.get 5
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.store offset=4
                local.get 2
                local.get 4
                i32.const 12
                i32.add
                i32.store
                i32.const 0
                local.set 0
              end
              loop  ;; label = @6
                local.get 0
                local.tee 2
                br_if 2 (;@4;)
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const 4881
                local.get 9
                call $host_a
                local.set 6
                i32.const 1871220
                i32.load
                local.set 0
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const -1
                local.set 5
                block  ;; label = @7
                  local.get 0
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 1871224
                  i32.load
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load
                  local.get 4
                  i32.const 12
                  i32.add
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 0
                    i32.load offset=4
                  else
                    i32.const 0
                  end
                  local.tee 5
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 3
                  global.set 1
                end
                global.get 1
                local.set 0
                local.get 5
                i32.const 1
                i32.eq
                br_if 0 (;@6;)
                block  ;; label = @7
                  local.get 6
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const 4881
                  local.get 9
                  call $host_a
                  local.set 6
                  i32.const 1871220
                  i32.load
                  local.set 0
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const -1
                  local.set 5
                  block  ;; label = @8
                    local.get 0
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871224
                    i32.load
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load
                    local.get 4
                    i32.const 12
                    i32.add
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 0
                      i32.load offset=4
                    else
                      i32.const 0
                    end
                    local.tee 5
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 3
                    global.set 1
                  end
                  global.get 1
                  local.set 0
                  local.get 5
                  i32.const 1
                  i32.eq
                  br_if 1 (;@6;)
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const 4882
                  local.get 6
                  call $host_a
                  i32.const 1871220
                  i32.load
                  local.set 0
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const -1
                  local.set 5
                  block  ;; label = @8
                    local.get 0
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871224
                    i32.load
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load
                    local.get 4
                    i32.const 12
                    i32.add
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 0
                      i32.load offset=4
                    else
                      i32.const 0
                    end
                    local.tee 5
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 3
                    global.set 1
                  end
                  global.get 1
                  local.set 0
                  local.get 5
                  i32.const 1
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 13
                  i32.load offset=12
                  i32.eqz
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 11
                  i32.load offset=4
                  local.set 6
                  local.get 11
                  i32.load
                  local.set 0
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const 4883
                  local.get 0
                  local.get 6
                  i32.const 0
                  call $host_g
                  i32.const 1871220
                  i32.load
                  local.set 0
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const -1
                  local.set 5
                  block  ;; label = @8
                    local.get 0
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871224
                    i32.load
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load
                    local.get 4
                    i32.const 12
                    i32.add
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 0
                      i32.load offset=4
                    else
                      i32.const 0
                    end
                    local.tee 5
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 3
                    global.set 1
                  end
                  global.get 1
                  local.set 0
                  local.get 5
                  i32.const 1
                  i32.eq
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                local.get 11
                i32.load offset=4
                local.set 17
                local.get 11
                i32.load
                local.set 12
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const 4881
                local.get 9
                call $host_a
                local.set 6
                i32.const 1871220
                i32.load
                local.set 0
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const -1
                local.set 5
                block  ;; label = @7
                  local.get 0
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 1871224
                  i32.load
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load
                  local.get 4
                  i32.const 12
                  i32.add
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 0
                    i32.load offset=4
                  else
                    i32.const 0
                  end
                  local.tee 5
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 3
                  global.set 1
                end
                global.get 1
                local.set 0
                local.get 5
                i32.const 1
                i32.eq
                br_if 0 (;@6;)
                local.get 13
                i32.load offset=12
                local.set 0
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const 4884
                local.get 4
                i32.const 8
                i32.add
                local.get 6
                local.get 0
                call $host_g
                i32.const 1871220
                i32.load
                local.set 0
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const -1
                local.set 5
                block  ;; label = @7
                  local.get 0
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 1871224
                  i32.load
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load
                  local.get 4
                  i32.const 12
                  i32.add
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 0
                    i32.load offset=4
                  else
                    i32.const 0
                  end
                  local.tee 5
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 3
                  global.set 1
                end
                global.get 1
                local.set 0
                local.get 5
                i32.const 1
                i32.eq
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=8
                local.tee 0
                i32.eqz
                br_if 2 (;@4;)
                local.get 0
                i32.load offset=16
                local.set 6
                local.get 0
                i32.load offset=12
                local.set 0
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const 4885
                local.get 12
                local.get 17
                i32.const 69999
                i32.const 0
                local.get 0
                local.get 6
                call $host_wc
                i32.const 1871220
                i32.load
                local.set 0
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const -1
                local.set 5
                block  ;; label = @7
                  local.get 0
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 1871224
                  i32.load
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load
                  local.get 4
                  i32.const 12
                  i32.add
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 0
                    i32.load offset=4
                  else
                    i32.const 0
                  end
                  local.tee 5
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 3
                  global.set 1
                end
                global.get 1
                local.set 0
                local.get 5
                i32.const 1
                i32.eq
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=8
                local.tee 0
                i32.eqz
                br_if 2 (;@4;)
                i32.const -1
                local.set 5
                local.get 0
                i32.const -1
                i32.atomic.rmw.add
                i32.const 1
                i32.ne
                br_if 2 (;@4;)
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const 4886
                local.get 0
                call $host_a
                local.set 6
                i32.const 1871220
                i32.load
                local.set 0
                i32.const 1871220
                i32.const 0
                i32.store
                block  ;; label = @7
                  local.get 0
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 1871224
                  i32.load
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load
                  local.get 4
                  i32.const 12
                  i32.add
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 0
                    i32.load offset=4
                  else
                    i32.const 0
                  end
                  local.tee 5
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 3
                  global.set 1
                end
                global.get 1
                local.set 0
                local.get 5
                i32.const 1
                i32.eq
                br_if 0 (;@6;)
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const 4887
                local.get 6
                call $host_c
                i32.const 1871220
                i32.load
                local.set 0
                i32.const 1871220
                i32.const 0
                i32.store
                i32.const -1
                local.set 5
                block  ;; label = @7
                  local.get 0
                  i32.eqz
                  br_if 0 (;@7;)
                  i32.const 1871224
                  i32.load
                  local.tee 3
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load
                  local.get 4
                  i32.const 12
                  i32.add
                  i32.eq
                  if (result i32)  ;; label = @8
                    local.get 0
                    i32.load offset=4
                  else
                    i32.const 0
                  end
                  local.tee 5
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 3
                  global.set 1
                end
                global.get 1
                local.set 0
                local.get 5
                i32.const 1
                i32.eq
                br_if 0 (;@6;)
              end
              br 1 (;@4;)
            end
            local.get 0
            local.get 3
            call $via_image_encode_to_bytes_484
            unreachable
          end
          local.get 4
          i32.const 16
          i32.add
          global.set 0
          local.get 2
          br_if 0 (;@3;)
          block (result i32)  ;; label = @4
            global.get 0
            i32.const 560
            i32.sub
            local.tee 4
            global.set 0
            local.get 11
            i32.load
            local.set 0
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const 1793
            local.get 0
            i32.const 1735
            i32.const 156
            call $host_b
            local.set 2
            i32.const 1871220
            i32.load
            local.set 0
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const -1
            local.set 5
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1871224
                i32.load
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                i32.load
                local.get 4
                i32.const 556
                i32.add
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 0
                  i32.load offset=4
                else
                  i32.const 0
                end
                local.tee 5
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                global.set 1
              end
              global.get 1
              local.set 0
              local.get 5
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.store offset=4
                local.get 2
                local.get 4
                i32.const 556
                i32.add
                i32.store
                i32.const 0
                local.set 0
              end
              block (result i32)  ;; label = @6
                loop  ;; label = @7
                  i32.const 0
                  local.get 0
                  br_if 1 (;@6;)
                  drop
                  local.get 11
                  i32.load
                  local.set 0
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const 4888
                  local.get 0
                  i32.const 3
                  i32.const 811832
                  i32.const 4
                  call $host_e
                  i32.const 1871220
                  i32.load
                  local.set 0
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const -1
                  local.set 5
                  block  ;; label = @8
                    local.get 0
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871224
                    i32.load
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load
                    local.get 4
                    i32.const 556
                    i32.add
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 0
                      i32.load offset=4
                    else
                      i32.const 0
                    end
                    local.tee 5
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 3
                    global.set 1
                  end
                  global.get 1
                  local.set 0
                  local.get 5
                  i32.const 1
                  i32.eq
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 13
                    i32.load offset=12
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    local.get 4
                    i64.const 0
                    i64.store offset=532 align=4
                    i32.const 4889
                    local.get 0
                    local.get 4
                    i32.const 532
                    i32.add
                    call $host_f
                    local.set 2
                    i32.const 1871220
                    i32.load
                    local.set 0
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const -1
                    local.set 5
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871224
                      i32.load
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load
                      local.get 4
                      i32.const 556
                      i32.add
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 0
                        i32.load offset=4
                      else
                        i32.const 0
                      end
                      local.tee 5
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 3
                      global.set 1
                    end
                    global.get 1
                    local.set 0
                    local.get 5
                    i32.const 1
                    i32.eq
                    br_if 1 (;@7;)
                    block  ;; label = @9
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const 4890
                      local.get 4
                      i32.const 528
                      i32.add
                      local.get 4
                      i32.const 532
                      i32.add
                      call $host_d
                      i32.const 1871220
                      i32.load
                      local.set 0
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const -1
                      local.set 5
                      block  ;; label = @10
                        local.get 0
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1871224
                        i32.load
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load
                        local.get 4
                        i32.const 556
                        i32.add
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 0
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        local.tee 5
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 3
                        global.set 1
                      end
                      global.get 1
                      local.set 0
                      local.get 5
                      i32.const 1
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 4
                      i32.const 0
                      i32.store8 offset=512
                      local.get 4
                      i32.const 1229737059
                      i32.store offset=508
                      local.get 4
                      local.get 4
                      i32.load offset=528
                      local.tee 0
                      i32.load offset=12
                      i32.store offset=516
                      local.get 4
                      local.get 0
                      i32.load offset=16
                      i32.store offset=520
                      local.get 4
                      i32.const 1
                      i32.store8 offset=524
                      local.get 11
                      i32.load
                      local.set 2
                      local.get 11
                      i32.load offset=4
                      local.set 0
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const 4891
                      local.get 2
                      local.get 0
                      local.get 4
                      i32.const 508
                      i32.add
                      i32.const 1
                      call $host_e
                      i32.const 1871220
                      i32.load
                      local.set 0
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const -1
                      local.set 5
                      block  ;; label = @10
                        local.get 0
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1871224
                        i32.load
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load
                        local.get 4
                        i32.const 556
                        i32.add
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 0
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        local.tee 5
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 3
                        global.set 1
                      end
                      global.get 1
                      local.set 0
                      local.get 5
                      i32.const 1
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 4
                      i32.load offset=528
                      local.tee 0
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const -1
                      local.set 5
                      local.get 0
                      i32.const -1
                      i32.atomic.rmw.add
                      i32.const 1
                      i32.ne
                      br_if 0 (;@9;)
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const 4886
                      local.get 0
                      call $host_a
                      local.set 2
                      i32.const 1871220
                      i32.load
                      local.set 0
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      block  ;; label = @10
                        local.get 0
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1871224
                        i32.load
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load
                        local.get 4
                        i32.const 556
                        i32.add
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 0
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        local.tee 5
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 3
                        global.set 1
                      end
                      global.get 1
                      local.set 0
                      local.get 5
                      i32.const 1
                      i32.eq
                      br_if 2 (;@7;)
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const 4887
                      local.get 2
                      call $host_c
                      i32.const 1871220
                      i32.load
                      local.set 0
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const -1
                      local.set 5
                      block  ;; label = @10
                        local.get 0
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1871224
                        i32.load
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load
                        local.get 4
                        i32.const 556
                        i32.add
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 0
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        local.tee 5
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 3
                        global.set 1
                      end
                      global.get 1
                      local.set 0
                      local.get 5
                      i32.const 1
                      i32.eq
                      br_if 2 (;@7;)
                    end
                    local.get 4
                    i64.const 0
                    i64.store offset=496
                    local.get 4
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=480 align=8
                    local.get 4
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    v128.store offset=464 align=8
                    local.get 13
                    i32.load offset=12
                    local.set 0
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const 4892
                    local.get 0
                    local.get 4
                    i32.const 464
                    i32.add
                    call $host_f
                    i32.const 1871220
                    i32.load
                    local.set 0
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const -1
                    local.set 5
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871224
                      i32.load
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load
                      local.get 4
                      i32.const 556
                      i32.add
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 0
                        i32.load offset=4
                      else
                        i32.const 0
                      end
                      local.tee 5
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 3
                      global.set 1
                    end
                    global.get 1
                    local.set 0
                    local.get 5
                    i32.const 1
                    i32.eq
                    br_if 1 (;@7;)
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const 4893
                    local.get 4
                    i32.const 460
                    i32.add
                    local.get 4
                    i32.const 464
                    i32.add
                    call $host_d
                    i32.const 1871220
                    i32.load
                    local.set 0
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const -1
                    local.set 5
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871224
                      i32.load
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load
                      local.get 4
                      i32.const 556
                      i32.add
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 0
                        i32.load offset=4
                      else
                        i32.const 0
                      end
                      local.tee 5
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 3
                      global.set 1
                    end
                    global.get 1
                    local.set 0
                    local.get 5
                    i32.const 1
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 0
                    i32.store8 offset=444
                    local.get 4
                    i32.const 1447249005
                    i32.store offset=440
                    local.get 4
                    local.get 4
                    i32.load offset=460
                    local.tee 0
                    i32.load offset=12
                    i32.store offset=448
                    local.get 4
                    local.get 0
                    i32.load offset=16
                    i32.store offset=452
                    local.get 4
                    i32.const 1
                    i32.store8 offset=456
                    local.get 11
                    i32.load
                    local.set 2
                    local.get 11
                    i32.load offset=4
                    local.set 0
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const 4891
                    local.get 2
                    local.get 0
                    local.get 4
                    i32.const 440
                    i32.add
                    i32.const 1
                    call $host_e
                    i32.const 1871220
                    i32.load
                    local.set 0
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const -1
                    local.set 5
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871224
                      i32.load
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load
                      local.get 4
                      i32.const 556
                      i32.add
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 0
                        i32.load offset=4
                      else
                        i32.const 0
                      end
                      local.tee 5
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 3
                      global.set 1
                    end
                    global.get 1
                    local.set 0
                    local.get 5
                    i32.const 1
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 4
                    i32.load offset=460
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const -1
                    local.set 5
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const 4886
                    local.get 0
                    call $host_a
                    local.set 2
                    i32.const 1871220
                    i32.load
                    local.set 0
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871224
                      i32.load
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load
                      local.get 4
                      i32.const 556
                      i32.add
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 0
                        i32.load offset=4
                      else
                        i32.const 0
                      end
                      local.tee 5
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 3
                      global.set 1
                    end
                    global.get 1
                    local.set 0
                    local.get 5
                    i32.const 1
                    i32.eq
                    br_if 1 (;@7;)
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const 4887
                    local.get 2
                    call $host_c
                    i32.const 1871220
                    i32.load
                    local.set 0
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const -1
                    local.set 5
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871224
                      i32.load
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load
                      local.get 4
                      i32.const 556
                      i32.add
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 0
                        i32.load offset=4
                      else
                        i32.const 0
                      end
                      local.tee 5
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 3
                      global.set 1
                    end
                    global.get 1
                    local.set 0
                    local.get 5
                    i32.const 1
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 13
                    i32.load offset=20
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 13
                    i32.load offset=16
                    if  ;; label = @9
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const 4894
                      local.get 4
                      i32.const 436
                      i32.add
                      call $host_c
                      i32.const 1871220
                      i32.load
                      local.set 0
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const -1
                      local.set 5
                      block  ;; label = @10
                        local.get 0
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1871224
                        i32.load
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load
                        local.get 4
                        i32.const 556
                        i32.add
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 0
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        local.tee 5
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 3
                        global.set 1
                      end
                      global.get 1
                      local.set 0
                      local.get 5
                      i32.const 1
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 4
                      local.get 13
                      i64.load align=4
                      i64.store offset=408
                      local.get 13
                      i32.load offset=8
                      local.tee 9
                      if  ;; label = @10
                        local.get 9
                        i32.const 1
                        i32.atomic.rmw.add offset=4
                        drop
                      end
                      local.get 4
                      local.get 9
                      i32.store offset=416
                      local.get 4
                      local.get 13
                      i32.load offset=20
                      i32.store offset=428
                      local.get 4
                      local.get 13
                      i64.load offset=12 align=4
                      i64.store offset=420 align=4
                      local.get 4
                      i64.const 0
                      i64.store offset=420 align=4
                      local.get 4
                      i32.const 308
                      i32.add
                      local.get 13
                      i32.load offset=20
                      local.tee 0
                      i32.const 96
                      memory.copy
                      local.get 0
                      i32.load offset=96
                      local.tee 6
                      if  ;; label = @10
                        local.get 6
                        i32.const 1
                        i32.atomic.rmw.add
                        drop
                      end
                      local.get 4
                      local.get 6
                      i32.store offset=404
                      local.get 13
                      i32.load offset=16
                      local.tee 2
                      i64.load align=4
                      local.set 19
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      local.get 4
                      local.get 19
                      i64.store offset=280
                      i32.const 4895
                      local.get 4
                      i32.const 288
                      i32.add
                      local.get 2
                      i32.const 8
                      i32.add
                      call $host_f
                      local.set 17
                      i32.const 1871220
                      i32.load
                      local.set 0
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const -1
                      local.set 8
                      block  ;; label = @10
                        local.get 0
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1871224
                        i32.load
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load
                        local.get 4
                        i32.const 556
                        i32.add
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 0
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        local.tee 8
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 3
                        global.set 1
                      end
                      global.get 1
                      local.set 0
                      local.get 8
                      i32.const 1
                      i32.eq
                      br_if 2 (;@7;)
                      local.get 2
                      i64.load offset=20 align=4
                      local.set 19
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      local.get 4
                      local.get 19
                      i64.store offset=300 align=4
                      i32.const 4896
                      local.get 4
                      i32.const 84
                      i32.add
                      local.get 17
                      call $host_d
                      i32.const 1871220
                      i32.load
                      local.set 0
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const -1
                      local.set 12
                      block  ;; label = @10
                        local.get 0
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1871224
                        i32.load
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load
                        local.get 4
                        i32.const 556
                        i32.add
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 0
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        local.tee 12
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 3
                        global.set 1
                      end
                      global.get 1
                      local.set 0
                      local.get 12
                      i32.const 1
                      i32.eq
                      br_if 2 (;@7;)
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 4
                          i32.load8_u offset=276
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 4
                          i32.load offset=140
                          i32.const 2
                          i32.lt_u
                          br_if 0 (;@11;)
                          local.get 13
                          i32.load offset=20
                          i32.load offset=96
                          local.tee 0
                          if  ;; label = @12
                            local.get 0
                            i32.const 1
                            i32.atomic.rmw.add
                            drop
                          end
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          local.get 4
                          local.get 0
                          i32.store offset=80
                          i32.const 4897
                          local.get 4
                          i32.const 280
                          i32.add
                          local.get 4
                          i32.const 80
                          i32.add
                          call $host_d
                          i32.const 1871220
                          i32.load
                          local.set 0
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          i32.const -1
                          local.set 5
                          block  ;; label = @12
                            local.get 0
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 1871224
                            i32.load
                            local.tee 3
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load
                            local.get 4
                            i32.const 556
                            i32.add
                            i32.eq
                            if (result i32)  ;; label = @13
                              local.get 0
                              i32.load offset=4
                            else
                              i32.const 0
                            end
                            local.tee 5
                            i32.eqz
                            br_if 7 (;@5;)
                            local.get 3
                            global.set 1
                          end
                          global.get 1
                          local.set 0
                          local.get 5
                          i32.const 1
                          i32.eq
                          br_if 4 (;@7;)
                          local.get 4
                          i32.load offset=80
                          local.tee 0
                          i32.eqz
                          br_if 1 (;@10;)
                          i32.const -1
                          local.set 5
                          local.get 0
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 1 (;@10;)
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          i32.const 4880
                          local.get 0
                          i32.const 144
                          call $host_d
                          i32.const 1871220
                          i32.load
                          local.set 0
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          block  ;; label = @12
                            local.get 0
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 1871224
                            i32.load
                            local.tee 3
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load
                            local.get 4
                            i32.const 556
                            i32.add
                            i32.eq
                            if (result i32)  ;; label = @13
                              local.get 0
                              i32.load offset=4
                            else
                              i32.const 0
                            end
                            local.tee 5
                            i32.eqz
                            br_if 7 (;@5;)
                            local.get 3
                            global.set 1
                          end
                          global.get 1
                          local.set 0
                          local.get 5
                          i32.const 1
                          i32.eq
                          br_if 4 (;@7;)
                          br 1 (;@10;)
                        end
                        local.get 4
                        i32.const 0
                        i32.store offset=404
                        block  ;; label = @11
                          local.get 6
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const -1
                          local.set 12
                          local.get 6
                          i32.const -1
                          i32.atomic.rmw.add
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          i32.const 4880
                          local.get 6
                          i32.const 144
                          call $host_d
                          i32.const 1871220
                          i32.load
                          local.set 0
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          block  ;; label = @12
                            local.get 0
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 1871224
                            i32.load
                            local.tee 3
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load
                            local.get 4
                            i32.const 556
                            i32.add
                            i32.eq
                            if (result i32)  ;; label = @13
                              local.get 0
                              i32.load offset=4
                            else
                              i32.const 0
                            end
                            local.tee 12
                            i32.eqz
                            br_if 7 (;@5;)
                            local.get 3
                            global.set 1
                          end
                          global.get 1
                          local.set 0
                          local.get 12
                          i32.const 1
                          i32.eq
                          br_if 4 (;@7;)
                        end
                        local.get 4
                        local.get 4
                        i32.const 308
                        i32.add
                        i32.store offset=428
                      end
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      local.get 4
                      i32.const 0
                      i32.store offset=552
                      local.get 4
                      i64.const 0
                      i64.store offset=544 align=4
                      local.get 4
                      i32.const 908872
                      i32.store offset=540
                      i32.const 4898
                      local.get 4
                      i32.const 540
                      i32.add
                      local.get 4
                      i32.const 280
                      i32.add
                      local.get 4
                      i32.const 408
                      i32.add
                      call $host_b
                      local.set 6
                      i32.const 1871220
                      i32.load
                      local.set 0
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const -1
                      local.set 5
                      block  ;; label = @10
                        local.get 0
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1871224
                        i32.load
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load
                        local.get 4
                        i32.const 556
                        i32.add
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 0
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        local.tee 5
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 3
                        global.set 1
                      end
                      global.get 1
                      local.set 0
                      local.get 5
                      i32.const 1
                      i32.eq
                      br_if 2 (;@7;)
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 6
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          i32.const 4899
                          local.get 6
                          local.get 4
                          i32.load offset=304
                          call $host_f
                          i32.const 1871220
                          i32.load
                          local.set 0
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          i32.const -1
                          local.set 5
                          block  ;; label = @12
                            local.get 0
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 1871224
                            i32.load
                            local.tee 3
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load
                            local.get 4
                            i32.const 556
                            i32.add
                            i32.eq
                            if (result i32)  ;; label = @13
                              local.get 0
                              i32.load offset=4
                            else
                              i32.const 0
                            end
                            local.tee 5
                            i32.eqz
                            br_if 7 (;@5;)
                            local.get 3
                            global.set 1
                          end
                          global.get 1
                          local.set 0
                          local.get 5
                          i32.const 1
                          i32.eq
                          br_if 4 (;@7;)
                          local.get 6
                          i32.load
                          i32.load offset=4
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          local.get 6
                          call $host_c
                          i32.const 1871220
                          i32.load
                          local.set 0
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          i32.const -1
                          local.set 5
                          block  ;; label = @12
                            local.get 0
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 1871224
                            i32.load
                            local.tee 3
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load
                            local.get 4
                            i32.const 556
                            i32.add
                            i32.eq
                            if (result i32)  ;; label = @13
                              local.get 0
                              i32.load offset=4
                            else
                              i32.const 0
                            end
                            local.tee 5
                            i32.eqz
                            br_if 7 (;@5;)
                            local.get 3
                            global.set 1
                          end
                          global.get 1
                          local.set 0
                          local.get 5
                          i32.const 1
                          i32.eq
                          br_if 4 (;@7;)
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          i32.const 4900
                          local.get 4
                          i32.const 76
                          i32.add
                          local.get 4
                          i32.const 540
                          i32.add
                          call $host_d
                          i32.const 1871220
                          i32.load
                          local.set 0
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          i32.const -1
                          local.set 5
                          block  ;; label = @12
                            local.get 0
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 1871224
                            i32.load
                            local.tee 3
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load
                            local.get 4
                            i32.const 556
                            i32.add
                            i32.eq
                            if (result i32)  ;; label = @13
                              local.get 0
                              i32.load offset=4
                            else
                              i32.const 0
                            end
                            local.tee 5
                            i32.eqz
                            br_if 7 (;@5;)
                            local.get 3
                            global.set 1
                          end
                          global.get 1
                          local.set 0
                          local.get 5
                          i32.const 1
                          i32.eq
                          br_if 4 (;@7;)
                          br 1 (;@10;)
                        end
                        local.get 4
                        i32.const 0
                        i32.store offset=76
                      end
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const 47
                      local.get 4
                      i32.const 540
                      i32.add
                      call $host_a
                      drop
                      i32.const 1871220
                      i32.load
                      local.set 0
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const -1
                      local.set 5
                      block  ;; label = @10
                        local.get 0
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1871224
                        i32.load
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load
                        local.get 4
                        i32.const 556
                        i32.add
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 0
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        local.tee 5
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 3
                        global.set 1
                      end
                      global.get 1
                      local.set 0
                      local.get 5
                      i32.const 1
                      i32.eq
                      br_if 2 (;@7;)
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=76
                        local.tee 6
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 4
                        i32.const 0
                        i32.store8 offset=60
                        local.get 4
                        i32.const 1346465127
                        i32.store offset=56
                        local.get 4
                        local.get 4
                        i32.load offset=436
                        local.tee 0
                        i32.load offset=12
                        i32.store offset=64
                        local.get 4
                        local.get 0
                        i32.load offset=16
                        i32.store offset=68
                        local.get 4
                        i32.const 1
                        i32.store8 offset=72
                        local.get 11
                        i32.load
                        local.set 2
                        local.get 11
                        i32.load offset=4
                        local.set 0
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const 4891
                        local.get 2
                        local.get 0
                        local.get 4
                        i32.const 56
                        i32.add
                        i32.const 1
                        call $host_e
                        i32.const 1871220
                        i32.load
                        local.set 0
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const -1
                        local.set 5
                        block  ;; label = @11
                          local.get 0
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1871224
                          i32.load
                          local.tee 3
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load
                          local.get 4
                          i32.const 556
                          i32.add
                          i32.eq
                          if (result i32)  ;; label = @12
                            local.get 0
                            i32.load offset=4
                          else
                            i32.const 0
                          end
                          local.tee 5
                          i32.eqz
                          br_if 6 (;@5;)
                          local.get 3
                          global.set 1
                        end
                        global.get 1
                        local.set 0
                        local.get 5
                        i32.const 1
                        i32.eq
                        br_if 3 (;@7;)
                        local.get 4
                        i32.const 0
                        i32.store8 offset=40
                        local.get 4
                        i32.const 1413571687
                        i32.store offset=36
                        local.get 4
                        local.get 4
                        i32.load offset=76
                        local.tee 0
                        i32.load offset=12
                        i32.store offset=44
                        local.get 4
                        local.get 0
                        i32.load offset=16
                        i32.store offset=48
                        local.get 4
                        i32.const 1
                        i32.store8 offset=52
                        local.get 11
                        i32.load
                        local.set 2
                        local.get 11
                        i32.load offset=4
                        local.set 0
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const 4891
                        local.get 2
                        local.get 0
                        local.get 4
                        i32.const 36
                        i32.add
                        i32.const 1
                        call $host_e
                        i32.const 1871220
                        i32.load
                        local.set 0
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const -1
                        local.set 5
                        block  ;; label = @11
                          local.get 0
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1871224
                          i32.load
                          local.tee 3
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load
                          local.get 4
                          i32.const 556
                          i32.add
                          i32.eq
                          if (result i32)  ;; label = @12
                            local.get 0
                            i32.load offset=4
                          else
                            i32.const 0
                          end
                          local.tee 5
                          i32.eqz
                          br_if 6 (;@5;)
                          local.get 3
                          global.set 1
                        end
                        global.get 1
                        local.set 0
                        local.get 5
                        i32.const 1
                        i32.eq
                        br_if 3 (;@7;)
                        local.get 4
                        i32.load offset=76
                        local.tee 0
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const -1
                        local.set 5
                        local.get 0
                        i32.const -1
                        i32.atomic.rmw.add
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const 4886
                        local.get 0
                        call $host_a
                        local.set 2
                        i32.const 1871220
                        i32.load
                        local.set 0
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        block  ;; label = @11
                          local.get 0
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1871224
                          i32.load
                          local.tee 3
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load
                          local.get 4
                          i32.const 556
                          i32.add
                          i32.eq
                          if (result i32)  ;; label = @12
                            local.get 0
                            i32.load offset=4
                          else
                            i32.const 0
                          end
                          local.tee 5
                          i32.eqz
                          br_if 6 (;@5;)
                          local.get 3
                          global.set 1
                        end
                        global.get 1
                        local.set 0
                        local.get 5
                        i32.const 1
                        i32.eq
                        br_if 3 (;@7;)
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const 4887
                        local.get 2
                        call $host_c
                        i32.const 1871220
                        i32.load
                        local.set 0
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const -1
                        local.set 5
                        block  ;; label = @11
                          local.get 0
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1871224
                          i32.load
                          local.tee 3
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load
                          local.get 4
                          i32.const 556
                          i32.add
                          i32.eq
                          if (result i32)  ;; label = @12
                            local.get 0
                            i32.load offset=4
                          else
                            i32.const 0
                          end
                          local.tee 5
                          i32.eqz
                          br_if 6 (;@5;)
                          local.get 3
                          global.set 1
                        end
                        global.get 1
                        local.set 0
                        local.get 5
                        i32.const 1
                        i32.eq
                        br_if 3 (;@7;)
                      end
                      block  ;; label = @10
                        local.get 4
                        i32.load8_u offset=276
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const 4901
                        local.get 4
                        i32.const 132
                        i32.add
                        call $host_a
                        drop
                        i32.const 1871220
                        i32.load
                        local.set 0
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const -1
                        local.set 5
                        block  ;; label = @11
                          local.get 0
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1871224
                          i32.load
                          local.tee 3
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load
                          local.get 4
                          i32.const 556
                          i32.add
                          i32.eq
                          if (result i32)  ;; label = @12
                            local.get 0
                            i32.load offset=4
                          else
                            i32.const 0
                          end
                          local.tee 5
                          i32.eqz
                          br_if 6 (;@5;)
                          local.get 3
                          global.set 1
                        end
                        global.get 1
                        local.set 0
                        local.get 5
                        i32.const 1
                        i32.eq
                        br_if 3 (;@7;)
                        local.get 4
                        i32.load8_u offset=128
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          i32.const 4902
                          local.get 4
                          i32.const 108
                          i32.add
                          call $host_a
                          drop
                          i32.const 1871220
                          i32.load
                          local.set 0
                          i32.const 1871220
                          i32.const 0
                          i32.store
                          i32.const -1
                          local.set 5
                          block  ;; label = @12
                            local.get 0
                            i32.eqz
                            br_if 0 (;@12;)
                            i32.const 1871224
                            i32.load
                            local.tee 3
                            i32.eqz
                            br_if 0 (;@12;)
                            local.get 0
                            i32.load
                            local.get 4
                            i32.const 556
                            i32.add
                            i32.eq
                            if (result i32)  ;; label = @13
                              local.get 0
                              i32.load offset=4
                            else
                              i32.const 0
                            end
                            local.tee 5
                            i32.eqz
                            br_if 7 (;@5;)
                            local.get 3
                            global.set 1
                          end
                          global.get 1
                          local.set 0
                          local.get 5
                          i32.const 1
                          i32.eq
                          br_if 4 (;@7;)
                        end
                        local.get 4
                        i32.load8_u offset=104
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const 4902
                        local.get 4
                        i32.const 84
                        i32.add
                        call $host_a
                        drop
                        i32.const 1871220
                        i32.load
                        local.set 0
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const -1
                        local.set 5
                        block  ;; label = @11
                          local.get 0
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1871224
                          i32.load
                          local.tee 3
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load
                          local.get 4
                          i32.const 556
                          i32.add
                          i32.eq
                          if (result i32)  ;; label = @12
                            local.get 0
                            i32.load offset=4
                          else
                            i32.const 0
                          end
                          local.tee 5
                          i32.eqz
                          br_if 6 (;@5;)
                          local.get 3
                          global.set 1
                        end
                        global.get 1
                        local.set 0
                        local.get 5
                        i32.const 1
                        i32.eq
                        br_if 3 (;@7;)
                      end
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const 4902
                      local.get 17
                      call $host_a
                      drop
                      i32.const 1871220
                      i32.load
                      local.set 0
                      i32.const 1871220
                      i32.const 0
                      i32.store
                      i32.const -1
                      local.set 5
                      block  ;; label = @10
                        local.get 0
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const 1871224
                        i32.load
                        local.tee 3
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 0
                        i32.load
                        local.get 4
                        i32.const 556
                        i32.add
                        i32.eq
                        if (result i32)  ;; label = @11
                          local.get 0
                          i32.load offset=4
                        else
                          i32.const 0
                        end
                        local.tee 5
                        i32.eqz
                        br_if 5 (;@5;)
                        local.get 3
                        global.set 1
                      end
                      global.get 1
                      local.set 0
                      local.get 5
                      i32.const 1
                      i32.eq
                      br_if 2 (;@7;)
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=404
                        local.tee 0
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const -1
                        local.set 5
                        local.get 0
                        i32.const -1
                        i32.atomic.rmw.add
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const 4880
                        local.get 0
                        i32.const 144
                        call $host_d
                        i32.const 1871220
                        i32.load
                        local.set 0
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        block  ;; label = @11
                          local.get 0
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1871224
                          i32.load
                          local.tee 3
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load
                          local.get 4
                          i32.const 556
                          i32.add
                          i32.eq
                          if (result i32)  ;; label = @12
                            local.get 0
                            i32.load offset=4
                          else
                            i32.const 0
                          end
                          local.tee 5
                          i32.eqz
                          br_if 6 (;@5;)
                          local.get 3
                          global.set 1
                        end
                        global.get 1
                        local.set 0
                        local.get 5
                        i32.const 1
                        i32.eq
                        br_if 3 (;@7;)
                      end
                      block  ;; label = @10
                        local.get 9
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const -1
                        local.set 5
                        local.get 9
                        i32.const -1
                        i32.atomic.rmw.add offset=4
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 9
                        i32.load
                        i32.load offset=8
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        local.get 9
                        call $host_c
                        i32.const 1871220
                        i32.load
                        local.set 0
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        block  ;; label = @11
                          local.get 0
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1871224
                          i32.load
                          local.tee 3
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load
                          local.get 4
                          i32.const 556
                          i32.add
                          i32.eq
                          if (result i32)  ;; label = @12
                            local.get 0
                            i32.load offset=4
                          else
                            i32.const 0
                          end
                          local.tee 5
                          i32.eqz
                          br_if 6 (;@5;)
                          local.get 3
                          global.set 1
                        end
                        global.get 1
                        local.set 0
                        local.get 5
                        i32.const 1
                        i32.eq
                        br_if 3 (;@7;)
                      end
                      block  ;; label = @10
                        local.get 4
                        i32.load offset=436
                        local.tee 0
                        i32.eqz
                        br_if 0 (;@10;)
                        i32.const -1
                        local.set 5
                        local.get 0
                        i32.const -1
                        i32.atomic.rmw.add
                        i32.const 1
                        i32.ne
                        br_if 0 (;@10;)
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const 4886
                        local.get 0
                        call $host_a
                        local.set 2
                        i32.const 1871220
                        i32.load
                        local.set 0
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        block  ;; label = @11
                          local.get 0
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1871224
                          i32.load
                          local.tee 3
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load
                          local.get 4
                          i32.const 556
                          i32.add
                          i32.eq
                          if (result i32)  ;; label = @12
                            local.get 0
                            i32.load offset=4
                          else
                            i32.const 0
                          end
                          local.tee 5
                          i32.eqz
                          br_if 6 (;@5;)
                          local.get 3
                          global.set 1
                        end
                        global.get 1
                        local.set 0
                        local.get 5
                        i32.const 1
                        i32.eq
                        br_if 3 (;@7;)
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const 4887
                        local.get 2
                        call $host_c
                        i32.const 1871220
                        i32.load
                        local.set 0
                        i32.const 1871220
                        i32.const 0
                        i32.store
                        i32.const -1
                        local.set 5
                        block  ;; label = @11
                          local.get 0
                          i32.eqz
                          br_if 0 (;@11;)
                          i32.const 1871224
                          i32.load
                          local.tee 3
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 0
                          i32.load
                          local.get 4
                          i32.const 556
                          i32.add
                          i32.eq
                          if (result i32)  ;; label = @12
                            local.get 0
                            i32.load offset=4
                          else
                            i32.const 0
                          end
                          local.tee 5
                          i32.eqz
                          br_if 6 (;@5;)
                          local.get 3
                          global.set 1
                        end
                        global.get 1
                        local.set 0
                        local.get 5
                        i32.const 1
                        i32.eq
                        br_if 3 (;@7;)
                      end
                      local.get 6
                      br_if 1 (;@8;)
                      i32.const 0
                      br 3 (;@6;)
                    end
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const 4903
                    local.get 4
                    i32.const 32
                    i32.add
                    local.get 0
                    call $host_d
                    i32.const 1871220
                    i32.load
                    local.set 0
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const -1
                    local.set 5
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871224
                      i32.load
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load
                      local.get 4
                      i32.const 556
                      i32.add
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 0
                        i32.load offset=4
                      else
                        i32.const 0
                      end
                      local.tee 5
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 3
                      global.set 1
                    end
                    global.get 1
                    local.set 0
                    local.get 5
                    i32.const 1
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 0
                    i32.store8 offset=16
                    local.get 4
                    i32.const 1346465127
                    i32.store offset=12
                    local.get 4
                    local.get 4
                    i32.load offset=32
                    local.tee 0
                    i32.load offset=12
                    i32.store offset=20
                    local.get 4
                    local.get 0
                    i32.load offset=16
                    i32.store offset=24
                    local.get 4
                    i32.const 1
                    i32.store8 offset=28
                    local.get 11
                    i32.load
                    local.set 2
                    local.get 11
                    i32.load offset=4
                    local.set 0
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const 4891
                    local.get 2
                    local.get 0
                    local.get 4
                    i32.const 12
                    i32.add
                    i32.const 1
                    call $host_e
                    i32.const 1871220
                    i32.load
                    local.set 0
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const -1
                    local.set 5
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871224
                      i32.load
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load
                      local.get 4
                      i32.const 556
                      i32.add
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 0
                        i32.load offset=4
                      else
                        i32.const 0
                      end
                      local.tee 5
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 3
                      global.set 1
                    end
                    global.get 1
                    local.set 0
                    local.get 5
                    i32.const 1
                    i32.eq
                    br_if 1 (;@7;)
                    local.get 4
                    i32.load offset=32
                    local.tee 0
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const -1
                    local.set 5
                    local.get 0
                    i32.const -1
                    i32.atomic.rmw.add
                    i32.const 1
                    i32.ne
                    br_if 0 (;@8;)
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const 4886
                    local.get 0
                    call $host_a
                    local.set 2
                    i32.const 1871220
                    i32.load
                    local.set 0
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871224
                      i32.load
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load
                      local.get 4
                      i32.const 556
                      i32.add
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 0
                        i32.load offset=4
                      else
                        i32.const 0
                      end
                      local.tee 5
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 3
                      global.set 1
                    end
                    global.get 1
                    local.set 0
                    local.get 5
                    i32.const 1
                    i32.eq
                    br_if 1 (;@7;)
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const 4887
                    local.get 2
                    call $host_c
                    i32.const 1871220
                    i32.load
                    local.set 0
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const -1
                    local.set 5
                    block  ;; label = @9
                      local.get 0
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871224
                      i32.load
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 0
                      i32.load
                      local.get 4
                      i32.const 556
                      i32.add
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 0
                        i32.load offset=4
                      else
                        i32.const 0
                      end
                      local.tee 5
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 3
                      global.set 1
                    end
                    global.get 1
                    local.set 0
                    local.get 5
                    i32.const 1
                    i32.eq
                    br_if 1 (;@7;)
                  end
                end
                i32.const 1
              end
              local.get 4
              i32.const 560
              i32.add
              global.set 0
              br 1 (;@4;)
            end
            local.get 0
            local.get 3
            call $via_image_encode_to_bytes_484
            unreachable
          end
          i32.eqz
          br_if 0 (;@3;)
          local.get 15
          i32.load8_u offset=200
          i32.eqz
          br_if 2 (;@1;)
          block (result i32)  ;; label = @4
            global.get 0
            i32.const 16
            i32.sub
            local.tee 12
            global.set 0
            local.get 11
            i32.load
            local.set 0
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const 1793
            local.get 0
            i32.const 1735
            i32.const 156
            call $host_b
            local.set 0
            i32.const 1871220
            i32.load
            local.set 2
            i32.const 1871220
            i32.const 0
            i32.store
            i32.const -1
            local.set 5
            block  ;; label = @5
              block  ;; label = @6
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1871224
                i32.load
                local.tee 3
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.load
                local.get 12
                i32.const 12
                i32.add
                i32.eq
                if (result i32)  ;; label = @7
                  local.get 2
                  i32.load offset=4
                else
                  i32.const 0
                end
                local.tee 5
                i32.eqz
                br_if 1 (;@5;)
                local.get 3
                global.set 1
              end
              global.get 1
              local.set 2
              local.get 5
              i32.const 1
              i32.ne
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.store offset=4
                local.get 0
                local.get 12
                i32.const 12
                i32.add
                i32.store
                i32.const 0
                local.set 2
              end
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 2
                  local.tee 0
                  br_if 0 (;@7;)
                  local.get 11
                  i32.load offset=4
                  local.set 6
                  local.get 11
                  i32.load
                  local.set 2
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const 4906
                  local.get 2
                  local.get 6
                  call $host_d
                  i32.const 1871220
                  i32.load
                  local.set 2
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const -1
                  local.set 5
                  block  ;; label = @8
                    local.get 2
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871224
                    i32.load
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load
                    local.get 12
                    i32.const 12
                    i32.add
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 2
                      i32.load offset=4
                    else
                      i32.const 0
                    end
                    local.tee 5
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 3
                    global.set 1
                  end
                  global.get 1
                  local.set 2
                  local.get 5
                  i32.const 1
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 16
                  i32.load offset=56
                  i32.const 6
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 16
                  i32.load offset=32
                  i32.const 1
                  i32.ne
                  if  ;; label = @8
                    local.get 16
                    i32.load offset=28
                    local.set 2
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const 4867
                    local.get 2
                    call $host_a
                    i32.const 1871220
                    i32.load
                    local.set 2
                    i32.const 1871220
                    i32.const 0
                    i32.store
                    i32.const -1
                    local.set 5
                    block  ;; label = @9
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      i32.const 1871224
                      i32.load
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load
                      local.get 12
                      i32.const 12
                      i32.add
                      i32.eq
                      if (result i32)  ;; label = @10
                        local.get 2
                        i32.load offset=4
                      else
                        i32.const 0
                      end
                      local.tee 5
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 3
                      global.set 1
                    end
                    global.get 1
                    local.set 2
                    local.get 5
                    i32.const 1
                    i32.eq
                    br_if 2 (;@6;)
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  local.get 11
                  i32.load
                  local.set 2
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const 1806
                  local.get 2
                  i32.const 0
                  i32.const 1
                  call $host_g
                  i32.const 1871220
                  i32.load
                  local.set 2
                  i32.const 1871220
                  i32.const 0
                  i32.store
                  i32.const -1
                  local.set 5
                  block  ;; label = @8
                    local.get 2
                    i32.eqz
                    br_if 0 (;@8;)
                    i32.const 1871224
                    i32.load
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    i32.load
                    local.get 12
                    i32.const 12
                    i32.add
                    i32.eq
                    if (result i32)  ;; label = @9
                      local.get 2
                      i32.load offset=4
                    else
                      i32.const 0
                    end
                    local.tee 5
                    i32.eqz
                    br_if 3 (;@5;)
                    local.get 3
                    global.set 1
                  end
                  global.get 1
                  local.set 2
                  local.get 5
                  i32.const 1
                  i32.eq
                  br_if 1 (;@6;)
                end
              end
              local.get 12
              i32.const 16
              i32.add
              global.set 0
              local.get 0
              i32.eqz
              br 1 (;@4;)
            end
            local.get 2
            local.get 3
            call $via_image_encode_to_bytes_484
            unreachable
          end
          i32.eqz
          br_if 0 (;@3;)
          global.get 0
          i32.const 192
          i32.sub
          local.tee 9
          global.set 0
          i32.const 216
          call $allocate_or_abort_207
          local.set 0
          local.get 9
          i32.const 0
          i32.store8 offset=20
          local.get 9
          i32.const 0
          i32.store8
          local.get 16
          i32.load8_u offset=20
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 16
            i32.load
            local.set 2
            local.get 16
            i32.const 0
            i32.store
            local.get 9
            local.get 2
            i32.store
            local.get 9
            local.get 16
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 9
            local.get 16
            i64.load offset=12 align=4
            i64.store offset=12 align=4
            local.get 9
            i32.const 1
            i32.store8 offset=20
          end
          local.get 9
          i32.const 0
          i32.store8 offset=44
          local.get 9
          i32.const 0
          i32.store8 offset=24
          local.get 9
          i32.const 24
          i32.add
          local.set 17
          local.get 16
          i32.load8_u offset=44
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 16
            i32.load offset=24
            local.set 2
            local.get 16
            i32.const 0
            i32.store offset=24
            local.get 17
            local.get 2
            i32.store
            local.get 17
            local.get 16
            i64.load offset=28 align=4
            i64.store offset=4 align=4
            local.get 16
            i64.load offset=36 align=4
            local.set 19
            local.get 9
            i32.const 1
            i32.store8 offset=44
            local.get 9
            local.get 19
            i64.store offset=36 align=4
          end
          local.get 9
          i32.const 48
          i32.add
          local.get 16
          i32.const 48
          i32.add
          call $via_image_encode_to_bytes_660
          local.get 9
          local.get 16
          i32.load offset=188
          i32.store offset=188
          local.get 15
          i32.load offset=204
          local.set 3
          local.get 15
          i32.const 0
          i32.store offset=204
          global.get 0
          i32.const 192
          i32.sub
          local.tee 2
          global.set 0
          local.get 2
          i32.const 0
          i32.store8 offset=20
          local.get 2
          i32.const 0
          i32.store8
          local.get 9
          i32.load8_u offset=20
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 9
            i32.load
            local.set 6
            local.get 9
            i32.const 0
            i32.store
            local.get 2
            local.get 6
            i32.store
            local.get 2
            local.get 9
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 2
            local.get 9
            i64.load offset=12 align=4
            i64.store offset=12 align=4
            local.get 2
            i32.const 1
            i32.store8 offset=20
          end
          local.get 2
          i32.const 0
          i32.store8 offset=44
          local.get 2
          i32.const 0
          i32.store8 offset=24
          local.get 2
          i32.const 24
          i32.add
          local.set 13
          local.get 9
          i32.load8_u offset=44
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 9
            i32.load offset=24
            local.set 6
            local.get 9
            i32.const 0
            i32.store offset=24
            local.get 13
            local.get 6
            i32.store
            local.get 13
            local.get 9
            i64.load offset=28 align=4
            i64.store offset=4 align=4
            local.get 9
            i64.load offset=36 align=4
            local.set 19
            local.get 2
            i32.const 1
            i32.store8 offset=44
            local.get 2
            local.get 19
            i64.store offset=36 align=4
          end
          local.get 2
          i32.const 48
          i32.add
          local.get 9
          i32.const 48
          i32.add
          call $via_image_encode_to_bytes_660
          local.get 2
          local.get 9
          i32.load offset=188
          i32.store offset=188
          local.get 2
          i32.load offset=188
          local.set 18
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 0
          local.get 1
          i32.store offset=4
          local.get 0
          i32.const 1827236
          i32.store
          i32.const 0
          local.set 1
          local.get 18
          if  ;; label = @4
            local.get 18
            i32.const 1
            call $fn_277
            local.set 1
          end
          local.get 0
          i32.const 0
          i32.store8 offset=36
          local.get 0
          i32.const 0
          i32.store8 offset=16
          local.get 0
          local.get 1
          i32.store offset=12
          local.get 0
          i32.const 1827180
          i32.store
          local.get 2
          i32.load8_u offset=20
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.load
            local.set 1
            local.get 2
            i32.const 0
            i32.store
            local.get 0
            local.get 1
            i32.store offset=16
            local.get 0
            local.get 2
            i64.load offset=4 align=4
            i64.store offset=20 align=4
            local.get 2
            i64.load offset=12 align=4
            local.set 19
            local.get 0
            i32.const 1
            i32.store8 offset=36
            local.get 0
            local.get 19
            i64.store offset=28 align=4
          end
          local.get 0
          i32.const 0
          i32.store8 offset=60
          local.get 0
          i32.const 0
          i32.store8 offset=40
          local.get 2
          i32.load8_u offset=44
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.load offset=24
            local.set 1
            local.get 2
            i32.const 0
            i32.store offset=24
            local.get 0
            local.get 1
            i32.store offset=40
            local.get 0
            local.get 2
            i64.load offset=28 align=4
            i64.store offset=44 align=4
            local.get 2
            i64.load offset=36 align=4
            local.set 19
            local.get 0
            i32.const 1
            i32.store8 offset=60
            local.get 0
            local.get 19
            i64.store offset=52 align=4
          end
          local.get 0
          i32.const -64
          i32.sub
          local.get 2
          i32.const 48
          i32.add
          call $via_image_encode_to_bytes_660
          drop
          local.get 2
          i32.load offset=188
          local.set 1
          local.get 0
          i32.const 0
          i32.store8 offset=208
          local.get 0
          local.get 1
          i32.store offset=204
          local.get 0
          local.set 18
          call $via_image_encode_to_bytes_466
          drop
          local.get 2
          i32.load8_u offset=44
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 13
            call $fn_211
            drop
          end
          local.get 2
          i32.load8_u offset=20
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            call $fn_211
            drop
          end
          local.get 18
          local.get 3
          i32.store offset=212
          local.get 18
          i32.const 1827208
          i32.store
          local.get 2
          i32.const 192
          i32.add
          global.set 0
          call $via_image_encode_to_bytes_466
          drop
          local.get 9
          i32.load8_u offset=44
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 17
            call $fn_211
            drop
          end
          local.get 9
          i32.load8_u offset=20
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 9
            call $fn_211
            drop
          end
          local.get 9
          i32.const 192
          i32.add
          global.set 0
          local.get 15
          i32.const 0
          i32.store offset=4
          local.get 15
          i32.load offset=4
          local.set 0
          local.get 15
          i32.const 0
          i32.store offset=4
          local.get 0
          if  ;; label = @4
            local.get 0
            call $via_image_encode_to_bytes_3078
            call $free
          end
        end
        block  ;; label = @3
          local.get 15
          i32.load8_u offset=200
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 15
          i32.const 56
          i32.add
          call $via_image_encode_to_bytes_466
          drop
          local.get 15
          i32.load8_u offset=52
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 15
            i32.const 32
            i32.add
            call $fn_211
            drop
          end
          local.get 15
          i32.load8_u offset=28
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 15
          i32.const 8
          i32.add
          call $fn_211
          drop
        end
        local.get 15
        i32.load offset=204
        local.set 0
        local.get 15
        i32.const 0
        i32.store offset=204
        local.get 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.const 4
        i32.add
        call $via_image_encode_to_bytes_3482
        local.get 0
        call $free
      end
      local.get 15
      i32.const 208
      i32.add
      global.set 0
      local.get 18
      return
    end
    call $fn_237
    unreachable)
  ;; Function 4565
  ;; Direct call path from pencil_image_encode_to_bytes
  ;; Initial table slot: 4896
  (func $via_image_encode_to_bytes_4565 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 1360
    i32.sub
    local.tee 5
    global.set 0
    local.get 1
    i32.load offset=8
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 1
                i32.load offset=4
                local.tee 3
                br_table 4 (;@2;) 1 (;@5;) 2 (;@4;) 3 (;@3;) 3 (;@3;) 2 (;@4;) 3 (;@3;) 3 (;@3;) 3 (;@3;) 2 (;@4;) 2 (;@4;) 2 (;@4;) 3 (;@3;) 3 (;@3;) 1 (;@5;) 3 (;@3;) 3 (;@3;) 2 (;@4;) 3 (;@3;) 4 (;@2;) 1 (;@5;) 1 (;@5;) 4 (;@2;) 1 (;@5;) 1 (;@5;) 4 (;@2;) 3 (;@3;) 3 (;@3;) 1 (;@5;) 2 (;@4;) 0 (;@6;)
              end
              unreachable
            end
            i32.const 1
            local.get 3
            i32.shl
            local.tee 4
            i32.const 527417340
            i32.and
            br_if 2 (;@2;)
            local.get 4
            i32.const 9437186
            i32.and
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.const 988
              i32.add
              local.tee 6
              local.get 1
              i32.load offset=12
              local.get 1
              i32.load offset=16
              i32.const 0
              i32.const 0
              i32.const 8
              i32.const 0
              i32.const 8
              call $via_image_encode_to_bytes_680
              local.get 5
              i32.const 1340
              i32.add
              local.tee 3
              local.get 1
              i32.load offset=12
              i32.const 1
              i32.const 14
              local.get 2
              call $via_image_encode_to_bytes_560
              local.get 1
              i64.load32_u offset=12
              local.set 8
              local.get 5
              i32.const 1320
              i32.add
              local.set 2
              local.get 1
              i32.load
              local.tee 4
              if  ;; label = @6
                local.get 4
                i32.const 1
                i32.atomic.rmw.add
                drop
              end
              local.get 2
              local.get 4
              i32.store
              local.get 2
              local.get 1
              i64.load offset=4 align=4
              i64.store offset=4 align=4
              local.get 2
              local.tee 7
              local.get 8
              i64.const 4294967296
              i64.or
              i64.store offset=12 align=4
              local.get 2
              i32.load
              local.set 4
              local.get 2
              i32.const 0
              i32.store
              local.get 5
              i32.const 1128
              i32.add
              local.tee 1
              local.get 4
              i32.store
              local.get 1
              local.get 2
              i64.load offset=4 align=4
              i64.store offset=4 align=4
              local.get 2
              i64.load offset=12 align=4
              local.set 8
              local.get 1
              i32.const 1
              i32.store8 offset=20
              local.get 1
              local.get 8
              i64.store offset=12 align=4
              local.get 1
              i32.const 24
              i32.add
              local.set 2
              local.get 3
              i32.load
              local.tee 4
              if  ;; label = @6
                local.get 4
                i32.const 1
                i32.atomic.rmw.add
                drop
              end
              local.get 2
              local.get 4
              i32.store
              local.get 2
              local.get 3
              i64.load offset=4 align=4
              i64.store offset=4 align=4
              local.get 5
              i64.load offset=1352 align=4
              local.set 8
              local.get 1
              i32.const 1
              i32.store8 offset=44
              local.get 1
              local.get 8
              i64.store offset=36 align=4
              local.get 1
              i32.const 48
              i32.add
              local.get 6
              call $via_image_encode_to_bytes_660
              local.set 4
              local.get 3
              i32.load offset=4
              local.tee 6
              i32.const 30
              i32.ge_u
              if  ;; label = @6
                unreachable
              end
              local.get 1
              local.get 5
              i64.load32_s offset=1352
              local.get 6
              i32.const 2
              i32.shl
              i32.const 129996
              i32.add
              i64.load32_s
              i64.mul
              local.tee 8
              i32.wrap_i64
              i32.const 0
              local.get 8
              i64.const 2147483648
              i64.lt_u
              select
              i32.store offset=188
              local.get 7
              call $fn_211
              drop
              local.get 3
              call $fn_211
              drop
              local.get 0
              i32.const 0
              i32.store8 offset=20
              local.get 0
              i32.const 0
              i32.store8
              local.get 1
              i32.load8_u offset=20
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.load
                local.set 3
                local.get 1
                i32.const 0
                i32.store
                local.get 0
                local.get 3
                i32.store
                local.get 0
                local.get 1
                i64.load offset=4 align=4
                i64.store offset=4 align=4
                local.get 0
                local.get 1
                i64.load offset=12 align=4
                i64.store offset=12 align=4
                local.get 0
                i32.const 1
                i32.store8 offset=20
              end
              local.get 0
              i32.const 0
              i32.store8 offset=44
              local.get 0
              i32.const 0
              i32.store8 offset=24
              local.get 1
              i32.load8_u offset=44
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 2
                i32.load
                local.set 3
                local.get 2
                i32.const 0
                i32.store
                local.get 0
                i32.const 24
                i32.add
                local.tee 6
                local.get 3
                i32.store
                local.get 6
                local.get 2
                i64.load offset=4 align=4
                i64.store offset=4 align=4
                local.get 1
                i64.load offset=36 align=4
                local.set 8
                local.get 0
                i32.const 1
                i32.store8 offset=44
                local.get 0
                local.get 8
                i64.store offset=36 align=4
              end
              local.get 0
              i32.const 48
              i32.add
              local.get 4
              call $via_image_encode_to_bytes_660
              drop
              local.get 1
              i32.load offset=188
              local.set 3
              local.get 0
              i32.const 1
              i32.store8 offset=192
              local.get 0
              local.get 3
              i32.store offset=188
              local.get 4
              call $via_image_encode_to_bytes_466
              drop
              local.get 1
              i32.load8_u offset=44
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 2
                call $fn_211
                drop
              end
              local.get 1
              i32.load8_u offset=20
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 1
                call $fn_211
                drop
              end
              local.get 5
              i32.const 988
              i32.add
              call $via_image_encode_to_bytes_466
              drop
              br 4 (;@1;)
            end
            local.get 3
            i32.const 1
            i32.ne
            br_if 2 (;@2;)
            local.get 5
            i32.const 848
            i32.add
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=16
            i32.const 1
            i32.const 1
            i32.const 8
            i32.const 0
            i32.const 8
            call $via_image_encode_to_bytes_680
            i32.const 0
            local.set 1
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 5
                        i32.load offset=856
                        br_table 0 (;@10;) 1 (;@9;) 1 (;@9;) 3 (;@7;) 2 (;@8;) 3 (;@7;) 4 (;@6;) 3 (;@7;) 4 (;@6;) 4 (;@6;) 3 (;@7;) 4 (;@6;) 4 (;@6;) 4 (;@6;) 5 (;@5;)
                      end
                      local.get 5
                      i32.load8_u offset=864
                      local.set 1
                      br 4 (;@5;)
                    end
                    local.get 5
                    i32.load8_u offset=864
                    i32.const 1
                    i32.shl
                    local.set 1
                    br 3 (;@5;)
                  end
                  local.get 5
                  i32.load8_u offset=864
                  local.set 1
                  br 2 (;@5;)
                end
                local.get 5
                i32.load8_u offset=864
                i32.const 3
                i32.mul
                local.set 1
                br 1 (;@5;)
              end
              local.get 5
              i32.load8_u offset=864
              i32.const 2
              i32.shl
              local.set 1
            end
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.load offset=848
                local.tee 3
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 3
                  i64.extend_i32_u
                  local.get 1
                  i32.const 248
                  i32.and
                  i32.const 3
                  i32.shr_u
                  i64.extend_i32_u
                  i64.mul
                  local.tee 8
                  i64.const 32
                  i64.shr_u
                  i64.eqz
                  br_if 1 (;@6;)
                end
                local.get 0
                i32.const 0
                i32.store8 offset=192
                local.get 0
                i32.const 0
                i32.store8
                br 1 (;@5;)
              end
              local.get 5
              i32.const 0
              i32.store8 offset=1172
              local.get 5
              i32.const 0
              i32.store8 offset=1152
              local.get 5
              i32.const 0
              i32.store8 offset=1148
              local.get 5
              i32.const 0
              i32.store8 offset=1128
              local.get 5
              i32.const 1176
              i32.add
              local.get 5
              i32.const 848
              i32.add
              call $via_image_encode_to_bytes_660
              local.set 3
              local.get 5
              local.get 8
              i64.store32 offset=1316
              local.get 0
              i32.const 0
              i32.store8 offset=20
              local.get 0
              i32.const 0
              i32.store8
              local.get 5
              i32.load8_u offset=1148
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 5
                i32.const 1128
                i32.add
                local.tee 1
                i32.load
                local.set 2
                local.get 1
                i32.const 0
                i32.store
                local.get 0
                local.get 2
                i32.store
                local.get 0
                local.get 1
                i64.load offset=4 align=4
                i64.store offset=4 align=4
                local.get 0
                local.get 5
                i64.load offset=1140 align=4
                i64.store offset=12 align=4
                local.get 0
                i32.const 1
                i32.store8 offset=20
              end
              local.get 5
              i32.const 1152
              i32.add
              local.set 1
              local.get 0
              i32.const 0
              i32.store8 offset=44
              local.get 0
              i32.const 0
              i32.store8 offset=24
              local.get 5
              i32.load8_u offset=1172
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 1
                i32.load
                local.set 2
                local.get 1
                i32.const 0
                i32.store
                local.get 0
                i32.const 24
                i32.add
                local.tee 4
                local.get 2
                i32.store
                local.get 4
                local.get 1
                i64.load offset=4 align=4
                i64.store offset=4 align=4
                local.get 5
                i64.load offset=1164 align=4
                local.set 8
                local.get 0
                i32.const 1
                i32.store8 offset=44
                local.get 0
                local.get 8
                i64.store offset=36 align=4
              end
              local.get 0
              i32.const 48
              i32.add
              local.get 3
              call $via_image_encode_to_bytes_660
              drop
              local.get 5
              i32.load offset=1316
              local.set 2
              local.get 0
              i32.const 1
              i32.store8 offset=192
              local.get 0
              local.get 2
              i32.store offset=188
              local.get 3
              call $via_image_encode_to_bytes_466
              drop
              local.get 5
              i32.load8_u offset=1172
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 1
                call $fn_211
                drop
              end
              local.get 5
              i32.load8_u offset=1148
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
              local.get 5
              i32.const 1128
              i32.add
              call $fn_211
              drop
            end
            local.get 5
            i32.const 848
            i32.add
            call $via_image_encode_to_bytes_466
            drop
            br 3 (;@1;)
          end
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 0
            i32.store8 offset=192
            local.get 0
            i32.const 0
            i32.store8
            br 3 (;@1;)
          end
          i32.const 1
          local.get 3
          i32.shl
          i32.const 133676928
          i32.and
          i32.eqz
          if  ;; label = @4
            local.get 5
            i32.const 708
            i32.add
            local.tee 6
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=16
            i32.const 6
            i32.const 1
            i32.const 8
            i32.const 0
            i32.const 8
            call $via_image_encode_to_bytes_680
            local.get 5
            i32.const 1340
            i32.add
            local.tee 3
            local.get 1
            i32.load offset=12
            i32.const 1
            i32.const 5
            i32.const 1
            call $via_image_encode_to_bytes_560
            local.get 1
            i64.load32_u offset=12
            local.set 8
            local.get 5
            i32.const 1320
            i32.add
            local.set 2
            local.get 1
            i32.load
            local.tee 4
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 2
            local.get 4
            i32.store
            local.get 2
            local.get 1
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 2
            local.tee 7
            local.get 8
            i64.const 4294967296
            i64.or
            i64.store offset=12 align=4
            local.get 2
            i32.load
            local.set 4
            local.get 2
            i32.const 0
            i32.store
            local.get 5
            i32.const 1128
            i32.add
            local.tee 1
            local.get 4
            i32.store
            local.get 1
            local.get 2
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 2
            i64.load offset=12 align=4
            local.set 8
            local.get 1
            i32.const 1
            i32.store8 offset=20
            local.get 1
            local.get 8
            i64.store offset=12 align=4
            local.get 1
            i32.const 24
            i32.add
            local.set 2
            local.get 3
            i32.load
            local.tee 4
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 2
            local.get 4
            i32.store
            local.get 2
            local.get 3
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 5
            i64.load offset=1352 align=4
            local.set 8
            local.get 1
            i32.const 1
            i32.store8 offset=44
            local.get 1
            local.get 8
            i64.store offset=36 align=4
            local.get 1
            i32.const 48
            i32.add
            local.get 6
            call $via_image_encode_to_bytes_660
            local.set 4
            local.get 3
            i32.load offset=4
            local.tee 6
            i32.const 30
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 1
            local.get 5
            i64.load32_s offset=1352
            local.get 6
            i32.const 2
            i32.shl
            i32.const 129996
            i32.add
            i64.load32_s
            i64.mul
            local.tee 8
            i32.wrap_i64
            i32.const 0
            local.get 8
            i64.const 2147483648
            i64.lt_u
            select
            i32.store offset=188
            local.get 7
            call $fn_211
            drop
            local.get 3
            call $fn_211
            drop
            local.get 0
            i32.const 0
            i32.store8 offset=20
            local.get 0
            i32.const 0
            i32.store8
            local.get 1
            i32.load8_u offset=20
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.load
              local.set 3
              local.get 1
              i32.const 0
              i32.store
              local.get 0
              local.get 3
              i32.store
              local.get 0
              local.get 1
              i64.load offset=4 align=4
              i64.store offset=4 align=4
              local.get 0
              local.get 1
              i64.load offset=12 align=4
              i64.store offset=12 align=4
              local.get 0
              i32.const 1
              i32.store8 offset=20
            end
            local.get 0
            i32.const 0
            i32.store8 offset=44
            local.get 0
            i32.const 0
            i32.store8 offset=24
            local.get 1
            i32.load8_u offset=44
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.load
              local.set 3
              local.get 2
              i32.const 0
              i32.store
              local.get 0
              i32.const 24
              i32.add
              local.tee 6
              local.get 3
              i32.store
              local.get 6
              local.get 2
              i64.load offset=4 align=4
              i64.store offset=4 align=4
              local.get 1
              i64.load offset=36 align=4
              local.set 8
              local.get 0
              i32.const 1
              i32.store8 offset=44
              local.get 0
              local.get 8
              i64.store offset=36 align=4
            end
            local.get 0
            i32.const 48
            i32.add
            local.get 4
            call $via_image_encode_to_bytes_660
            drop
            local.get 1
            i32.load offset=188
            local.set 3
            local.get 0
            i32.const 1
            i32.store8 offset=192
            local.get 0
            local.get 3
            i32.store offset=188
            local.get 4
            call $via_image_encode_to_bytes_466
            drop
            local.get 1
            i32.load8_u offset=44
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              call $fn_211
              drop
            end
            local.get 1
            i32.load8_u offset=20
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              call $fn_211
              drop
            end
            local.get 5
            i32.const 708
            i32.add
            call $via_image_encode_to_bytes_466
            drop
            br 3 (;@1;)
          end
          local.get 5
          i32.const 568
          i32.add
          local.tee 6
          local.get 1
          i32.load offset=12
          local.get 1
          i32.load offset=16
          i32.const 6
          i32.const 1
          i32.const 16
          i32.const 0
          i32.const 16
          call $via_image_encode_to_bytes_680
          local.get 5
          i32.const 1340
          i32.add
          local.tee 3
          local.get 1
          i32.load offset=12
          i32.const 1
          i32.const 26
          i32.const 1
          call $via_image_encode_to_bytes_560
          local.get 1
          i64.load32_u offset=12
          local.set 8
          local.get 5
          i32.const 1320
          i32.add
          local.set 2
          local.get 1
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 2
          local.get 4
          i32.store
          local.get 2
          local.get 1
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 2
          local.tee 7
          local.get 8
          i64.const 4294967296
          i64.or
          i64.store offset=12 align=4
          local.get 2
          i32.load
          local.set 4
          local.get 2
          i32.const 0
          i32.store
          local.get 5
          i32.const 1128
          i32.add
          local.tee 1
          local.get 4
          i32.store
          local.get 1
          local.get 2
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 2
          i64.load offset=12 align=4
          local.set 8
          local.get 1
          i32.const 1
          i32.store8 offset=20
          local.get 1
          local.get 8
          i64.store offset=12 align=4
          local.get 1
          i32.const 24
          i32.add
          local.set 2
          local.get 3
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 2
          local.get 4
          i32.store
          local.get 2
          local.get 3
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 5
          i64.load offset=1352 align=4
          local.set 8
          local.get 1
          i32.const 1
          i32.store8 offset=44
          local.get 1
          local.get 8
          i64.store offset=36 align=4
          local.get 1
          i32.const 48
          i32.add
          local.get 6
          call $via_image_encode_to_bytes_660
          local.set 4
          local.get 3
          i32.load offset=4
          local.tee 6
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          local.get 1
          local.get 5
          i64.load32_s offset=1352
          local.get 6
          i32.const 2
          i32.shl
          i32.const 129996
          i32.add
          i64.load32_s
          i64.mul
          local.tee 8
          i32.wrap_i64
          i32.const 0
          local.get 8
          i64.const 2147483648
          i64.lt_u
          select
          i32.store offset=188
          local.get 7
          call $fn_211
          drop
          local.get 3
          call $fn_211
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=20
          local.get 0
          i32.const 0
          i32.store8
          local.get 1
          i32.load8_u offset=20
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.load
            local.set 3
            local.get 1
            i32.const 0
            i32.store
            local.get 0
            local.get 3
            i32.store
            local.get 0
            local.get 1
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 0
            local.get 1
            i64.load offset=12 align=4
            i64.store offset=12 align=4
            local.get 0
            i32.const 1
            i32.store8 offset=20
          end
          local.get 0
          i32.const 0
          i32.store8 offset=44
          local.get 0
          i32.const 0
          i32.store8 offset=24
          local.get 1
          i32.load8_u offset=44
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.load
            local.set 3
            local.get 2
            i32.const 0
            i32.store
            local.get 0
            i32.const 24
            i32.add
            local.tee 6
            local.get 3
            i32.store
            local.get 6
            local.get 2
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 1
            i64.load offset=36 align=4
            local.set 8
            local.get 0
            i32.const 1
            i32.store8 offset=44
            local.get 0
            local.get 8
            i64.store offset=36 align=4
          end
          local.get 0
          i32.const 48
          i32.add
          local.get 4
          call $via_image_encode_to_bytes_660
          drop
          local.get 1
          i32.load offset=188
          local.set 3
          local.get 0
          i32.const 1
          i32.store8 offset=192
          local.get 0
          local.get 3
          i32.store offset=188
          local.get 4
          call $via_image_encode_to_bytes_466
          drop
          local.get 1
          i32.load8_u offset=44
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            call $fn_211
            drop
          end
          local.get 1
          i32.load8_u offset=20
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            call $fn_211
            drop
          end
          local.get 5
          i32.const 568
          i32.add
          call $via_image_encode_to_bytes_466
          drop
          br 2 (;@1;)
        end
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store8 offset=192
          local.get 0
          i32.const 0
          i32.store8
          br 2 (;@1;)
        end
        i32.const 1
        local.get 3
        i32.shl
        i32.const 133676928
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 5
            i32.const 428
            i32.add
            local.tee 6
            local.get 1
            i32.load offset=12
            local.get 1
            i32.load offset=16
            i32.const 6
            i32.const 1
            i32.const 8
            i32.const 0
            i32.const 8
            call $via_image_encode_to_bytes_680
            local.get 5
            i32.const 1340
            i32.add
            local.tee 3
            local.get 1
            i32.load offset=12
            i32.const 1
            i32.const 5
            i32.const 1
            call $via_image_encode_to_bytes_560
            local.get 1
            i64.load32_u offset=12
            local.set 8
            local.get 5
            i32.const 1320
            i32.add
            local.set 2
            local.get 1
            i32.load
            local.tee 4
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 2
            local.get 4
            i32.store
            local.get 2
            local.get 1
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 2
            local.tee 7
            local.get 8
            i64.const 4294967296
            i64.or
            i64.store offset=12 align=4
            local.get 2
            i32.load
            local.set 4
            local.get 2
            i32.const 0
            i32.store
            local.get 5
            i32.const 1128
            i32.add
            local.tee 1
            local.get 4
            i32.store
            local.get 1
            local.get 2
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 2
            i64.load offset=12 align=4
            local.set 8
            local.get 1
            i32.const 1
            i32.store8 offset=20
            local.get 1
            local.get 8
            i64.store offset=12 align=4
            local.get 1
            i32.const 24
            i32.add
            local.set 2
            local.get 3
            i32.load
            local.tee 4
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.atomic.rmw.add
              drop
            end
            local.get 2
            local.get 4
            i32.store
            local.get 2
            local.get 3
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 5
            i64.load offset=1352 align=4
            local.set 8
            local.get 1
            i32.const 1
            i32.store8 offset=44
            local.get 1
            local.get 8
            i64.store offset=36 align=4
            local.get 1
            i32.const 48
            i32.add
            local.get 6
            call $via_image_encode_to_bytes_660
            local.set 4
            local.get 3
            i32.load offset=4
            local.tee 6
            i32.const 30
            i32.ge_u
            if  ;; label = @5
              unreachable
            end
            local.get 1
            local.get 5
            i64.load32_s offset=1352
            local.get 6
            i32.const 2
            i32.shl
            i32.const 129996
            i32.add
            i64.load32_s
            i64.mul
            local.tee 8
            i32.wrap_i64
            i32.const 0
            local.get 8
            i64.const 2147483648
            i64.lt_u
            select
            i32.store offset=188
            local.get 7
            call $fn_211
            drop
            local.get 3
            call $fn_211
            drop
            local.get 0
            i32.const 0
            i32.store8 offset=20
            local.get 0
            i32.const 0
            i32.store8
            local.get 1
            i32.load8_u offset=20
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              i32.load
              local.set 3
              local.get 1
              i32.const 0
              i32.store
              local.get 0
              local.get 3
              i32.store
              local.get 0
              local.get 1
              i64.load offset=4 align=4
              i64.store offset=4 align=4
              local.get 0
              local.get 1
              i64.load offset=12 align=4
              i64.store offset=12 align=4
              local.get 0
              i32.const 1
              i32.store8 offset=20
            end
            local.get 0
            i32.const 0
            i32.store8 offset=44
            local.get 0
            i32.const 0
            i32.store8 offset=24
            local.get 1
            i32.load8_u offset=44
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              i32.load
              local.set 3
              local.get 2
              i32.const 0
              i32.store
              local.get 0
              i32.const 24
              i32.add
              local.tee 6
              local.get 3
              i32.store
              local.get 6
              local.get 2
              i64.load offset=4 align=4
              i64.store offset=4 align=4
              local.get 1
              i64.load offset=36 align=4
              local.set 8
              local.get 0
              i32.const 1
              i32.store8 offset=44
              local.get 0
              local.get 8
              i64.store offset=36 align=4
            end
            local.get 0
            i32.const 48
            i32.add
            local.get 4
            call $via_image_encode_to_bytes_660
            drop
            local.get 1
            i32.load offset=188
            local.set 3
            local.get 0
            i32.const 1
            i32.store8 offset=192
            local.get 0
            local.get 3
            i32.store offset=188
            local.get 4
            call $via_image_encode_to_bytes_466
            drop
            local.get 1
            i32.load8_u offset=44
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 2
              call $fn_211
              drop
            end
            local.get 1
            i32.load8_u offset=20
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 1
              call $fn_211
              drop
            end
            local.get 5
            i32.const 428
            i32.add
            call $via_image_encode_to_bytes_466
            drop
            br 3 (;@1;)
          end
          local.get 5
          i32.const 288
          i32.add
          local.tee 6
          local.get 1
          i32.load offset=12
          local.get 1
          i32.load offset=16
          i32.const 6
          i32.const 1
          i32.const 8
          i32.const 0
          i32.const 8
          call $via_image_encode_to_bytes_680
          local.get 5
          i32.const 1340
          i32.add
          local.tee 3
          local.get 1
          i32.load offset=12
          i32.const 1
          i32.const 4
          i32.const 3
          call $via_image_encode_to_bytes_560
          local.get 1
          i64.load32_u offset=12
          local.set 8
          local.get 5
          i32.const 1320
          i32.add
          local.set 2
          local.get 1
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 2
          local.get 4
          i32.store
          local.get 2
          local.get 1
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 2
          local.tee 7
          local.get 8
          i64.const 4294967296
          i64.or
          i64.store offset=12 align=4
          local.get 2
          i32.load
          local.set 4
          local.get 2
          i32.const 0
          i32.store
          local.get 5
          i32.const 1128
          i32.add
          local.tee 1
          local.get 4
          i32.store
          local.get 1
          local.get 2
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 2
          i64.load offset=12 align=4
          local.set 8
          local.get 1
          i32.const 1
          i32.store8 offset=20
          local.get 1
          local.get 8
          i64.store offset=12 align=4
          local.get 1
          i32.const 24
          i32.add
          local.set 2
          local.get 3
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 2
          local.get 4
          i32.store
          local.get 2
          local.get 3
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 5
          i64.load offset=1352 align=4
          local.set 8
          local.get 1
          i32.const 1
          i32.store8 offset=44
          local.get 1
          local.get 8
          i64.store offset=36 align=4
          local.get 1
          i32.const 48
          i32.add
          local.get 6
          call $via_image_encode_to_bytes_660
          local.set 4
          local.get 3
          i32.load offset=4
          local.tee 6
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          local.get 1
          local.get 5
          i64.load32_s offset=1352
          local.get 6
          i32.const 2
          i32.shl
          i32.const 129996
          i32.add
          i64.load32_s
          i64.mul
          local.tee 8
          i32.wrap_i64
          i32.const 0
          local.get 8
          i64.const 2147483648
          i64.lt_u
          select
          i32.store offset=188
          local.get 7
          call $fn_211
          drop
          local.get 3
          call $fn_211
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=20
          local.get 0
          i32.const 0
          i32.store8
          local.get 1
          i32.load8_u offset=20
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.load
            local.set 3
            local.get 1
            i32.const 0
            i32.store
            local.get 0
            local.get 3
            i32.store
            local.get 0
            local.get 1
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 0
            local.get 1
            i64.load offset=12 align=4
            i64.store offset=12 align=4
            local.get 0
            i32.const 1
            i32.store8 offset=20
          end
          local.get 0
          i32.const 0
          i32.store8 offset=44
          local.get 0
          i32.const 0
          i32.store8 offset=24
          local.get 1
          i32.load8_u offset=44
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.load
            local.set 3
            local.get 2
            i32.const 0
            i32.store
            local.get 0
            i32.const 24
            i32.add
            local.tee 6
            local.get 3
            i32.store
            local.get 6
            local.get 2
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 1
            i64.load offset=36 align=4
            local.set 8
            local.get 0
            i32.const 1
            i32.store8 offset=44
            local.get 0
            local.get 8
            i64.store offset=36 align=4
          end
          local.get 0
          i32.const 48
          i32.add
          local.get 4
          call $via_image_encode_to_bytes_660
          drop
          local.get 1
          i32.load offset=188
          local.set 3
          local.get 0
          i32.const 1
          i32.store8 offset=192
          local.get 0
          local.get 3
          i32.store offset=188
          local.get 4
          call $via_image_encode_to_bytes_466
          drop
          local.get 1
          i32.load8_u offset=44
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            call $fn_211
            drop
          end
          local.get 1
          i32.load8_u offset=20
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            call $fn_211
            drop
          end
          local.get 5
          i32.const 288
          i32.add
          call $via_image_encode_to_bytes_466
          drop
          br 2 (;@1;)
        end
        local.get 2
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.const 148
          i32.add
          local.tee 6
          local.get 1
          i32.load offset=12
          local.get 1
          i32.load offset=16
          i32.const 6
          i32.const 1
          i32.const 16
          i32.const 0
          i32.const 16
          call $via_image_encode_to_bytes_680
          local.get 5
          i32.const 1340
          i32.add
          local.tee 3
          local.get 1
          i32.load offset=12
          i32.const 1
          i32.const 26
          i32.const 1
          call $via_image_encode_to_bytes_560
          local.get 1
          i64.load32_u offset=12
          local.set 8
          local.get 5
          i32.const 1320
          i32.add
          local.set 2
          local.get 1
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 2
          local.get 4
          i32.store
          local.get 2
          local.get 1
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 2
          local.tee 7
          local.get 8
          i64.const 4294967296
          i64.or
          i64.store offset=12 align=4
          local.get 2
          i32.load
          local.set 4
          local.get 2
          i32.const 0
          i32.store
          local.get 5
          i32.const 1128
          i32.add
          local.tee 1
          local.get 4
          i32.store
          local.get 1
          local.get 2
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 2
          i64.load offset=12 align=4
          local.set 8
          local.get 1
          i32.const 1
          i32.store8 offset=20
          local.get 1
          local.get 8
          i64.store offset=12 align=4
          local.get 1
          i32.const 24
          i32.add
          local.set 2
          local.get 3
          i32.load
          local.tee 4
          if  ;; label = @4
            local.get 4
            i32.const 1
            i32.atomic.rmw.add
            drop
          end
          local.get 2
          local.get 4
          i32.store
          local.get 2
          local.get 3
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 5
          i64.load offset=1352 align=4
          local.set 8
          local.get 1
          i32.const 1
          i32.store8 offset=44
          local.get 1
          local.get 8
          i64.store offset=36 align=4
          local.get 1
          i32.const 48
          i32.add
          local.get 6
          call $via_image_encode_to_bytes_660
          local.set 4
          local.get 3
          i32.load offset=4
          local.tee 6
          i32.const 30
          i32.ge_u
          if  ;; label = @4
            unreachable
          end
          local.get 1
          local.get 5
          i64.load32_s offset=1352
          local.get 6
          i32.const 2
          i32.shl
          i32.const 129996
          i32.add
          i64.load32_s
          i64.mul
          local.tee 8
          i32.wrap_i64
          i32.const 0
          local.get 8
          i64.const 2147483648
          i64.lt_u
          select
          i32.store offset=188
          local.get 7
          call $fn_211
          drop
          local.get 3
          call $fn_211
          drop
          local.get 0
          i32.const 0
          i32.store8 offset=20
          local.get 0
          i32.const 0
          i32.store8
          local.get 1
          i32.load8_u offset=20
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            i32.load
            local.set 3
            local.get 1
            i32.const 0
            i32.store
            local.get 0
            local.get 3
            i32.store
            local.get 0
            local.get 1
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 0
            local.get 1
            i64.load offset=12 align=4
            i64.store offset=12 align=4
            local.get 0
            i32.const 1
            i32.store8 offset=20
          end
          local.get 0
          i32.const 0
          i32.store8 offset=44
          local.get 0
          i32.const 0
          i32.store8 offset=24
          local.get 1
          i32.load8_u offset=44
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.load
            local.set 3
            local.get 2
            i32.const 0
            i32.store
            local.get 0
            i32.const 24
            i32.add
            local.tee 6
            local.get 3
            i32.store
            local.get 6
            local.get 2
            i64.load offset=4 align=4
            i64.store offset=4 align=4
            local.get 1
            i64.load offset=36 align=4
            local.set 8
            local.get 0
            i32.const 1
            i32.store8 offset=44
            local.get 0
            local.get 8
            i64.store offset=36 align=4
          end
          local.get 0
          i32.const 48
          i32.add
          local.get 4
          call $via_image_encode_to_bytes_660
          drop
          local.get 1
          i32.load offset=188
          local.set 3
          local.get 0
          i32.const 1
          i32.store8 offset=192
          local.get 0
          local.get 3
          i32.store offset=188
          local.get 4
          call $via_image_encode_to_bytes_466
          drop
          local.get 1
          i32.load8_u offset=44
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            call $fn_211
            drop
          end
          local.get 1
          i32.load8_u offset=20
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 1
            call $fn_211
            drop
          end
          local.get 5
          i32.const 148
          i32.add
          call $via_image_encode_to_bytes_466
          drop
          br 2 (;@1;)
        end
        local.get 5
        i32.const 8
        i32.add
        local.tee 6
        local.get 1
        i32.load offset=12
        local.get 1
        i32.load offset=16
        i32.const 6
        i32.const 1
        i32.const 16
        i32.const 0
        i32.const 16
        call $via_image_encode_to_bytes_680
        local.get 5
        i32.const 1340
        i32.add
        local.tee 3
        local.get 1
        i32.load offset=12
        i32.const 1
        i32.const 26
        i32.const 3
        call $via_image_encode_to_bytes_560
        local.get 1
        i64.load32_u offset=12
        local.set 8
        local.get 5
        i32.const 1320
        i32.add
        local.set 2
        local.get 1
        i32.load
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 2
        local.get 4
        i32.store
        local.get 2
        local.get 1
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 2
        local.tee 7
        local.get 8
        i64.const 4294967296
        i64.or
        i64.store offset=12 align=4
        local.get 2
        i32.load
        local.set 4
        local.get 2
        i32.const 0
        i32.store
        local.get 5
        i32.const 1128
        i32.add
        local.tee 1
        local.get 4
        i32.store
        local.get 1
        local.get 2
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 2
        i64.load offset=12 align=4
        local.set 8
        local.get 1
        i32.const 1
        i32.store8 offset=20
        local.get 1
        local.get 8
        i64.store offset=12 align=4
        local.get 1
        i32.const 24
        i32.add
        local.set 2
        local.get 3
        i32.load
        local.tee 4
        if  ;; label = @3
          local.get 4
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 2
        local.get 4
        i32.store
        local.get 2
        local.get 3
        i64.load offset=4 align=4
        i64.store offset=4 align=4
        local.get 5
        i64.load offset=1352 align=4
        local.set 8
        local.get 1
        i32.const 1
        i32.store8 offset=44
        local.get 1
        local.get 8
        i64.store offset=36 align=4
        local.get 1
        i32.const 48
        i32.add
        local.get 6
        call $via_image_encode_to_bytes_660
        local.set 4
        local.get 3
        i32.load offset=4
        local.tee 6
        i32.const 30
        i32.ge_u
        if  ;; label = @3
          unreachable
        end
        local.get 1
        local.get 5
        i64.load32_s offset=1352
        local.get 6
        i32.const 2
        i32.shl
        i32.const 129996
        i32.add
        i64.load32_s
        i64.mul
        local.tee 8
        i32.wrap_i64
        i32.const 0
        local.get 8
        i64.const 2147483648
        i64.lt_u
        select
        i32.store offset=188
        local.get 7
        call $fn_211
        drop
        local.get 3
        call $fn_211
        drop
        local.get 0
        i32.const 0
        i32.store8 offset=20
        local.get 0
        i32.const 0
        i32.store8
        local.get 1
        i32.load8_u offset=20
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.load
          local.set 3
          local.get 1
          i32.const 0
          i32.store
          local.get 0
          local.get 3
          i32.store
          local.get 0
          local.get 1
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 0
          local.get 1
          i64.load offset=12 align=4
          i64.store offset=12 align=4
          local.get 0
          i32.const 1
          i32.store8 offset=20
        end
        local.get 0
        i32.const 0
        i32.store8 offset=44
        local.get 0
        i32.const 0
        i32.store8 offset=24
        local.get 1
        i32.load8_u offset=44
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          i32.load
          local.set 3
          local.get 2
          i32.const 0
          i32.store
          local.get 0
          i32.const 24
          i32.add
          local.tee 6
          local.get 3
          i32.store
          local.get 6
          local.get 2
          i64.load offset=4 align=4
          i64.store offset=4 align=4
          local.get 1
          i64.load offset=36 align=4
          local.set 8
          local.get 0
          i32.const 1
          i32.store8 offset=44
          local.get 0
          local.get 8
          i64.store offset=36 align=4
        end
        local.get 0
        i32.const 48
        i32.add
        local.get 4
        call $via_image_encode_to_bytes_660
        drop
        local.get 1
        i32.load offset=188
        local.set 3
        local.get 0
        i32.const 1
        i32.store8 offset=192
        local.get 0
        local.get 3
        i32.store offset=188
        local.get 4
        call $via_image_encode_to_bytes_466
        drop
        local.get 1
        i32.load8_u offset=44
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 2
          call $fn_211
          drop
        end
        local.get 1
        i32.load8_u offset=20
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          call $fn_211
          drop
        end
        local.get 5
        i32.const 8
        i32.add
        call $via_image_encode_to_bytes_466
        drop
        br 1 (;@1;)
      end
      local.get 0
      i32.const 0
      i32.store8 offset=192
      local.get 0
      i32.const 0
      i32.store8
    end
    local.get 5
    i32.const 1360
    i32.add
    global.set 0)
  ;; Function 4566
  ;; Public source: (anonymous namespace)::get_cicp_trfn(skcms_TransferFunction const&) | src/encode/SkICC.cpp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4566 (type 1) (param i32) (result i32)
    (local f32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.const 0
            i32.const 0
            call $fn_603
            i32.const 1
            i32.sub
            br_table 0 (;@4;) 1 (;@3;) 2 (;@2;) 3 (;@1;) 1 (;@3;) 2 (;@2;) 3 (;@1;)
          end
          block  ;; label = @4
            local.get 0
            f32.load
            local.tee 1
            f32.const -0x1.333334p+1 (;=-2.4;)
            f32.add
            f32.abs
            f32.const 0x1p-11 (;=0.000488281;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=4
            f32.const -0x1.e54edcp-1 (;=-0.947867;)
            f32.add
            f32.abs
            f32.const 0x1p-11 (;=0.000488281;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=8
            f32.const -0x1.ab1232p-5 (;=-0.0521327;)
            f32.add
            f32.abs
            f32.const 0x1p-11 (;=0.000488281;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=12
            f32.const -0x1.3d0722p-4 (;=-0.0773994;)
            f32.add
            f32.abs
            f32.const 0x1p-11 (;=0.000488281;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=16
            f32.const -0x1.4b5dccp-5 (;=-0.04045;)
            f32.add
            f32.abs
            f32.const 0x1p-11 (;=0.000488281;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=20
            f32.abs
            f32.const 0x1p-11 (;=0.000488281;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=24
            f32.abs
            f32.const 0x1p-11 (;=0.000488281;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1
            return
          end
          block  ;; label = @4
            local.get 1
            f32.const -0x1.19999ap+1 (;=-2.2;)
            f32.add
            f32.abs
            f32.const 0x1p-11 (;=0.000488281;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=4
            f32.const -0x1p+0 (;=-1;)
            f32.add
            f32.abs
            f32.const 0x1p-11 (;=0.000488281;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=8
            f32.abs
            f32.const 0x1p-11 (;=0.000488281;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=12
            f32.abs
            f32.const 0x1p-11 (;=0.000488281;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=16
            f32.abs
            f32.const 0x1p-11 (;=0.000488281;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=20
            f32.abs
            f32.const 0x1p-11 (;=0.000488281;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            f32.load offset=24
            f32.abs
            f32.const 0x1p-11 (;=0.000488281;)
            f32.le
            i32.eqz
            br_if 0 (;@4;)
            i32.const 4
            return
          end
          local.get 1
          f32.const -0x1p+0 (;=-1;)
          f32.add
          f32.abs
          f32.const 0x1p-11 (;=0.000488281;)
          f32.le
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          f32.load offset=4
          f32.const -0x1p+0 (;=-1;)
          f32.add
          f32.abs
          f32.const 0x1p-11 (;=0.000488281;)
          f32.le
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          f32.load offset=8
          f32.abs
          f32.const 0x1p-11 (;=0.000488281;)
          f32.le
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          f32.load offset=12
          f32.abs
          f32.const 0x1p-11 (;=0.000488281;)
          f32.le
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          f32.load offset=16
          f32.abs
          f32.const 0x1p-11 (;=0.000488281;)
          f32.le
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          f32.load offset=20
          f32.abs
          f32.const 0x1p-11 (;=0.000488281;)
          f32.le
          i32.eqz
          br_if 2 (;@1;)
          i32.const 8
          i32.const 0
          local.get 0
          f32.load offset=24
          f32.abs
          f32.const 0x1p-11 (;=0.000488281;)
          f32.le
          select
          return
        end
        i32.const 16
        return
      end
      i32.const 18
      local.set 2
    end
    local.get 2)
  ;; Function 4567
  ;; Public source: (anonymous namespace)::get_cicp_primaries(skcms_Matrix3x3 const&) | src/encode/SkICC.cpp | match: exact
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4567 (type 1) (param i32) (result i32)
    (local f32 i32)
    block  ;; label = @1
      local.get 0
      f32.load
      local.tee 1
      f32.const -0x1.be88p-2 (;=-0.436066;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=4
      f32.const -0x1.8a64p-2 (;=-0.385147;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=8
      f32.const -0x1.25p-3 (;=-0.143066;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=12
      f32.const -0x1.c7a8p-3 (;=-0.222488;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=16
      f32.const -0x1.6f0ap-1 (;=-0.716873;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=20
      f32.const -0x1.f08p-5 (;=-0.0606079;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=24
      f32.const -0x1.c8p-7 (;=-0.013916;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=28
      f32.const -0x1.8dap-4 (;=-0.0970764;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=32
      f32.const -0x1.6d9ep-1 (;=-0.714096;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      return
    end
    block  ;; label = @1
      local.get 1
      f32.const -0x1.07bb74p-1 (;=-0.515102;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=4
      f32.const -0x1.2af8ep-2 (;=-0.291965;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=8
      f32.const -0x1.41d96ep-3 (;=-0.157153;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=12
      f32.const -0x1.edf0d4p-3 (;=-0.241182;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=16
      f32.const -0x1.626cc2p-1 (;=-0.692236;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=20
      f32.const -0x1.10b82ep-4 (;=-0.0665819;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=24
      f32.const 0x1.1318b6p-10 (;=0.00104941;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=28
      f32.const -0x1.57188p-5 (;=-0.0418818;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=32
      f32.const -0x1.9199fep-1 (;=-0.784378;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      i32.const 12
      return
    end
    i32.const 2
    local.set 2
    block  ;; label = @1
      local.get 1
      f32.const -0x1.58cf9ep-1 (;=-0.673459;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=4
      f32.const -0x1.534614p-3 (;=-0.165661;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=8
      f32.const -0x1.00346ep-3 (;=-0.1251;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=12
      f32.const -0x1.1dbad4p-2 (;=-0.279033;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=16
      f32.const -0x1.59c5e6p-1 (;=-0.675338;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=20
      f32.const -0x1.75ca88p-5 (;=-0.0456288;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=24
      f32.const 0x1.fa4d64p-10 (;=0.00193139;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=28
      f32.const -0x1.eb2eb8p-6 (;=-0.0299794;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      f32.load offset=32
      f32.const -0x1.98259ep-1 (;=-0.797162;)
      f32.add
      f32.abs
      f32.const 0x1p-11 (;=0.000488281;)
      f32.le
      i32.eqz
      br_if 0 (;@1;)
      i32.const 9
      local.set 2
    end
    local.get 2)
  ;; Function 4568
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4568 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 1
    call $fn_218
    local.set 3
    local.get 2
    i32.const 469762048
    i32.store offset=40
    local.get 2
    i32.const 1398107749
    i32.store offset=32
    local.get 2
    v128.const i32x4 0x63756c6d 0x00000000 0x01000000 0x0c000000
    v128.store offset=16
    local.get 2
    local.get 3
    i32.const 9
    i32.shl
    i32.const 16711680
    i32.and
    local.get 3
    i32.const 25
    i32.shl
    i32.or
    local.get 3
    i32.const 7
    i32.shr_u
    i32.const 65280
    i32.and
    local.get 3
    i32.const 1
    i32.shl
    i32.const 24
    i32.shr_u
    i32.or
    i32.or
    i32.store offset=36
    local.get 2
    i32.const 0
    i32.store offset=12
    local.get 2
    i64.const 0
    i64.store offset=4 align=4
    local.get 2
    i32.const 908872
    i32.store
    local.get 2
    local.get 2
    i32.const 16
    i32.add
    i32.const 28
    call $fn_396
    drop
    local.get 3
    if  ;; label = @1
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.store8 offset=47
        local.get 2
        local.get 2
        i32.const 47
        i32.add
        local.tee 5
        i32.const 1
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 2
        local.get 1
        local.get 4
        i32.add
        i32.load8_u
        i32.store8 offset=47
        local.get 2
        local.get 5
        i32.const 1
        local.get 2
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 2
    call $via_image_encode_to_bytes_2530
    local.get 0
    local.get 2
    call $fn_492
    local.get 2
    call $fn_341
    drop
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4569
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4569 (type 18) (param i32 i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 8
    global.set 0
    local.get 8
    local.get 2
    call $via_image_encode_to_bytes_949
    local.get 8
    i32.load
    local.tee 17
    i32.load offset=16
    local.set 14
    local.get 8
    local.get 2
    i32.const 32
    i32.add
    call $via_image_encode_to_bytes_949
    local.get 8
    i32.load
    local.tee 18
    i32.load offset=16
    local.set 9
    local.get 8
    local.get 2
    i32.const -64
    i32.sub
    call $via_image_encode_to_bytes_949
    local.get 8
    i32.load
    local.tee 19
    i32.load offset=16
    local.get 9
    local.get 14
    i32.add
    i32.add
    i32.const 32
    i32.add
    local.set 14
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 5
        local.get 14
        local.set 2
        i32.const 0
        local.set 14
        br 1 (;@1;)
      end
      i32.const 0
      local.set 2
      local.get 8
      i32.const 0
      i32.store offset=12
      local.get 8
      i64.const 0
      i64.store offset=4 align=4
      local.get 8
      i32.const 908872
      i32.store
      local.get 8
      local.get 4
      i32.load8_u
      i32.store8 offset=60
      local.get 8
      local.get 8
      i32.const 60
      i32.add
      local.tee 9
      i32.const 1
      i32.const 908880
      i32.load
      call_indirect (type 5)
      drop
      local.get 8
      local.get 4
      i32.load8_u offset=1
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      local.get 4
      i32.load8_u offset=2
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 2
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      local.get 8
      i32.const 0
      i32.store8 offset=60
      local.get 8
      local.get 9
      i32.const 1
      local.get 8
      i32.load
      i32.load offset=8
      call_indirect (type 5)
      drop
      block  ;; label = @2
        local.get 4
        i32.load8_u offset=2
        local.get 4
        i32.load8_u
        local.get 4
        i32.load8_u offset=1
        i32.mul
        i32.mul
        i32.const 3
        i32.mul
        local.tee 9
        i32.eqz
        br_if 0 (;@2;)
        local.get 9
        i32.const 1
        i32.ne
        if  ;; label = @3
          local.get 5
          i32.const 2
          i32.add
          local.set 10
          local.get 9
          i32.const -2
          i32.and
          local.set 11
          i32.const 0
          local.set 4
          loop  ;; label = @4
            local.get 8
            local.get 5
            local.get 2
            i32.const 1
            i32.shl
            local.tee 12
            i32.add
            i32.load16_u
            i32.store16 offset=60
            local.get 8
            local.get 8
            i32.const 60
            i32.add
            local.tee 13
            i32.const 2
            local.get 8
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            drop
            local.get 8
            local.get 10
            local.get 12
            i32.add
            i32.load16_u
            i32.store16 offset=60
            local.get 8
            local.get 13
            i32.const 2
            local.get 8
            i32.load
            i32.load offset=8
            call_indirect (type 5)
            drop
            local.get 2
            i32.const 2
            i32.add
            local.set 2
            local.get 4
            i32.const 2
            i32.add
            local.tee 4
            local.get 11
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 9
        i32.const 1
        i32.and
        i32.eqz
        br_if 0 (;@2;)
        local.get 8
        local.get 5
        local.get 2
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        i32.store16 offset=60
        local.get 8
        local.get 8
        i32.const 60
        i32.add
        i32.const 2
        local.get 8
        i32.load
        i32.load offset=8
        call_indirect (type 5)
        drop
      end
      local.get 8
      call $via_image_encode_to_bytes_2530
      local.get 8
      i32.const 60
      i32.add
      local.get 8
      call $fn_492
      local.get 8
      call $fn_341
      drop
      local.get 8
      i32.load offset=60
      local.tee 5
      i32.load offset=16
      local.get 14
      i32.add
      local.set 2
    end
    block  ;; label = @1
      local.get 3
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 10
        i32.const 0
        local.set 11
        local.get 2
        local.set 4
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 8
      local.get 3
      call $via_image_encode_to_bytes_949
      local.get 8
      i32.load
      local.tee 15
      i32.load offset=16
      local.set 4
      local.get 8
      local.get 3
      i32.const 32
      i32.add
      call $via_image_encode_to_bytes_949
      local.get 8
      i32.load
      local.tee 10
      i32.load offset=16
      local.set 9
      local.get 8
      local.get 3
      i32.const -64
      i32.sub
      call $via_image_encode_to_bytes_949
      local.get 8
      i32.load
      local.tee 11
      i32.load offset=16
      local.get 9
      local.get 2
      local.get 4
      i32.add
      i32.add
      i32.add
      local.set 4
    end
    i32.const 0
    local.set 12
    block  ;; label = @1
      local.get 7
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 7
        local.get 4
        local.set 9
        i32.const 0
        local.set 4
        br 1 (;@1;)
      end
      local.get 8
      local.get 7
      f32.load
      f64.promote_f32
      f64.const 0x1p+16 (;=65536;)
      f64.mul
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 9
      i32.const 24
      i32.shl
      local.get 9
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 9
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 9
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.store
      local.get 8
      local.get 7
      f32.load offset=4
      f64.promote_f32
      f64.const 0x1p+16 (;=65536;)
      f64.mul
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 9
      i32.const 24
      i32.shl
      local.get 9
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 9
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 9
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.store offset=4
      local.get 8
      local.get 7
      f32.load offset=8
      f64.promote_f32
      f64.const 0x1p+16 (;=65536;)
      f64.mul
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 9
      i32.const 24
      i32.shl
      local.get 9
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 9
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 9
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.store offset=8
      local.get 8
      local.get 7
      f32.load offset=16
      f64.promote_f32
      f64.const 0x1p+16 (;=65536;)
      f64.mul
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 9
      i32.const 24
      i32.shl
      local.get 9
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 9
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 9
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.store offset=12
      local.get 8
      local.get 7
      f32.load offset=20
      f64.promote_f32
      f64.const 0x1p+16 (;=65536;)
      f64.mul
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 9
      i32.const 24
      i32.shl
      local.get 9
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 9
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 9
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.store offset=16
      local.get 8
      local.get 7
      f32.load offset=24
      f64.promote_f32
      f64.const 0x1p+16 (;=65536;)
      f64.mul
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 9
      i32.const 24
      i32.shl
      local.get 9
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 9
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 9
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.store offset=20
      local.get 8
      local.get 7
      f32.load offset=32
      f64.promote_f32
      f64.const 0x1p+16 (;=65536;)
      f64.mul
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 9
      i32.const 24
      i32.shl
      local.get 9
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 9
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 9
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.store offset=24
      local.get 8
      local.get 7
      f32.load offset=36
      f64.promote_f32
      f64.const 0x1p+16 (;=65536;)
      f64.mul
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 9
      i32.const 24
      i32.shl
      local.get 9
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 9
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 9
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.store offset=28
      local.get 8
      local.get 7
      f32.load offset=40
      f64.promote_f32
      f64.const 0x1p+16 (;=65536;)
      f64.mul
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 9
      i32.const 24
      i32.shl
      local.get 9
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 9
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 9
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.store offset=32
      local.get 8
      local.get 7
      f32.load offset=12
      f64.promote_f32
      f64.const 0x1p+16 (;=65536;)
      f64.mul
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 9
      i32.const 24
      i32.shl
      local.get 9
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 9
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 9
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.store offset=36
      local.get 8
      local.get 7
      f32.load offset=28
      f64.promote_f32
      f64.const 0x1p+16 (;=65536;)
      f64.mul
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 9
      i32.const 24
      i32.shl
      local.get 9
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 9
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 9
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.store offset=40
      local.get 8
      local.get 7
      f32.load offset=44
      f64.promote_f32
      f64.const 0x1p+16 (;=65536;)
      f64.mul
      f64.const 0x1p-1 (;=0.5;)
      f64.add
      f64.floor
      f32.demote_f64
      local.tee 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      local.get 20
      f32.const 0x1.fffffep+30 (;=2.14748e+09;)
      f32.lt
      select
      local.tee 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      local.get 20
      f32.const -0x1.fffffep+30 (;=-2.14748e+09;)
      f32.gt
      select
      i32.trunc_sat_f32_s
      local.tee 7
      i32.const 24
      i32.shl
      local.get 7
      i32.const 65280
      i32.and
      i32.const 8
      i32.shl
      i32.or
      local.get 7
      i32.const 8
      i32.shr_u
      i32.const 65280
      i32.and
      local.get 7
      i32.const 24
      i32.shr_u
      i32.or
      i32.or
      i32.store offset=44
      local.get 8
      i32.const 60
      i32.add
      local.get 8
      i32.const 48
      call $fn_395
      local.get 8
      i32.load offset=60
      local.tee 7
      i32.load offset=16
      local.get 4
      i32.add
      local.set 9
    end
    block (result i32)  ;; label = @1
      local.get 6
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.set 13
        i32.const 0
        local.set 9
        i32.const 0
        br 1 (;@1;)
      end
      local.get 8
      local.get 6
      call $via_image_encode_to_bytes_949
      local.get 8
      i32.load
      local.set 12
      local.get 8
      local.get 6
      i32.const 32
      i32.add
      call $via_image_encode_to_bytes_949
      local.get 8
      i32.load
      local.set 13
      local.get 8
      local.get 6
      i32.const -64
      i32.sub
      call $via_image_encode_to_bytes_949
      local.get 8
      i32.load
    end
    local.set 16
    local.get 8
    i32.const 0
    i32.store offset=12
    local.get 8
    i64.const 0
    i64.store offset=4 align=4
    local.get 8
    i32.const 908872
    i32.store
    local.get 8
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
    i32.store offset=60
    local.get 8
    local.get 8
    i32.const 60
    i32.add
    local.tee 1
    i32.const 4
    i32.const 908880
    i32.load
    call_indirect (type 5)
    drop
    local.get 8
    i32.const 0
    i32.store offset=60
    local.get 8
    local.get 1
    i32.const 4
    local.get 8
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 8
    i32.const 3
    i32.store8 offset=60
    local.get 8
    local.get 1
    i32.const 1
    local.get 8
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 8
    i32.const 3
    i32.store8 offset=60
    local.get 8
    local.get 1
    i32.const 1
    local.get 8
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 8
    i32.const 0
    i32.store16 offset=60
    local.get 8
    local.get 1
    i32.const 2
    local.get 8
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 8
    i32.const 536870912
    i32.store offset=60
    local.get 8
    local.get 1
    i32.const 4
    local.get 8
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 8
    local.get 4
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
    i32.store offset=60
    local.get 8
    local.get 1
    i32.const 4
    local.get 8
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 8
    local.get 9
    i32.const 24
    i32.shl
    local.get 9
    i32.const 65280
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.get 9
    i32.const 8
    i32.shr_u
    i32.const 65280
    i32.and
    local.get 9
    i32.const 24
    i32.shr_u
    i32.or
    i32.or
    i32.store offset=60
    local.get 8
    local.get 1
    i32.const 4
    local.get 8
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 8
    local.get 14
    i32.const 24
    i32.shl
    local.get 14
    i32.const 65280
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.get 14
    i32.const 8
    i32.shr_u
    i32.const 65280
    i32.and
    local.get 14
    i32.const 24
    i32.shr_u
    i32.or
    i32.or
    i32.store offset=60
    local.get 8
    local.get 1
    i32.const 4
    local.get 8
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 8
    local.get 2
    i32.const 24
    i32.shl
    local.get 2
    i32.const 65280
    i32.and
    i32.const 8
    i32.shl
    i32.or
    local.get 2
    i32.const 8
    i32.shr_u
    i32.const 65280
    i32.and
    local.get 2
    i32.const 24
    i32.shr_u
    i32.or
    i32.or
    i32.store offset=60
    local.get 8
    local.get 1
    i32.const 4
    local.get 8
    i32.load
    i32.load offset=8
    call_indirect (type 5)
    drop
    local.get 8
    local.get 17
    i32.load offset=12
    local.get 17
    i32.load offset=16
    call $fn_396
    drop
    local.get 8
    local.get 18
    i32.load offset=12
    local.get 18
    i32.load offset=16
    call $fn_396
    drop
    local.get 8
    local.get 19
    i32.load offset=12
    local.get 19
    i32.load offset=16
    call $fn_396
    drop
    local.get 5
    if  ;; label = @1
      local.get 8
      local.get 5
      i32.load offset=12
      local.get 5
      i32.load offset=16
      call $fn_396
      drop
    end
    local.get 3
    if  ;; label = @1
      local.get 8
      local.get 15
      i32.load offset=12
      local.get 15
      i32.load offset=16
      call $fn_396
      drop
      local.get 8
      local.get 10
      i32.load offset=12
      local.get 10
      i32.load offset=16
      call $fn_396
      drop
      local.get 8
      local.get 11
      i32.load offset=12
      local.get 11
      i32.load offset=16
      call $fn_396
      drop
    end
    local.get 7
    if  ;; label = @1
      local.get 8
      local.get 7
      i32.load offset=12
      local.get 7
      i32.load offset=16
      call $fn_396
      drop
    end
    local.get 6
    if  ;; label = @1
      local.get 8
      local.get 12
      i32.load offset=12
      local.get 12
      i32.load offset=16
      call $fn_396
      drop
      local.get 8
      local.get 13
      i32.load offset=12
      local.get 13
      i32.load offset=16
      call $fn_396
      drop
      local.get 8
      local.get 16
      i32.load offset=12
      local.get 16
      i32.load offset=16
      call $fn_396
      drop
    end
    local.get 0
    local.get 8
    call $fn_492
    local.get 8
    call $fn_341
    drop
    block  ;; label = @1
      local.get 16
      i32.eqz
      br_if 0 (;@1;)
      local.get 16
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 16
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 16
        i32.load offset=12
        local.get 16
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 16
      call $free
    end
    block  ;; label = @1
      local.get 13
      i32.eqz
      br_if 0 (;@1;)
      local.get 13
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 13
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 13
        i32.load offset=12
        local.get 13
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 13
      call $free
    end
    block  ;; label = @1
      local.get 12
      i32.eqz
      br_if 0 (;@1;)
      local.get 12
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 12
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 12
        i32.load offset=12
        local.get 12
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 12
      call $free
    end
    block  ;; label = @1
      local.get 7
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 7
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 7
        i32.load offset=12
        local.get 7
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 7
      call $free
    end
    block  ;; label = @1
      local.get 11
      i32.eqz
      br_if 0 (;@1;)
      local.get 11
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 11
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 11
        i32.load offset=12
        local.get 11
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 11
      call $free
    end
    block  ;; label = @1
      local.get 10
      i32.eqz
      br_if 0 (;@1;)
      local.get 10
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 10
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 10
        i32.load offset=12
        local.get 10
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 10
      call $free
    end
    block  ;; label = @1
      local.get 15
      i32.eqz
      br_if 0 (;@1;)
      local.get 15
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 15
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 15
        i32.load offset=12
        local.get 15
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 15
      call $free
    end
    block  ;; label = @1
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 5
      i32.const -1
      i32.atomic.rmw.add
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 5
        i32.load offset=12
        local.get 5
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 5
      call $free
    end
    local.get 19
    i32.const -1
    i32.atomic.rmw.add
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 19
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 19
        i32.load offset=12
        local.get 19
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 19
      call $free
    end
    local.get 18
    i32.const -1
    i32.atomic.rmw.add
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 18
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 18
        i32.load offset=12
        local.get 18
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 18
      call $free
    end
    local.get 17
    i32.const -1
    i32.atomic.rmw.add
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 17
      i32.load offset=4
      local.tee 0
      if  ;; label = @2
        local.get 17
        i32.load offset=12
        local.get 17
        i32.load offset=8
        local.get 0
        call_indirect (type 2)
      end
      local.get 17
      call $free
    end
    local.get 8
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 4570
  ;; Direct call path from pencil_image_encode_to_bytes
  (func $via_image_encode_to_bytes_4570 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.const 32
    call $via_image_encode_to_bytes_2124
    local.set 0
    local.get 1
    i32.load8_u
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=1
    local.get 1
    i32.load8_u offset=1
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8 offset=2
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=3
    local.get 1
    i32.load8_u offset=2
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8 offset=4
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=5
    local.get 1
    i32.load8_u offset=3
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8 offset=6
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=7
    local.get 1
    i32.load8_u offset=4
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8 offset=8
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=9
    local.get 1
    i32.load8_u offset=5
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8 offset=10
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=11
    local.get 1
    i32.load8_u offset=6
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8 offset=12
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=13
    local.get 1
    i32.load8_u offset=7
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8 offset=14
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=15
    local.get 1
    i32.load8_u offset=8
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8 offset=16
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=17
    local.get 1
    i32.load8_u offset=9
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8 offset=18
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=19
    local.get 1
    i32.load8_u offset=10
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8 offset=20
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=21
    local.get 1
    i32.load8_u offset=11
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8 offset=22
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=23
    local.get 1
    i32.load8_u offset=12
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8 offset=24
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=25
    local.get 1
    i32.load8_u offset=13
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8 offset=26
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=27
    local.get 1
    i32.load8_u offset=14
    local.tee 2
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 3
    local.get 0
    call $fn_364
    local.get 3
    i32.store8 offset=28
    local.get 2
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=29
    local.get 1
    i32.load8_u offset=15
    local.tee 1
    i32.const 4
    i32.shr_u
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 2
    local.get 0
    call $fn_364
    local.get 2
    i32.store8 offset=30
    local.get 1
    i32.const 15
    i32.and
    i32.const 1040
    i32.add
    i32.load8_u
    local.set 1
    local.get 0
    call $fn_364
    local.get 1
    i32.store8 offset=31)
  ;; Function 4571
  ;; Direct callers in the API: pencil_font_mgr_make_from_data
  (func $fn_4571 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i64.const 4294967296
    i64.store offset=12 align=4
    local.get 0
    i64.const 1
    i64.store offset=4 align=4
    local.get 0
    i32.const 1827060
    i32.store
    i32.const 20
    call $allocate_or_abort_207
    local.tee 3
    i32.const 0
    i32.store offset=16
    local.get 3
    i32.const 0
    i32.store8 offset=12
    local.get 3
    i64.const 4294967296
    i64.store offset=4 align=4
    local.get 3
    i32.const 928248
    i32.store
    local.get 3
    i32.const 4
    i32.add
    call $fn_3524
    i32.eqz
    if  ;; label = @1
      local.get 3
      i32.load offset=4
      call $fn_3452
      local.get 3
      i32.load offset=4
      call $fn_3451
    end
    local.get 0
    local.get 3
    i32.store offset=24
    local.get 1
    local.get 3
    local.get 0
    i32.const 8
    i32.add
    local.get 1
    i32.load
    i32.load offset=8
    call_indirect (type 4)
    local.get 2
    i32.const 12
    i32.add
    local.get 0
    i32.const 52544
    local.get 0
    i32.load
    i32.load offset=24
    call_indirect (type 4)
    local.get 0
    i32.const 20
    i32.add
    local.set 3
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=12
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 328080
            i32.store offset=4
            local.get 2
            i32.const 8
            i32.add
            local.get 1
            local.get 2
            i32.const 4
            i32.add
            local.get 1
            i32.load
            i32.load offset=24
            call_indirect (type 4)
            local.get 2
            i32.load offset=8
            local.tee 1
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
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
          i32.const 12
          i32.add
          local.get 0
          i32.const 69951
          local.get 0
          i32.load
          i32.load offset=24
          call_indirect (type 4)
          block  ;; label = @4
            local.get 2
            i32.load offset=12
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 328080
            i32.store offset=4
            local.get 2
            i32.const 8
            i32.add
            local.get 1
            local.get 2
            i32.const 4
            i32.add
            local.get 1
            i32.load
            i32.load offset=24
            call_indirect (type 4)
            local.get 2
            i32.load offset=8
            local.tee 1
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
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
          i32.const 12
          i32.add
          local.get 0
          i32.const 49555
          local.get 0
          i32.load
          i32.load offset=24
          call_indirect (type 4)
          block  ;; label = @4
            local.get 2
            i32.load offset=12
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 328080
            i32.store offset=4
            local.get 2
            i32.const 8
            i32.add
            local.get 1
            local.get 2
            i32.const 4
            i32.add
            local.get 1
            i32.load
            i32.load offset=24
            call_indirect (type 4)
            local.get 2
            i32.load offset=8
            local.tee 1
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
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
          i32.const 12
          i32.add
          local.get 0
          i32.const 34739
          local.get 0
          i32.load
          i32.load offset=24
          call_indirect (type 4)
          block  ;; label = @4
            local.get 2
            i32.load offset=12
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 328080
            i32.store offset=4
            local.get 2
            i32.const 8
            i32.add
            local.get 1
            local.get 2
            i32.const 4
            i32.add
            local.get 1
            i32.load
            i32.load offset=24
            call_indirect (type 4)
            local.get 2
            i32.load offset=8
            local.tee 1
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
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
          i32.const 12
          i32.add
          local.get 0
          i32.const 57717
          local.get 0
          i32.load
          i32.load offset=24
          call_indirect (type 4)
          block  ;; label = @4
            local.get 2
            i32.load offset=12
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            i32.const 328080
            i32.store offset=4
            local.get 2
            i32.const 8
            i32.add
            local.get 1
            local.get 2
            i32.const 4
            i32.add
            local.get 1
            i32.load
            i32.load offset=24
            call_indirect (type 4)
            local.get 2
            i32.load offset=8
            local.tee 1
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=12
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
          i32.const 12
          i32.add
          local.get 0
          i32.const 0
          local.get 0
          i32.load
          i32.load offset=24
          call_indirect (type 4)
          local.get 2
          i32.load offset=12
          local.tee 1
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          i32.const 328080
          i32.store offset=4
          local.get 2
          i32.const 8
          i32.add
          local.get 1
          local.get 2
          i32.const 4
          i32.add
          local.get 1
          i32.load
          i32.load offset=24
          call_indirect (type 4)
          local.get 2
          i32.load offset=8
          local.tee 1
          br_if 0 (;@3;)
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 2
          i32.const 12
          i32.add
          local.get 3
          i32.ne
          if  ;; label = @4
            local.get 2
            i32.load offset=12
            local.tee 4
            if  ;; label = @5
              local.get 4
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 3
            i32.load
            local.set 1
            local.get 3
            local.get 4
            i32.store
            block  ;; label = @5
              local.get 1
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.ne
              br_if 0 (;@5;)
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
            br_if 1 (;@3;)
          end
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
      end
      local.get 2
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
      block  ;; label = @2
        local.get 3
        i32.load
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=12
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 0
        i32.load offset=8
        i32.load
        local.tee 4
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.store
          br 1 (;@2;)
        end
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
        local.get 3
        i32.load
        local.set 1
        local.get 3
        local.get 4
        i32.store
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      local.get 0
      return
    end
    unreachable)
  ;; Function 4572
  ;; Initial table slot: 4844, 9012
  (func $fn_4572 (type 4) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.tee 9
        if  ;; label = @3
          local.get 9
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          loop  ;; label = @4
            local.get 8
            i32.const 328080
            i32.store offset=12
            local.get 1
            local.get 6
            local.get 8
            i32.const 12
            i32.add
            i32.const 0
            local.get 1
            i32.load
            i32.load offset=16
            call_indirect (type 6)
            local.get 8
            i32.load offset=12
            local.tee 10
            i32.const 16
            i32.shr_u
            i32.const 255
            i32.and
            local.set 3
            block  ;; label = @5
              local.get 2
              i32.load
              local.tee 11
              i32.const 16
              i32.shr_u
              i32.const 255
              i32.and
              local.tee 4
              i32.const 5
              i32.le_u
              if  ;; label = @6
                local.get 3
                local.get 4
                i32.le_u
                if  ;; label = @7
                  local.get 3
                  local.get 4
                  i32.sub
                  i32.const 10
                  i32.add
                  local.set 3
                  br 2 (;@5;)
                end
                i32.const 10
                local.get 3
                i32.sub
                local.set 3
                br 1 (;@5;)
              end
              local.get 3
              local.get 4
              i32.le_u
              br_if 0 (;@5;)
              local.get 4
              local.get 3
              i32.sub
              i32.const 10
              i32.add
              local.set 3
            end
            local.get 6
            local.get 5
            block (result i32)  ;; label = @5
              local.get 11
              i32.const 24
              i32.shr_u
              i32.const 12
              i32.mul
              i32.const 135940
              i32.add
              local.get 10
              i32.const 22
              i32.shr_u
              i32.const 1020
              i32.and
              i32.add
              i32.load
              i32.const 8
              i32.shl
              local.get 3
              i32.const 16
              i32.shl
              i32.add
              local.tee 5
              i32.const 1000
              i32.add
              local.get 10
              i32.const 65535
              i32.and
              local.tee 3
              local.get 11
              i32.const 65535
              i32.and
              local.tee 4
              i32.eq
              br_if 0 (;@5;)
              drop
              local.get 4
              i32.const 399
              i32.le_u
              if  ;; label = @6
                local.get 3
                local.get 4
                i32.sub
                local.get 5
                i32.add
                i32.const 1000
                i32.add
                local.get 3
                local.get 4
                i32.le_u
                br_if 1 (;@5;)
                drop
                local.get 5
                local.get 3
                i32.sub
                i32.const 1000
                i32.add
                br 1 (;@5;)
              end
              local.get 4
              i32.const 500
              i32.le_u
              if  ;; label = @6
                block  ;; label = @7
                  local.get 3
                  local.get 4
                  i32.lt_u
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 500
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 3
                  i32.sub
                  local.get 5
                  i32.add
                  i32.const 1000
                  i32.add
                  br 2 (;@5;)
                end
                local.get 3
                local.get 5
                i32.add
                i32.const 500
                i32.add
                local.get 3
                local.get 4
                i32.le_u
                br_if 1 (;@5;)
                drop
                local.get 5
                local.get 3
                i32.sub
                i32.const 1000
                i32.add
                br 1 (;@5;)
              end
              local.get 4
              local.get 3
              i32.sub
              local.get 5
              i32.add
              i32.const 1000
              i32.add
              local.get 3
              local.get 4
              i32.gt_u
              br_if 0 (;@5;)
              drop
              local.get 3
              local.get 5
              i32.add
            end
            local.tee 3
            local.get 7
            i32.gt_s
            select
            local.set 5
            local.get 7
            local.get 3
            local.get 3
            local.get 7
            i32.lt_s
            select
            local.set 7
            local.get 9
            local.get 6
            i32.const 1
            i32.add
            local.tee 6
            i32.ne
            br_if 0 (;@4;)
          end
          br 1 (;@2;)
        end
        local.get 0
        i32.const 0
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 5
      local.get 1
      i32.load
      i32.load offset=20
      call_indirect (type 4)
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 4573
  (func $fn_4573 (type 1) (param i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 328080
    i32.store offset=12
    local.get 1
    i32.const 8
    i32.add
    local.tee 2
    i32.const 1853300
    i32.store
    local.get 0
    local.get 1
    i32.const 12
    i32.add
    i32.const 0
    call $fn_2575
    local.tee 0
    i32.const 0
    i32.store offset=40
    local.get 0
    i32.const 0
    i32.store8 offset=38
    local.get 0
    i32.const 927952
    i32.store
    local.get 0
    i64.const 0
    i64.store offset=44 align=4
    local.get 0
    i32.const 0
    i32.store offset=68
    local.get 0
    i64.const 0
    i64.store offset=56 align=4
    local.get 0
    i32.const 0
    i32.store8 offset=52
    local.get 0
    i32.const 0
    i32.store8 offset=64
    local.get 0
    i32.const 72
    i32.add
    call $fn_2577
    local.get 0
    i32.const 0
    i32.store8 offset=112
    local.get 0
    i32.const 1
    i32.store8 offset=114
    local.get 0
    i32.const 1826728
    i32.store
    local.get 0
    i32.const 116
    i32.add
    local.get 2
    call $fn_234
    drop
    local.get 0
    i32.const 0
    i32.store offset=120
    local.get 2
    call $fn_209
    drop
    local.get 0
    i32.const 1826876
    i32.store
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 4574
  ;; Public source: skia_private::THashTable<skia_private::THashMap<skia::textlayout::FontCollection::VariationCache::Key, sk_sp<SkTypeface>, skia::textlayout::FontCollection::VariationCache::Key::Hasher>::Pair, skia::textlayout::FontCollection::VariationCache::Key, skia_private::THashMap<skia::textlayout::FontCollection::VariationCache::Key, sk_sp<SkTypeface>, skia::textlayout::FontCollection::VariationCache::Key::Hasher>::Pair>::Slot::emplace(skia_private::THashMap<skia::textlayout::FontCollection::VariationCache::Key, sk_sp<SkTypeface>, skia::textlayout::FontCollection::VariationCache::Key::Hasher>::Pair&&, unsigned int) | modules/skparagraph/src/FontCollection.cpp | match: close
  (func $fn_4574 (type 4) (param i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 0
      i32.load
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=40
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        i32.const -1
        i32.atomic.rmw.add offset=4
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        local.get 3
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=28
      local.tee 3
      if  ;; label = @2
        local.get 0
        local.get 3
        i32.store offset=32
        local.get 0
        i32.load offset=36
        drop
        local.get 3
        call $free
      end
      local.get 0
      i32.load offset=12
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.store offset=16
      local.get 0
      i32.load offset=20
      drop
      local.get 3
      call $free
    end
    local.get 0
    local.get 1
    i32.load
    i32.store offset=4
    local.get 1
    i32.load offset=4
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=20
    local.get 0
    i64.const 0
    i64.store offset=12 align=4
    local.get 0
    local.get 3
    i32.store offset=8
    local.get 0
    local.get 1
    i32.load offset=8
    i32.store offset=12
    local.get 0
    local.get 1
    i32.load offset=12
    i32.store offset=16
    local.get 0
    local.get 1
    i32.load offset=16
    i32.store offset=20
    local.get 1
    i32.const 0
    i32.store offset=16
    local.get 1
    i64.const 0
    i64.store offset=8 align=4
    local.get 1
    i32.load offset=20
    local.set 3
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 0
    i64.const 0
    i64.store offset=28 align=4
    local.get 0
    local.get 3
    i32.store offset=24
    local.get 0
    local.get 1
    i32.load offset=24
    i32.store offset=28
    local.get 0
    local.get 1
    i32.load offset=28
    i32.store offset=32
    local.get 0
    local.get 1
    i32.load offset=32
    i32.store offset=36
    local.get 1
    i32.load offset=36
    local.set 3
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=24 align=4
    local.get 0
    local.get 2
    i32.store
    local.get 0
    local.get 3
    i32.store offset=40)
  ;; Function 4575
  ;; Public source: skia_private::THashTable<skia_private::THashMap<skia::textlayout::FontCollection::VariationCache::Key, sk_sp<SkTypeface>, skia::textlayout::FontCollection::VariationCache::Key::Hasher>::Pair, skia::textlayout::FontCollection::VariationCache::Key, skia_private::THashMap<skia::textlayout::FontCollection::VariationCache::Key, sk_sp<SkTypeface>, skia::textlayout::FontCollection::VariationCache::Key::Hasher>::Pair>::uncheckedSet(skia_private::THashMap<skia::textlayout::FontCollection::VariationCache::Key, sk_sp<SkTypeface>, skia::textlayout::FontCollection::VariationCache::Key::Hasher>::Pair&&) | modules/skparagraph/src/FontCollection.cpp | match: exact
  (func $fn_4575 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    i32.load
    local.set 2
    local.get 1
    i32.const 4
    i32.add
    local.tee 7
    call $fn_2011
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1
      local.get 2
      local.get 3
      i32.xor
      local.tee 2
      local.get 2
      i32.const 1
      i32.le_u
      select
      local.tee 5
      local.get 4
      i32.const 1
      i32.sub
      i32.and
      local.set 3
      loop  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 3
        i32.const 44
        i32.mul
        i32.add
        local.tee 2
        i32.load
        local.tee 8
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 5
          call $fn_4574
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
          br 2 (;@1;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            local.get 8
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load
            local.get 2
            i32.load offset=4
            i32.ne
            br_if 0 (;@4;)
            local.get 7
            local.get 2
            i32.const 8
            i32.add
            call $fn_1724
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=4
            local.set 4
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
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 4
          i32.lt_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 2
      local.get 1
      local.get 5
      call $fn_4574
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 4576
  ;; Public source: std::__2::pair<skia::textlayout::FontCollection::FaceCache::FamilyKey, std::__2::vector<sk_sp<SkTypeface>, std::__2::allocator<sk_sp<SkTypeface>>>>::pair[abi:nn190106](std::__2::pair<skia::textlayout::FontCollection::FaceCache::FamilyKey, std::__2::vector<sk_sp<SkTypeface>, std::__2::allocator<sk_sp<SkTypeface>>>>&&) | modules/skparagraph/src/FontCollection.cpp | match: exact
  (func $fn_4576 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 0
    i64.const 0
    i64.store align=4
    local.get 0
    local.get 1
    i32.load
    i32.store
    local.get 0
    local.get 1
    i32.load offset=4
    i32.store offset=4
    local.get 0
    local.get 1
    i32.load offset=8
    i32.store offset=8
    local.get 1
    i32.const 0
    i32.store offset=8
    local.get 1
    i64.const 0
    i64.store align=4
    local.get 1
    i32.load offset=12
    local.set 2
    local.get 0
    i32.const 0
    i32.store8 offset=48
    local.get 0
    i32.const 0
    i32.store8 offset=16
    local.get 0
    local.get 2
    i32.store offset=12
    local.get 1
    i32.load8_u offset=48
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 1
      i32.load offset=16
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=28
      local.get 0
      i64.const 0
      i64.store offset=20 align=4
      local.get 0
      local.get 2
      i32.store offset=16
      local.get 0
      local.get 1
      i32.load offset=20
      i32.store offset=20
      local.get 0
      local.get 1
      i32.load offset=24
      i32.store offset=24
      local.get 0
      local.get 1
      i32.load offset=28
      i32.store offset=28
      local.get 1
      i32.const 0
      i32.store offset=28
      local.get 1
      i64.const 0
      i64.store offset=20 align=4
      local.get 1
      i32.load offset=32
      local.set 2
      local.get 0
      i32.const 0
      i32.store offset=44
      local.get 0
      i64.const 0
      i64.store offset=36 align=4
      local.get 0
      local.get 2
      i32.store offset=32
      local.get 0
      local.get 1
      i32.load offset=36
      i32.store offset=36
      local.get 0
      local.get 1
      i32.load offset=40
      i32.store offset=40
      local.get 0
      local.get 1
      i32.load offset=44
      i32.store offset=44
      local.get 1
      i32.const 0
      i32.store offset=44
      local.get 1
      i64.const 0
      i64.store offset=36 align=4
      local.get 0
      i32.const 1
      i32.store8 offset=48
    end
    local.get 0
    i32.const 0
    i32.store offset=60
    local.get 0
    i64.const 0
    i64.store offset=52 align=4
    local.get 0
    local.get 1
    i32.load offset=52
    i32.store offset=52
    local.get 0
    local.get 1
    i32.load offset=56
    i32.store offset=56
    local.get 0
    local.get 1
    i32.load offset=60
    i32.store offset=60
    local.get 1
    i32.const 0
    i32.store offset=60
    local.get 1
    i64.const 0
    i64.store offset=52 align=4)
  ;; Function 4577
  ;; Public source: skia::textlayout::FontCollection::FaceCache::FamilyKey::Hasher::operator()(skia::textlayout::FontCollection::FaceCache::FamilyKey const&) const | modules/skparagraph/src/FontCollection.cpp | match: exact
  (func $fn_4577 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 6
      local.get 0
      i32.load offset=4
      local.tee 10
      i32.eq
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 6
        i32.load
        i32.const 8
        i32.add
        local.tee 5
        call $fn_218
        local.tee 1
        i32.const 2147483640
        i32.lt_u
        if  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.const 11
              i32.ge_u
              if  ;; label = @6
                local.get 1
                i32.const 7
                i32.or
                local.tee 3
                i32.const 1
                i32.add
                call $allocate_or_abort_207
                local.set 2
                local.get 4
                local.get 3
                i32.const 2147483647
                i32.sub
                i32.store offset=8
                local.get 4
                local.get 2
                i32.store
                local.get 4
                local.get 1
                i32.store offset=4
                br 1 (;@5;)
              end
              local.get 4
              local.get 1
              i32.store8 offset=11
              local.get 4
              local.set 2
              local.get 1
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 2
            local.get 5
            local.get 1
            memory.copy
          end
          local.get 1
          local.get 2
          i32.add
          i32.const 0
          i32.store8
          local.get 4
          i32.load
          local.tee 11
          local.get 4
          local.get 4
          i32.load8_s offset=11
          local.tee 7
          i32.const 0
          i32.lt_s
          local.tee 2
          select
          local.set 3
          block  ;; label = @4
            local.get 4
            i32.load offset=4
            local.get 7
            local.get 2
            select
            local.tee 2
            i32.const 4
            i32.lt_u
            if  ;; label = @5
              local.get 2
              local.tee 1
              local.set 5
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 2
              i32.const 4
              i32.sub
              local.tee 5
              i32.const 4
              i32.and
              if  ;; label = @6
                local.get 2
                local.set 1
                br 1 (;@5;)
              end
              local.get 3
              i32.load align=1
              i32.const 1540483477
              i32.mul
              local.tee 1
              i32.const 24
              i32.shr_u
              local.get 1
              i32.xor
              i32.const 1540483477
              i32.mul
              local.get 2
              i32.const 1540483477
              i32.mul
              i32.xor
              local.set 1
              local.get 3
              i32.const 4
              i32.add
              local.set 3
              local.get 5
              local.set 2
            end
            local.get 5
            i32.const 4
            i32.lt_u
            br_if 0 (;@4;)
            loop  ;; label = @5
              local.get 3
              i32.load offset=4 align=1
              i32.const 1540483477
              i32.mul
              local.tee 5
              i32.const 24
              i32.shr_u
              local.get 5
              i32.xor
              i32.const 1540483477
              i32.mul
              local.get 3
              i32.load align=1
              i32.const 1540483477
              i32.mul
              local.tee 5
              i32.const 24
              i32.shr_u
              local.get 5
              i32.xor
              i32.const 1540483477
              i32.mul
              local.get 1
              i32.const 1540483477
              i32.mul
              i32.xor
              i32.const 1540483477
              i32.mul
              i32.xor
              local.set 1
              local.get 3
              i32.const 8
              i32.add
              local.set 3
              local.get 2
              i32.const 8
              i32.sub
              local.tee 2
              local.set 5
              local.get 2
              i32.const 3
              i32.gt_u
              br_if 0 (;@5;)
            end
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  i32.const 1
                  i32.sub
                  br_table 2 (;@5;) 1 (;@6;) 0 (;@7;) 3 (;@4;)
                end
                local.get 3
                i32.load8_u offset=2
                i32.const 16
                i32.shl
                local.get 1
                i32.xor
                local.set 1
              end
              local.get 3
              i32.load8_u offset=1
              i32.const 8
              i32.shl
              local.get 1
              i32.xor
              local.set 1
            end
            local.get 1
            local.get 3
            i32.load8_u
            i32.xor
            i32.const 1540483477
            i32.mul
            local.set 1
          end
          local.get 8
          local.get 1
          i32.const 13
          i32.shr_u
          local.get 1
          i32.xor
          i32.const 1540483477
          i32.mul
          local.tee 2
          i32.const 15
          i32.shr_u
          i32.xor
          local.get 7
          i32.const 0
          i32.lt_s
          if  ;; label = @4
            local.get 4
            i32.load offset=8
            drop
            local.get 11
            call $free
          end
          local.get 2
          i32.xor
          local.set 8
          local.get 6
          i32.const 4
          i32.add
          local.tee 6
          local.get 10
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      call $fn_225
      unreachable
    end
    local.get 0
    i32.load offset=12
    local.set 2
    local.get 0
    i32.load8_u offset=48
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.const 16
      i32.add
      call $fn_2011
      local.set 9
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 2
    i32.const 65535
    i32.and
    local.get 2
    i32.const 24
    i32.shr_u
    local.get 8
    i32.xor
    i32.xor
    local.get 9
    i32.xor)
  ;; Function 4578
  ;; Public source: skia_private::THashTable<SkLRUCache<skia::textlayout::FontCollection::FallbackCache::Key, sk_sp<SkTypeface>, skia::textlayout::FontCollection::FallbackCache::Key::Hasher, SkNoOpPurge>::Entry*, skia::textlayout::FontCollection::FallbackCache::Key, SkLRUCache<skia::textlayout::FontCollection::FallbackCache::Key, sk_sp<SkTypeface>, skia::textlayout::FontCollection::FallbackCache::Key::Hasher, SkNoOpPurge>::Traits>::uncheckedSet(SkLRUCache<skia::textlayout::FontCollection::FallbackCache::Key, sk_sp<SkTypeface>, skia::textlayout::FontCollection::FallbackCache::Key::Hasher, SkNoOpPurge>::Entry*&&) | modules/skparagraph/src/FontCollection.cpp | match: exact
  (func $fn_4578 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load
    local.tee 4
    i32.load
    local.set 3
    local.get 4
    i32.const 4
    i32.add
    i32.const 1
    i32.const 0
    call $fn_250
    local.set 7
    local.get 4
    i32.load8_u offset=12
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 4
      i32.load offset=8
      local.tee 2
      i32.const 8
      i32.add
      local.get 2
      i32.load
      i32.const 0
      call $fn_250
      local.set 2
    end
    local.get 4
    i32.load offset=16
    local.set 5
    local.get 4
    i32.load offset=20
    local.tee 6
    i32.const 8
    i32.add
    local.get 6
    i32.load
    i32.const 0
    call $fn_250
    local.set 6
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 4
      i32.const 20
      i32.add
      local.set 9
      local.get 4
      i32.const 8
      i32.add
      local.set 10
      i32.const 1
      local.get 2
      local.get 7
      local.get 3
      i32.const 16
      i32.shr_u
      local.get 3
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
      i32.xor
      i32.xor
      local.get 6
      i32.xor
      local.get 5
      i32.const 16
      i32.shr_u
      local.get 5
      i32.xor
      i32.const -2048144789
      i32.mul
      local.tee 3
      i32.const 13
      i32.shr_u
      local.get 3
      i32.xor
      i32.const -1028477387
      i32.mul
      local.tee 3
      i32.const 16
      i32.shr_u
      i32.xor
      local.get 2
      i32.xor
      local.get 3
      i32.xor
      local.tee 2
      local.get 2
      i32.const 1
      i32.le_u
      select
      local.tee 7
      local.get 8
      i32.const 1
      i32.sub
      i32.and
      local.set 2
      i32.const 0
      local.set 6
      loop  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        i32.load
        local.tee 5
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load
          local.set 1
          local.get 3
          local.get 7
          i32.store
          local.get 3
          local.get 1
          i32.store offset=4
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
          return
        end
        block  ;; label = @3
          local.get 5
          local.get 7
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.load
          local.get 3
          i32.load offset=4
          local.tee 5
          i32.load
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          i32.load8_u offset=4
          local.get 5
          i32.load8_u offset=4
          i32.ne
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load8_u offset=12
              local.tee 8
              local.get 5
              i32.load8_u offset=12
              i32.ne
              local.tee 11
              br_if 0 (;@5;)
              local.get 8
              i32.eqz
              br_if 0 (;@5;)
              local.get 10
              local.get 5
              i32.const 8
              i32.add
              call $fn_591
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 11
            br_if 1 (;@3;)
          end
          local.get 4
          i32.load offset=16
          local.get 5
          i32.load offset=16
          i32.ne
          br_if 0 (;@3;)
          local.get 9
          local.get 5
          i32.const 20
          i32.add
          call $fn_591
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load
          local.set 0
          local.get 3
          local.get 7
          i32.store
          local.get 3
          local.get 0
          i32.store offset=4
          br 2 (;@1;)
        end
        local.get 2
        local.get 0
        i32.load offset=4
        local.tee 3
        i32.const 0
        local.get 2
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.set 2
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 3
        i32.lt_s
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4579
  ;; Public source: skia_private::THashTable<SkLRUCache<skia::textlayout::FontCollection::FallbackCache::Key, sk_sp<SkTypeface>, skia::textlayout::FontCollection::FallbackCache::Key::Hasher, SkNoOpPurge>::Entry*, skia::textlayout::FontCollection::FallbackCache::Key, SkLRUCache<skia::textlayout::FontCollection::FallbackCache::Key, sk_sp<SkTypeface>, skia::textlayout::FontCollection::FallbackCache::Key::Hasher, SkNoOpPurge>::Traits>::resize(int) | modules/skparagraph/src/FontCollection.cpp | match: exact
  (func $fn_4579 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    local.set 5
    local.get 0
    local.get 1
    i32.store offset=4
    local.get 0
    i32.load offset=8
    local.set 4
    i32.const -1
    local.get 1
    i32.const 3
    i32.shl
    local.tee 6
    i32.const 4
    i32.or
    local.get 1
    i32.const 536870911
    i32.gt_u
    select
    call $allocate_or_abort_207
    local.tee 3
    local.get 1
    i32.store
    local.get 3
    i32.const 4
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.set 2
      local.get 1
      i32.const 7
      i32.and
      local.tee 7
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.const 0
          i32.store
          local.get 2
          i32.const 8
          i32.add
          local.set 2
          local.get 8
          i32.const 1
          i32.add
          local.tee 8
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      i32.const 1
      i32.sub
      i32.const 536870911
      i32.and
      i32.const 7
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      local.get 6
      i32.add
      local.set 1
      loop  ;; label = @2
        local.get 2
        i32.const 0
        i32.store offset=56
        local.get 2
        i32.const 0
        i32.store offset=48
        local.get 2
        i32.const 0
        i32.store offset=40
        local.get 2
        i32.const 0
        i32.store offset=32
        local.get 2
        i32.const 0
        i32.store offset=24
        local.get 2
        i32.const 0
        i32.store offset=16
        local.get 2
        i32.const 0
        i32.store offset=8
        local.get 2
        i32.const 0
        i32.store
        local.get 2
        i32.const -64
        i32.sub
        local.tee 2
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 0
    local.get 3
    i32.store offset=8
    i32.const 0
    local.set 2
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 2
            i32.const 3
            i32.shl
            i32.add
            local.tee 1
            i32.load
            if  ;; label = @5
              local.get 0
              local.get 1
              i32.const 4
              i32.add
              call $fn_4578
            end
            local.get 2
            i32.const 1
            i32.add
            local.tee 2
            local.get 5
            i32.ne
            br_if 0 (;@4;)
            br 2 (;@2;)
          end
          unreachable
        end
        local.get 4
        i32.eqz
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 4
        i32.const 4
        i32.sub
        local.tee 11
        i32.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.get 0
        i32.const 3
        i32.shl
        i32.add
        local.set 2
        local.get 0
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 0
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 2
          i32.const 32
          i32.sub
          local.set 12
          local.get 2
          i32.const 24
          i32.sub
          local.set 13
          local.get 2
          i32.const 16
          i32.sub
          local.set 5
          local.get 2
          i32.const 8
          i32.sub
          local.set 6
          local.get 2
          local.get 0
          i32.const 1
          i32.add
          local.tee 7
          i32.const 1073741820
          i32.and
          local.tee 9
          i32.const 3
          i32.shl
          i32.sub
          local.set 2
          loop  ;; label = @4
            local.get 12
            local.get 10
            i32.const 3
            i32.shl
            local.tee 0
            i32.sub
            local.tee 8
            local.get 13
            local.get 0
            i32.sub
            local.tee 3
            local.get 5
            local.get 0
            i32.sub
            local.tee 1
            local.get 6
            local.get 0
            i32.sub
            local.tee 0
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 14
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 1
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 14
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 8
              i32.const 0
              i32.store
            end
            local.get 10
            i32.const 4
            i32.add
            local.tee 10
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 7
          local.get 9
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 2
          i32.const 8
          i32.sub
          local.tee 2
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 2
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 11
      call $free
    end)
  ;; Function 4580
  (func $fn_4580 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 1
      call $fn_253
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.const 16
        i32.add
        local.get 2
        call $fn_2359
        local.tee 4
        if  ;; label = @3
          block  ;; label = @4
            local.get 4
            i32.load
            local.tee 4
            local.get 1
            i32.load offset=28
            local.tee 3
            i32.eq
            br_if 0 (;@4;)
            local.get 4
            i32.load offset=32
            local.tee 5
            local.set 2
            local.get 4
            i32.load offset=28
            local.tee 6
            if  ;; label = @5
              local.get 6
              local.get 5
              i32.store offset=32
              local.get 3
              local.set 2
            end
            block  ;; label = @5
              local.get 5
              if  ;; label = @6
                local.get 5
                local.get 6
                i32.store offset=28
                br 1 (;@5;)
              end
              local.get 1
              local.get 6
              i32.store offset=32
            end
            local.get 4
            local.get 2
            i32.store offset=32
            local.get 4
            i32.const 0
            i32.store offset=28
            local.get 2
            if  ;; label = @5
              local.get 2
              local.get 4
              i32.store offset=28
            end
            local.get 1
            local.get 4
            i32.store offset=28
            local.get 1
            i32.load offset=32
            br_if 0 (;@4;)
            local.get 1
            local.get 4
            i32.store offset=32
          end
          local.get 4
          i32.load offset=24
          local.tee 2
          br_if 1 (;@2;)
          i32.const 0
          local.set 2
          br 2 (;@1;)
        end
        global.get 0
        i32.const 16
        i32.sub
        local.tee 14
        global.set 0
        i32.const 36
        call $allocate_or_abort_207
        local.tee 5
        local.get 2
        i32.load8_u offset=4
        i32.store8 offset=4
        local.get 5
        local.get 2
        i32.load
        i32.store
        local.get 5
        i32.const 0
        i32.store8 offset=12
        local.get 5
        i32.const 0
        i32.store8 offset=8
        local.get 2
        i32.load8_u offset=12
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 5
          i32.const 8
          i32.add
          local.get 2
          i32.const 8
          i32.add
          call $fn_234
          drop
          local.get 5
          i32.const 1
          i32.store8 offset=12
        end
        local.get 5
        local.get 2
        i32.load offset=16
        i32.store offset=16
        local.get 5
        i32.const 20
        i32.add
        local.get 2
        i32.const 20
        i32.add
        call $fn_234
        drop
        local.get 3
        i32.load
        local.set 2
        local.get 3
        i32.const 0
        i32.store
        local.get 5
        i64.const 0
        i64.store offset=28 align=4
        local.get 5
        local.get 2
        i32.store offset=24
        local.get 14
        local.get 5
        i32.store offset=12
        local.get 1
        i32.const 12
        i32.add
        local.tee 6
        i32.const 4
        i32.add
        local.set 2
        local.get 6
        i32.load offset=8
        local.tee 3
        i32.const 3
        i32.mul
        local.get 6
        i32.load offset=4
        i32.const 2
        i32.shl
        i32.le_s
        if  ;; label = @3
          local.get 2
          i32.const 4
          local.get 3
          i32.const 1
          i32.shl
          local.get 3
          i32.const 0
          i32.le_s
          select
          call $fn_4579
        end
        local.get 2
        local.get 14
        i32.const 12
        i32.add
        call $fn_4578
        local.get 5
        i32.const 0
        i32.store offset=28
        local.get 5
        local.get 6
        i32.load offset=16
        local.tee 2
        i32.store offset=32
        local.get 2
        if  ;; label = @3
          local.get 2
          local.get 5
          i32.store offset=28
        end
        local.get 6
        local.get 5
        i32.store offset=16
        local.get 6
        i32.load offset=20
        i32.eqz
        if  ;; label = @3
          local.get 6
          local.get 5
          i32.store offset=20
        end
        local.get 6
        i32.load offset=4
        local.get 6
        i32.load
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            i32.const 0
            local.set 10
            local.get 6
            i32.const 4
            i32.add
            local.tee 8
            local.get 6
            i32.load offset=20
            local.tee 3
            call $fn_2359
            i32.load
            local.set 12
            local.get 3
            i32.load
            local.set 2
            local.get 3
            i32.const 4
            i32.add
            i32.const 1
            i32.const 0
            call $fn_250
            local.set 9
            local.get 3
            i32.load8_u offset=12
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 3
              i32.load offset=8
              local.tee 4
              i32.const 8
              i32.add
              local.get 4
              i32.load
              i32.const 0
              call $fn_250
              local.set 10
            end
            local.get 3
            i32.load offset=16
            local.set 4
            local.get 3
            i32.load offset=20
            local.tee 7
            i32.const 8
            i32.add
            local.get 7
            i32.load
            i32.const 0
            call $fn_250
            local.set 7
            block  ;; label = @5
              local.get 8
              i32.load offset=4
              local.tee 11
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 3
              i32.const 20
              i32.add
              local.set 13
              local.get 3
              i32.const 8
              i32.add
              local.set 15
              i32.const 1
              local.get 9
              local.get 2
              i32.const 16
              i32.shr_u
              local.get 2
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
              i32.xor
              local.get 10
              i32.xor
              local.get 7
              i32.xor
              local.get 4
              i32.const 16
              i32.shr_u
              local.get 4
              i32.xor
              i32.const -2048144789
              i32.mul
              local.tee 4
              i32.const 13
              i32.shr_u
              local.get 4
              i32.xor
              i32.const -1028477387
              i32.mul
              local.tee 4
              i32.const 16
              i32.shr_u
              i32.xor
              local.get 2
              i32.xor
              local.get 4
              i32.xor
              local.tee 2
              local.get 2
              i32.const 1
              i32.le_u
              select
              local.tee 9
              local.get 11
              i32.const 1
              i32.sub
              i32.and
              local.set 2
              i32.const 0
              local.set 10
              loop  ;; label = @6
                local.get 8
                i32.load offset=8
                local.get 2
                i32.const 3
                i32.shl
                i32.add
                local.tee 4
                i32.load
                local.tee 7
                i32.eqz
                br_if 1 (;@5;)
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 7
                    local.get 9
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load
                    local.get 4
                    i32.load offset=4
                    local.tee 4
                    i32.load
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load8_u offset=4
                    local.get 4
                    i32.load8_u offset=4
                    i32.ne
                    br_if 0 (;@8;)
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.load8_u offset=12
                        local.tee 7
                        local.get 4
                        i32.load8_u offset=12
                        i32.ne
                        local.tee 11
                        br_if 0 (;@10;)
                        local.get 7
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 15
                        local.get 4
                        i32.const 8
                        i32.add
                        call $fn_591
                        br_if 1 (;@9;)
                        br 2 (;@8;)
                      end
                      local.get 11
                      br_if 1 (;@8;)
                    end
                    local.get 3
                    i32.load offset=16
                    local.get 4
                    i32.load offset=16
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 13
                    local.get 4
                    i32.const 20
                    i32.add
                    call $fn_591
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 8
                    local.get 8
                    i32.load
                    i32.const 1
                    i32.sub
                    i32.store
                    local.get 8
                    i32.load offset=8
                    local.tee 11
                    local.get 2
                    i32.const 3
                    i32.shl
                    i32.add
                    local.set 9
                    local.get 11
                    local.get 2
                    local.get 8
                    i32.load offset=4
                    local.tee 7
                    i32.const 0
                    local.get 2
                    i32.const 0
                    i32.le_s
                    select
                    i32.add
                    i32.const 1
                    i32.sub
                    local.tee 4
                    i32.const 3
                    i32.shl
                    i32.add
                    local.set 13
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 13
                        i32.load
                        local.tee 10
                        if  ;; label = @11
                          local.get 2
                          local.set 3
                          local.get 7
                          i32.const 1
                          i32.sub
                          local.set 15
                          local.get 4
                          local.set 2
                          loop  ;; label = @12
                            local.get 3
                            local.get 10
                            local.get 15
                            i32.and
                            local.tee 4
                            i32.gt_s
                            local.get 2
                            local.get 4
                            i32.le_s
                            local.tee 16
                            i32.and
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              local.get 3
                              i32.le_s
                              br_if 3 (;@10;)
                              local.get 3
                              local.get 4
                              i32.gt_s
                              local.get 16
                              i32.or
                              i32.eqz
                              br_if 3 (;@10;)
                            end
                            local.get 11
                            local.get 2
                            local.get 7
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
                            local.tee 13
                            i32.load
                            local.tee 10
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 9
                        i32.load
                        if  ;; label = @11
                          local.get 9
                          i32.const 0
                          i32.store
                        end
                        local.get 7
                        i32.const 5
                        i32.ge_s
                        if  ;; label = @11
                          local.get 8
                          i32.load
                          i32.const 2
                          i32.shl
                          local.get 7
                          i32.gt_s
                          br_if 4 (;@7;)
                          local.get 8
                          local.get 7
                          i32.const 1
                          i32.shr_u
                          call $fn_4579
                        end
                        br 5 (;@5;)
                      end
                      local.get 2
                      local.get 3
                      i32.ne
                      if  ;; label = @10
                        block  ;; label = @11
                          local.get 9
                          i32.load
                          if  ;; label = @12
                            local.get 9
                            local.get 13
                            i32.load offset=4
                            i32.store offset=4
                            local.get 8
                            i32.load offset=8
                            local.set 11
                            br 1 (;@11;)
                          end
                          local.get 9
                          local.get 13
                          i32.load offset=4
                          i32.store offset=4
                        end
                        local.get 9
                        local.get 10
                        i32.store
                        local.get 8
                        i32.load offset=4
                        local.set 7
                      end
                      local.get 11
                      local.get 2
                      i32.const 3
                      i32.shl
                      i32.add
                      local.set 9
                      local.get 11
                      local.get 2
                      local.get 7
                      i32.const 0
                      local.get 2
                      i32.const 0
                      i32.le_s
                      select
                      i32.add
                      i32.const 1
                      i32.sub
                      local.tee 4
                      i32.const 3
                      i32.shl
                      i32.add
                      local.set 13
                      br 0 (;@9;)
                    end
                    unreachable
                  end
                  local.get 2
                  local.get 8
                  i32.load offset=4
                  local.tee 4
                  i32.const 0
                  local.get 2
                  i32.const 0
                  i32.le_s
                  select
                  i32.add
                  i32.const 1
                  i32.sub
                  local.set 2
                  local.get 10
                  i32.const 1
                  i32.add
                  local.tee 10
                  local.get 4
                  i32.lt_s
                  br_if 1 (;@6;)
                end
              end
            end
            local.get 12
            i32.load offset=32
            local.set 2
            block  ;; label = @5
              local.get 12
              i32.load offset=28
              local.tee 3
              if  ;; label = @6
                local.get 3
                local.get 2
                i32.store offset=32
                br 1 (;@5;)
              end
              local.get 6
              local.get 2
              i32.store offset=16
            end
            block  ;; label = @5
              local.get 2
              if  ;; label = @6
                local.get 2
                local.get 3
                i32.store offset=28
                br 1 (;@5;)
              end
              local.get 6
              local.get 3
              i32.store offset=20
            end
            local.get 12
            i64.const 0
            i64.store offset=28 align=4
            block  ;; label = @5
              local.get 12
              i32.load offset=24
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
            local.get 12
            i32.const 20
            i32.add
            call $fn_209
            drop
            local.get 12
            i32.load8_u offset=12
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 12
              i32.const 8
              i32.add
              call $fn_209
              drop
            end
            local.get 12
            call $free
            local.get 6
            i32.load offset=4
            local.get 6
            i32.load
            i32.gt_s
            br_if 0 (;@4;)
          end
        end
        local.get 14
        i32.const 16
        i32.add
        global.set 0
        local.get 5
        i32.load offset=24
        local.tee 2
        br_if 0 (;@2;)
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 0
    local.get 2
    i32.store
    local.get 1
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.const 1
      call $fn_255
    end)
  ;; Function 4581
  (func $fn_4581 (type 13) (param i32 i32 i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 7
    global.set 0
    local.get 7
    local.get 4
    i32.store offset=76
    local.get 7
    local.get 4
    i32.store offset=68
    local.get 7
    i32.const 0
    i32.store8 offset=64
    local.get 7
    i32.const 0
    i32.store8 offset=60
    local.get 7
    i32.const 0
    i32.store8 offset=56
    local.get 7
    local.get 2
    i32.store offset=52
    local.get 7
    i32.const 72
    i32.add
    local.set 8
    block  ;; label = @1
      local.get 5
      i32.load
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 8
    local.get 4
    i32.store
    local.get 7
    i32.const 60
    i32.add
    local.set 13
    block  ;; label = @1
      local.get 3
      i32.load
      local.tee 4
      local.get 3
      i32.load offset=4
      i32.eq
      br_if 0 (;@1;)
      local.get 7
      i32.load8_u offset=64
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 13
        local.get 4
        call $fn_550
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 4
        i32.load
        local.tee 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 1853300
        i32.eq
        br_if 0 (;@2;)
        local.get 4
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 13
      local.get 4
      i32.store
      local.get 7
      i32.const 1
      i32.store8 offset=64
    end
    local.get 0
    i32.const 0
    i32.store
    local.get 1
    i32.load offset=16
    local.tee 9
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      local.get 9
      call $fn_253
    end
    block  ;; label = @1
      local.get 9
      i32.const 16
      i32.add
      local.get 7
      i32.const 52
      i32.add
      call $fn_2359
      local.tee 16
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 16
        i32.load
        local.tee 11
        local.get 9
        i32.load offset=28
        local.tee 14
        i32.eq
        br_if 0 (;@2;)
        local.get 11
        i32.load offset=32
        local.tee 12
        local.set 4
        local.get 11
        i32.load offset=28
        local.tee 15
        if  ;; label = @3
          local.get 15
          local.get 12
          i32.store offset=32
          local.get 14
          local.set 4
        end
        block  ;; label = @3
          local.get 12
          if  ;; label = @4
            local.get 12
            local.get 15
            i32.store offset=28
            br 1 (;@3;)
          end
          local.get 9
          local.get 15
          i32.store offset=32
        end
        local.get 11
        local.get 4
        i32.store offset=32
        local.get 11
        i32.const 0
        i32.store offset=28
        local.get 4
        if  ;; label = @3
          local.get 4
          local.get 11
          i32.store offset=28
        end
        local.get 9
        local.get 11
        i32.store offset=28
        local.get 9
        i32.load offset=32
        br_if 0 (;@2;)
        local.get 9
        local.get 11
        i32.store offset=32
      end
      local.get 11
      i32.load offset=24
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 4
      local.set 10
    end
    local.get 9
    i32.const 1
    i32.atomic.rmw.add
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 9
      i32.const 1
      call $fn_255
    end
    local.get 8
    local.set 14
    block  ;; label = @1
      block  ;; label = @2
        local.get 16
        if  ;; label = @3
          local.get 0
          i32.load
          local.set 2
          local.get 0
          local.get 10
          i32.store
          local.get 2
          i32.eqz
          br_if 2 (;@1;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 7
        i32.const 40
        i32.add
        local.get 1
        call $fn_2361
        local.get 7
        i32.load offset=40
        local.tee 10
        local.get 7
        i32.load offset=44
        local.tee 11
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 5
              i32.load
              local.tee 8
              i32.load
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 4
                i32.const 0
                br 1 (;@5;)
              end
              i32.const 4
              call $allocate_or_abort_207
              local.tee 4
              local.get 8
              i32.const 8
              i32.add
              i32.store
              local.get 4
              i32.const 4
              i32.add
            end
            local.set 8
            local.get 7
            i32.const 36
            i32.add
            local.get 10
            i32.load
            local.tee 9
            local.get 3
            i32.load
            local.tee 12
            local.get 3
            i32.load offset=4
            i32.eq
            if (result i32)  ;; label = @5
              i32.const 0
            else
              local.get 12
              i32.load
              i32.const 8
              i32.add
            end
            local.get 7
            i32.const 76
            i32.add
            local.get 4
            local.get 8
            local.get 4
            i32.sub
            i32.const 2
            i32.shr_s
            local.get 2
            local.get 9
            i32.load
            i32.load offset=32
            call_indirect (type 13)
            local.get 7
            i32.load offset=36
            local.set 8
            local.get 7
            i32.const 0
            i32.store offset=36
            local.get 0
            i32.load
            local.set 9
            local.get 0
            local.get 8
            i32.store
            local.get 9
            if  ;; label = @5
              local.get 9
              i32.const -1
              i32.atomic.rmw.add offset=4
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 9
                local.get 9
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              block  ;; label = @6
                local.get 7
                i32.load offset=36
                local.tee 8
                i32.eqz
                br_if 0 (;@6;)
                local.get 8
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 8
                local.get 8
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 0
              i32.load
              local.set 8
            end
            local.get 4
            if  ;; label = @5
              local.get 4
              call $free
            end
            local.get 8
            i32.eqz
            if  ;; label = @5
              local.get 10
              i32.const 4
              i32.add
              local.tee 10
              local.get 11
              i32.ne
              br_if 1 (;@4;)
            end
          end
          local.get 7
          i32.load offset=40
          local.set 10
        end
        local.get 10
        if  ;; label = @3
          local.get 10
          local.tee 8
          local.get 7
          i32.load offset=44
          local.tee 4
          i32.ne
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 4
                i32.const 4
                i32.sub
                local.tee 4
                i32.load
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 2
                local.get 2
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              local.get 4
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 7
            i32.load offset=40
            local.set 8
          end
          local.get 7
          local.get 10
          i32.store offset=44
          local.get 7
          i32.load offset=48
          drop
          local.get 8
          call $free
        end
        local.get 1
        i32.load offset=16
        local.set 2
        local.get 7
        local.get 7
        i32.load8_u offset=56
        i32.store8 offset=16
        local.get 7
        local.get 7
        i32.load offset=52
        i32.store offset=12
        local.get 7
        i32.const 0
        i32.store8 offset=24
        local.get 7
        i32.const 0
        i32.store8 offset=20
        local.get 7
        i32.const 20
        i32.add
        local.set 3
        local.get 7
        i32.load8_u offset=64
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 3
          local.get 13
          call $fn_234
          drop
          local.get 7
          i32.const 1
          i32.store8 offset=24
        end
        local.get 7
        local.get 7
        i32.load offset=68
        i32.store offset=28
        local.get 7
        i32.const 32
        i32.add
        local.get 14
        call $fn_234
        local.get 7
        local.get 0
        i32.load
        i32.store offset=8
        local.get 7
        i32.const 40
        i32.add
        local.get 2
        local.get 7
        i32.const 12
        i32.add
        local.get 7
        i32.const 8
        i32.add
        call $fn_4580
        local.get 7
        i32.load offset=40
        local.set 2
        local.get 7
        i32.const 0
        i32.store offset=40
        local.get 0
        local.get 2
        i32.store
        block  ;; label = @3
          local.get 7
          i32.load offset=8
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        call $fn_209
        drop
        local.get 7
        i32.load8_u offset=24
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        call $fn_209
        drop
      end
      local.get 0
      i32.load
      local.set 10
    end
    block  ;; label = @1
      local.get 10
      i32.eqz
      br_if 0 (;@1;)
      local.get 6
      i32.load8_u offset=32
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 7
      i32.const 40
      i32.add
      local.get 1
      local.get 0
      local.get 6
      call $fn_3088
      local.get 7
      i32.load offset=40
      local.set 2
      local.get 7
      i32.const 0
      i32.store offset=40
      local.get 0
      i32.load
      local.set 1
      local.get 0
      local.get 2
      i32.store
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.atomic.rmw.add offset=4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get 7
      i32.load offset=40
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
    local.get 14
    call $fn_209
    drop
    local.get 7
    i32.load8_u offset=64
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 13
      call $fn_209
      drop
    end
    local.get 7
    i32.const 80
    i32.add
    global.set 0)
  ;; Function 4582
  ;; Public source: skia_private::THashTable<skia_private::THashMap<skia::textlayout::FontCollection::FaceCache::FamilyKey, std::__2::vector<sk_sp<SkTypeface>, std::__2::allocator<sk_sp<SkTypeface>>>, skia::textlayout::FontCollection::FaceCache::FamilyKey::Hasher>::Pair, skia::textlayout::FontCollection::FaceCache::FamilyKey, skia_private::THashMap<skia::textlayout::FontCollection::FaceCache::FamilyKey, std::__2::vector<sk_sp<SkTypeface>, std::__2::allocator<sk_sp<SkTypeface>>>, skia::textlayout::FontCollection::FaceCache::FamilyKey::Hasher>::Pair>::uncheckedSet(skia_private::THashMap<skia::textlayout::FontCollection::FaceCache::FamilyKey, std::__2::vector<sk_sp<SkTypeface>, std::__2::allocator<sk_sp<SkTypeface>>>, skia::textlayout::FontCollection::FaceCache::FamilyKey::Hasher>::Pair&&) | modules/skparagraph/src/FontCollection.cpp | match: exact
  (func $fn_4582 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 8
    global.set 0
    local.get 1
    call $fn_4577
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 16
      i32.add
      local.set 9
      i32.const 1
      local.get 2
      local.get 2
      i32.const 1
      i32.le_u
      select
      local.tee 6
      local.get 3
      i32.const 1
      i32.sub
      i32.and
      local.set 5
      loop  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 5
        i32.const 68
        i32.mul
        i32.add
        local.tee 2
        i32.load
        local.tee 3
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 4
          i32.add
          local.get 1
          call $fn_4576
          local.get 2
          local.get 6
          i32.store
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.add
          i32.store
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 3
          local.get 6
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 7
          local.get 1
          i32.load
          local.tee 4
          i32.sub
          local.get 2
          i32.load offset=8
          local.get 2
          i32.load offset=4
          local.tee 3
          i32.sub
          i32.ne
          br_if 0 (;@3;)
          local.get 4
          local.get 7
          i32.ne
          if  ;; label = @4
            loop  ;; label = @5
              local.get 4
              local.get 3
              call $fn_591
              i32.eqz
              br_if 2 (;@3;)
              local.get 3
              i32.const 4
              i32.add
              local.set 3
              local.get 4
              i32.const 4
              i32.add
              local.tee 4
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 1
          i32.load offset=12
          local.get 2
          i32.load offset=16
          i32.ne
          br_if 0 (;@3;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 1
              i32.load8_u offset=48
              local.tee 3
              local.get 2
              i32.load8_u offset=52
              i32.ne
              local.tee 4
              br_if 0 (;@5;)
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              local.get 2
              i32.const 20
              i32.add
              call $fn_1724
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 4
            br_if 1 (;@3;)
          end
          local.get 2
          i32.const 4
          i32.add
          local.set 0
          local.get 2
          i32.load
          if  ;; label = @4
            local.get 0
            call $fn_1943
            local.get 2
            i32.const 0
            i32.store
          end
          local.get 0
          local.get 1
          call $fn_4576
          local.get 2
          local.get 6
          i32.store
          br 2 (;@1;)
        end
        local.get 5
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.const 0
        local.get 5
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.set 5
        local.get 10
        i32.const 1
        i32.add
        local.tee 10
        local.get 2
        i32.lt_s
        br_if 0 (;@2;)
      end
    end
    local.get 8
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 4583
  (func $fn_4583 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 3
    i32.store offset=28
    local.get 4
    i32.const 16
    i32.add
    local.get 1
    call $fn_2361
    block  ;; label = @1
      local.get 4
      i32.load offset=16
      local.tee 3
      local.get 4
      i32.load offset=20
      local.tee 7
      i32.eq
      if  ;; label = @2
        i32.const 1
        local.set 6
        br 1 (;@1;)
      end
      block  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.load
          local.tee 1
          local.get 2
          i32.load
          i32.const 8
          i32.add
          local.get 4
          i32.const 28
          i32.add
          local.get 1
          i32.load
          i32.load offset=28
          call_indirect (type 6)
          local.get 0
          i32.load
          br_if 1 (;@2;)
          local.get 4
          i32.const 12
          i32.add
          local.get 3
          i32.load
          local.get 2
          i32.load
          i32.const 8
          i32.add
          call $fn_3535
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.load offset=12
              local.tee 1
              i32.eqz
              if  ;; label = @6
                i32.const 3
                local.set 1
                br 1 (;@5;)
              end
              block (result i32)  ;; label = @6
                local.get 1
                local.get 1
                i32.load
                i32.load offset=12
                call_indirect (type 1)
                i32.eqz
                if  ;; label = @7
                  i32.const 3
                  local.set 1
                  i32.const 0
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 8
                i32.add
                local.get 4
                i32.load offset=12
                local.tee 1
                local.get 4
                i32.const 28
                i32.add
                local.get 1
                i32.load
                i32.load offset=24
                call_indirect (type 4)
                local.get 4
                i32.load offset=8
                local.set 5
                local.get 4
                i32.const 0
                i32.store offset=8
                local.get 0
                i32.load
                local.set 1
                local.get 0
                local.get 5
                i32.store
                block  ;; label = @7
                  local.get 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.eq
                  if  ;; label = @8
                    local.get 1
                    local.get 1
                    i32.load
                    i32.load offset=8
                    call_indirect (type 0)
                  end
                  local.get 4
                  i32.load offset=8
                  local.tee 1
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const -1
                  i32.atomic.rmw.add offset=4
                  i32.const 1
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i32.load
                  i32.load offset=8
                  call_indirect (type 0)
                end
                local.get 0
                i32.load
                i32.const 0
                i32.ne
                local.tee 1
              end
              block  ;; label = @6
                local.get 4
                i32.load offset=12
                local.tee 5
                i32.eqz
                br_if 0 (;@6;)
                local.get 5
                i32.const -1
                i32.atomic.rmw.add offset=4
                i32.const 1
                i32.ne
                br_if 0 (;@6;)
                local.get 5
                local.get 5
                i32.load
                i32.load offset=8
                call_indirect (type 0)
              end
              br_if 1 (;@4;)
            end
            local.get 0
            i32.load
            local.tee 5
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            i32.const -1
            i32.atomic.rmw.add offset=4
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 5
            local.get 5
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 1
            br_table 0 (;@4;) 2 (;@2;) 2 (;@2;) 0 (;@4;) 2 (;@2;)
          end
          local.get 3
          i32.const 4
          i32.add
          local.tee 3
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 1
        local.set 6
      end
      local.get 4
      i32.load offset=16
      local.set 3
    end
    local.get 3
    if  ;; label = @1
      local.get 3
      local.set 2
      local.get 4
      i32.load offset=20
      local.tee 1
      local.get 3
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.const 4
            i32.sub
            local.tee 1
            i32.load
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
          local.get 1
          local.get 3
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        i32.load offset=16
        local.set 2
      end
      local.get 4
      local.get 3
      i32.store offset=20
      local.get 4
      i32.load offset=24
      drop
      local.get 2
      call $free
    end
    local.get 6
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 4584
  ;; Public source: skia_private::THashTable<skia_private::THashMap<skia::textlayout::FontCollection::FaceCache::FamilyKey, std::__2::vector<sk_sp<SkTypeface>, std::__2::allocator<sk_sp<SkTypeface>>>, skia::textlayout::FontCollection::FaceCache::FamilyKey::Hasher>::Pair, skia::textlayout::FontCollection::FaceCache::FamilyKey, skia_private::THashMap<skia::textlayout::FontCollection::FaceCache::FamilyKey, std::__2::vector<sk_sp<SkTypeface>, std::__2::allocator<sk_sp<SkTypeface>>>, skia::textlayout::FontCollection::FaceCache::FamilyKey::Hasher>::Pair>::find(skia::textlayout::FontCollection::FaceCache::FamilyKey const&) const | modules/skparagraph/src/FontCollection.cpp | match: exact
  (func $fn_4584 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 1
    call $fn_4577
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.const 0
      i32.le_s
      if  ;; label = @2
        i32.const 0
        local.set 2
        br 1 (;@1;)
      end
      local.get 1
      i32.const 16
      i32.add
      local.set 9
      i32.const 1
      local.get 2
      local.get 2
      i32.const 1
      i32.le_u
      select
      local.tee 10
      local.get 3
      i32.const 1
      i32.sub
      i32.and
      local.set 5
      loop  ;; label = @2
        local.get 0
        i32.load offset=8
        local.get 5
        i32.const 68
        i32.mul
        i32.add
        local.tee 3
        i32.load
        local.tee 2
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 2
          br 2 (;@1;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            local.get 10
            i32.ne
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=4
            local.tee 8
            local.get 1
            i32.load
            local.tee 4
            i32.sub
            local.get 3
            i32.load offset=8
            local.get 3
            i32.load offset=4
            local.tee 2
            i32.sub
            i32.ne
            br_if 0 (;@4;)
            local.get 4
            local.get 8
            i32.ne
            if  ;; label = @5
              loop  ;; label = @6
                local.get 4
                local.get 2
                call $fn_591
                i32.eqz
                br_if 2 (;@4;)
                local.get 2
                i32.const 4
                i32.add
                local.set 2
                local.get 4
                i32.const 4
                i32.add
                local.tee 4
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 1
            i32.load offset=12
            local.get 3
            i32.load offset=16
            i32.ne
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 1
              i32.load8_u offset=48
              local.tee 2
              local.get 3
              i32.load8_u offset=52
              local.tee 4
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 9
              local.get 3
              i32.const 20
              i32.add
              call $fn_1724
              i32.eqz
              br_if 1 (;@4;)
              local.get 3
              i32.const 4
              i32.add
              local.set 2
              br 4 (;@1;)
            end
            local.get 2
            local.get 4
            i32.eq
            br_if 1 (;@3;)
          end
          i32.const 0
          local.set 2
          local.get 5
          local.get 0
          i32.load offset=4
          local.tee 3
          i32.const 0
          local.get 5
          i32.const 0
          i32.le_s
          select
          i32.add
          i32.const 1
          i32.sub
          local.set 5
          local.get 7
          i32.const 1
          i32.add
          local.tee 7
          local.get 3
          i32.lt_s
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 3
      i32.const 4
      i32.add
      local.set 2
    end
    local.get 6
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 4585
  ;; Direct call path from pencil_paragraph_style_set_text_style
  (func $via_paragraph_style_set_text_style_4585 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 6
    local.get 0
    i32.load
    local.tee 4
    i32.sub
    i32.const 2
    i32.shr_s
    local.get 3
    i32.ge_u
    if  ;; label = @1
      local.get 3
      local.get 0
      i32.load offset=4
      local.tee 5
      local.get 4
      i32.sub
      local.tee 6
      i32.const 2
      i32.shr_s
      i32.gt_u
      if  ;; label = @2
        local.get 1
        local.get 6
        i32.add
        local.set 6
        local.get 4
        local.get 5
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 1
            call $fn_550
            local.get 4
            i32.const 4
            i32.add
            local.set 4
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load offset=4
          local.set 5
        end
        local.get 5
        local.set 1
        local.get 2
        local.get 6
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.const 1853300
              i32.eq
              br_if 0 (;@5;)
              local.get 3
              i32.const 1
              i32.atomic.rmw.add offset=4
              drop
            end
            local.get 1
            local.get 3
            i32.store
            local.get 1
            i32.const 4
            i32.add
            local.set 1
            local.get 6
            i32.const 4
            i32.add
            local.tee 6
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 0
        local.get 5
        local.get 1
        local.get 5
        i32.sub
        i32.add
        i32.store offset=4
        return
      end
      local.get 1
      local.get 2
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 4
          local.get 1
          call $fn_550
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=4
        local.set 5
      end
      local.get 4
      local.get 5
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 4
          local.get 5
          i32.const 4
          i32.sub
          call $fn_209
          local.tee 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 4
      i32.store offset=4
      return
    end
    local.get 4
    if  ;; label = @1
      local.get 4
      local.set 5
      local.get 0
      i32.load offset=4
      local.tee 6
      local.get 4
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 4
          local.get 6
          i32.const 4
          i32.sub
          call $fn_209
          local.tee 6
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=8
        drop
        local.get 0
        i32.load
        local.set 5
      end
      local.get 0
      local.get 4
      i32.store offset=4
      local.get 5
      call $free
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i64.const 0
      i64.store align=4
      i32.const 0
      local.set 6
    end
    block  ;; label = @1
      local.get 3
      i32.const 1073741824
      i32.ge_u
      br_if 0 (;@1;)
      i32.const 1073741823
      local.get 6
      i32.const 1
      i32.shr_s
      local.tee 5
      local.get 3
      local.get 3
      local.get 5
      i32.lt_u
      select
      local.get 6
      i32.const 2147483644
      i32.ge_u
      select
      local.tee 3
      i32.const 1073741824
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      i32.const 2
      i32.shl
      local.tee 3
      call $allocate_or_abort_207
      local.tee 4
      i32.store offset=4
      local.get 0
      local.get 4
      i32.store
      local.get 0
      local.get 3
      local.get 4
      i32.add
      i32.store offset=8
      local.get 1
      local.get 2
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
            local.tee 3
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.const 1853300
            i32.eq
            br_if 0 (;@4;)
            local.get 3
            i32.const 1
            i32.atomic.rmw.add offset=4
            drop
          end
          local.get 4
          local.get 3
          i32.store
          local.get 4
          i32.const 4
          i32.add
          local.set 4
          local.get 1
          i32.const 4
          i32.add
          local.tee 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 0
      local.get 4
      i32.store offset=4
      return
    end
    call $fn_225
    unreachable)
  ;; Function 4586
  ;; Public source: SkLRUCache<skia::textlayout::FontCollection::FallbackCache::Key, sk_sp<SkTypeface>, skia::textlayout::FontCollection::FallbackCache::Key::Hasher, SkNoOpPurge>::reset() | modules/skparagraph/src/FontCollection.cpp | match: close
  ;; Direct callers in the API: pencil_font_collection_clear_caches
  (func $fn_4586 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.load offset=12
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 2
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        i32.const 4
        i32.sub
        local.tee 6
        i32.load
        local.tee 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        local.get 3
        i32.const 3
        i32.shl
        i32.add
        local.set 1
        local.get 3
        i32.const 1
        i32.sub
        i32.const 536870911
        i32.and
        local.tee 3
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 1
          i32.const 32
          i32.sub
          local.set 7
          local.get 1
          i32.const 24
          i32.sub
          local.set 8
          local.get 1
          i32.const 16
          i32.sub
          local.set 9
          local.get 1
          i32.const 8
          i32.sub
          local.set 10
          local.get 1
          local.get 3
          i32.const 1
          i32.add
          local.tee 11
          i32.const 1073741820
          i32.and
          local.tee 5
          i32.const 3
          i32.shl
          i32.sub
          local.set 1
          i32.const 0
          local.set 3
          loop  ;; label = @4
            local.get 7
            local.get 3
            i32.const 3
            i32.shl
            local.tee 4
            i32.sub
            local.tee 12
            local.get 8
            local.get 4
            i32.sub
            local.tee 13
            local.get 9
            local.get 4
            i32.sub
            local.tee 14
            local.get 10
            local.get 4
            i32.sub
            local.tee 4
            v128.load32_zero
            v128.load32_lane 1
            v128.load32_lane 2
            v128.load32_lane 3
            v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
            i32x4.ne
            local.tee 15
            i32x4.extract_lane 0
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 4
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 1
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 14
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 2
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 13
              i32.const 0
              i32.store
            end
            local.get 15
            i32x4.extract_lane 3
            i32.const 1
            i32.and
            if  ;; label = @5
              local.get 12
              i32.const 0
              i32.store
            end
            local.get 3
            i32.const 4
            i32.add
            local.tee 3
            local.get 5
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 11
          i32.eq
          br_if 1 (;@2;)
        end
        loop  ;; label = @3
          local.get 1
          i32.const 8
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      call $free
    end
    local.get 0
    i32.load offset=16
    local.tee 1
    if  ;; label = @1
      loop  ;; label = @2
        local.get 1
        i32.load offset=32
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.load offset=28
          local.tee 3
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.store offset=32
            br 1 (;@3;)
          end
          local.get 0
          local.get 2
          i32.store offset=16
        end
        block  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 2
            local.get 3
            i32.store offset=28
            br 1 (;@3;)
          end
          local.get 0
          local.get 3
          i32.store offset=20
        end
        local.get 1
        i64.const 0
        i64.store offset=28 align=4
        block  ;; label = @3
          local.get 1
          i32.load offset=24
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 1
        i32.const 20
        i32.add
        call $fn_209
        drop
        local.get 1
        i32.load8_u offset=12
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.const 8
          i32.add
          call $fn_209
          drop
        end
        local.get 1
        call $free
        local.get 0
        i32.load offset=16
        local.tee 1
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4587
  ;; Initial table slot: 4829
  (func $fn_4587 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    local.get 0
    i32.const 1826708
    i32.store
    local.get 0
    i32.const 56
    i32.add
    local.tee 4
    i32.load offset=40
    local.set 7
    local.get 4
    i32.const 0
    i32.store offset=40
    local.get 7
    if  ;; label = @1
      local.get 7
      i32.load offset=16
      local.tee 3
      if  ;; label = @2
        loop  ;; label = @3
          local.get 3
          i32.load offset=396
          local.set 2
          block  ;; label = @4
            local.get 3
            i32.load offset=392
            local.tee 1
            if  ;; label = @5
              local.get 1
              local.get 2
              i32.store offset=396
              br 1 (;@4;)
            end
            local.get 7
            local.get 2
            i32.store offset=16
          end
          block  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 2
              local.get 1
              i32.store offset=392
              br 1 (;@4;)
            end
            local.get 7
            local.get 1
            i32.store offset=20
          end
          local.get 3
          i32.const 0
          i32.store offset=396
          local.get 3
          i32.load offset=388
          local.set 2
          local.get 3
          i64.const 0
          i64.store offset=388 align=4
          local.get 2
          if  ;; label = @4
            local.get 2
            i32.load
            local.set 1
            local.get 2
            i32.const 0
            i32.store
            local.get 1
            if  ;; label = @5
              local.get 1
              call $fn_3273
              call $free
            end
            local.get 2
            call $free
          end
          local.get 3
          call $fn_1722
          call $free
          local.get 7
          i32.load offset=16
          local.tee 3
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.load offset=12
      local.set 6
      local.get 7
      i32.const 0
      i32.store offset=12
      local.get 6
      if  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.const 4
          i32.sub
          local.tee 12
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          local.set 3
          local.get 1
          i32.const 1
          i32.sub
          i32.const 536870911
          i32.and
          local.tee 1
          i32.const 3
          i32.ge_u
          if  ;; label = @4
            local.get 3
            i32.const 32
            i32.sub
            local.set 13
            local.get 3
            i32.const 24
            i32.sub
            local.set 14
            local.get 3
            i32.const 16
            i32.sub
            local.set 15
            local.get 3
            i32.const 8
            i32.sub
            local.set 16
            local.get 3
            local.get 1
            i32.const 1
            i32.add
            local.tee 8
            i32.const 1073741820
            i32.and
            local.tee 11
            i32.const 3
            i32.shl
            i32.sub
            local.set 3
            loop  ;; label = @5
              local.get 13
              local.get 10
              i32.const 3
              i32.shl
              local.tee 1
              i32.sub
              local.tee 9
              local.get 14
              local.get 1
              i32.sub
              local.tee 5
              local.get 15
              local.get 1
              i32.sub
              local.tee 2
              local.get 16
              local.get 1
              i32.sub
              local.tee 1
              v128.load32_zero
              v128.load32_lane 1
              v128.load32_lane 2
              v128.load32_lane 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i32x4.ne
              local.tee 18
              i32x4.extract_lane 0
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 1
                i32.const 0
                i32.store
              end
              local.get 18
              i32x4.extract_lane 1
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 2
                i32.const 0
                i32.store
              end
              local.get 18
              i32x4.extract_lane 2
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 5
                i32.const 0
                i32.store
              end
              local.get 18
              i32x4.extract_lane 3
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 9
                i32.const 0
                i32.store
              end
              local.get 10
              i32.const 4
              i32.add
              local.tee 10
              local.get 11
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 8
            local.get 11
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 3
            i32.const 8
            i32.sub
            local.tee 3
            i32.load
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.store
            end
            local.get 3
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 12
        call $free
      end
      local.get 7
      call $free
    end
    i32.const 16
    local.set 3
    block  ;; label = @1
      local.get 4
      i32.load offset=32
      local.tee 1
      local.get 4
      i32.const 16
      i32.add
      i32.ne
      if  ;; label = @2
        i32.const 20
        local.set 3
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 1
      local.get 1
      i32.load
      local.get 3
      i32.add
      i32.load
      call_indirect (type 0)
    end
    local.get 4
    call $fn_339
    drop
    local.get 0
    i32.load offset=40
    local.tee 2
    if  ;; label = @1
      local.get 2
      local.tee 1
      local.get 0
      i32.load offset=44
      local.tee 5
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          local.get 5
          i32.const 4
          i32.sub
          call $fn_209
          local.tee 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        i32.load offset=40
        local.set 1
      end
      local.get 0
      local.get 2
      i32.store offset=44
      local.get 0
      i32.load offset=48
      drop
      local.get 1
      call $free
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
      i32.load offset=8
      call_indirect (type 0)
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=32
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
      i32.load offset=28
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
      i32.load offset=24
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
    i32.load offset=16
    local.set 4
    local.get 0
    i32.const 0
    i32.store offset=16
    local.get 4
    if  ;; label = @1
      local.get 4
      i32.load offset=28
      local.tee 2
      if  ;; label = @2
        loop  ;; label = @3
          local.get 2
          i32.load offset=32
          local.set 5
          block  ;; label = @4
            local.get 2
            i32.load offset=28
            local.tee 1
            if  ;; label = @5
              local.get 1
              local.get 5
              i32.store offset=32
              br 1 (;@4;)
            end
            local.get 4
            local.get 5
            i32.store offset=28
          end
          block  ;; label = @4
            local.get 5
            if  ;; label = @5
              local.get 5
              local.get 1
              i32.store offset=28
              br 1 (;@4;)
            end
            local.get 4
            local.get 1
            i32.store offset=32
          end
          local.get 2
          i64.const 0
          i64.store offset=28 align=4
          block  ;; label = @4
            local.get 2
            i32.load offset=24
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
          i32.const 20
          i32.add
          call $fn_209
          drop
          local.get 2
          i32.load8_u offset=12
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.const 8
            i32.add
            call $fn_209
            drop
          end
          local.get 2
          call $free
          local.get 4
          i32.load offset=28
          local.tee 2
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.load offset=24
      local.set 6
      local.get 4
      i32.const 0
      i32.store offset=24
      local.get 6
      if  ;; label = @2
        block  ;; label = @3
          local.get 6
          i32.const 4
          i32.sub
          local.tee 11
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 6
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          local.set 2
          local.get 1
          i32.const 1
          i32.sub
          i32.const 536870911
          i32.and
          local.tee 1
          i32.const 3
          i32.ge_u
          if  ;; label = @4
            local.get 2
            i32.const 32
            i32.sub
            local.set 12
            local.get 2
            i32.const 24
            i32.sub
            local.set 13
            local.get 2
            i32.const 16
            i32.sub
            local.set 14
            local.get 2
            i32.const 8
            i32.sub
            local.set 15
            local.get 2
            local.get 1
            i32.const 1
            i32.add
            local.tee 16
            i32.const 1073741820
            i32.and
            local.tee 10
            i32.const 3
            i32.shl
            i32.sub
            local.set 2
            loop  ;; label = @5
              local.get 12
              local.get 17
              i32.const 3
              i32.shl
              local.tee 1
              i32.sub
              local.tee 8
              local.get 13
              local.get 1
              i32.sub
              local.tee 9
              local.get 14
              local.get 1
              i32.sub
              local.tee 5
              local.get 15
              local.get 1
              i32.sub
              local.tee 1
              v128.load32_zero
              v128.load32_lane 1
              v128.load32_lane 2
              v128.load32_lane 3
              v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
              i32x4.ne
              local.tee 18
              i32x4.extract_lane 0
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 1
                i32.const 0
                i32.store
              end
              local.get 18
              i32x4.extract_lane 1
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 5
                i32.const 0
                i32.store
              end
              local.get 18
              i32x4.extract_lane 2
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 9
                i32.const 0
                i32.store
              end
              local.get 18
              i32x4.extract_lane 3
              i32.const 1
              i32.and
              if  ;; label = @6
                local.get 8
                i32.const 0
                i32.store
              end
              local.get 17
              i32.const 4
              i32.add
              local.tee 17
              local.get 10
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 10
            local.get 16
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 2
            i32.const 8
            i32.sub
            local.tee 2
            i32.load
            if  ;; label = @5
              local.get 2
              i32.const 0
              i32.store
            end
            local.get 2
            local.get 6
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 11
        call $free
      end
      local.get 4
      call $fn_339
      call $free
    end
    local.get 0
    i32.load offset=12
    local.set 2
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 2
    if  ;; label = @1
      local.get 2
      i32.load offset=20
      local.set 1
      local.get 2
      i32.const 0
      i32.store offset=20
      local.get 1
      if  ;; label = @2
        local.get 1
        call $via_font_collection_clear_caches_3090
      end
      local.get 2
      call $fn_339
      call $free
    end
    local.get 0
    i32.load offset=8
    local.set 8
    local.get 0
    i32.const 0
    i32.store offset=8
    local.get 8
    if  ;; label = @1
      local.get 8
      i32.load offset=20
      local.set 9
      local.get 8
      i32.const 0
      i32.store offset=20
      local.get 9
      if  ;; label = @2
        local.get 9
        i32.const 4
        i32.sub
        local.tee 5
        i32.load
        local.tee 1
        if  ;; label = @3
          local.get 9
          local.get 1
          i32.const 68
          i32.mul
          i32.add
          local.set 2
          loop  ;; label = @4
            local.get 2
            i32.const 68
            i32.sub
            local.tee 1
            i32.load
            if  ;; label = @5
              local.get 2
              i32.const -64
              i32.add
              call $fn_1943
              local.get 1
              i32.const 0
              i32.store
            end
            local.get 1
            local.tee 2
            local.get 9
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 5
        call $free
      end
      local.get 8
      call $fn_339
      call $free
    end
    local.get 0)
  ;; Function 4588
  ;; Public source: skia_private::THashTable<SkLRUCache<unsigned int, GrGLGpu::SamplerObjectCache::Sampler, SkGoodHash, SkNoOpPurge>::Entry*, unsigned int, SkLRUCache<unsigned int, GrGLGpu::SamplerObjectCache::Sampler, SkGoodHash, SkNoOpPurge>::Traits>::removeIfExists(unsigned int const&) | src/gpu/ganesh/gl/GrGLGpu.cpp | match: exact
  (func $fn_4588 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.const 0
    i32.le_s
    if  ;; label = @1
      return
    end
    i32.const 1
    local.get 1
    i32.load
    local.tee 3
    i32.const 16
    i32.shr_u
    local.get 3
    i32.xor
    i32.const -2048144789
    i32.mul
    local.tee 1
    i32.const 13
    i32.shr_u
    local.get 1
    i32.xor
    i32.const -1028477387
    i32.mul
    local.tee 1
    i32.const 16
    i32.shr_u
    local.get 1
    i32.xor
    local.tee 1
    local.get 1
    i32.const 1
    i32.le_u
    select
    local.tee 5
    local.get 2
    i32.const 1
    i32.sub
    i32.and
    local.set 1
    local.get 0
    i32.load offset=8
    local.set 7
    loop  ;; label = @1
      local.get 7
      local.get 1
      i32.const 3
      i32.shl
      i32.add
      local.tee 4
      i32.load
      local.set 6
      local.get 6
      i32.eqz
      if  ;; label = @2
        return
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 5
          local.get 6
          i32.ne
          br_if 0 (;@3;)
          local.get 3
          local.get 4
          i32.load offset=4
          i32.load
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 0
          i32.load
          i32.const 1
          i32.sub
          i32.store
          local.get 7
          local.get 1
          local.get 2
          i32.const 0
          local.get 1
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
          local.set 5
          loop  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.load
                local.tee 8
                if  ;; label = @7
                  local.get 1
                  local.set 6
                  local.get 2
                  i32.const 1
                  i32.sub
                  local.set 9
                  local.get 3
                  local.set 1
                  loop  ;; label = @8
                    local.get 6
                    local.get 8
                    local.get 9
                    i32.and
                    local.tee 3
                    i32.gt_s
                    local.get 1
                    local.get 3
                    i32.le_s
                    local.tee 10
                    i32.and
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      local.get 6
                      i32.le_s
                      br_if 3 (;@6;)
                      local.get 3
                      local.get 6
                      i32.lt_s
                      local.get 10
                      i32.or
                      i32.eqz
                      br_if 3 (;@6;)
                    end
                    local.get 7
                    local.get 1
                    local.get 2
                    i32.const 0
                    local.get 1
                    i32.const 0
                    i32.le_s
                    select
                    i32.add
                    i32.const 1
                    i32.sub
                    local.tee 1
                    i32.const 3
                    i32.shl
                    i32.add
                    local.tee 5
                    i32.load
                    local.tee 8
                    br_if 0 (;@8;)
                  end
                end
                local.get 4
                i32.load
                if  ;; label = @7
                  local.get 4
                  i32.const 0
                  i32.store
                end
                local.get 2
                i32.const 5
                i32.ge_s
                br_if 1 (;@5;)
                return
              end
              local.get 1
              local.get 6
              i32.ne
              if  ;; label = @6
                block  ;; label = @7
                  local.get 4
                  i32.load
                  if  ;; label = @8
                    local.get 4
                    local.get 5
                    i32.load offset=4
                    i32.store offset=4
                    local.get 0
                    i32.load offset=8
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 4
                  local.get 5
                  i32.load offset=4
                  i32.store offset=4
                end
                local.get 4
                local.get 8
                i32.store
                local.get 0
                i32.load offset=4
                local.set 2
              end
              local.get 7
              local.get 1
              i32.const 3
              i32.shl
              i32.add
              local.set 4
              local.get 7
              local.get 1
              local.get 2
              i32.const 0
              local.get 1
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
              local.set 5
              br 1 (;@4;)
            end
          end
          local.get 0
          i32.load
          i32.const 2
          i32.shl
          local.get 2
          i32.gt_s
          br_if 1 (;@2;)
          local.get 0
          local.get 2
          i32.const 1
          i32.shr_u
          call $fn_3091
          return
        end
        local.get 1
        local.get 2
        i32.const 0
        local.get 1
        i32.const 0
        i32.le_s
        select
        i32.add
        i32.const 1
        i32.sub
        local.set 1
        local.get 8
        i32.const 1
        i32.add
        local.tee 8
        local.get 2
        i32.ne
        br_if 1 (;@1;)
      end
    end)
  ;; Function 4589
  ;; Initial table slot: 4810, 6534
  (func $fn_4589 (type 0) (param i32)
    (local i32)
    block  ;; label = @1
      local.get 0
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
  ;; Function 4590
  ;; Public source: (anonymous namespace)::RunIteratorQueue::advanceRuns() | modules/skshaper/src/SkShaper_harfbuzz.cpp | match: exact
  (func $fn_4590 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=12
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=4
        i32.load
        local.tee 1
        local.get 1
        i32.load
        i32.load offset=16
        call_indirect (type 1)
        local.tee 10
        br_if 1 (;@1;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=12
        call_indirect (type 1)
        local.set 11
        local.get 0
        i32.load offset=12
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 0
          i32.load offset=4
          i32.load
          local.tee 9
          local.get 9
          i32.load
          i32.load offset=12
          call_indirect (type 1)
          local.get 11
          i32.gt_u
          br_if 2 (;@1;)
          local.get 0
          i32.load offset=12
          local.tee 1
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=4
          local.tee 2
          i64.load32_u offset=4
          local.set 13
          block  ;; label = @4
            local.get 1
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store offset=12
              br 1 (;@4;)
            end
            local.get 2
            local.get 2
            local.get 1
            i32.const 3
            i32.shl
            i32.add
            i32.const 8
            i32.sub
            i64.load align=4
            i64.store align=4
            local.get 0
            local.get 0
            i32.load offset=12
            local.tee 1
            i32.const 1
            i32.sub
            local.tee 6
            i32.store offset=12
            local.get 1
            i32.const 3
            i32.lt_s
            br_if 0 (;@4;)
            i32.const 0
            local.set 3
            i32.const 1
            local.set 1
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 0
              i32.load offset=4
              local.set 4
              block  ;; label = @6
                local.get 6
                local.get 3
                i32.const 2
                i32.add
                local.tee 3
                i32.le_s
                if  ;; label = @7
                  local.get 2
                  i32.const 0
                  i32.lt_s
                  br_if 5 (;@2;)
                  local.get 2
                  local.get 6
                  i32.ge_s
                  br_if 5 (;@2;)
                  block  ;; label = @8
                    local.get 4
                    local.get 1
                    i32.const 3
                    i32.shl
                    local.tee 3
                    i32.add
                    local.tee 6
                    i32.load
                    local.tee 5
                    local.get 5
                    i32.load
                    i32.load offset=12
                    call_indirect (type 1)
                    local.tee 5
                    local.get 4
                    local.get 2
                    i32.const 3
                    i32.shl
                    local.tee 7
                    i32.add
                    local.tee 4
                    i32.load
                    local.tee 8
                    local.get 8
                    i32.load
                    i32.load offset=12
                    call_indirect (type 1)
                    local.tee 8
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 8
                    i32.ne
                    br_if 2 (;@6;)
                    local.get 6
                    i32.load offset=4
                    local.get 4
                    i32.load offset=4
                    i32.lt_s
                    br_if 0 (;@8;)
                    br 2 (;@6;)
                  end
                  local.get 1
                  local.get 0
                  i32.load offset=12
                  local.tee 4
                  i32.ge_s
                  br_if 5 (;@2;)
                  local.get 2
                  local.get 4
                  i32.ge_u
                  br_if 5 (;@2;)
                  local.get 0
                  i32.load offset=4
                  local.tee 1
                  local.get 3
                  i32.add
                  local.tee 2
                  i64.load align=4
                  local.set 12
                  local.get 2
                  local.get 1
                  local.get 7
                  i32.add
                  local.tee 1
                  i64.load align=4
                  i64.store align=4
                  local.get 1
                  local.get 12
                  i64.store align=4
                  br 3 (;@4;)
                end
                local.get 2
                i32.const -2
                i32.le_s
                br_if 4 (;@2;)
                local.get 2
                i32.const 0
                i32.lt_s
                br_if 4 (;@2;)
                local.get 4
                local.get 3
                i32.const 3
                i32.shl
                i32.add
                local.tee 6
                i32.load
                local.tee 5
                local.get 5
                i32.load
                i32.load offset=12
                call_indirect (type 1)
                local.tee 5
                local.get 4
                local.get 1
                i32.const 3
                i32.shl
                i32.add
                local.tee 4
                i32.load
                local.tee 7
                local.get 7
                i32.load
                i32.load offset=12
                call_indirect (type 1)
                local.tee 7
                i32.ge_u
                if  ;; label = @7
                  local.get 5
                  local.get 7
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 6
                  i32.load offset=4
                  local.get 4
                  i32.load offset=4
                  i32.ge_s
                  br_if 1 (;@6;)
                end
                local.get 3
                local.set 1
              end
              local.get 1
              local.get 0
              i32.load offset=12
              local.tee 3
              i32.ge_s
              br_if 3 (;@2;)
              local.get 2
              local.get 3
              i32.ge_s
              br_if 3 (;@2;)
              local.get 0
              i32.load offset=4
              local.tee 3
              local.get 1
              i32.const 3
              i32.shl
              local.tee 4
              i32.add
              local.tee 6
              i32.load
              local.tee 5
              local.get 5
              i32.load
              i32.load offset=12
              call_indirect (type 1)
              local.tee 5
              local.get 3
              local.get 2
              i32.const 3
              i32.shl
              local.tee 7
              i32.add
              local.tee 3
              i32.load
              local.tee 8
              local.get 8
              i32.load
              i32.load offset=12
              call_indirect (type 1)
              local.tee 8
              i32.ge_u
              if  ;; label = @6
                local.get 5
                local.get 8
                i32.ne
                br_if 2 (;@4;)
                local.get 6
                i32.load offset=4
                local.get 3
                i32.load offset=4
                i32.ge_s
                br_if 2 (;@4;)
              end
              local.get 1
              local.get 0
              i32.load offset=12
              local.tee 3
              i32.ge_s
              br_if 3 (;@2;)
              local.get 2
              local.get 3
              i32.ge_u
              br_if 3 (;@2;)
              local.get 0
              i32.load offset=4
              local.tee 2
              local.get 4
              i32.add
              local.tee 3
              i64.load align=4
              local.set 12
              local.get 3
              local.get 2
              local.get 7
              i32.add
              local.tee 2
              i64.load align=4
              i64.store align=4
              local.get 2
              local.get 12
              i64.store align=4
              local.get 1
              local.tee 2
              i32.const 1
              i32.shl
              local.tee 3
              i32.const 1
              i32.or
              local.tee 1
              local.get 0
              i32.load offset=12
              local.tee 6
              i32.lt_s
              br_if 0 (;@5;)
            end
          end
          local.get 9
          local.get 9
          i32.load
          i32.load offset=8
          call_indirect (type 0)
          local.get 0
          local.get 9
          i64.extend_i32_u
          local.get 13
          i64.const 32
          i64.shl
          i64.or
          call $fn_748
          local.get 0
          i32.load offset=12
          i32.const 0
          i32.gt_s
          br_if 0 (;@3;)
        end
      end
      unreachable
    end
    local.get 10
    i32.const 1
    i32.xor)
  ;; Function 4591
  (func $fn_4591 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load
      i32.eqz
      br_if 0 (;@1;)
      call $fn_3096
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 0
      i32.const 20
      call $allocate_or_abort_207
      local.set 2
      local.get 0
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 1
      i32.load
      local.set 3
      local.get 1
      i32.const 0
      i32.store
      local.get 2
      i32.const 1826464
      i32.store
      local.get 2
      i32.const 1826604
      i32.store
      local.get 0
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.atomic.rmw.add offset=4
        drop
      end
      local.get 2
      local.get 0
      i32.store offset=4
      local.get 2
      i32.const 8
      i32.add
      local.set 1
      block  ;; label = @2
        local.get 3
        if  ;; label = @3
          local.get 1
          local.get 3
          i32.store
          br 1 (;@2;)
        end
        local.get 1
        call $fn_2630
      end
      local.get 2
      local.get 4
      i32.store offset=12
      i32.const 64149
      i32.const -1
      call $fn_2458
      local.set 1
      local.get 2
      i32.const 1826640
      i32.store
      local.get 2
      local.get 1
      i32.store offset=16
      local.get 0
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
    local.get 2)
  ;; Function 4592
  ;; Direct call path from pencil_font_collection_clear_caches
  ;; Direct callers in the API: pencil_font_collection_clear_caches
  (func $via_font_collection_clear_caches_4592 (type 0) (param i32)
    block  ;; label = @1
      i32.const 1859584
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1859584
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1859584
      i32.const 257
      i32.store16 align=1
    end
    block  ;; label = @1
      i32.const 1859616
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1859616
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1859592
      i64.const 0
      i64.store align=4
      i32.const 1859588
      i32.const 100
      i32.store
      i32.const 1859600
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      i32.const 1859616
      i32.const 257
      i32.store16 align=1
    end
    local.get 0
    i32.const 1826584
    i32.store offset=4
    local.get 0
    i32.const 1859588
    i32.store
    i32.const 1826584
    i32.const 1
    i32.atomic.rmw.sub
    i32.const 0
    i32.le_s
    if  ;; label = @1
      i32.const 1826584
      call $fn_253
    end)
  ;; Function 4593
  ;; Public source: SkShapers::HB::ScriptRunIterator(char const*, unsigned long) | modules/skshaper/src/SkShaper_harfbuzz.cpp | match: likely
  (func $fn_4593 (type 3) (param i32 i32) (result i32)
    (local i32)
    i32.const 20
    call $allocate_or_abort_207
    local.tee 2
    i32.const 1517976186
    i32.store offset=16
    local.get 2
    local.get 0
    local.get 1
    i32.add
    i32.store offset=12
    local.get 2
    local.get 0
    i32.store offset=8
    local.get 2
    local.get 0
    i32.store offset=4
    local.get 2
    i32.const 1826676
    i32.store
    local.get 2)
  ;; Function 4594
  ;; Public source: FontMgrRunIterator::atEnd() const | modules/skshaper/src/SkShaper.cpp | match: exact
  ;; Initial table slot: 4795, 4827
  (func $fn_4594 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load offset=12
    i32.eq)
  ;; Function 4595
  ;; Public source: FontMgrRunIterator::endOfCurrentRun() const | modules/skshaper/src/SkShaper.cpp | match: exact
  ;; Initial table slot: 4794, 4826
  (func $fn_4595 (type 1) (param i32) (result i32)
    local.get 0
    i32.load offset=4
    local.get 0
    i32.load offset=8
    i32.sub)
  ;; Function 4596
  ;; Public source: SkShaper::MakeStdLanguageRunIterator(char const*, unsigned long) | modules/skshaper/src/SkShaper.cpp | match: exact
  (func $fn_4596 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 4
    i32.add
    local.tee 3
    local.get 1
    call $fn_3650
    local.tee 4
    i32.load
    i32.const 144
    i32.add
    call $fn_2687
    local.get 1
    i32.load offset=4
    local.set 5
    local.get 1
    i32.load8_s offset=15
    local.set 6
    i32.const 16
    call $allocate_or_abort_207
    local.tee 2
    local.get 0
    i32.eqz
    i32.store8 offset=8
    local.get 2
    local.get 0
    i32.store offset=4
    local.get 2
    i32.const 1826560
    i32.store
    local.get 2
    i32.const 12
    i32.add
    local.get 5
    local.get 3
    local.get 6
    i32.const 0
    i32.lt_s
    select
    call $fn_236
    drop
    local.get 1
    i32.load8_s offset=15
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 1
      i32.load offset=12
      drop
      local.get 1
      i32.load offset=4
      call $free
    end
    local.get 4
    call $fn_1255
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 4597
  (func $fn_4597 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    i32.const 76
    call $allocate_or_abort_207
    local.set 4
    local.get 3
    i32.load
    local.set 5
    local.get 3
    i32.const 0
    i32.store
    local.get 6
    local.get 5
    i32.store offset=12
    local.get 2
    i32.load
    local.tee 3
    local.get 3
    i32.load
    i32.load offset=20
    call_indirect (type 1)
    local.set 3
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 4
    local.get 0
    i32.store offset=8
    local.get 4
    local.get 0
    i32.store offset=4
    local.get 4
    local.get 0
    local.get 1
    i32.add
    i32.store offset=12
    local.get 4
    i32.const 1826528
    i32.store
    local.get 6
    i32.load offset=12
    local.set 0
    local.get 6
    i32.const 0
    i32.store offset=12
    local.get 4
    local.get 0
    i32.store offset=16
    block  ;; label = @1
      local.get 2
      i32.load
      local.tee 0
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 0
        i32.store offset=20
        local.get 4
        local.get 2
        i64.load offset=4 align=4
        i64.store offset=24 align=4
        local.get 4
        local.get 2
        i64.load offset=11 align=1
        i64.store offset=31 align=1
        br 1 (;@1;)
      end
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 4
      local.get 0
      i32.store offset=20
      local.get 4
      local.get 2
      i64.load offset=4 align=4
      i64.store offset=24 align=4
      local.get 4
      local.get 2
      i64.load offset=11 align=1
      i64.store offset=31 align=1
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 4
    local.get 0
    i32.store offset=40
    local.get 4
    local.get 4
    i64.load offset=24 align=4
    i64.store offset=44 align=4
    local.get 4
    local.get 4
    i64.load offset=31 align=1
    i64.store offset=51 align=1
    local.get 4
    i32.const 0
    i32.store offset=72
    local.get 4
    local.get 3
    i32.store offset=68
    local.get 4
    i32.const 0
    i32.store offset=64
    local.get 4
    i32.const 0
    i32.store offset=60
    local.get 2
    i32.load
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 4
    i32.const 40
    i32.add
    local.get 5
    local.get 1
    i32.store offset=12
    local.get 4
    i32.const 20
    i32.add
    local.get 5
    i32.const 12
    i32.add
    call $via_font_set_typeface_1537
    block  ;; label = @1
      local.get 5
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
    local.get 5
    i32.const 0
    i32.store offset=8
    local.get 5
    i32.const 8
    i32.add
    call $via_font_set_typeface_1537
    block  ;; label = @1
      local.get 5
      i32.load offset=8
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
    local.get 5
    i32.const 16
    i32.add
    global.set 0
    local.get 4
    block  ;; label = @1
      local.get 6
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
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 4598
  (func $fn_4598 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.eqz
      br_if 0 (;@1;)
      i32.const 0
      i32.const 0
      local.get 1
      local.get 2
      call $fn_1836
      local.tee 5
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.shl
      call $allocate_or_abort_207
      local.tee 6
      local.get 5
      local.get 1
      local.get 2
      call $fn_1836
      drop
      local.get 0
      i32.load
      local.tee 0
      local.get 6
      local.get 5
      local.get 3
      i32.const 1
      i32.and
      local.get 0
      i32.load
      i32.load offset=68
      call_indirect (type 8)
      local.tee 0
      if  ;; label = @2
        i32.const 28
        call $allocate_or_abort_207
        local.tee 4
        i32.const 0
        i32.store8 offset=24
        local.get 4
        i32.const 0
        i32.store offset=20
        local.get 4
        local.get 1
        local.get 2
        i32.add
        i32.store offset=16
        local.get 4
        local.get 1
        i32.store offset=12
        local.get 4
        local.get 1
        i32.store offset=8
        local.get 4
        local.get 0
        i32.store offset=4
        local.get 4
        i32.const 1826432
        i32.store
      end
      local.get 6
      call $free
    end
    local.get 4)
  ;; Function 4599
  ;; Public source: hb_buffer_t::message_impl(hb_font_t*, char const*, void*) | third_party/externals/harfbuzz/src/hb-buffer.cc | match: exact
  (func $fn_4599 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 4
    global.set 0
    local.get 0
    local.get 0
    i32.load offset=208
    i32.const 1
    i32.add
    i32.store offset=208
    local.get 4
    i32.const 100
    local.get 2
    local.get 3
    call $fn_1256
    drop
    local.get 0
    local.get 1
    local.get 4
    local.get 0
    i32.load offset=192
    local.get 0
    i32.load offset=188
    call_indirect (type 8)
    local.get 0
    local.get 0
    i32.load offset=208
    i32.const 1
    i32.sub
    i32.store offset=208
    local.get 4
    i32.const 112
    i32.add
    global.set 0
    i32.const 0
    i32.ne)

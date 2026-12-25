  ;; Function 11378
  ;; Exports: Eh = pencil_path_get_segments
  (func $pencil_path_get_segments (type 3) (param $path i32) (param $lengthOut i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 i64)
    global.get 0
    i32.const 192
    i32.sub
    local.tee 9
    global.set 0
    local.get 9
    local.get $path
    i32.load
    i64.load offset=52 align=4
    i64.store align=4
    block  ;; label = @1
      local.get 9
      i32.load offset=4
      local.tee 2
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 9
      local.get $path
      i32.load
      i64.load offset=36 align=4
      i64.store align=4
      local.get 9
      i32.load offset=4
      local.tee 6
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 6
        i32.const 1
        i32.shl
        local.get 2
        i32.add
        local.tee 6
        if  ;; label = @3
          local.get 6
          i32.const 1073741824
          i32.ge_u
          br_if 1 (;@2;)
          local.get 6
          i32.const 2
          i32.shl
          local.tee 6
          call $allocate_or_abort_207
          local.tee 3
          local.get 6
          i32.add
          local.set 8
        end
        local.get 9
        i32.const 124
        i32.add
        local.get $path
        i32.const 0
        call $fn_651
        local.set 13
        local.get 9
        i32.const 80
        i32.add
        i32.const 8
        i32.or
        local.set 14
        local.get 3
        local.set 2
        loop  ;; label = @3
          local.get 3
          local.set $path
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 13
                            local.get 9
                            i32.const 80
                            i32.add
                            call $fn_5704
                            br_table 0 (;@12;) 1 (;@11;) 2 (;@10;) 3 (;@9;) 4 (;@8;) 5 (;@7;) 6 (;@6;) 9 (;@3;)
                          end
                          block  ;; label = @12
                            local.get 2
                            local.get 8
                            i32.lt_u
                            if  ;; label = @13
                              local.get 2
                              i32.const 0
                              i32.store
                              local.get 2
                              i32.const 4
                              i32.add
                              local.set 2
                              br 1 (;@12;)
                            end
                            local.get 2
                            local.get $path
                            i32.sub
                            local.tee 5
                            i32.const 2
                            i32.shr_s
                            local.tee 2
                            i32.const 1
                            i32.add
                            local.tee 4
                            i32.const 1073741824
                            i32.ge_u
                            br_if 10 (;@2;)
                            local.get 5
                            i32.const 1073741823
                            local.get 8
                            local.get $path
                            i32.sub
                            local.tee 6
                            i32.const 1
                            i32.shr_s
                            local.tee 3
                            local.get 4
                            local.get 3
                            local.get 4
                            i32.gt_u
                            select
                            local.get 6
                            i32.const 2147483644
                            i32.ge_u
                            select
                            local.tee 7
                            if (result i32)  ;; label = @13
                              local.get 7
                              i32.const 1073741824
                              i32.ge_u
                              br_if 8 (;@5;)
                              local.get 7
                              i32.const 2
                              i32.shl
                              call $allocate_or_abort_207
                            else
                              i32.const 0
                            end
                            local.tee 6
                            i32.add
                            local.tee 4
                            i32.const 0
                            i32.store
                            local.get 4
                            local.get 2
                            i32.const 2
                            i32.shl
                            i32.sub
                            local.set 3
                            local.get 5
                            if  ;; label = @13
                              local.get 3
                              local.get $path
                              local.get 5
                              memory.copy
                            end
                            local.get 4
                            i32.const 4
                            i32.add
                            local.set 2
                            local.get 6
                            local.get 7
                            i32.const 2
                            i32.shl
                            i32.add
                            local.set 8
                            local.get $path
                            if  ;; label = @13
                              local.get $path
                              call $free
                            end
                            local.get 3
                            local.set $path
                          end
                          block  ;; label = @12
                            local.get 2
                            local.get 8
                            i32.lt_u
                            if  ;; label = @13
                              local.get 2
                              local.get 9
                              f32.load offset=80
                              f32.store
                              local.get 2
                              i32.const 4
                              i32.add
                              local.set 2
                              br 1 (;@12;)
                            end
                            local.get 2
                            local.get $path
                            i32.sub
                            local.tee 5
                            i32.const 2
                            i32.shr_s
                            local.tee 2
                            i32.const 1
                            i32.add
                            local.tee 4
                            i32.const 1073741824
                            i32.ge_u
                            br_if 10 (;@2;)
                            local.get 5
                            i32.const 1073741823
                            local.get 8
                            local.get $path
                            i32.sub
                            local.tee 6
                            i32.const 1
                            i32.shr_s
                            local.tee 3
                            local.get 4
                            local.get 3
                            local.get 4
                            i32.gt_u
                            select
                            local.get 6
                            i32.const 2147483644
                            i32.ge_u
                            select
                            local.tee 7
                            if (result i32)  ;; label = @13
                              local.get 7
                              i32.const 1073741824
                              i32.ge_u
                              br_if 8 (;@5;)
                              local.get 7
                              i32.const 2
                              i32.shl
                              call $allocate_or_abort_207
                            else
                              i32.const 0
                            end
                            local.tee 6
                            i32.add
                            local.tee 4
                            local.get 9
                            f32.load offset=80
                            f32.store
                            local.get 4
                            local.get 2
                            i32.const 2
                            i32.shl
                            i32.sub
                            local.set 3
                            local.get 5
                            if  ;; label = @13
                              local.get 3
                              local.get $path
                              local.get 5
                              memory.copy
                            end
                            local.get 4
                            i32.const 4
                            i32.add
                            local.set 2
                            local.get 6
                            local.get 7
                            i32.const 2
                            i32.shl
                            i32.add
                            local.set 8
                            local.get $path
                            if  ;; label = @13
                              local.get $path
                              call $free
                            end
                            local.get 3
                            local.set $path
                          end
                          local.get 2
                          local.get 8
                          i32.lt_u
                          if  ;; label = @12
                            local.get 2
                            local.get 9
                            f32.load offset=84
                            f32.store
                            local.get 2
                            i32.const 4
                            i32.add
                            local.set 2
                            local.get $path
                            local.set 3
                            br 9 (;@3;)
                          end
                          local.get 2
                          local.get $path
                          i32.sub
                          local.tee 5
                          i32.const 2
                          i32.shr_s
                          local.tee 2
                          i32.const 1
                          i32.add
                          local.tee 4
                          i32.const 1073741824
                          i32.ge_u
                          br_if 9 (;@2;)
                          local.get 5
                          i32.const 1073741823
                          local.get 8
                          local.get $path
                          i32.sub
                          local.tee 6
                          i32.const 1
                          i32.shr_s
                          local.tee 3
                          local.get 4
                          local.get 3
                          local.get 4
                          i32.gt_u
                          select
                          local.get 6
                          i32.const 2147483644
                          i32.ge_u
                          select
                          local.tee 7
                          if (result i32)  ;; label = @12
                            local.get 7
                            i32.const 1073741824
                            i32.ge_u
                            br_if 7 (;@5;)
                            local.get 7
                            i32.const 2
                            i32.shl
                            call $allocate_or_abort_207
                          else
                            i32.const 0
                          end
                          local.tee 6
                          i32.add
                          local.tee 4
                          local.get 9
                          f32.load offset=84
                          f32.store
                          local.get 4
                          local.get 2
                          i32.const 2
                          i32.shl
                          i32.sub
                          local.set 3
                          local.get 5
                          if  ;; label = @12
                            local.get 3
                            local.get $path
                            local.get 5
                            memory.copy
                          end
                          local.get 4
                          i32.const 4
                          i32.add
                          local.set 2
                          local.get 6
                          local.get 7
                          i32.const 2
                          i32.shl
                          i32.add
                          local.set 8
                          local.get $path
                          i32.eqz
                          br_if 8 (;@3;)
                          local.get $path
                          call $free
                          br 8 (;@3;)
                        end
                        block  ;; label = @11
                          local.get 2
                          local.get 8
                          i32.lt_u
                          if  ;; label = @12
                            local.get 2
                            i32.const 1065353216
                            i32.store
                            local.get 2
                            i32.const 4
                            i32.add
                            local.set 2
                            br 1 (;@11;)
                          end
                          local.get 2
                          local.get $path
                          i32.sub
                          local.tee 5
                          i32.const 2
                          i32.shr_s
                          local.tee 2
                          i32.const 1
                          i32.add
                          local.tee 4
                          i32.const 1073741824
                          i32.ge_u
                          br_if 9 (;@2;)
                          local.get 5
                          i32.const 1073741823
                          local.get 8
                          local.get $path
                          i32.sub
                          local.tee 6
                          i32.const 1
                          i32.shr_s
                          local.tee 3
                          local.get 4
                          local.get 3
                          local.get 4
                          i32.gt_u
                          select
                          local.get 6
                          i32.const 2147483644
                          i32.ge_u
                          select
                          local.tee 7
                          if (result i32)  ;; label = @12
                            local.get 7
                            i32.const 1073741824
                            i32.ge_u
                            br_if 7 (;@5;)
                            local.get 7
                            i32.const 2
                            i32.shl
                            call $allocate_or_abort_207
                          else
                            i32.const 0
                          end
                          local.tee 6
                          i32.add
                          local.tee 4
                          i32.const 1065353216
                          i32.store
                          local.get 4
                          local.get 2
                          i32.const 2
                          i32.shl
                          i32.sub
                          local.set 3
                          local.get 5
                          if  ;; label = @12
                            local.get 3
                            local.get $path
                            local.get 5
                            memory.copy
                          end
                          local.get 4
                          i32.const 4
                          i32.add
                          local.set 2
                          local.get 6
                          local.get 7
                          i32.const 2
                          i32.shl
                          i32.add
                          local.set 8
                          local.get $path
                          if  ;; label = @12
                            local.get $path
                            call $free
                          end
                          local.get 3
                          local.set $path
                        end
                        block  ;; label = @11
                          local.get 2
                          local.get 8
                          i32.lt_u
                          if  ;; label = @12
                            local.get 2
                            local.get 9
                            f32.load offset=88
                            f32.store
                            local.get 2
                            i32.const 4
                            i32.add
                            local.set 2
                            br 1 (;@11;)
                          end
                          local.get 2
                          local.get $path
                          i32.sub
                          local.tee 5
                          i32.const 2
                          i32.shr_s
                          local.tee 2
                          i32.const 1
                          i32.add
                          local.tee 4
                          i32.const 1073741824
                          i32.ge_u
                          br_if 9 (;@2;)
                          local.get 5
                          i32.const 1073741823
                          local.get 8
                          local.get $path
                          i32.sub
                          local.tee 6
                          i32.const 1
                          i32.shr_s
                          local.tee 3
                          local.get 4
                          local.get 3
                          local.get 4
                          i32.gt_u
                          select
                          local.get 6
                          i32.const 2147483644
                          i32.ge_u
                          select
                          local.tee 7
                          if (result i32)  ;; label = @12
                            local.get 7
                            i32.const 1073741824
                            i32.ge_u
                            br_if 7 (;@5;)
                            local.get 7
                            i32.const 2
                            i32.shl
                            call $allocate_or_abort_207
                          else
                            i32.const 0
                          end
                          local.tee 6
                          i32.add
                          local.tee 4
                          local.get 9
                          f32.load offset=88
                          f32.store
                          local.get 4
                          local.get 2
                          i32.const 2
                          i32.shl
                          i32.sub
                          local.set 3
                          local.get 5
                          if  ;; label = @12
                            local.get 3
                            local.get $path
                            local.get 5
                            memory.copy
                          end
                          local.get 4
                          i32.const 4
                          i32.add
                          local.set 2
                          local.get 6
                          local.get 7
                          i32.const 2
                          i32.shl
                          i32.add
                          local.set 8
                          local.get $path
                          if  ;; label = @12
                            local.get $path
                            call $free
                          end
                          local.get 3
                          local.set $path
                        end
                        local.get 2
                        local.get 8
                        i32.lt_u
                        if  ;; label = @11
                          local.get 2
                          local.get 9
                          f32.load offset=92
                          f32.store
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                          local.get $path
                          local.set 3
                          br 8 (;@3;)
                        end
                        local.get 2
                        local.get $path
                        i32.sub
                        local.tee 5
                        i32.const 2
                        i32.shr_s
                        local.tee 2
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.const 1073741824
                        i32.ge_u
                        br_if 8 (;@2;)
                        local.get 5
                        i32.const 1073741823
                        local.get 8
                        local.get $path
                        i32.sub
                        local.tee 6
                        i32.const 1
                        i32.shr_s
                        local.tee 3
                        local.get 4
                        local.get 3
                        local.get 4
                        i32.gt_u
                        select
                        local.get 6
                        i32.const 2147483644
                        i32.ge_u
                        select
                        local.tee 7
                        if (result i32)  ;; label = @11
                          local.get 7
                          i32.const 1073741824
                          i32.ge_u
                          br_if 6 (;@5;)
                          local.get 7
                          i32.const 2
                          i32.shl
                          call $allocate_or_abort_207
                        else
                          i32.const 0
                        end
                        local.tee 6
                        i32.add
                        local.tee 4
                        local.get 9
                        f32.load offset=92
                        f32.store
                        local.get 4
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.sub
                        local.set 3
                        local.get 5
                        if  ;; label = @11
                          local.get 3
                          local.get $path
                          local.get 5
                          memory.copy
                        end
                        local.get 4
                        i32.const 4
                        i32.add
                        local.set 2
                        local.get 6
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 8
                        local.get $path
                        i32.eqz
                        br_if 7 (;@3;)
                        local.get $path
                        call $free
                        br 7 (;@3;)
                      end
                      block  ;; label = @10
                        local.get 2
                        local.get 8
                        i32.lt_u
                        if  ;; label = @11
                          local.get 2
                          i32.const 1073741824
                          i32.store
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get $path
                        i32.sub
                        local.tee 5
                        i32.const 2
                        i32.shr_s
                        local.tee 2
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.const 1073741824
                        i32.ge_u
                        br_if 8 (;@2;)
                        local.get 5
                        i32.const 1073741823
                        local.get 8
                        local.get $path
                        i32.sub
                        local.tee 6
                        i32.const 1
                        i32.shr_s
                        local.tee 3
                        local.get 4
                        local.get 3
                        local.get 4
                        i32.gt_u
                        select
                        local.get 6
                        i32.const 2147483644
                        i32.ge_u
                        select
                        local.tee 7
                        if (result i32)  ;; label = @11
                          local.get 7
                          i32.const 1073741824
                          i32.ge_u
                          br_if 6 (;@5;)
                          local.get 7
                          i32.const 2
                          i32.shl
                          call $allocate_or_abort_207
                        else
                          i32.const 0
                        end
                        local.tee 6
                        i32.add
                        local.tee 4
                        i32.const 1073741824
                        i32.store
                        local.get 4
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.sub
                        local.set 3
                        local.get 5
                        if  ;; label = @11
                          local.get 3
                          local.get $path
                          local.get 5
                          memory.copy
                        end
                        local.get 4
                        i32.const 4
                        i32.add
                        local.set 2
                        local.get 6
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 8
                        local.get $path
                        if  ;; label = @11
                          local.get $path
                          call $free
                        end
                        local.get 3
                        local.set $path
                      end
                      block  ;; label = @10
                        local.get 2
                        local.get 8
                        i32.lt_u
                        if  ;; label = @11
                          local.get 2
                          local.get 9
                          f32.load offset=88
                          f32.store
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get $path
                        i32.sub
                        local.tee 5
                        i32.const 2
                        i32.shr_s
                        local.tee 2
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.const 1073741824
                        i32.ge_u
                        br_if 8 (;@2;)
                        local.get 5
                        i32.const 1073741823
                        local.get 8
                        local.get $path
                        i32.sub
                        local.tee 6
                        i32.const 1
                        i32.shr_s
                        local.tee 3
                        local.get 4
                        local.get 3
                        local.get 4
                        i32.gt_u
                        select
                        local.get 6
                        i32.const 2147483644
                        i32.ge_u
                        select
                        local.tee 7
                        if (result i32)  ;; label = @11
                          local.get 7
                          i32.const 1073741824
                          i32.ge_u
                          br_if 6 (;@5;)
                          local.get 7
                          i32.const 2
                          i32.shl
                          call $allocate_or_abort_207
                        else
                          i32.const 0
                        end
                        local.tee 6
                        i32.add
                        local.tee 4
                        local.get 9
                        f32.load offset=88
                        f32.store
                        local.get 4
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.sub
                        local.set 3
                        local.get 5
                        if  ;; label = @11
                          local.get 3
                          local.get $path
                          local.get 5
                          memory.copy
                        end
                        local.get 4
                        i32.const 4
                        i32.add
                        local.set 2
                        local.get 6
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 8
                        local.get $path
                        if  ;; label = @11
                          local.get $path
                          call $free
                        end
                        local.get 3
                        local.set $path
                      end
                      block  ;; label = @10
                        local.get 2
                        local.get 8
                        i32.lt_u
                        if  ;; label = @11
                          local.get 2
                          local.get 9
                          f32.load offset=92
                          f32.store
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get $path
                        i32.sub
                        local.tee 5
                        i32.const 2
                        i32.shr_s
                        local.tee 2
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.const 1073741824
                        i32.ge_u
                        br_if 8 (;@2;)
                        local.get 5
                        i32.const 1073741823
                        local.get 8
                        local.get $path
                        i32.sub
                        local.tee 6
                        i32.const 1
                        i32.shr_s
                        local.tee 3
                        local.get 4
                        local.get 3
                        local.get 4
                        i32.gt_u
                        select
                        local.get 6
                        i32.const 2147483644
                        i32.ge_u
                        select
                        local.tee 7
                        if (result i32)  ;; label = @11
                          local.get 7
                          i32.const 1073741824
                          i32.ge_u
                          br_if 6 (;@5;)
                          local.get 7
                          i32.const 2
                          i32.shl
                          call $allocate_or_abort_207
                        else
                          i32.const 0
                        end
                        local.tee 6
                        i32.add
                        local.tee 4
                        local.get 9
                        f32.load offset=92
                        f32.store
                        local.get 4
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.sub
                        local.set 3
                        local.get 5
                        if  ;; label = @11
                          local.get 3
                          local.get $path
                          local.get 5
                          memory.copy
                        end
                        local.get 4
                        i32.const 4
                        i32.add
                        local.set 2
                        local.get 6
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 8
                        local.get $path
                        if  ;; label = @11
                          local.get $path
                          call $free
                        end
                        local.get 3
                        local.set $path
                      end
                      block  ;; label = @10
                        local.get 2
                        local.get 8
                        i32.lt_u
                        if  ;; label = @11
                          local.get 2
                          local.get 9
                          f32.load offset=96
                          f32.store
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get $path
                        i32.sub
                        local.tee 5
                        i32.const 2
                        i32.shr_s
                        local.tee 2
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.const 1073741824
                        i32.ge_u
                        br_if 8 (;@2;)
                        local.get 5
                        i32.const 1073741823
                        local.get 8
                        local.get $path
                        i32.sub
                        local.tee 6
                        i32.const 1
                        i32.shr_s
                        local.tee 3
                        local.get 4
                        local.get 3
                        local.get 4
                        i32.gt_u
                        select
                        local.get 6
                        i32.const 2147483644
                        i32.ge_u
                        select
                        local.tee 7
                        if (result i32)  ;; label = @11
                          local.get 7
                          i32.const 1073741824
                          i32.ge_u
                          br_if 6 (;@5;)
                          local.get 7
                          i32.const 2
                          i32.shl
                          call $allocate_or_abort_207
                        else
                          i32.const 0
                        end
                        local.tee 6
                        i32.add
                        local.tee 4
                        local.get 9
                        f32.load offset=96
                        f32.store
                        local.get 4
                        local.get 2
                        i32.const 2
                        i32.shl
                        i32.sub
                        local.set 3
                        local.get 5
                        if  ;; label = @11
                          local.get 3
                          local.get $path
                          local.get 5
                          memory.copy
                        end
                        local.get 4
                        i32.const 4
                        i32.add
                        local.set 2
                        local.get 6
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 8
                        local.get $path
                        if  ;; label = @11
                          local.get $path
                          call $free
                        end
                        local.get 3
                        local.set $path
                      end
                      local.get 2
                      local.get 8
                      i32.lt_u
                      if  ;; label = @10
                        local.get 2
                        local.get 9
                        f32.load offset=100
                        f32.store
                        local.get 2
                        i32.const 4
                        i32.add
                        local.set 2
                        local.get $path
                        local.set 3
                        br 7 (;@3;)
                      end
                      local.get 2
                      local.get $path
                      i32.sub
                      local.tee 5
                      i32.const 2
                      i32.shr_s
                      local.tee 2
                      i32.const 1
                      i32.add
                      local.tee 4
                      i32.const 1073741824
                      i32.ge_u
                      br_if 7 (;@2;)
                      local.get 5
                      i32.const 1073741823
                      local.get 8
                      local.get $path
                      i32.sub
                      local.tee 6
                      i32.const 1
                      i32.shr_s
                      local.tee 3
                      local.get 4
                      local.get 3
                      local.get 4
                      i32.gt_u
                      select
                      local.get 6
                      i32.const 2147483644
                      i32.ge_u
                      select
                      local.tee 7
                      if (result i32)  ;; label = @10
                        local.get 7
                        i32.const 1073741824
                        i32.ge_u
                        br_if 5 (;@5;)
                        local.get 7
                        i32.const 2
                        i32.shl
                        call $allocate_or_abort_207
                      else
                        i32.const 0
                      end
                      local.tee 6
                      i32.add
                      local.tee 4
                      local.get 9
                      f32.load offset=100
                      f32.store
                      local.get 4
                      local.get 2
                      i32.const 2
                      i32.shl
                      i32.sub
                      local.set 3
                      local.get 5
                      if  ;; label = @10
                        local.get 3
                        local.get $path
                        local.get 5
                        memory.copy
                      end
                      local.get 4
                      i32.const 4
                      i32.add
                      local.set 2
                      local.get 6
                      local.get 7
                      i32.const 2
                      i32.shl
                      i32.add
                      local.set 8
                      local.get $path
                      i32.eqz
                      br_if 6 (;@3;)
                      local.get $path
                      call $free
                      br 6 (;@3;)
                    end
                    i32.const 0
                    local.set 12
                    local.get 13
                    i32.load offset=12
                    f32.load
                    local.set 15
                    global.get 0
                    i32.const 32
                    i32.sub
                    local.tee 3
                    global.set 0
                    local.get 3
                    local.get 9
                    i64.load offset=80 align=4
                    i64.store
                    local.get 3
                    local.get 14
                    i64.load align=4
                    i64.store offset=8
                    local.get 9
                    i64.load offset=96 align=4
                    local.set 17
                    local.get 3
                    local.get 15
                    f32.const 0x1p+0 (;=1;)
                    local.get 15
                    local.get 15
                    f32.sub
                    local.tee 16
                    local.get 16
                    f32.eq
                    select
                    f32.const 0x1p+0 (;=1;)
                    local.get 15
                    f32.const 0x0p+0 (;=0;)
                    f32.gt
                    select
                    f32.store offset=24
                    local.get 3
                    local.get 17
                    i64.store offset=16
                    local.get 3
                    local.get 9
                    i32.const 2
                    call $fn_2776
                    local.set 6
                    local.get 3
                    i32.const 32
                    i32.add
                    global.set 0
                    local.get 6
                    i32.const 0
                    i32.le_s
                    br_if 4 (;@4;)
                    loop  ;; label = @9
                      block  ;; label = @10
                        local.get 2
                        local.get 8
                        i32.lt_u
                        if  ;; label = @11
                          local.get 2
                          i32.const 1073741824
                          i32.store
                          local.get 2
                          i32.const 4
                          i32.add
                          local.set 3
                          br 1 (;@10;)
                        end
                        local.get 2
                        local.get $path
                        i32.sub
                        local.tee 10
                        i32.const 2
                        i32.shr_s
                        local.tee 7
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.const 1073741824
                        i32.ge_u
                        br_if 8 (;@2;)
                        local.get 10
                        i32.const 1073741823
                        local.get 8
                        local.get $path
                        i32.sub
                        local.tee 2
                        i32.const 1
                        i32.shr_s
                        local.tee 3
                        local.get 4
                        local.get 3
                        local.get 4
                        i32.gt_u
                        select
                        local.get 2
                        i32.const 2147483644
                        i32.ge_u
                        select
                        local.tee 5
                        if (result i32)  ;; label = @11
                          local.get 5
                          i32.const 1073741824
                          i32.ge_u
                          br_if 6 (;@5;)
                          local.get 5
                          i32.const 2
                          i32.shl
                          call $allocate_or_abort_207
                        else
                          i32.const 0
                        end
                        local.tee 4
                        i32.add
                        local.tee 3
                        i32.const 1073741824
                        i32.store
                        local.get 3
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.sub
                        local.set 2
                        local.get 10
                        if  ;; label = @11
                          local.get 2
                          local.get $path
                          local.get 10
                          memory.copy
                        end
                        local.get 3
                        i32.const 4
                        i32.add
                        local.set 3
                        local.get 4
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 8
                        local.get $path
                        if  ;; label = @11
                          local.get $path
                          call $free
                        end
                        local.get 2
                        local.set $path
                      end
                      local.get 9
                      local.get 12
                      i32.const 4
                      i32.shl
                      i32.add
                      local.set 11
                      block  ;; label = @10
                        local.get 3
                        local.get 8
                        i32.lt_u
                        if  ;; label = @11
                          local.get 3
                          local.get 11
                          f32.load offset=8
                          f32.store
                          local.get 3
                          i32.const 4
                          i32.add
                          local.set 3
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get $path
                        i32.sub
                        local.tee 10
                        i32.const 2
                        i32.shr_s
                        local.tee 7
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.const 1073741824
                        i32.ge_u
                        br_if 8 (;@2;)
                        local.get 10
                        i32.const 1073741823
                        local.get 8
                        local.get $path
                        i32.sub
                        local.tee 2
                        i32.const 1
                        i32.shr_s
                        local.tee 3
                        local.get 4
                        local.get 3
                        local.get 4
                        i32.gt_u
                        select
                        local.get 2
                        i32.const 2147483644
                        i32.ge_u
                        select
                        local.tee 5
                        if (result i32)  ;; label = @11
                          local.get 5
                          i32.const 1073741824
                          i32.ge_u
                          br_if 6 (;@5;)
                          local.get 5
                          i32.const 2
                          i32.shl
                          call $allocate_or_abort_207
                        else
                          i32.const 0
                        end
                        local.tee 4
                        i32.add
                        local.tee 3
                        local.get 11
                        f32.load offset=8
                        f32.store
                        local.get 3
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.sub
                        local.set 2
                        local.get 10
                        if  ;; label = @11
                          local.get 2
                          local.get $path
                          local.get 10
                          memory.copy
                        end
                        local.get 3
                        i32.const 4
                        i32.add
                        local.set 3
                        local.get 4
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 8
                        local.get $path
                        if  ;; label = @11
                          local.get $path
                          call $free
                        end
                        local.get 2
                        local.set $path
                      end
                      block  ;; label = @10
                        local.get 3
                        local.get 8
                        i32.lt_u
                        if  ;; label = @11
                          local.get 3
                          local.get 11
                          f32.load offset=12
                          f32.store
                          local.get 3
                          i32.const 4
                          i32.add
                          local.set 3
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get $path
                        i32.sub
                        local.tee 10
                        i32.const 2
                        i32.shr_s
                        local.tee 7
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.const 1073741824
                        i32.ge_u
                        br_if 8 (;@2;)
                        local.get 10
                        i32.const 1073741823
                        local.get 8
                        local.get $path
                        i32.sub
                        local.tee 2
                        i32.const 1
                        i32.shr_s
                        local.tee 3
                        local.get 4
                        local.get 3
                        local.get 4
                        i32.gt_u
                        select
                        local.get 2
                        i32.const 2147483644
                        i32.ge_u
                        select
                        local.tee 5
                        if (result i32)  ;; label = @11
                          local.get 5
                          i32.const 1073741824
                          i32.ge_u
                          br_if 6 (;@5;)
                          local.get 5
                          i32.const 2
                          i32.shl
                          call $allocate_or_abort_207
                        else
                          i32.const 0
                        end
                        local.tee 4
                        i32.add
                        local.tee 3
                        local.get 11
                        f32.load offset=12
                        f32.store
                        local.get 3
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.sub
                        local.set 2
                        local.get 10
                        if  ;; label = @11
                          local.get 2
                          local.get $path
                          local.get 10
                          memory.copy
                        end
                        local.get 3
                        i32.const 4
                        i32.add
                        local.set 3
                        local.get 4
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 8
                        local.get $path
                        if  ;; label = @11
                          local.get $path
                          call $free
                        end
                        local.get 2
                        local.set $path
                      end
                      block  ;; label = @10
                        local.get 3
                        local.get 8
                        i32.lt_u
                        if  ;; label = @11
                          local.get 3
                          local.get 11
                          f32.load offset=16
                          f32.store
                          local.get 3
                          i32.const 4
                          i32.add
                          local.set 3
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get $path
                        i32.sub
                        local.tee 10
                        i32.const 2
                        i32.shr_s
                        local.tee 7
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.const 1073741824
                        i32.ge_u
                        br_if 8 (;@2;)
                        local.get 10
                        i32.const 1073741823
                        local.get 8
                        local.get $path
                        i32.sub
                        local.tee 2
                        i32.const 1
                        i32.shr_s
                        local.tee 3
                        local.get 4
                        local.get 3
                        local.get 4
                        i32.gt_u
                        select
                        local.get 2
                        i32.const 2147483644
                        i32.ge_u
                        select
                        local.tee 5
                        if (result i32)  ;; label = @11
                          local.get 5
                          i32.const 1073741824
                          i32.ge_u
                          br_if 6 (;@5;)
                          local.get 5
                          i32.const 2
                          i32.shl
                          call $allocate_or_abort_207
                        else
                          i32.const 0
                        end
                        local.tee 4
                        i32.add
                        local.tee 3
                        local.get 11
                        f32.load offset=16
                        f32.store
                        local.get 3
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.sub
                        local.set 2
                        local.get 10
                        if  ;; label = @11
                          local.get 2
                          local.get $path
                          local.get 10
                          memory.copy
                        end
                        local.get 3
                        i32.const 4
                        i32.add
                        local.set 3
                        local.get 4
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 8
                        local.get $path
                        if  ;; label = @11
                          local.get $path
                          call $free
                        end
                        local.get 2
                        local.set $path
                      end
                      block  ;; label = @10
                        local.get 3
                        local.get 8
                        i32.lt_u
                        if  ;; label = @11
                          local.get 3
                          local.get 11
                          f32.load offset=20
                          f32.store
                          local.get 3
                          i32.const 4
                          i32.add
                          local.set 2
                          br 1 (;@10;)
                        end
                        local.get 3
                        local.get $path
                        i32.sub
                        local.tee 10
                        i32.const 2
                        i32.shr_s
                        local.tee 7
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.const 1073741824
                        i32.ge_u
                        br_if 8 (;@2;)
                        local.get 10
                        i32.const 1073741823
                        local.get 8
                        local.get $path
                        i32.sub
                        local.tee 2
                        i32.const 1
                        i32.shr_s
                        local.tee 3
                        local.get 4
                        local.get 3
                        local.get 4
                        i32.gt_u
                        select
                        local.get 2
                        i32.const 2147483644
                        i32.ge_u
                        select
                        local.tee 5
                        if (result i32)  ;; label = @11
                          local.get 5
                          i32.const 1073741824
                          i32.ge_u
                          br_if 6 (;@5;)
                          local.get 5
                          i32.const 2
                          i32.shl
                          call $allocate_or_abort_207
                        else
                          i32.const 0
                        end
                        local.tee 4
                        i32.add
                        local.tee 2
                        local.get 11
                        f32.load offset=20
                        f32.store
                        local.get 2
                        local.get 7
                        i32.const 2
                        i32.shl
                        i32.sub
                        local.set 3
                        local.get 10
                        if  ;; label = @11
                          local.get 3
                          local.get $path
                          local.get 10
                          memory.copy
                        end
                        local.get 2
                        i32.const 4
                        i32.add
                        local.set 2
                        local.get 4
                        local.get 5
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 8
                        local.get $path
                        if  ;; label = @11
                          local.get $path
                          call $free
                        end
                        local.get 3
                        local.set $path
                      end
                      local.get 6
                      local.get 12
                      i32.const 1
                      i32.add
                      local.tee 12
                      i32.ne
                      br_if 0 (;@9;)
                    end
                    br 4 (;@4;)
                  end
                  block  ;; label = @8
                    local.get 2
                    local.get 8
                    i32.lt_u
                    if  ;; label = @9
                      local.get 2
                      i32.const 1082130432
                      i32.store
                      local.get 2
                      i32.const 4
                      i32.add
                      local.set 2
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get $path
                    i32.sub
                    local.tee 5
                    i32.const 2
                    i32.shr_s
                    local.tee 2
                    i32.const 1
                    i32.add
                    local.tee 4
                    i32.const 1073741824
                    i32.ge_u
                    br_if 6 (;@2;)
                    local.get 5
                    i32.const 1073741823
                    local.get 8
                    local.get $path
                    i32.sub
                    local.tee 6
                    i32.const 1
                    i32.shr_s
                    local.tee 3
                    local.get 4
                    local.get 3
                    local.get 4
                    i32.gt_u
                    select
                    local.get 6
                    i32.const 2147483644
                    i32.ge_u
                    select
                    local.tee 7
                    if (result i32)  ;; label = @9
                      local.get 7
                      i32.const 1073741824
                      i32.ge_u
                      br_if 4 (;@5;)
                      local.get 7
                      i32.const 2
                      i32.shl
                      call $allocate_or_abort_207
                    else
                      i32.const 0
                    end
                    local.tee 6
                    i32.add
                    local.tee 4
                    i32.const 1082130432
                    i32.store
                    local.get 4
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.sub
                    local.set 3
                    local.get 5
                    if  ;; label = @9
                      local.get 3
                      local.get $path
                      local.get 5
                      memory.copy
                    end
                    local.get 4
                    i32.const 4
                    i32.add
                    local.set 2
                    local.get 6
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 8
                    local.get $path
                    if  ;; label = @9
                      local.get $path
                      call $free
                    end
                    local.get 3
                    local.set $path
                  end
                  block  ;; label = @8
                    local.get 2
                    local.get 8
                    i32.lt_u
                    if  ;; label = @9
                      local.get 2
                      local.get 9
                      f32.load offset=88
                      f32.store
                      local.get 2
                      i32.const 4
                      i32.add
                      local.set 2
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get $path
                    i32.sub
                    local.tee 5
                    i32.const 2
                    i32.shr_s
                    local.tee 2
                    i32.const 1
                    i32.add
                    local.tee 4
                    i32.const 1073741824
                    i32.ge_u
                    br_if 6 (;@2;)
                    local.get 5
                    i32.const 1073741823
                    local.get 8
                    local.get $path
                    i32.sub
                    local.tee 6
                    i32.const 1
                    i32.shr_s
                    local.tee 3
                    local.get 4
                    local.get 3
                    local.get 4
                    i32.gt_u
                    select
                    local.get 6
                    i32.const 2147483644
                    i32.ge_u
                    select
                    local.tee 7
                    if (result i32)  ;; label = @9
                      local.get 7
                      i32.const 1073741824
                      i32.ge_u
                      br_if 4 (;@5;)
                      local.get 7
                      i32.const 2
                      i32.shl
                      call $allocate_or_abort_207
                    else
                      i32.const 0
                    end
                    local.tee 6
                    i32.add
                    local.tee 4
                    local.get 9
                    f32.load offset=88
                    f32.store
                    local.get 4
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.sub
                    local.set 3
                    local.get 5
                    if  ;; label = @9
                      local.get 3
                      local.get $path
                      local.get 5
                      memory.copy
                    end
                    local.get 4
                    i32.const 4
                    i32.add
                    local.set 2
                    local.get 6
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 8
                    local.get $path
                    if  ;; label = @9
                      local.get $path
                      call $free
                    end
                    local.get 3
                    local.set $path
                  end
                  block  ;; label = @8
                    local.get 2
                    local.get 8
                    i32.lt_u
                    if  ;; label = @9
                      local.get 2
                      local.get 9
                      f32.load offset=92
                      f32.store
                      local.get 2
                      i32.const 4
                      i32.add
                      local.set 2
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get $path
                    i32.sub
                    local.tee 5
                    i32.const 2
                    i32.shr_s
                    local.tee 2
                    i32.const 1
                    i32.add
                    local.tee 4
                    i32.const 1073741824
                    i32.ge_u
                    br_if 6 (;@2;)
                    local.get 5
                    i32.const 1073741823
                    local.get 8
                    local.get $path
                    i32.sub
                    local.tee 6
                    i32.const 1
                    i32.shr_s
                    local.tee 3
                    local.get 4
                    local.get 3
                    local.get 4
                    i32.gt_u
                    select
                    local.get 6
                    i32.const 2147483644
                    i32.ge_u
                    select
                    local.tee 7
                    if (result i32)  ;; label = @9
                      local.get 7
                      i32.const 1073741824
                      i32.ge_u
                      br_if 4 (;@5;)
                      local.get 7
                      i32.const 2
                      i32.shl
                      call $allocate_or_abort_207
                    else
                      i32.const 0
                    end
                    local.tee 6
                    i32.add
                    local.tee 4
                    local.get 9
                    f32.load offset=92
                    f32.store
                    local.get 4
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.sub
                    local.set 3
                    local.get 5
                    if  ;; label = @9
                      local.get 3
                      local.get $path
                      local.get 5
                      memory.copy
                    end
                    local.get 4
                    i32.const 4
                    i32.add
                    local.set 2
                    local.get 6
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 8
                    local.get $path
                    if  ;; label = @9
                      local.get $path
                      call $free
                    end
                    local.get 3
                    local.set $path
                  end
                  block  ;; label = @8
                    local.get 2
                    local.get 8
                    i32.lt_u
                    if  ;; label = @9
                      local.get 2
                      local.get 9
                      f32.load offset=96
                      f32.store
                      local.get 2
                      i32.const 4
                      i32.add
                      local.set 2
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get $path
                    i32.sub
                    local.tee 5
                    i32.const 2
                    i32.shr_s
                    local.tee 2
                    i32.const 1
                    i32.add
                    local.tee 4
                    i32.const 1073741824
                    i32.ge_u
                    br_if 6 (;@2;)
                    local.get 5
                    i32.const 1073741823
                    local.get 8
                    local.get $path
                    i32.sub
                    local.tee 6
                    i32.const 1
                    i32.shr_s
                    local.tee 3
                    local.get 4
                    local.get 3
                    local.get 4
                    i32.gt_u
                    select
                    local.get 6
                    i32.const 2147483644
                    i32.ge_u
                    select
                    local.tee 7
                    if (result i32)  ;; label = @9
                      local.get 7
                      i32.const 1073741824
                      i32.ge_u
                      br_if 4 (;@5;)
                      local.get 7
                      i32.const 2
                      i32.shl
                      call $allocate_or_abort_207
                    else
                      i32.const 0
                    end
                    local.tee 6
                    i32.add
                    local.tee 4
                    local.get 9
                    f32.load offset=96
                    f32.store
                    local.get 4
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.sub
                    local.set 3
                    local.get 5
                    if  ;; label = @9
                      local.get 3
                      local.get $path
                      local.get 5
                      memory.copy
                    end
                    local.get 4
                    i32.const 4
                    i32.add
                    local.set 2
                    local.get 6
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 8
                    local.get $path
                    if  ;; label = @9
                      local.get $path
                      call $free
                    end
                    local.get 3
                    local.set $path
                  end
                  block  ;; label = @8
                    local.get 2
                    local.get 8
                    i32.lt_u
                    if  ;; label = @9
                      local.get 2
                      local.get 9
                      f32.load offset=100
                      f32.store
                      local.get 2
                      i32.const 4
                      i32.add
                      local.set 2
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get $path
                    i32.sub
                    local.tee 5
                    i32.const 2
                    i32.shr_s
                    local.tee 2
                    i32.const 1
                    i32.add
                    local.tee 4
                    i32.const 1073741824
                    i32.ge_u
                    br_if 6 (;@2;)
                    local.get 5
                    i32.const 1073741823
                    local.get 8
                    local.get $path
                    i32.sub
                    local.tee 6
                    i32.const 1
                    i32.shr_s
                    local.tee 3
                    local.get 4
                    local.get 3
                    local.get 4
                    i32.gt_u
                    select
                    local.get 6
                    i32.const 2147483644
                    i32.ge_u
                    select
                    local.tee 7
                    if (result i32)  ;; label = @9
                      local.get 7
                      i32.const 1073741824
                      i32.ge_u
                      br_if 4 (;@5;)
                      local.get 7
                      i32.const 2
                      i32.shl
                      call $allocate_or_abort_207
                    else
                      i32.const 0
                    end
                    local.tee 6
                    i32.add
                    local.tee 4
                    local.get 9
                    f32.load offset=100
                    f32.store
                    local.get 4
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.sub
                    local.set 3
                    local.get 5
                    if  ;; label = @9
                      local.get 3
                      local.get $path
                      local.get 5
                      memory.copy
                    end
                    local.get 4
                    i32.const 4
                    i32.add
                    local.set 2
                    local.get 6
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 8
                    local.get $path
                    if  ;; label = @9
                      local.get $path
                      call $free
                    end
                    local.get 3
                    local.set $path
                  end
                  block  ;; label = @8
                    local.get 2
                    local.get 8
                    i32.lt_u
                    if  ;; label = @9
                      local.get 2
                      local.get 9
                      f32.load offset=104
                      f32.store
                      local.get 2
                      i32.const 4
                      i32.add
                      local.set 2
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get $path
                    i32.sub
                    local.tee 5
                    i32.const 2
                    i32.shr_s
                    local.tee 2
                    i32.const 1
                    i32.add
                    local.tee 4
                    i32.const 1073741824
                    i32.ge_u
                    br_if 6 (;@2;)
                    local.get 5
                    i32.const 1073741823
                    local.get 8
                    local.get $path
                    i32.sub
                    local.tee 6
                    i32.const 1
                    i32.shr_s
                    local.tee 3
                    local.get 4
                    local.get 3
                    local.get 4
                    i32.gt_u
                    select
                    local.get 6
                    i32.const 2147483644
                    i32.ge_u
                    select
                    local.tee 7
                    if (result i32)  ;; label = @9
                      local.get 7
                      i32.const 1073741824
                      i32.ge_u
                      br_if 4 (;@5;)
                      local.get 7
                      i32.const 2
                      i32.shl
                      call $allocate_or_abort_207
                    else
                      i32.const 0
                    end
                    local.tee 6
                    i32.add
                    local.tee 4
                    local.get 9
                    f32.load offset=104
                    f32.store
                    local.get 4
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.sub
                    local.set 3
                    local.get 5
                    if  ;; label = @9
                      local.get 3
                      local.get $path
                      local.get 5
                      memory.copy
                    end
                    local.get 4
                    i32.const 4
                    i32.add
                    local.set 2
                    local.get 6
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    local.set 8
                    local.get $path
                    if  ;; label = @9
                      local.get $path
                      call $free
                    end
                    local.get 3
                    local.set $path
                  end
                  local.get 2
                  local.get 8
                  i32.lt_u
                  if  ;; label = @8
                    local.get 2
                    local.get 9
                    f32.load offset=108
                    f32.store
                    local.get 2
                    i32.const 4
                    i32.add
                    local.set 2
                    local.get $path
                    local.set 3
                    br 5 (;@3;)
                  end
                  local.get 2
                  local.get $path
                  i32.sub
                  local.tee 5
                  i32.const 2
                  i32.shr_s
                  local.tee 2
                  i32.const 1
                  i32.add
                  local.tee 4
                  i32.const 1073741824
                  i32.ge_u
                  br_if 5 (;@2;)
                  local.get 5
                  i32.const 1073741823
                  local.get 8
                  local.get $path
                  i32.sub
                  local.tee 6
                  i32.const 1
                  i32.shr_s
                  local.tee 3
                  local.get 4
                  local.get 3
                  local.get 4
                  i32.gt_u
                  select
                  local.get 6
                  i32.const 2147483644
                  i32.ge_u
                  select
                  local.tee 7
                  if (result i32)  ;; label = @8
                    local.get 7
                    i32.const 1073741824
                    i32.ge_u
                    br_if 3 (;@5;)
                    local.get 7
                    i32.const 2
                    i32.shl
                    call $allocate_or_abort_207
                  else
                    i32.const 0
                  end
                  local.tee 6
                  i32.add
                  local.tee 4
                  local.get 9
                  f32.load offset=108
                  f32.store
                  local.get 4
                  local.get 2
                  i32.const 2
                  i32.shl
                  i32.sub
                  local.set 3
                  local.get 5
                  if  ;; label = @8
                    local.get 3
                    local.get $path
                    local.get 5
                    memory.copy
                  end
                  local.get 4
                  i32.const 4
                  i32.add
                  local.set 2
                  local.get 6
                  local.get 7
                  i32.const 2
                  i32.shl
                  i32.add
                  local.set 8
                  local.get $path
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get $path
                  call $free
                  br 4 (;@3;)
                end
                local.get 2
                local.get 8
                i32.lt_u
                if  ;; label = @7
                  local.get 2
                  i32.const 1084227584
                  i32.store
                  local.get 2
                  i32.const 4
                  i32.add
                  local.set 2
                  br 4 (;@3;)
                end
                local.get 2
                local.get $path
                i32.sub
                local.tee 5
                i32.const 2
                i32.shr_s
                local.tee 2
                i32.const 1
                i32.add
                local.tee 4
                i32.const 1073741824
                i32.ge_u
                br_if 4 (;@2;)
                local.get 5
                i32.const 1073741823
                local.get 8
                local.get $path
                i32.sub
                local.tee 6
                i32.const 1
                i32.shr_s
                local.tee 3
                local.get 4
                local.get 3
                local.get 4
                i32.gt_u
                select
                local.get 6
                i32.const 2147483644
                i32.ge_u
                select
                local.tee 7
                if (result i32)  ;; label = @7
                  local.get 7
                  i32.const 1073741824
                  i32.ge_u
                  br_if 2 (;@5;)
                  local.get 7
                  i32.const 2
                  i32.shl
                  call $allocate_or_abort_207
                else
                  i32.const 0
                end
                local.tee 6
                i32.add
                local.tee 4
                i32.const 1084227584
                i32.store
                local.get 4
                local.get 2
                i32.const 2
                i32.shl
                i32.sub
                local.set 3
                local.get 5
                if  ;; label = @7
                  local.get 3
                  local.get $path
                  local.get 5
                  memory.copy
                end
                local.get 4
                i32.const 4
                i32.add
                local.set 2
                local.get 6
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                local.set 8
                local.get $path
                i32.eqz
                br_if 3 (;@3;)
                local.get $path
                call $free
                br 3 (;@3;)
              end
              local.get 2
              local.get $path
              i32.sub
              local.tee 2
              call $malloc
              local.set 6
              block  ;; label = @6
                local.get 2
                i32.const 2
                i32.shr_s
                local.tee 3
                i32.const 0
                i32.le_s
                br_if 0 (;@6;)
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 6
                local.get $path
                local.get 2
                memory.copy
              end
              local.get $lengthOut
              local.get 3
              i32.store
              local.get $path
              if  ;; label = @6
                local.get $path
                call $free
              end
              local.get 9
              i32.const 192
              i32.add
              global.set 0
              local.get 6
              return
            end
            call $fn_1822
            unreachable
          end
          local.get $path
          local.set 3
          br 0 (;@3;)
        end
        unreachable
      end
      call $fn_1823
      unreachable
    end
    call $fn_1062
    unreachable)

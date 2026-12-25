  ;; Function 11430
  ;; Exports: Ng = pencil_paragraph_style_set_strut_style
  (func $pencil_paragraph_style_set_strut_style (type 267) (param i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f32 f32 i32 f32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 14
    global.set 0
    local.get 14
    i64.const 3212836864
    i64.store offset=56 align=4
    local.get 14
    i64.const 4575657222505234432
    i64.store offset=48 align=4
    local.get 14
    i64.const 1409092870471680
    i64.store offset=40 align=4
    local.get 14
    i64.const 0
    i64.store offset=32 align=4
    local.get 14
    local.get 2
    i32.const 0
    i32.ne
    i32.store8 offset=60
    local.get 14
    local.get 1
    i32.const 0
    i32.ne
    i32.store8 offset=61
    block  ;; label = @1
      block  ;; label = @2
        local.get 3
        i32.eqz
        br_if 0 (;@2;)
        local.get 6
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 14
        i32.const 0
        i32.store offset=28
        local.get 14
        i64.const 0
        i64.store offset=20 align=4
        local.get 14
        i32.const 20
        i32.add
        local.get 6
        call $fn_6027
        local.get 14
        i32.load offset=24
        local.set 2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 4
          local.get 5
          local.get 15
          i32.const 2
          i32.shl
          i32.add
          local.tee 18
          i32.load
          local.tee 16
          local.get 1
          i32.add
          i32.ge_s
          if  ;; label = @4
            local.get 1
            local.get 3
            i32.add
            local.set 17
            local.get 14
            block (result i32)  ;; label = @5
              local.get 14
              i32.load offset=28
              local.get 2
              i32.gt_u
              if  ;; label = @6
                local.get 2
                local.get 17
                local.get 16
                call $fn_592
                i32.const 4
                i32.add
                br 1 (;@5;)
              end
              local.get 14
              i32.const 20
              i32.add
              local.get 17
              local.get 16
              call $fn_6026
            end
            local.tee 2
            i32.store offset=24
            local.get 18
            i32.load
            local.get 1
            i32.add
            local.set 1
            local.get 15
            i32.const 1
            i32.add
            local.tee 15
            local.get 6
            i32.ne
            br_if 1 (;@3;)
          end
        end
        block (result i32)  ;; label = @3
          local.get 14
          i32.load offset=20
          local.tee 4
          local.get 2
          i32.eq
          if  ;; label = @4
            i32.const 0
            local.set 15
            i32.const 0
            local.set 5
            i32.const 0
            br 1 (;@3;)
          end
          local.get 2
          local.get 4
          i32.sub
          local.tee 6
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          local.get 4
          local.set 1
          local.get 6
          call $allocate_or_abort_207
          local.tee 5
          local.set 15
          loop  ;; label = @4
            block  ;; label = @5
              local.get 1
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
            local.get 15
            local.get 3
            i32.store
            local.get 15
            i32.const 4
            i32.add
            local.set 15
            local.get 1
            i32.const 4
            i32.add
            local.tee 1
            local.get 2
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 5
          local.get 6
          i32.add
        end
        local.set 16
        local.get 14
        i32.load offset=32
        local.tee 3
        if  ;; label = @3
          local.get 3
          local.tee 6
          local.get 14
          i32.load offset=36
          local.tee 1
          i32.ne
          if  ;; label = @4
            loop  ;; label = @5
              local.get 3
              local.get 1
              i32.const 4
              i32.sub
              call $fn_209
              local.tee 1
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 14
            i32.load offset=32
            local.set 6
            local.get 14
            i32.load offset=20
            local.set 4
          end
          local.get 14
          local.get 3
          i32.store offset=36
          local.get 14
          i32.load offset=40
          drop
          local.get 6
          call $free
        end
        local.get 14
        local.get 16
        i32.store offset=40
        local.get 14
        local.get 15
        i32.store offset=36
        local.get 14
        local.get 5
        i32.store offset=32
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        local.tee 1
        local.get 2
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 2
            i32.const 4
            i32.sub
            call $fn_209
            local.tee 2
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 14
          i32.load offset=20
          local.set 1
        end
        local.get 14
        local.get 4
        i32.store offset=24
        local.get 14
        i32.load offset=28
        drop
        local.get 1
        call $free
      end
      local.get 14
      i32.const 9
      i32.const 1
      local.get 8
      local.get 8
      i32.const 1
      i32.le_s
      select
      local.tee 1
      local.get 1
      i32.const 9
      i32.ge_s
      select
      i32.const 16
      i32.shl
      i32.const 1000
      local.get 7
      i32.const 0
      local.get 7
      i32.const 0
      i32.gt_s
      select
      local.tee 1
      local.get 1
      i32.const 1000
      i32.ge_s
      select
      i32.or
      i32.const 2
      local.get 9
      i32.const 255
      i32.and
      local.tee 1
      local.get 1
      i32.const 2
      i32.ge_u
      select
      i32.const 24
      i32.shl
      i32.or
      i32.store offset=44
      local.get 10
      f32.const -0x1p+0 (;=-1;)
      f32.ne
      if  ;; label = @2
        local.get 14
        local.get 10
        f32.store offset=48
      end
      local.get 11
      f32.const -0x1p+0 (;=-1;)
      f32.ne
      if  ;; label = @2
        local.get 14
        i32.const 1
        i32.store8 offset=62
        local.get 14
        local.get 11
        f32.store offset=52
      end
      i32.const 0
      local.set 6
      local.get 14
      local.get 12
      i32.const 0
      i32.ne
      i32.store8 offset=63
      local.get 13
      f32.const 0x0p+0 (;=0;)
      f32.ne
      if  ;; label = @2
        local.get 14
        local.get 13
        f32.store offset=56
      end
      i32.const 0
      local.set 1
      i32.const 0
      local.set 4
      local.get 14
      i32.load offset=36
      local.tee 5
      local.get 14
      i32.load offset=32
      local.tee 2
      i32.ne
      if  ;; label = @2
        local.get 5
        local.get 2
        i32.sub
        local.tee 6
        i32.const 0
        i32.lt_s
        br_if 1 (;@1;)
        local.get 6
        call $allocate_or_abort_207
        local.tee 4
        local.set 1
        loop  ;; label = @3
          block  ;; label = @4
            local.get 2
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
          local.get 1
          local.get 3
          i32.store
          local.get 1
          i32.const 4
          i32.add
          local.set 1
          local.get 2
          i32.const 4
          i32.add
          local.tee 2
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 4
        local.get 6
        i32.add
        local.set 6
      end
      local.get 14
      local.get 14
      i32.load offset=60
      i32.store offset=16
      local.get 14
      local.get 14
      v128.load offset=44 align=4
      v128.store align=8
      local.get 0
      i32.load
      local.tee 3
      if  ;; label = @2
        local.get 3
        local.tee 5
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 3
            local.get 2
            i32.const 4
            i32.sub
            call $fn_209
            local.tee 2
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 0
          i32.load
          local.set 5
        end
        local.get 0
        local.get 3
        i32.store offset=4
        local.get 0
        i32.load offset=8
        drop
        local.get 5
        call $free
      end
      local.get 0
      local.get 6
      i32.store offset=8
      local.get 0
      local.get 1
      i32.store offset=4
      local.get 0
      local.get 4
      i32.store
      local.get 0
      local.get 14
      i32.load offset=16
      i32.store offset=28
      local.get 0
      local.get 14
      v128.load align=8
      v128.store offset=12 align=4
      local.get 14
      i32.load offset=32
      local.tee 0
      if  ;; label = @2
        local.get 0
        local.tee 15
        local.get 14
        i32.load offset=36
        local.tee 2
        i32.ne
        if  ;; label = @3
          loop  ;; label = @4
            local.get 0
            local.get 2
            i32.const 4
            i32.sub
            call $fn_209
            local.tee 2
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 14
          i32.load offset=32
          local.set 15
        end
        local.get 14
        local.get 0
        i32.store offset=36
        local.get 14
        i32.load offset=40
        drop
        local.get 15
        call $free
      end
      local.get 14
      i32.const -64
      i32.sub
      global.set 0
      return
    end
    call $fn_1823
    unreachable)

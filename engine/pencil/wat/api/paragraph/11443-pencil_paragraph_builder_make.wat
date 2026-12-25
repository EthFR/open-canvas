  ;; Function 11443
  ;; Exports: rg = pencil_paragraph_builder_make
  (func $pencil_paragraph_builder_make (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 2
              i32.load offset=4
              i32.const 0
              i32.gt_s
              br_if 1 (;@4;)
              br 4 (;@1;)
            end
            i32.const 1871232
            i32.load8_u
            i32.eqz
            if  ;; label = @5
              i32.const 1871228
              call $fn_4881
              i32.const 1871232
              i32.const 1
              i32.store8
            end
            i32.const 1871228
            i32.load
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=4
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
          end
          local.get 2
          local.get 2
          i32.load offset=4
          i32.const 1
          i32.add
          i32.store offset=4
          local.get 1
          if  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 3
            i32.const 0
            i32.le_s
            br_if 3 (;@1;)
            local.get 1
            local.get 3
            i32.const 1
            i32.add
            i32.store offset=4
          end
          local.get 4
          local.get 1
          i32.store offset=12
          local.get 2
          i32.load offset=4
          local.tee 1
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 2
          local.get 1
          i32.const 1
          i32.add
          i32.store offset=4
          local.get 4
          local.get 2
          i32.store offset=8
          global.get 0
          i32.const 16
          i32.sub
          local.tee 3
          global.set 0
          local.get 4
          i32.load offset=12
          local.set 5
          local.get 4
          i32.const 0
          i32.store offset=12
          local.get 4
          i32.load offset=8
          local.set 6
          local.get 4
          i32.const 0
          i32.store offset=8
          i32.const 3956
          call $allocate_or_abort_207
          local.set 1
          local.get 3
          local.get 6
          i32.store offset=8
          local.get 3
          local.get 5
          i32.store offset=12
          global.get 0
          i32.const 16
          i32.sub
          local.tee 5
          global.set 0
          local.get 1
          i32.const 1832580
          i32.store
          local.get 1
          i32.const 1853300
          i32.store offset=4
          local.get 1
          local.get 1
          i32.const 8
          i32.add
          i32.store offset=1112
          local.get 1
          local.get 1
          i32.const 1124
          i32.add
          i32.store offset=2260
          local.get 1
          i64.const 34359738368
          i64.store offset=1116 align=4
          local.get 1
          local.get 1
          i32.const 2272
          i32.add
          i32.store offset=3552
          local.get 1
          i64.const 34359738368
          i64.store offset=2264 align=4
          local.get 1
          i64.const 34359738368
          i64.store offset=3556 align=4
          local.get 3
          i32.load offset=12
          local.set 6
          local.get 3
          i32.const 0
          i32.store offset=12
          local.get 1
          local.get 6
          i32.store offset=3564
          local.get 1
          i32.const 3568
          i32.add
          local.get 0
          call $via_paragraph_builder_make_2459
          drop
          local.get 3
          i32.load offset=8
          local.set 0
          local.get 3
          i32.const 0
          i32.store offset=8
          local.get 1
          i64.const 4294967296
          i64.store offset=3948 align=4
          local.get 1
          i64.const 1
          i64.store offset=3940 align=4
          local.get 1
          i64.const 0
          i64.store offset=3932 align=4
          local.get 1
          i32.const 0
          i32.store8 offset=3928
          local.get 1
          local.get 0
          i32.store offset=3924
          local.get 1
          i32.const 2260
          i32.add
          local.set 6
          local.get 1
          i32.load offset=4
          local.set 0
          block  ;; label = @4
            local.get 1
            i32.load offset=2264
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load
            local.tee 8
            local.get 6
            i32.load
            local.get 7
            i32.const 284
            i32.mul
            i32.add
            local.tee 7
            i32.const 284
            i32.sub
            i32.load
            i32.eq
            if  ;; label = @5
              local.get 7
              i32.const 276
              i32.sub
              call $fn_394
              drop
              local.get 1
              local.get 1
              i32.load offset=2264
              i32.const 1
              i32.sub
              i32.store offset=2264
              local.get 1
              i32.load offset=4
              local.set 0
              br 1 (;@4;)
            end
            local.get 7
            i32.const 280
            i32.sub
            local.get 8
            i32.store
          end
          local.get 5
          local.get 0
          i32.load
          local.tee 0
          i32.store offset=12
          local.get 5
          local.get 0
          i32.store offset=8
          local.get 6
          local.get 5
          i32.const 12
          i32.add
          local.get 5
          i32.const 8
          i32.add
          local.get 1
          i32.load offset=1112
          local.get 1
          i32.load offset=1116
          local.tee 0
          i32.const 276
          i32.mul
          i32.add
          i32.const 276
          i32.sub
          local.get 1
          i32.const 3600
          i32.add
          local.get 0
          select
          call $via_paragraph_builder_make_2324
          local.get 5
          i32.const 16
          i32.add
          global.set 0
          block  ;; label = @4
            local.get 3
            i32.load offset=8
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
          block  ;; label = @4
            local.get 3
            i32.load offset=12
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
          local.get 3
          i32.const 16
          i32.add
          global.set 0
          local.get 1
          local.set 3
          block  ;; label = @4
            local.get 4
            i32.load offset=8
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.tee 1
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 0
            local.get 1
            i32.const 1
            i32.sub
            i32.store offset=4
            local.get 1
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 4
            i32.load offset=12
            local.tee 0
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=4
            local.tee 1
            i32.const 0
            i32.le_s
            br_if 2 (;@2;)
            local.get 0
            local.get 1
            i32.const 1
            i32.sub
            i32.store offset=4
            local.get 1
            i32.const 1
            i32.ne
            br_if 0 (;@4;)
            local.get 0
            local.get 0
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          local.get 2
          i32.load offset=4
          local.tee 0
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get 2
          local.get 0
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get 0
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 2
          local.get 2
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 4
        i32.const 16
        i32.add
        global.set 0
        local.get 3
        return
      end
      call $fn_407
      unreachable
    end
    call $fn_479
    unreachable)

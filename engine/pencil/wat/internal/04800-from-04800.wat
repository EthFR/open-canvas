  ;; Function 4800
  ;; Public source: CFF::path_procs_t<cff1_path_procs_extents_t, CFF::cff1_cs_interp_env_t, cff1_extents_param_t>::hflex1(CFF::cff1_cs_interp_env_t&, cff1_extents_param_t&) | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc | match: exact
  (func $fn_4800 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      i32.const 9
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 0
        v128.load offset=4392 align=8
        v128.store offset=80
        local.get 2
        local.get 2
        v128.load offset=80
        local.get 0
        v128.load offset=24 align=8
        f64x2.add
        v128.store offset=80
        local.get 2
        local.get 2
        v128.load offset=80
        v128.store offset=64
        local.get 2
        local.get 2
        v128.load offset=64
        local.get 0
        v128.load offset=40 align=8
        f64x2.add
        v128.store offset=64
        local.get 2
        local.get 2
        v128.load offset=64
        v128.store offset=48 align=8
        local.get 2
        local.get 2
        f64.load offset=48
        local.get 0
        f64.load offset=56
        f64.add
        f64.store offset=48
        local.get 2
        local.get 2
        v128.load offset=48 align=8
        v128.store offset=32 align=8
        local.get 2
        local.get 2
        f64.load offset=32
        local.get 0
        f64.load offset=64
        f64.add
        f64.store offset=32
        local.get 2
        local.get 2
        v128.load offset=32 align=8
        v128.store offset=16
        local.get 2
        local.get 2
        v128.load offset=16
        local.get 0
        v128.load offset=72 align=8
        f64x2.add
        v128.store offset=16
        local.get 2
        local.get 2
        v128.load offset=16
        v128.store align=8
        local.get 2
        local.get 2
        f64.load
        local.get 0
        f64.load offset=88
        f64.add
        f64.store
        local.get 2
        local.get 0
        i64.load offset=4400
        i64.store offset=8
        local.get 0
        local.get 1
        local.get 2
        i32.const 80
        i32.add
        local.get 2
        i32.const -64
        i32.sub
        local.get 2
        i32.const 48
        i32.add
        call $fn_601
        local.get 0
        local.get 1
        local.get 2
        i32.const 32
        i32.add
        local.get 2
        i32.const 16
        i32.add
        local.get 2
        call $fn_601
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=8
    end
    local.get 2
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 4801
  ;; Public source: CFF::path_procs_t<cff1_path_procs_extents_t, CFF::cff1_cs_interp_env_t, cff1_extents_param_t>::flex(CFF::cff1_cs_interp_env_t&, cff1_extents_param_t&) | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc | match: exact
  (func $fn_4801 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      i32.const 13
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 0
        v128.load offset=4392 align=8
        v128.store offset=80
        local.get 2
        local.get 2
        v128.load offset=80
        local.get 0
        v128.load offset=24 align=8
        f64x2.add
        v128.store offset=80
        local.get 2
        local.get 2
        v128.load offset=80
        v128.store offset=64
        local.get 2
        local.get 2
        v128.load offset=64
        local.get 0
        v128.load offset=40 align=8
        f64x2.add
        v128.store offset=64
        local.get 2
        local.get 2
        v128.load offset=64
        v128.store offset=48
        local.get 2
        local.get 2
        v128.load offset=48
        local.get 0
        v128.load offset=56 align=8
        f64x2.add
        v128.store offset=48
        local.get 2
        local.get 2
        v128.load offset=48
        v128.store offset=32
        local.get 2
        local.get 2
        v128.load offset=32
        local.get 0
        v128.load offset=72 align=8
        f64x2.add
        v128.store offset=32
        local.get 2
        local.get 2
        v128.load offset=32
        v128.store offset=16
        local.get 2
        local.get 2
        v128.load offset=16
        local.get 0
        v128.load offset=88 align=8
        f64x2.add
        v128.store offset=16
        local.get 2
        local.get 2
        v128.load offset=16
        v128.store
        local.get 2
        local.get 2
        v128.load
        local.get 0
        v128.load offset=104 align=8
        f64x2.add
        v128.store
        local.get 0
        local.get 1
        local.get 2
        i32.const 80
        i32.add
        local.get 2
        i32.const -64
        i32.sub
        local.get 2
        i32.const 48
        i32.add
        call $fn_601
        local.get 0
        local.get 1
        local.get 2
        i32.const 32
        i32.add
        local.get 2
        i32.const 16
        i32.add
        local.get 2
        call $fn_601
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=8
    end
    local.get 2
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 4802
  ;; Public source: CFF::path_procs_t<cff1_path_procs_extents_t, CFF::cff1_cs_interp_env_t, cff1_extents_param_t>::hflex(CFF::cff1_cs_interp_env_t&, cff1_extents_param_t&) | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc | match: exact
  (func $fn_4802 (type 2) (param i32 i32)
    (local i32)
    global.get 0
    i32.const 96
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      i32.const 7
      i32.eq
      if  ;; label = @2
        local.get 2
        local.get 0
        v128.load offset=4392 align=8
        v128.store offset=80 align=8
        local.get 2
        local.get 2
        f64.load offset=80
        local.get 0
        f64.load offset=24
        f64.add
        f64.store offset=80
        local.get 2
        local.get 2
        v128.load offset=80 align=8
        v128.store offset=64
        local.get 2
        local.get 2
        v128.load offset=64
        local.get 0
        v128.load offset=32 align=8
        f64x2.add
        v128.store offset=64
        local.get 2
        local.get 2
        v128.load offset=64
        v128.store offset=48 align=8
        local.get 2
        local.get 2
        f64.load offset=48
        local.get 0
        f64.load offset=48
        f64.add
        f64.store offset=48
        local.get 2
        local.get 2
        v128.load offset=48 align=8
        v128.store offset=32 align=8
        local.get 2
        local.get 2
        f64.load offset=32
        local.get 0
        f64.load offset=56
        f64.add
        f64.store offset=32
        local.get 2
        local.get 2
        v128.load offset=32 align=8
        v128.store offset=16 align=8
        local.get 2
        local.get 2
        f64.load offset=16
        local.get 0
        f64.load offset=64
        f64.add
        f64.store offset=16
        local.get 2
        local.get 2
        i64.load offset=88
        i64.store offset=24
        local.get 2
        local.get 2
        v128.load offset=16 align=8
        v128.store align=8
        local.get 2
        local.get 2
        f64.load
        local.get 0
        f64.load offset=72
        f64.add
        f64.store
        local.get 0
        local.get 1
        local.get 2
        i32.const 80
        i32.add
        local.get 2
        i32.const -64
        i32.sub
        local.get 2
        i32.const 48
        i32.add
        call $fn_601
        local.get 0
        local.get 1
        local.get 2
        i32.const 32
        i32.add
        local.get 2
        i32.const 16
        i32.add
        local.get 2
        call $fn_601
        br 1 (;@1;)
      end
      local.get 0
      local.get 0
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=8
    end
    local.get 2
    i32.const 96
    i32.add
    global.set 0)
  ;; Function 4803
  ;; Public source: CFF::path_procs_t<cff1_path_procs_extents_t, CFF::cff1_cs_interp_env_t, cff1_extents_param_t>::hvcurveto(CFF::cff1_cs_interp_env_t&, cff1_extents_param_t&) | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc | match: close
  (func $fn_4803 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    i32.const 4
    local.set 7
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 4
      i32.const 4
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 8
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        i32.const 24
        i32.add
        local.set 6
        local.get 0
        i32.const 4392
        i32.add
        local.set 9
        i32.const 810032
        i64.load
        local.tee 12
        f64.reinterpret_i64
        local.set 11
        i32.const 0
        local.set 7
        i32.const 8
        local.set 3
        loop  ;; label = @3
          local.get 7
          local.set 5
          local.get 3
          local.set 7
          local.get 2
          local.get 9
          v128.load align=8
          v128.store offset=32 align=8
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load offset=32
          local.get 10
          f64.add
          f64.store offset=32
          local.get 2
          local.get 2
          i64.load offset=40
          i64.store offset=24
          local.get 2
          local.get 2
          i64.load offset=32
          i64.store offset=16
          block  ;; label = @4
            local.get 4
            local.get 5
            i32.const 1
            i32.or
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.tee 3
              local.get 12
              i64.store
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            local.set 3
          end
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 2
            i32.or
            local.tee 8
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 8
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          v128.load offset=16
          local.get 3
          v128.load64_zero
          local.get 10
          f64x2.replace_lane 1
          f64x2.add
          v128.store offset=16
          local.get 2
          local.get 2
          v128.load offset=16
          v128.store align=8
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 3
            i32.or
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load offset=8
          local.get 10
          f64.add
          f64.store offset=8
          local.get 0
          local.get 1
          local.get 2
          i32.const 32
          i32.add
          local.get 2
          i32.const 16
          i32.add
          local.get 2
          call $fn_601
          local.get 2
          local.get 2
          v128.load align=8
          v128.store offset=32 align=8
          block (result f64)  ;; label = @4
            local.get 5
            i32.const 4
            i32.or
            local.tee 3
            local.get 0
            i32.load offset=20
            local.tee 4
            i32.ge_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load offset=40
          local.get 10
          f64.add
          f64.store offset=40
          local.get 2
          local.get 2
          v128.load offset=32 align=8
          v128.store offset=16
          block  ;; label = @4
            local.get 4
            local.get 5
            i32.const 5
            i32.or
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.tee 3
              local.get 12
              i64.store
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            local.set 3
          end
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 6
            i32.or
            local.tee 8
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 8
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          v128.load offset=16
          local.get 3
          v128.load64_zero
          local.get 10
          f64x2.replace_lane 1
          f64x2.add
          v128.store offset=16
          local.get 2
          local.get 2
          v128.load offset=16
          v128.store align=8
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 7
            i32.or
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load
          local.get 10
          f64.add
          f64.store
          block  ;; label = @4
            local.get 4
            local.get 5
            i32.sub
            i32.const 15
            i32.gt_u
            br_if 0 (;@4;)
            local.get 4
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            block (result f64)  ;; label = @5
              local.get 4
              local.get 7
              i32.le_u
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.store8 offset=16
                i32.const 1858944
                local.get 12
                i64.store
                local.get 11
                br 1 (;@5;)
              end
              local.get 6
              local.get 7
              i32.const 3
              i32.shl
              i32.add
              f64.load
            end
            local.set 10
            local.get 2
            local.get 2
            f64.load offset=8
            local.get 10
            f64.add
            f64.store offset=8
          end
          local.get 0
          local.get 1
          local.get 2
          i32.const 32
          i32.add
          local.get 2
          i32.const 16
          i32.add
          local.get 2
          call $fn_601
          local.get 7
          i32.const 8
          i32.add
          local.tee 3
          local.get 0
          i32.load offset=20
          local.tee 4
          i32.le_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 2
      local.get 0
      v128.load offset=4392 align=8
      v128.store offset=32 align=8
      local.get 2
      local.get 2
      f64.load offset=32
      local.get 0
      f64.load offset=24
      f64.add
      f64.store offset=32
      local.get 2
      local.get 2
      v128.load offset=32 align=8
      v128.store offset=16
      local.get 2
      local.get 2
      v128.load offset=16
      local.get 0
      v128.load offset=32 align=8
      f64x2.add
      v128.store offset=16
      local.get 2
      local.get 2
      v128.load offset=16
      v128.store align=8
      local.get 2
      local.get 2
      f64.load offset=8
      local.get 0
      f64.load offset=48
      f64.add
      f64.store offset=8
      i32.const 12
      local.set 3
      local.get 4
      i32.const 12
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.const 4392
        i32.add
        local.set 9
        local.get 0
        i32.const 24
        i32.add
        local.set 6
        i32.const 810032
        i64.load
        local.tee 12
        f64.reinterpret_i64
        local.set 11
        i32.const 4
        local.set 5
        loop  ;; label = @3
          local.get 3
          local.set 7
          local.get 0
          local.get 1
          local.get 2
          i32.const 32
          i32.add
          local.get 2
          i32.const 16
          i32.add
          local.get 2
          call $fn_601
          local.get 2
          local.get 9
          v128.load align=8
          v128.store offset=32 align=8
          block (result f64)  ;; label = @4
            local.get 0
            i32.load offset=20
            local.tee 4
            local.get 5
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load offset=40
          local.get 10
          f64.add
          f64.store offset=40
          local.get 2
          local.get 2
          v128.load offset=32 align=8
          v128.store offset=16
          block  ;; label = @4
            local.get 4
            local.get 5
            i32.const 1
            i32.or
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.tee 3
              local.get 12
              i64.store
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            local.set 3
          end
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 2
            i32.or
            local.tee 8
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 8
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          v128.load offset=16
          local.get 3
          v128.load64_zero
          local.get 10
          f64x2.replace_lane 1
          f64x2.add
          v128.store offset=16
          local.get 2
          local.get 2
          v128.load offset=16
          v128.store align=8
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 3
            i32.or
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load
          local.get 10
          f64.add
          f64.store
          local.get 0
          local.get 1
          local.get 2
          i32.const 32
          i32.add
          local.get 2
          i32.const 16
          i32.add
          local.get 2
          call $fn_601
          local.get 2
          local.get 2
          v128.load align=8
          v128.store offset=32 align=8
          block (result f64)  ;; label = @4
            local.get 5
            i32.const 4
            i32.add
            local.tee 3
            local.get 0
            i32.load offset=20
            local.tee 4
            i32.ge_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load offset=32
          local.get 10
          f64.add
          f64.store offset=32
          local.get 2
          local.get 2
          i64.load offset=40
          i64.store offset=24
          local.get 2
          local.get 2
          i64.load offset=32
          i64.store offset=16
          block  ;; label = @4
            local.get 4
            local.get 5
            i32.const 5
            i32.add
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.tee 3
              local.get 12
              i64.store
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            local.set 3
          end
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 6
            i32.add
            local.tee 8
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 8
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          v128.load offset=16
          local.get 3
          v128.load64_zero
          local.get 10
          f64x2.replace_lane 1
          f64x2.add
          v128.store offset=16
          local.get 2
          local.get 2
          v128.load offset=16
          v128.store align=8
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 7
            i32.add
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load offset=8
          local.get 10
          f64.add
          f64.store offset=8
          local.get 7
          local.tee 5
          i32.const 8
          i32.add
          local.tee 3
          local.get 4
          i32.le_u
          br_if 0 (;@3;)
        end
      end
      local.get 4
      local.get 7
      i32.gt_u
      if  ;; label = @2
        local.get 2
        local.get 2
        f64.load
        local.get 0
        local.get 7
        i32.const 3
        i32.shl
        i32.add
        f64.load offset=24
        f64.add
        f64.store
      end
      local.get 0
      local.get 1
      local.get 2
      i32.const 32
      i32.add
      local.get 2
      i32.const 16
      i32.add
      local.get 2
      call $fn_601
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4804
  ;; Public source: CFF::path_procs_t<cff1_path_procs_extents_t, CFF::cff1_cs_interp_env_t, cff1_extents_param_t>::vhcurveto(CFF::cff1_cs_interp_env_t&, cff1_extents_param_t&) | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc | match: close
  (func $fn_4804 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    i32.const 4
    local.set 7
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 4
      i32.const 4
      i32.and
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 8
        i32.lt_u
        br_if 1 (;@1;)
        local.get 0
        i32.const 24
        i32.add
        local.set 6
        local.get 0
        i32.const 4392
        i32.add
        local.set 9
        i32.const 810032
        i64.load
        local.tee 12
        f64.reinterpret_i64
        local.set 11
        i32.const 0
        local.set 7
        i32.const 8
        local.set 3
        loop  ;; label = @3
          local.get 7
          local.set 5
          local.get 3
          local.set 7
          local.get 2
          local.get 9
          v128.load align=8
          v128.store offset=32 align=8
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load offset=40
          local.get 10
          f64.add
          f64.store offset=40
          local.get 2
          local.get 2
          v128.load offset=32 align=8
          v128.store offset=16
          block  ;; label = @4
            local.get 4
            local.get 5
            i32.const 1
            i32.or
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.tee 3
              local.get 12
              i64.store
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            local.set 3
          end
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 2
            i32.or
            local.tee 8
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 8
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          v128.load offset=16
          local.get 3
          v128.load64_zero
          local.get 10
          f64x2.replace_lane 1
          f64x2.add
          v128.store offset=16
          local.get 2
          local.get 2
          v128.load offset=16
          v128.store align=8
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 3
            i32.or
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load
          local.get 10
          f64.add
          f64.store
          local.get 0
          local.get 1
          local.get 2
          i32.const 32
          i32.add
          local.get 2
          i32.const 16
          i32.add
          local.get 2
          call $fn_601
          local.get 2
          local.get 2
          v128.load align=8
          v128.store offset=32 align=8
          block (result f64)  ;; label = @4
            local.get 5
            i32.const 4
            i32.or
            local.tee 3
            local.get 0
            i32.load offset=20
            local.tee 4
            i32.ge_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load offset=32
          local.get 10
          f64.add
          f64.store offset=32
          local.get 2
          local.get 2
          i64.load offset=40
          i64.store offset=24
          local.get 2
          local.get 2
          i64.load offset=32
          i64.store offset=16
          block  ;; label = @4
            local.get 4
            local.get 5
            i32.const 5
            i32.or
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.tee 3
              local.get 12
              i64.store
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            local.set 3
          end
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 6
            i32.or
            local.tee 8
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 8
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          v128.load offset=16
          local.get 3
          v128.load64_zero
          local.get 10
          f64x2.replace_lane 1
          f64x2.add
          v128.store offset=16
          local.get 2
          local.get 2
          v128.load offset=16
          v128.store align=8
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 7
            i32.or
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load offset=8
          local.get 10
          f64.add
          f64.store offset=8
          block  ;; label = @4
            local.get 4
            local.get 5
            i32.sub
            i32.const 15
            i32.gt_u
            br_if 0 (;@4;)
            local.get 4
            i32.const 1
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            block (result f64)  ;; label = @5
              local.get 4
              local.get 7
              i32.le_u
              if  ;; label = @6
                local.get 0
                i32.const 1
                i32.store8 offset=16
                i32.const 1858944
                local.get 12
                i64.store
                local.get 11
                br 1 (;@5;)
              end
              local.get 6
              local.get 7
              i32.const 3
              i32.shl
              i32.add
              f64.load
            end
            local.set 10
            local.get 2
            local.get 2
            f64.load
            local.get 10
            f64.add
            f64.store
          end
          local.get 0
          local.get 1
          local.get 2
          i32.const 32
          i32.add
          local.get 2
          i32.const 16
          i32.add
          local.get 2
          call $fn_601
          local.get 7
          i32.const 8
          i32.add
          local.tee 3
          local.get 0
          i32.load offset=20
          local.tee 4
          i32.le_u
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 2
      local.get 0
      v128.load offset=4392 align=8
      v128.store offset=32 align=8
      local.get 2
      local.get 2
      f64.load offset=40
      local.get 0
      f64.load offset=24
      f64.add
      f64.store offset=40
      local.get 2
      local.get 2
      v128.load offset=32 align=8
      v128.store offset=16
      local.get 2
      local.get 2
      v128.load offset=16
      local.get 0
      v128.load offset=32 align=8
      f64x2.add
      v128.store offset=16
      local.get 2
      local.get 2
      v128.load offset=16
      v128.store align=8
      local.get 2
      local.get 2
      f64.load
      local.get 0
      f64.load offset=48
      f64.add
      f64.store
      i32.const 12
      local.set 3
      local.get 4
      i32.const 12
      i32.ge_u
      if  ;; label = @2
        local.get 0
        i32.const 4392
        i32.add
        local.set 9
        local.get 0
        i32.const 24
        i32.add
        local.set 6
        i32.const 810032
        i64.load
        local.tee 12
        f64.reinterpret_i64
        local.set 11
        i32.const 4
        local.set 5
        loop  ;; label = @3
          local.get 3
          local.set 7
          local.get 0
          local.get 1
          local.get 2
          i32.const 32
          i32.add
          local.get 2
          i32.const 16
          i32.add
          local.get 2
          call $fn_601
          local.get 2
          local.get 9
          v128.load align=8
          v128.store offset=32 align=8
          block (result f64)  ;; label = @4
            local.get 0
            i32.load offset=20
            local.tee 4
            local.get 5
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 5
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load offset=32
          local.get 10
          f64.add
          f64.store offset=32
          local.get 2
          local.get 2
          i64.load offset=40
          i64.store offset=24
          local.get 2
          local.get 2
          i64.load offset=32
          i64.store offset=16
          block  ;; label = @4
            local.get 4
            local.get 5
            i32.const 1
            i32.or
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.tee 3
              local.get 12
              i64.store
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            local.set 3
          end
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 2
            i32.or
            local.tee 8
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 8
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          v128.load offset=16
          local.get 3
          v128.load64_zero
          local.get 10
          f64x2.replace_lane 1
          f64x2.add
          v128.store offset=16
          local.get 2
          local.get 2
          v128.load offset=16
          v128.store align=8
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 3
            i32.or
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load offset=8
          local.get 10
          f64.add
          f64.store offset=8
          local.get 0
          local.get 1
          local.get 2
          i32.const 32
          i32.add
          local.get 2
          i32.const 16
          i32.add
          local.get 2
          call $fn_601
          local.get 2
          local.get 2
          v128.load align=8
          v128.store offset=32 align=8
          block (result f64)  ;; label = @4
            local.get 5
            i32.const 4
            i32.add
            local.tee 3
            local.get 0
            i32.load offset=20
            local.tee 4
            i32.ge_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load offset=40
          local.get 10
          f64.add
          f64.store offset=40
          local.get 2
          local.get 2
          v128.load offset=32 align=8
          v128.store offset=16
          block  ;; label = @4
            local.get 4
            local.get 5
            i32.const 5
            i32.add
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.tee 3
              local.get 12
              i64.store
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            local.set 3
          end
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 6
            i32.add
            local.tee 8
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 8
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          v128.load offset=16
          local.get 3
          v128.load64_zero
          local.get 10
          f64x2.replace_lane 1
          f64x2.add
          v128.store offset=16
          local.get 2
          local.get 2
          v128.load offset=16
          v128.store align=8
          block (result f64)  ;; label = @4
            local.get 4
            local.get 5
            i32.const 7
            i32.add
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              local.get 12
              i64.store
              local.get 11
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.const 3
            i32.shl
            i32.add
            f64.load
          end
          local.set 10
          local.get 2
          local.get 2
          f64.load
          local.get 10
          f64.add
          f64.store
          local.get 7
          local.tee 5
          i32.const 8
          i32.add
          local.tee 3
          local.get 4
          i32.le_u
          br_if 0 (;@3;)
        end
      end
      local.get 4
      local.get 7
      i32.gt_u
      if  ;; label = @2
        local.get 2
        local.get 2
        f64.load offset=8
        local.get 0
        local.get 7
        i32.const 3
        i32.shl
        i32.add
        f64.load offset=24
        f64.add
        f64.store offset=8
      end
      local.get 0
      local.get 1
      local.get 2
      i32.const 32
      i32.add
      local.get 2
      i32.const 16
      i32.add
      local.get 2
      call $fn_601
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4805
  ;; Public source: CFF::path_procs_t<cff1_path_procs_extents_t, CFF::cff1_cs_interp_env_t, cff1_extents_param_t>::hhcurveto(CFF::cff1_cs_interp_env_t&, cff1_extents_param_t&) | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc | match: close
  (func $fn_4805 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    v128.load offset=4392 align=8
    v128.store offset=32 align=8
    local.get 0
    i32.load offset=20
    local.tee 4
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      local.get 2
      f64.load offset=40
      local.get 0
      f64.load offset=24
      f64.add
      f64.store offset=40
      i32.const 1
      local.set 3
    end
    local.get 4
    local.get 3
    i32.const 4
    i32.or
    local.tee 7
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.const 4392
      i32.add
      local.set 8
      local.get 0
      i32.const 24
      i32.add
      local.set 5
      i32.const 810032
      i64.load
      local.tee 12
      f64.reinterpret_i64
      local.set 11
      loop  ;; label = @2
        block (result f64)  ;; label = @3
          local.get 3
          local.get 4
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 12
            i64.store
            local.get 11
            br 1 (;@3;)
          end
          local.get 5
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        local.set 10
        local.get 2
        local.get 2
        f64.load offset=32
        local.get 10
        f64.add
        f64.store offset=32
        local.get 2
        local.get 2
        v128.load offset=32 align=8
        v128.store offset=16
        block  ;; label = @3
          local.get 4
          local.get 3
          i32.const 1
          i32.add
          local.tee 6
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.tee 6
            local.get 12
            i64.store
            br 1 (;@3;)
          end
          local.get 5
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          local.set 6
        end
        block (result f64)  ;; label = @3
          local.get 4
          local.get 3
          i32.const 2
          i32.add
          local.tee 9
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 12
            i64.store
            local.get 11
            br 1 (;@3;)
          end
          local.get 5
          local.get 9
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        local.set 10
        local.get 2
        local.get 2
        v128.load offset=16
        local.get 6
        v128.load64_zero
        local.get 10
        f64x2.replace_lane 1
        f64x2.add
        v128.store offset=16
        local.get 2
        local.get 2
        v128.load offset=16
        v128.store align=8
        block (result f64)  ;; label = @3
          local.get 4
          local.get 3
          i32.const 3
          i32.add
          local.tee 3
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 12
            i64.store
            local.get 11
            br 1 (;@3;)
          end
          local.get 5
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        local.set 10
        local.get 2
        local.get 2
        f64.load
        local.get 10
        f64.add
        f64.store
        local.get 0
        local.get 1
        local.get 2
        i32.const 32
        i32.add
        local.get 2
        i32.const 16
        i32.add
        local.get 2
        call $fn_601
        local.get 2
        local.get 8
        v128.load align=8
        v128.store offset=32 align=8
        local.get 7
        local.tee 3
        i32.const 4
        i32.add
        local.tee 7
        local.get 0
        i32.load offset=20
        local.tee 4
        i32.le_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4806
  ;; Public source: CFF::path_procs_t<cff1_path_procs_extents_t, CFF::cff1_cs_interp_env_t, cff1_extents_param_t>::vvcurveto(CFF::cff1_cs_interp_env_t&, cff1_extents_param_t&) | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc | match: close
  (func $fn_4806 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    v128.load offset=4392 align=8
    v128.store offset=32 align=8
    local.get 0
    i32.load offset=20
    local.tee 4
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 2
      local.get 2
      f64.load offset=32
      local.get 0
      f64.load offset=24
      f64.add
      f64.store offset=32
      i32.const 1
      local.set 3
    end
    local.get 4
    local.get 3
    i32.const 4
    i32.or
    local.tee 7
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.const 4392
      i32.add
      local.set 8
      local.get 0
      i32.const 24
      i32.add
      local.set 5
      i32.const 810032
      i64.load
      local.tee 12
      f64.reinterpret_i64
      local.set 11
      loop  ;; label = @2
        block (result f64)  ;; label = @3
          local.get 3
          local.get 4
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 12
            i64.store
            local.get 11
            br 1 (;@3;)
          end
          local.get 5
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        local.set 10
        local.get 2
        local.get 2
        f64.load offset=40
        local.get 10
        f64.add
        f64.store offset=40
        local.get 2
        local.get 2
        v128.load offset=32 align=8
        v128.store offset=16
        block  ;; label = @3
          local.get 4
          local.get 3
          i32.const 1
          i32.add
          local.tee 6
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.tee 6
            local.get 12
            i64.store
            br 1 (;@3;)
          end
          local.get 5
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          local.set 6
        end
        block (result f64)  ;; label = @3
          local.get 4
          local.get 3
          i32.const 2
          i32.add
          local.tee 9
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 12
            i64.store
            local.get 11
            br 1 (;@3;)
          end
          local.get 5
          local.get 9
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        local.set 10
        local.get 2
        local.get 2
        v128.load offset=16
        local.get 6
        v128.load64_zero
        local.get 10
        f64x2.replace_lane 1
        f64x2.add
        v128.store offset=16
        local.get 2
        local.get 2
        v128.load offset=16
        v128.store align=8
        block (result f64)  ;; label = @3
          local.get 4
          local.get 3
          i32.const 3
          i32.add
          local.tee 3
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 12
            i64.store
            local.get 11
            br 1 (;@3;)
          end
          local.get 5
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        local.set 10
        local.get 2
        local.get 2
        f64.load offset=8
        local.get 10
        f64.add
        f64.store offset=8
        local.get 0
        local.get 1
        local.get 2
        i32.const 32
        i32.add
        local.get 2
        i32.const 16
        i32.add
        local.get 2
        call $fn_601
        local.get 2
        local.get 8
        v128.load align=8
        v128.store offset=32 align=8
        local.get 7
        local.tee 3
        i32.const 4
        i32.add
        local.tee 7
        local.get 0
        i32.load offset=20
        local.tee 4
        i32.le_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4807
  ;; Public source: CFF::path_procs_t<cff1_path_procs_extents_t, CFF::cff1_cs_interp_env_t, cff1_extents_param_t>::rlinecurve(CFF::cff1_cs_interp_env_t&, cff1_extents_param_t&) | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc | match: exact
  (func $fn_4807 (type 2) (param i32 i32)
    (local f64 f64 f64 f64 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 6
    global.set 0
    local.get 0
    i32.load offset=20
    local.tee 10
    i32.const 8
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.const 24
      i32.add
      local.set 12
      local.get 10
      i32.const 6
      i32.sub
      local.set 11
      i32.const 810032
      i64.load
      local.tee 13
      f64.reinterpret_i64
      local.set 4
      i32.const 2
      local.set 8
      loop  ;; label = @2
        local.get 8
        local.set 9
        local.get 0
        f64.load offset=4400
        local.get 0
        f64.load offset=4392
        local.set 3
        block  ;; label = @3
          local.get 7
          local.get 10
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.tee 8
            local.get 13
            i64.store
            br 1 (;@3;)
          end
          local.get 12
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          local.set 8
        end
        block (result f64)  ;; label = @3
          local.get 10
          local.get 7
          i32.const 1
          i32.or
          local.tee 7
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 13
            i64.store
            local.get 4
            br 1 (;@3;)
          end
          local.get 12
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        f64.add
        local.set 5
        local.get 3
        local.get 8
        f64.load
        f64.add
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.load8_u
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.store8
          local.get 0
          f64.load offset=4392
          local.tee 3
          local.get 1
          f64.load offset=8
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 3
            f64.store offset=8
            local.get 0
            f64.load offset=4392
            local.set 3
          end
          local.get 1
          f64.load offset=24
          local.get 3
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 3
            f64.store offset=24
          end
          local.get 0
          f64.load offset=4400
          local.tee 3
          local.get 1
          f64.load offset=16
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 3
            f64.store offset=16
            local.get 0
            f64.load offset=4400
            local.set 3
          end
          local.get 3
          local.get 1
          f64.load offset=32
          f64.gt
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          f64.store offset=32
        end
        local.get 0
        local.get 5
        f64.store offset=4400
        local.get 0
        local.get 2
        f64.store offset=4392
        local.get 2
        local.get 1
        f64.load offset=8
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=8
          local.get 0
          f64.load offset=4392
          local.set 2
        end
        local.get 1
        f64.load offset=24
        local.get 2
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=24
        end
        local.get 0
        f64.load offset=4400
        local.tee 2
        local.get 1
        f64.load offset=16
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=16
          local.get 0
          f64.load offset=4400
          local.set 2
        end
        local.get 1
        f64.load offset=32
        local.get 2
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=32
        end
        local.get 9
        local.set 7
        local.get 9
        i32.const 2
        i32.add
        local.tee 8
        local.get 11
        i32.le_u
        br_if 0 (;@2;)
      end
      local.get 6
      local.get 0
      v128.load offset=4392 align=8
      v128.store offset=32
      block  ;; label = @2
        local.get 9
        local.get 10
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=16
          i32.const 1858944
          local.tee 7
          i32.const 810032
          i64.load
          i64.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 9
        i32.const 3
        i32.shl
        i32.add
        i32.const 24
        i32.add
        local.set 7
      end
      block (result f64)  ;; label = @2
        local.get 10
        local.get 9
        i32.const 1
        i32.or
        local.tee 11
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=16
          i32.const 1858944
          i32.const 810032
          i64.load
          local.tee 13
          i64.store
          local.get 13
          f64.reinterpret_i64
          br 1 (;@2;)
        end
        local.get 0
        local.get 11
        i32.const 3
        i32.shl
        i32.add
        f64.load offset=24
      end
      local.set 2
      local.get 6
      local.get 6
      v128.load offset=32
      local.get 7
      v128.load64_zero
      local.get 2
      f64x2.replace_lane 1
      f64x2.add
      v128.store offset=32
      local.get 6
      local.get 6
      v128.load offset=32
      v128.store offset=16
      block  ;; label = @2
        local.get 8
        local.get 10
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=16
          i32.const 1858944
          local.tee 7
          i32.const 810032
          i64.load
          i64.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 8
        i32.const 3
        i32.shl
        i32.add
        i32.const 24
        i32.add
        local.set 7
      end
      block (result f64)  ;; label = @2
        local.get 10
        local.get 9
        i32.const 3
        i32.add
        local.tee 8
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=16
          i32.const 1858944
          i32.const 810032
          i64.load
          local.tee 13
          i64.store
          local.get 13
          f64.reinterpret_i64
          br 1 (;@2;)
        end
        local.get 0
        local.get 8
        i32.const 3
        i32.shl
        i32.add
        f64.load offset=24
      end
      local.set 2
      local.get 6
      local.get 6
      v128.load offset=16
      local.get 7
      v128.load64_zero
      local.get 2
      f64x2.replace_lane 1
      f64x2.add
      v128.store offset=16
      local.get 6
      local.get 6
      v128.load offset=16
      v128.store
      block  ;; label = @2
        local.get 10
        local.get 9
        i32.const 4
        i32.add
        local.tee 8
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=16
          i32.const 1858944
          local.tee 7
          i32.const 810032
          i64.load
          i64.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 8
        i32.const 3
        i32.shl
        i32.add
        i32.const 24
        i32.add
        local.set 7
      end
      block (result f64)  ;; label = @2
        local.get 10
        local.get 9
        i32.const 5
        i32.add
        local.tee 9
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=16
          i32.const 1858944
          i32.const 810032
          i64.load
          local.tee 13
          i64.store
          local.get 13
          f64.reinterpret_i64
          br 1 (;@2;)
        end
        local.get 0
        local.get 9
        i32.const 3
        i32.shl
        i32.add
        f64.load offset=24
      end
      local.set 2
      local.get 6
      local.get 6
      v128.load
      local.get 7
      v128.load64_zero
      local.get 2
      f64x2.replace_lane 1
      f64x2.add
      v128.store
      local.get 0
      local.get 1
      local.get 6
      i32.const 32
      i32.add
      local.get 6
      i32.const 16
      i32.add
      local.get 6
      call $fn_601
    end
    local.get 6
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4808
  ;; Public source: CFF::path_procs_t<cff1_path_procs_extents_t, CFF::cff1_cs_interp_env_t, cff1_extents_param_t>::rcurveline(CFF::cff1_cs_interp_env_t&, cff1_extents_param_t&) | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc | match: close
  (func $fn_4808 (type 2) (param i32 i32)
    (local f64 f64 f64 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 9
      i32.const 8
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 24
      i32.add
      local.set 10
      local.get 0
      i32.const 4392
      i32.add
      local.set 13
      local.get 9
      i32.const 2
      i32.sub
      local.set 12
      i32.const 810032
      i64.load
      local.tee 14
      f64.reinterpret_i64
      local.set 4
      i32.const 6
      local.set 9
      loop  ;; label = @2
        local.get 5
        local.get 13
        v128.load align=8
        v128.store offset=32
        block  ;; label = @3
          local.get 0
          i32.load offset=20
          local.tee 11
          local.get 6
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.tee 8
            local.get 14
            i64.store
            br 1 (;@3;)
          end
          local.get 10
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          local.set 8
        end
        block (result f64)  ;; label = @3
          local.get 11
          local.get 6
          i32.const 1
          i32.or
          local.tee 7
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 14
            i64.store
            local.get 4
            br 1 (;@3;)
          end
          local.get 10
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        local.set 2
        local.get 5
        local.get 5
        v128.load offset=32
        local.get 8
        v128.load64_zero
        local.get 2
        f64x2.replace_lane 1
        f64x2.add
        v128.store offset=32
        local.get 5
        local.get 5
        v128.load offset=32
        v128.store offset=16
        block  ;; label = @3
          local.get 11
          local.get 6
          i32.const 2
          i32.add
          local.tee 7
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.tee 8
            local.get 14
            i64.store
            br 1 (;@3;)
          end
          local.get 10
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          local.set 8
        end
        block (result f64)  ;; label = @3
          local.get 11
          local.get 6
          i32.const 3
          i32.add
          local.tee 7
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 14
            i64.store
            local.get 4
            br 1 (;@3;)
          end
          local.get 10
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        local.set 2
        local.get 5
        local.get 5
        v128.load offset=16
        local.get 8
        v128.load64_zero
        local.get 2
        f64x2.replace_lane 1
        f64x2.add
        v128.store offset=16
        local.get 5
        local.get 5
        v128.load offset=16
        v128.store
        block  ;; label = @3
          local.get 11
          local.get 6
          i32.const 4
          i32.add
          local.tee 7
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.tee 8
            local.get 14
            i64.store
            br 1 (;@3;)
          end
          local.get 10
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          local.set 8
        end
        block (result f64)  ;; label = @3
          local.get 11
          local.get 6
          i32.const 5
          i32.add
          local.tee 6
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 14
            i64.store
            local.get 4
            br 1 (;@3;)
          end
          local.get 10
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        local.set 2
        local.get 5
        local.get 5
        v128.load
        local.get 8
        v128.load64_zero
        local.get 2
        f64x2.replace_lane 1
        f64x2.add
        v128.store
        local.get 0
        local.get 1
        local.get 5
        i32.const 32
        i32.add
        local.get 5
        i32.const 16
        i32.add
        local.get 5
        call $fn_601
        local.get 9
        local.tee 6
        i32.const 6
        i32.add
        local.tee 9
        local.get 12
        i32.le_u
        br_if 0 (;@2;)
      end
      local.get 0
      f64.load offset=4400
      local.get 0
      f64.load offset=4392
      local.set 2
      block  ;; label = @2
        local.get 0
        i32.load offset=20
        local.tee 7
        local.get 6
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=16
          i32.const 1858944
          local.tee 12
          i32.const 810032
          i64.load
          i64.store
          br 1 (;@2;)
        end
        local.get 0
        local.get 6
        i32.const 3
        i32.shl
        i32.add
        i32.const 24
        i32.add
        local.set 12
      end
      block (result f64)  ;; label = @2
        local.get 7
        local.get 6
        i32.const 1
        i32.or
        local.tee 9
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store8 offset=16
          i32.const 1858944
          i32.const 810032
          i64.load
          local.tee 14
          i64.store
          local.get 14
          f64.reinterpret_i64
          br 1 (;@2;)
        end
        local.get 0
        local.get 9
        i32.const 3
        i32.shl
        i32.add
        f64.load offset=24
      end
      f64.add
      local.set 4
      local.get 2
      local.get 12
      f64.load
      f64.add
      local.set 2
      block  ;; label = @2
        local.get 1
        i32.load8_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.store8
        local.get 0
        f64.load offset=4392
        local.tee 3
        local.get 1
        f64.load offset=8
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 3
          f64.store offset=8
          local.get 0
          f64.load offset=4392
          local.set 3
        end
        local.get 1
        f64.load offset=24
        local.get 3
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 3
          f64.store offset=24
        end
        local.get 0
        f64.load offset=4400
        local.tee 3
        local.get 1
        f64.load offset=16
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 3
          f64.store offset=16
          local.get 0
          f64.load offset=4400
          local.set 3
        end
        local.get 3
        local.get 1
        f64.load offset=32
        f64.gt
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 3
        f64.store offset=32
      end
      local.get 0
      local.get 4
      f64.store offset=4400
      local.get 0
      local.get 2
      f64.store offset=4392
      local.get 2
      local.get 1
      f64.load offset=8
      f64.lt
      if  ;; label = @2
        local.get 1
        local.get 2
        f64.store offset=8
        local.get 0
        f64.load offset=4392
        local.set 2
      end
      local.get 1
      f64.load offset=24
      local.get 2
      f64.lt
      if  ;; label = @2
        local.get 1
        local.get 2
        f64.store offset=24
      end
      local.get 0
      f64.load offset=4400
      local.tee 2
      local.get 1
      f64.load offset=16
      f64.lt
      if  ;; label = @2
        local.get 1
        local.get 2
        f64.store offset=16
        local.get 0
        f64.load offset=4400
        local.set 2
      end
      local.get 2
      local.get 1
      f64.load offset=32
      f64.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      f64.store offset=32
    end
    local.get 5
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4809
  ;; Public source: CFF::path_procs_t<cff1_path_procs_extents_t, CFF::cff1_cs_interp_env_t, cff1_extents_param_t>::rrcurveto(CFF::cff1_cs_interp_env_t&, cff1_extents_param_t&) | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc | match: close
  (func $fn_4809 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 f64 f64)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    i32.load offset=20
    local.tee 5
    i32.const 6
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.const 24
      i32.add
      local.set 6
      local.get 0
      i32.const 4392
      i32.add
      local.set 9
      i32.const 810032
      i64.load
      local.tee 10
      f64.reinterpret_i64
      local.set 12
      i32.const 6
      local.set 8
      loop  ;; label = @2
        local.get 2
        local.get 9
        v128.load align=8
        v128.store offset=32
        block  ;; label = @3
          local.get 4
          local.get 5
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.tee 3
            local.get 10
            i64.store
            br 1 (;@3;)
          end
          local.get 6
          local.get 4
          i32.const 3
          i32.shl
          i32.add
          local.set 3
        end
        block (result f64)  ;; label = @3
          local.get 5
          local.get 4
          i32.const 1
          i32.or
          local.tee 7
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 10
            i64.store
            local.get 12
            br 1 (;@3;)
          end
          local.get 6
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        local.set 11
        local.get 2
        local.get 2
        v128.load offset=32
        local.get 3
        v128.load64_zero
        local.get 11
        f64x2.replace_lane 1
        f64x2.add
        v128.store offset=32
        local.get 2
        local.get 2
        v128.load offset=32
        v128.store offset=16
        block  ;; label = @3
          local.get 5
          local.get 4
          i32.const 2
          i32.add
          local.tee 3
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.tee 3
            local.get 10
            i64.store
            br 1 (;@3;)
          end
          local.get 6
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.set 3
        end
        block (result f64)  ;; label = @3
          local.get 5
          local.get 4
          i32.const 3
          i32.add
          local.tee 7
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 10
            i64.store
            local.get 12
            br 1 (;@3;)
          end
          local.get 6
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        local.set 11
        local.get 2
        local.get 2
        v128.load offset=16
        local.get 3
        v128.load64_zero
        local.get 11
        f64x2.replace_lane 1
        f64x2.add
        v128.store offset=16
        local.get 2
        local.get 2
        v128.load offset=16
        v128.store
        block  ;; label = @3
          local.get 5
          local.get 4
          i32.const 4
          i32.add
          local.tee 3
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.tee 3
            local.get 10
            i64.store
            br 1 (;@3;)
          end
          local.get 6
          local.get 3
          i32.const 3
          i32.shl
          i32.add
          local.set 3
        end
        block (result f64)  ;; label = @3
          local.get 5
          local.get 4
          i32.const 5
          i32.add
          local.tee 4
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 10
            i64.store
            local.get 12
            br 1 (;@3;)
          end
          local.get 6
          local.get 4
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        local.set 11
        local.get 2
        local.get 2
        v128.load
        local.get 3
        v128.load64_zero
        local.get 11
        f64x2.replace_lane 1
        f64x2.add
        v128.store
        local.get 0
        local.get 1
        local.get 2
        i32.const 32
        i32.add
        local.get 2
        i32.const 16
        i32.add
        local.get 2
        call $fn_601
        local.get 8
        local.tee 4
        i32.const 6
        i32.add
        local.tee 8
        local.get 0
        i32.load offset=20
        local.tee 5
        i32.le_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
  ;; Function 4810
  ;; Public source: CFF::path_procs_t<cff1_path_procs_extents_t, CFF::cff1_cs_interp_env_t, cff1_extents_param_t>::vlineto(CFF::cff1_cs_interp_env_t&, cff1_extents_param_t&) | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc | match: exact
  (func $fn_4810 (type 2) (param i32 i32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=20
    local.tee 12
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.const 24
      i32.add
      local.set 13
      i32.const 810032
      i64.load
      local.tee 15
      f64.reinterpret_i64
      local.set 6
      i32.const 2
      local.set 14
      loop  ;; label = @2
        local.get 14
        local.set 11
        local.get 0
        f64.load offset=4392
        local.set 3
        local.get 0
        f64.load offset=4400
        block (result f64)  ;; label = @3
          local.get 10
          local.get 12
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 15
            i64.store
            local.get 6
            br 1 (;@3;)
          end
          local.get 13
          local.get 10
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        f64.add
        local.set 8
        block  ;; label = @3
          local.get 1
          i32.load8_u
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.store8
          local.get 0
          f64.load offset=4392
          local.tee 2
          local.get 1
          f64.load offset=8
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 2
            f64.store offset=8
            local.get 0
            f64.load offset=4392
            local.set 2
          end
          local.get 1
          f64.load offset=24
          local.get 2
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 2
            f64.store offset=24
          end
          local.get 0
          f64.load offset=4400
          local.tee 2
          local.get 1
          f64.load offset=16
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 2
            f64.store offset=16
            local.get 0
            f64.load offset=4400
            local.set 2
          end
          local.get 2
          local.get 1
          f64.load offset=32
          f64.gt
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          f64.store offset=32
        end
        local.get 0
        local.get 8
        f64.store offset=4400
        local.get 0
        local.get 3
        f64.store offset=4392
        local.get 1
        f64.load offset=8
        local.tee 4
        local.get 3
        local.tee 2
        f64.gt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=8
          local.get 2
          local.set 4
          local.get 0
          f64.load offset=4392
          local.set 2
        end
        local.get 1
        f64.load offset=24
        local.tee 7
        local.get 2
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=24
          local.get 2
          local.set 7
        end
        block (result f64)  ;; label = @3
          local.get 1
          f64.load offset=16
          local.tee 9
          local.get 0
          f64.load offset=4400
          local.tee 5
          f64.gt
          i32.eqz
          if  ;; label = @4
            local.get 5
            br 1 (;@3;)
          end
          local.get 1
          local.get 5
          f64.store offset=16
          local.get 5
          local.set 9
          local.get 0
          f64.load offset=4400
        end
        local.tee 2
        local.get 1
        f64.load offset=32
        local.tee 5
        f64.gt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=32
          local.get 2
          local.set 5
        end
        block  ;; label = @3
          local.get 12
          local.get 10
          i32.const 1
          i32.or
          local.tee 10
          i32.gt_u
          if  ;; label = @4
            local.get 13
            local.get 10
            i32.const 3
            i32.shl
            i32.add
            f64.load
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          i32.const 1
          i32.store8 offset=16
          i32.const 1858944
          local.get 15
          i64.store
          local.get 6
          local.set 2
          local.get 1
          i32.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.store8
          local.get 0
          f64.load offset=4392
          local.tee 2
          local.get 4
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 2
            f64.store offset=8
            local.get 0
            f64.load offset=4392
            local.set 2
          end
          local.get 2
          local.get 7
          f64.gt
          if  ;; label = @4
            local.get 1
            local.get 2
            f64.store offset=24
          end
          local.get 6
          local.set 2
          local.get 0
          f64.load offset=4400
          local.tee 4
          local.get 9
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 4
            f64.store offset=16
            local.get 0
            f64.load offset=4400
            local.set 4
          end
          local.get 4
          local.get 5
          f64.gt
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          f64.store offset=32
        end
        local.get 0
        local.get 8
        f64.store offset=4400
        local.get 0
        local.get 3
        local.get 2
        f64.add
        local.tee 3
        f64.store offset=4392
        local.get 3
        local.get 1
        f64.load offset=8
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 3
          f64.store offset=8
          local.get 0
          f64.load offset=4392
          local.set 3
        end
        local.get 1
        f64.load offset=24
        local.get 3
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 3
          f64.store offset=24
        end
        local.get 0
        f64.load offset=4400
        local.tee 3
        local.get 1
        f64.load offset=16
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 3
          f64.store offset=16
          local.get 0
          f64.load offset=4400
          local.set 3
        end
        local.get 1
        f64.load offset=32
        local.get 3
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 3
          f64.store offset=32
        end
        local.get 11
        local.tee 10
        i32.const 2
        i32.add
        local.tee 14
        local.get 12
        i32.le_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 11
      local.get 12
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      f64.load offset=4400
      local.get 0
      local.get 11
      i32.const 3
      i32.shl
      i32.add
      f64.load offset=24
      f64.add
      local.set 6
      local.get 0
      f64.load offset=4392
      local.set 3
      block  ;; label = @2
        local.get 1
        i32.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.store8
        local.get 0
        f64.load offset=4392
        local.tee 2
        local.get 1
        f64.load offset=8
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=8
          local.get 0
          f64.load offset=4392
          local.set 2
        end
        local.get 1
        f64.load offset=24
        local.get 2
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=24
        end
        local.get 0
        f64.load offset=4400
        local.tee 2
        local.get 1
        f64.load offset=16
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=16
          local.get 0
          f64.load offset=4400
          local.set 2
        end
        local.get 2
        local.get 1
        f64.load offset=32
        f64.gt
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        f64.store offset=32
      end
      local.get 0
      local.get 6
      f64.store offset=4400
      local.get 0
      local.get 3
      f64.store offset=4392
      local.get 3
      local.get 1
      f64.load offset=8
      f64.lt
      if  ;; label = @2
        local.get 1
        local.get 3
        f64.store offset=8
        local.get 0
        f64.load offset=4392
        local.set 3
      end
      local.get 1
      f64.load offset=24
      local.get 3
      f64.lt
      if  ;; label = @2
        local.get 1
        local.get 3
        f64.store offset=24
      end
      local.get 0
      f64.load offset=4400
      local.tee 3
      local.get 1
      f64.load offset=16
      f64.lt
      if  ;; label = @2
        local.get 1
        local.get 3
        f64.store offset=16
        local.get 0
        f64.load offset=4400
        local.set 3
      end
      local.get 3
      local.get 1
      f64.load offset=32
      f64.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      f64.store offset=32
    end)
  ;; Function 4811
  ;; Public source: CFF::path_procs_t<cff1_path_procs_extents_t, CFF::cff1_cs_interp_env_t, cff1_extents_param_t>::hlineto(CFF::cff1_cs_interp_env_t&, cff1_extents_param_t&) | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc | match: exact
  (func $fn_4811 (type 2) (param i32 i32)
    (local f64 f64 f64 f64 f64 f64 f64 f64 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=20
    local.tee 12
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.const 24
      i32.add
      local.set 13
      i32.const 810032
      i64.load
      local.tee 15
      f64.reinterpret_i64
      local.set 6
      i32.const 2
      local.set 14
      loop  ;; label = @2
        local.get 14
        local.set 11
        local.get 0
        f64.load offset=4400
        local.set 8
        local.get 0
        f64.load offset=4392
        block (result f64)  ;; label = @3
          local.get 10
          local.get 12
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 15
            i64.store
            local.get 6
            br 1 (;@3;)
          end
          local.get 13
          local.get 10
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        f64.add
        local.set 3
        block  ;; label = @3
          local.get 1
          i32.load8_u
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.store8
          local.get 0
          f64.load offset=4392
          local.tee 2
          local.get 1
          f64.load offset=8
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 2
            f64.store offset=8
            local.get 0
            f64.load offset=4392
            local.set 2
          end
          local.get 1
          f64.load offset=24
          local.get 2
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 2
            f64.store offset=24
          end
          local.get 0
          f64.load offset=4400
          local.tee 2
          local.get 1
          f64.load offset=16
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 2
            f64.store offset=16
            local.get 0
            f64.load offset=4400
            local.set 2
          end
          local.get 2
          local.get 1
          f64.load offset=32
          f64.gt
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          f64.store offset=32
        end
        local.get 0
        local.get 8
        f64.store offset=4400
        local.get 0
        local.get 3
        f64.store offset=4392
        local.get 1
        f64.load offset=8
        local.tee 4
        local.get 3
        local.tee 2
        f64.gt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=8
          local.get 2
          local.set 4
          local.get 0
          f64.load offset=4392
          local.set 2
        end
        local.get 1
        f64.load offset=24
        local.tee 7
        local.get 2
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=24
          local.get 2
          local.set 7
        end
        block (result f64)  ;; label = @3
          local.get 1
          f64.load offset=16
          local.tee 9
          local.get 0
          f64.load offset=4400
          local.tee 5
          f64.gt
          i32.eqz
          if  ;; label = @4
            local.get 5
            br 1 (;@3;)
          end
          local.get 1
          local.get 5
          f64.store offset=16
          local.get 5
          local.set 9
          local.get 0
          f64.load offset=4400
        end
        local.tee 2
        local.get 1
        f64.load offset=32
        local.tee 5
        f64.gt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=32
          local.get 2
          local.set 5
        end
        block  ;; label = @3
          local.get 12
          local.get 10
          i32.const 1
          i32.or
          local.tee 10
          i32.gt_u
          if  ;; label = @4
            local.get 13
            local.get 10
            i32.const 3
            i32.shl
            i32.add
            f64.load
            local.set 2
            br 1 (;@3;)
          end
          local.get 0
          i32.const 1
          i32.store8 offset=16
          i32.const 1858944
          local.get 15
          i64.store
          local.get 6
          local.set 2
          local.get 1
          i32.load8_u
          i32.const 1
          i32.and
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.store8
          local.get 0
          f64.load offset=4392
          local.tee 2
          local.get 4
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 2
            f64.store offset=8
            local.get 0
            f64.load offset=4392
            local.set 2
          end
          local.get 2
          local.get 7
          f64.gt
          if  ;; label = @4
            local.get 1
            local.get 2
            f64.store offset=24
          end
          local.get 6
          local.set 2
          local.get 0
          f64.load offset=4400
          local.tee 4
          local.get 9
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 4
            f64.store offset=16
            local.get 0
            f64.load offset=4400
            local.set 4
          end
          local.get 4
          local.get 5
          f64.gt
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 4
          f64.store offset=32
        end
        local.get 0
        local.get 3
        f64.store offset=4392
        local.get 0
        local.get 8
        local.get 2
        f64.add
        f64.store offset=4400
        local.get 3
        local.get 1
        f64.load offset=8
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 3
          f64.store offset=8
          local.get 0
          f64.load offset=4392
          local.set 3
        end
        local.get 1
        f64.load offset=24
        local.get 3
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 3
          f64.store offset=24
        end
        local.get 0
        f64.load offset=4400
        local.tee 3
        local.get 1
        f64.load offset=16
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 3
          f64.store offset=16
          local.get 0
          f64.load offset=4400
          local.set 3
        end
        local.get 1
        f64.load offset=32
        local.get 3
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 3
          f64.store offset=32
        end
        local.get 11
        local.tee 10
        i32.const 2
        i32.add
        local.tee 14
        local.get 12
        i32.le_u
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 11
      local.get 12
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      f64.load offset=4392
      local.get 0
      local.get 11
      i32.const 3
      i32.shl
      i32.add
      f64.load offset=24
      f64.add
      local.set 3
      local.get 0
      f64.load offset=4400
      local.set 6
      block  ;; label = @2
        local.get 1
        i32.load8_u
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 1
        i32.const 1
        i32.store8
        local.get 0
        f64.load offset=4392
        local.tee 2
        local.get 1
        f64.load offset=8
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=8
          local.get 0
          f64.load offset=4392
          local.set 2
        end
        local.get 1
        f64.load offset=24
        local.get 2
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=24
        end
        local.get 0
        f64.load offset=4400
        local.tee 2
        local.get 1
        f64.load offset=16
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=16
          local.get 0
          f64.load offset=4400
          local.set 2
        end
        local.get 2
        local.get 1
        f64.load offset=32
        f64.gt
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        f64.store offset=32
      end
      local.get 0
      local.get 6
      f64.store offset=4400
      local.get 0
      local.get 3
      f64.store offset=4392
      local.get 3
      local.get 1
      f64.load offset=8
      f64.lt
      if  ;; label = @2
        local.get 1
        local.get 3
        f64.store offset=8
        local.get 0
        f64.load offset=4392
        local.set 3
      end
      local.get 1
      f64.load offset=24
      local.get 3
      f64.lt
      if  ;; label = @2
        local.get 1
        local.get 3
        f64.store offset=24
      end
      local.get 0
      f64.load offset=4400
      local.tee 3
      local.get 1
      f64.load offset=16
      f64.lt
      if  ;; label = @2
        local.get 1
        local.get 3
        f64.store offset=16
        local.get 0
        f64.load offset=4400
        local.set 3
      end
      local.get 3
      local.get 1
      f64.load offset=32
      f64.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      f64.store offset=32
    end)
  ;; Function 4812
  ;; Public source: CFF::path_procs_t<cff1_path_procs_extents_t, CFF::cff1_cs_interp_env_t, cff1_extents_param_t>::rlineto(CFF::cff1_cs_interp_env_t&, cff1_extents_param_t&) | third_party/externals/harfbuzz/src/hb-ot-cff1-table.cc | match: exact
  (func $fn_4812 (type 2) (param i32 i32)
    (local f64 f64 f64 f64 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.load offset=20
    local.tee 7
    i32.const 2
    i32.ge_u
    if  ;; label = @1
      local.get 0
      i32.const 24
      i32.add
      local.set 8
      i32.const 810032
      i64.load
      local.tee 11
      f64.reinterpret_i64
      local.set 4
      i32.const 2
      local.set 9
      loop  ;; label = @2
        local.get 0
        f64.load offset=4400
        local.get 0
        f64.load offset=4392
        local.set 3
        block  ;; label = @3
          local.get 6
          local.get 7
          i32.ge_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.tee 10
            local.get 11
            i64.store
            br 1 (;@3;)
          end
          local.get 8
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          local.set 10
        end
        block (result f64)  ;; label = @3
          local.get 7
          local.get 6
          i32.const 1
          i32.or
          local.tee 6
          i32.le_u
          if  ;; label = @4
            local.get 0
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            local.get 11
            i64.store
            local.get 4
            br 1 (;@3;)
          end
          local.get 8
          local.get 6
          i32.const 3
          i32.shl
          i32.add
          f64.load
        end
        f64.add
        local.set 5
        local.get 3
        local.get 10
        f64.load
        f64.add
        local.set 2
        block  ;; label = @3
          local.get 1
          i32.load8_u
          br_if 0 (;@3;)
          local.get 1
          i32.const 1
          i32.store8
          local.get 0
          f64.load offset=4392
          local.tee 3
          local.get 1
          f64.load offset=8
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 3
            f64.store offset=8
            local.get 0
            f64.load offset=4392
            local.set 3
          end
          local.get 1
          f64.load offset=24
          local.get 3
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 3
            f64.store offset=24
          end
          local.get 0
          f64.load offset=4400
          local.tee 3
          local.get 1
          f64.load offset=16
          f64.lt
          if  ;; label = @4
            local.get 1
            local.get 3
            f64.store offset=16
            local.get 0
            f64.load offset=4400
            local.set 3
          end
          local.get 3
          local.get 1
          f64.load offset=32
          f64.gt
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 3
          f64.store offset=32
        end
        local.get 0
        local.get 5
        f64.store offset=4400
        local.get 0
        local.get 2
        f64.store offset=4392
        local.get 2
        local.get 1
        f64.load offset=8
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=8
          local.get 0
          f64.load offset=4392
          local.set 2
        end
        local.get 1
        f64.load offset=24
        local.get 2
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=24
        end
        local.get 0
        f64.load offset=4400
        local.tee 2
        local.get 1
        f64.load offset=16
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=16
          local.get 0
          f64.load offset=4400
          local.set 2
        end
        local.get 1
        f64.load offset=32
        local.get 2
        f64.lt
        if  ;; label = @3
          local.get 1
          local.get 2
          f64.store offset=32
        end
        local.get 9
        local.tee 6
        i32.const 2
        i32.add
        local.tee 9
        local.get 7
        i32.le_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4813
  ;; Public source: CFF::cff2_cs_opset_t<cff2_cs_opset_extents_t, cff2_extents_param_t, CFF::number_t, cff2_path_procs_extents_t>::process_blend(CFF::cff2_cs_interp_env_t<CFF::number_t>&, cff2_extents_param_t&) | third_party/externals/harfbuzz/src/hb-ot-cff2-table.cc | match: close
  (func $fn_4813 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 f64 f64 i64)
    local.get 0
    local.tee 2
    i32.load8_u offset=4438
    i32.eqz
    if  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load offset=4432
          local.tee 3
          i32.atomic.load
          local.tee 0
          if  ;; label = @4
            local.get 3
            local.get 0
            i32.const 0
            i32.atomic.rmw.cmpxchg
            local.get 0
            i32.eq
            br_if 1 (;@3;)
          end
          i32.const 1
          i32.const 12
          call $fn_289
          local.tee 0
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store offset=4428
            local.get 2
            local.get 2
            i32.load offset=4
            i32.const 1
            i32.add
            i32.store offset=8
            br 2 (;@2;)
          end
          local.get 0
          i32.const 0
          i32.store offset=8
          local.get 0
          i64.const 0
          i64.store align=4
        end
        local.get 2
        local.get 0
        i32.store offset=4428
        local.get 2
        local.get 2
        i32.load offset=4424
        local.tee 0
        local.get 2
        i32.load offset=4416
        local.tee 3
        i32.load16_u offset=8 align=1
        local.tee 4
        i32.const 8
        i32.shl
        local.get 4
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.ge_u
        if (result i32)  ;; label = @3
          i32.const 810032
        else
          local.get 3
          local.get 0
          i32.const 2
          i32.shl
          i32.add
          i32.const 10
          i32.add
        end
        i32.load align=1
        local.tee 0
        if (result i32)  ;; label = @3
          local.get 3
          i32.const 2
          i32.add
          local.get 0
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
          i32.add
        else
          i32.const 810032
        end
        i32.load16_u offset=4 align=1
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
        i32.store offset=4420
        local.get 2
        i32.load8_u offset=4436
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=4428
        local.tee 3
        local.get 0
        i32.const 1
        call $fn_242
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 3
            i32.load offset=4
            local.tee 4
            i32.le_u
            br_if 0 (;@4;)
            local.get 0
            local.get 4
            i32.sub
            i32.const 2
            i32.shl
            local.tee 7
            i32.eqz
            br_if 0 (;@4;)
            local.get 3
            i32.load offset=8
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.const 0
            local.get 7
            memory.fill
          end
          local.get 3
          local.get 0
          i32.store offset=4
          local.get 2
          i32.load offset=4416
          local.set 0
          local.get 2
          i32.load offset=4412
          local.set 6
          local.get 2
          i32.load offset=4408
          local.set 8
          local.get 2
          i32.load offset=4424
          local.set 3
          block  ;; label = @4
            local.get 2
            i32.load offset=4428
            local.tee 4
            i32.load offset=4
            i32.eqz
            if  ;; label = @5
              i32.const 1858944
              local.tee 4
              i32.const 810032
              i32.load
              i32.store
              br 1 (;@4;)
            end
            local.get 4
            i32.load offset=8
            local.set 4
          end
          local.get 2
          i32.load offset=4420
          local.set 9
          local.get 0
          i32.const 2
          i32.add
          local.set 7
          local.get 0
          i32.load16_u offset=8 align=1
          local.tee 11
          i32.const 8
          i32.shl
          local.get 11
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.get 3
          i32.le_u
          if (result i32)  ;; label = @4
            i32.const 810032
          else
            local.get 0
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.const 10
            i32.add
          end
          i32.load align=1
          local.tee 3
          if (result i32)  ;; label = @4
            local.get 7
            local.get 3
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
            i32.add
          else
            i32.const 810032
          end
          local.get 8
          local.get 6
          local.get 0
          i32.load offset=4 align=1
          local.tee 0
          if (result i32)  ;; label = @4
            local.get 7
            local.get 0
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
            i32.add
          else
            i32.const 810032
          end
          local.get 4
          local.get 9
          call $fn_3150
          br 1 (;@2;)
        end
        local.get 2
        local.get 2
        i32.load offset=4
        i32.const 1
        i32.add
        i32.store offset=8
      end
      local.get 2
      i32.const 1
      i32.store8 offset=4438
    end
    local.get 2
    i32.load offset=4420
    local.set 7
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block (result f64)  ;; label = @4
            local.get 2
            i32.load offset=20
            local.tee 0
            if  ;; label = @5
              local.get 2
              local.get 0
              i32.const 1
              i32.sub
              local.tee 10
              i32.store offset=20
              local.get 2
              local.get 10
              i32.const 3
              i32.shl
              i32.add
              f64.load offset=24
              br 1 (;@4;)
            end
            local.get 2
            i32.const 1
            i32.store8 offset=16
            i32.const 1858944
            i32.const 810032
            i64.load
            local.tee 20
            i64.store
            local.get 20
            f64.reinterpret_i64
          end
          i32.trunc_sat_f64_s
          local.tee 0
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            local.get 0
            local.get 7
            i32.const -1
            i32.xor
            i32.mul
            local.get 10
            i32.add
            local.tee 3
            local.get 10
            i32.gt_u
            br_if 2 (;@2;)
            local.get 0
            i32.eqz
            br_if 3 (;@1;)
            local.get 2
            i32.const 24
            i32.add
            local.set 4
            local.get 2
            i32.load8_u offset=4436
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.eq
              br_if 2 (;@3;)
              local.get 0
              i32.const 2147483646
              i32.and
              local.set 1
              loop  ;; label = @6
                local.get 4
                local.get 3
                local.get 5
                i32.add
                i32.const 3
                i32.shl
                i32.add
                local.tee 6
                local.get 6
                v128.load align=8
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                f64x2.add
                v128.store align=8
                local.get 5
                i32.const 2
                i32.add
                local.tee 5
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 0
              local.get 1
              i32.ne
              br_if 2 (;@3;)
              local.get 0
              local.set 1
              br 4 (;@1;)
            end
            local.get 2
            i32.load offset=4428
            local.tee 11
            i32.eqz
            if  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.const 1
                i32.eq
                br_if 0 (;@6;)
                local.get 0
                i32.const 2147483646
                i32.and
                local.set 1
                loop  ;; label = @7
                  local.get 4
                  local.get 3
                  local.get 5
                  i32.add
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 6
                  local.get 6
                  v128.load align=8
                  v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                  f64x2.add
                  v128.store align=8
                  local.get 5
                  i32.const 2
                  i32.add
                  local.tee 5
                  local.get 1
                  i32.ne
                  br_if 0 (;@7;)
                end
                local.get 0
                local.get 1
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                local.set 1
                br 5 (;@1;)
              end
              loop  ;; label = @6
                local.get 4
                local.get 1
                local.get 3
                i32.add
                i32.const 3
                i32.shl
                i32.add
                local.tee 5
                local.get 5
                f64.load
                f64.const 0x0p+0 (;=0;)
                f64.add
                f64.store
                local.get 1
                i32.const 1
                i32.add
                local.tee 1
                local.get 0
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 0
              local.set 1
              br 4 (;@1;)
            end
            local.get 11
            i32.load offset=4
            local.tee 6
            if  ;; label = @5
              local.get 0
              local.get 3
              i32.add
              local.set 13
              local.get 6
              i32.const -2
              i32.and
              local.set 14
              local.get 6
              i32.const 1
              i32.and
              local.set 15
              loop  ;; label = @6
                local.get 4
                local.get 3
                local.get 5
                i32.add
                i32.const 3
                i32.shl
                i32.add
                local.tee 16
                f64.load
                local.set 19
                f64.const 0x0p+0 (;=0;)
                local.set 18
                block  ;; label = @7
                  local.get 6
                  i32.const 513
                  local.get 13
                  local.get 5
                  local.get 7
                  i32.mul
                  i32.add
                  local.tee 1
                  i32.sub
                  local.tee 8
                  i32.const 0
                  local.get 8
                  i32.const 513
                  i32.le_u
                  select
                  local.tee 8
                  local.get 7
                  local.get 7
                  local.get 8
                  i32.gt_u
                  select
                  i32.ne
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 1
                  i32.const 3
                  i32.shl
                  i32.add
                  local.set 8
                  local.get 11
                  i32.load offset=8
                  local.set 9
                  i32.const 0
                  local.set 1
                  i32.const 0
                  local.set 12
                  local.get 6
                  i32.const 1
                  i32.ne
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 18
                      local.get 8
                      local.get 1
                      i32.const 3
                      i32.shl
                      i32.add
                      f64.load
                      local.get 9
                      local.get 1
                      i32.const 2
                      i32.shl
                      i32.add
                      f32.load
                      f64.promote_f32
                      f64.mul
                      f64.add
                      local.get 8
                      local.get 1
                      i32.const 1
                      i32.or
                      local.tee 17
                      i32.const 3
                      i32.shl
                      i32.add
                      f64.load
                      local.get 9
                      local.get 17
                      i32.const 2
                      i32.shl
                      i32.add
                      f32.load
                      f64.promote_f32
                      f64.mul
                      f64.add
                      local.set 18
                      local.get 1
                      i32.const 2
                      i32.add
                      local.set 1
                      local.get 12
                      i32.const 2
                      i32.add
                      local.tee 12
                      local.get 14
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 15
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 18
                  local.get 8
                  local.get 1
                  i32.const 3
                  i32.shl
                  i32.add
                  f64.load
                  local.get 9
                  local.get 1
                  i32.const 2
                  i32.shl
                  i32.add
                  f32.load
                  f64.promote_f32
                  f64.mul
                  f64.add
                  local.set 18
                end
                local.get 16
                local.get 19
                local.get 18
                f64.add
                f64.store
                local.get 5
                i32.const 1
                i32.add
                local.tee 5
                local.get 0
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 0
              local.set 1
              br 4 (;@1;)
            end
            block  ;; label = @5
              local.get 0
              i32.const 1
              i32.eq
              br_if 0 (;@5;)
              local.get 0
              i32.const 2147483646
              i32.and
              local.set 1
              loop  ;; label = @6
                local.get 4
                local.get 3
                local.get 5
                i32.add
                i32.const 3
                i32.shl
                i32.add
                local.tee 6
                local.get 6
                v128.load align=8
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                f64x2.add
                v128.store align=8
                local.get 5
                i32.const 2
                i32.add
                local.tee 5
                local.get 1
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 0
              local.get 1
              i32.ne
              br_if 0 (;@5;)
              local.get 0
              local.set 1
              br 4 (;@1;)
            end
            loop  ;; label = @5
              local.get 4
              local.get 1
              local.get 3
              i32.add
              i32.const 3
              i32.shl
              i32.add
              local.tee 5
              local.get 5
              f64.load
              f64.const 0x0p+0 (;=0;)
              f64.add
              f64.store
              local.get 1
              i32.const 1
              i32.add
              local.tee 1
              local.get 0
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 0
            local.set 1
            br 3 (;@1;)
          end
          local.get 2
          i32.const 1
          i32.store8 offset=16
          br 2 (;@1;)
        end
        loop  ;; label = @3
          local.get 4
          local.get 1
          local.get 3
          i32.add
          i32.const 3
          i32.shl
          i32.add
          local.tee 5
          local.get 5
          f64.load
          f64.const 0x0p+0 (;=0;)
          f64.add
          f64.store
          local.get 1
          i32.const 1
          i32.add
          local.tee 1
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 0
        local.set 1
        br 1 (;@1;)
      end
      local.get 2
      local.get 2
      i32.load offset=4
      i32.const 1
      i32.add
      i32.store offset=8
      return
    end
    local.get 1
    local.get 7
    i32.mul
    local.tee 0
    local.get 10
    i32.le_u
    if  ;; label = @1
      local.get 2
      local.get 10
      local.get 0
      i32.sub
      i32.store offset=20
      return
    end
    local.get 2
    i32.const 1
    i32.store8 offset=16)
  ;; Function 4814
  (func $fn_4814 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 f32 f32 f32 f32 f64 f64 f64 f64 f64 f64 f64 f64 f64 i64 v128)
    global.get 0
    i32.const 4464
    i32.sub
    local.tee 6
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=132
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=96
      local.get 2
      call $fn_1471
      local.set 5
      local.get 6
      i32.const 4448
      i32.add
      local.get 0
      i32.load offset=88
      local.get 2
      call $fn_681
      i32.const 810032
      local.get 0
      i32.load offset=124
      local.get 5
      i32.const 28
      i32.mul
      i32.add
      local.get 5
      local.get 0
      i32.load offset=120
      i32.ge_u
      select
      local.tee 11
      i32.load offset=20
      local.set 2
      local.get 4
      i32.load offset=4
      local.set 7
      local.get 4
      i32.load
      local.set 8
      local.get 0
      i32.load offset=80
      local.set 4
      local.get 6
      i32.const 0
      i32.store8 offset=24
      local.get 6
      i32.const 28
      i32.add
      i32.const 0
      i32.const 4108
      memory.fill
      local.get 6
      i32.const 4208
      i32.add
      i32.const 0
      i32.store
      local.get 6
      i32.const 4228
      i32.add
      i32.const 0
      i32.store
      local.get 6
      i32.const 4248
      i32.add
      i32.const 0
      i32.store
      local.get 6
      i32.const 4268
      i32.add
      i32.const 0
      i32.store
      local.get 6
      i32.const 4288
      i32.add
      i32.const 0
      i32.store
      local.get 6
      i32.const 4308
      i32.add
      i32.const 0
      i32.store
      local.get 6
      i32.const 4328
      i32.add
      i32.const 0
      i32.store
      local.get 6
      i32.const 4348
      i32.add
      i32.const 0
      i32.store
      local.get 6
      i64.const 0
      i64.store offset=4200
      local.get 6
      i32.const 0
      i32.store8 offset=4172
      local.get 6
      i32.const 0
      i32.store offset=16
      local.get 6
      i64.const 0
      i64.store offset=4220 align=4
      local.get 6
      i64.const 0
      i64.store offset=4240
      local.get 6
      i64.const 0
      i64.store offset=4260 align=4
      local.get 6
      i64.const 0
      i64.store offset=4280
      local.get 6
      i64.const 0
      i64.store offset=4300 align=4
      local.get 6
      i64.const 0
      i64.store offset=4320
      local.get 6
      i64.const 0
      i64.store offset=4340 align=4
      local.get 6
      local.get 6
      i64.load offset=4448
      local.tee 25
      i64.store offset=8
      local.get 6
      i32.const 4368
      i32.add
      i32.const 0
      i32.store
      local.get 6
      i64.const 0
      i64.store offset=4360
      local.get 6
      i32.const 4176
      i32.add
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      local.get 6
      i32.const 0
      i32.store offset=4168
      local.get 6
      i64.const 0
      i64.store offset=4160
      local.get 6
      i32.const 1
      i32.store16 offset=4157 align=1
      local.get 6
      i32.const 0
      i32.store offset=4152
      local.get 6
      i64.const 0
      i64.store offset=4144
      local.get 6
      local.get 25
      i64.store offset=4136
      local.get 6
      local.get 4
      i32.store offset=4384
      local.get 6
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=4400 align=8
      i32.const 107
      local.set 5
      block (result i32)  ;; label = @2
        i32.const 107
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 107
        local.get 4
        i32.load align=1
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
        local.tee 4
        i32.const 1240
        i32.lt_u
        br_if 0 (;@2;)
        drop
        i32.const 1131
        i32.const 32768
        local.get 4
        i32.const 33900
        i32.lt_u
        select
      end
      local.set 4
      local.get 6
      local.get 2
      i32.store offset=4392
      local.get 6
      local.get 4
      i32.store offset=4380
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load align=1
        local.tee 2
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
        local.tee 2
        i32.const 1240
        i32.lt_u
        br_if 0 (;@2;)
        i32.const 1131
        i32.const 32768
        local.get 2
        i32.const 33900
        i32.lt_u
        select
        local.set 5
      end
      i32.const 0
      local.set 2
      local.get 6
      i32.const 0
      i32.store16 offset=4445 align=1
      local.get 6
      i32.const 0
      i32.store offset=4436
      local.get 6
      i32.const 0
      i32.store offset=4428
      local.get 6
      local.get 5
      i32.store offset=4388
      local.get 6
      local.get 7
      i32.store offset=4420
      local.get 6
      local.get 8
      i32.store offset=4416
      local.get 6
      local.get 0
      i32.const 128
      i32.add
      i32.store offset=4440
      local.get 6
      local.get 0
      i32.load offset=84
      local.tee 0
      i32.store offset=4424
      i32.const 0
      local.set 5
      local.get 7
      if  ;; label = @2
        local.get 0
        i32.load16_u align=1
        i32.const 0
        i32.ne
        local.set 5
      end
      local.get 25
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.set 0
      local.get 6
      local.get 5
      i32.store8 offset=4444
      local.get 6
      local.get 11
      i32.load offset=24
      i32.store offset=4432
      local.get 6
      i32.const 0
      i32.store8 offset=4156
      local.get 6
      local.get 1
      i32.store offset=4
      local.get 6
      local.get 3
      i32.store
      i32.const 200000
      local.set 4
      loop  ;; label = @2
        block  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          i32.add
          local.tee 1
          i32.ge_u
          if  ;; label = @4
            local.get 6
            i32.load offset=8
            local.tee 3
            local.get 2
            i32.add
            i32.load8_u
            local.set 5
            local.get 6
            local.get 1
            i32.store offset=16
            local.get 5
            i32.const 12
            i32.ne
            br_if 1 (;@3;)
            local.get 0
            local.get 2
            i32.const 2
            i32.add
            local.tee 2
            i32.lt_u
            if  ;; label = @5
              i32.const 65535
              local.set 5
              br 2 (;@3;)
            end
            local.get 1
            local.get 3
            i32.add
            i32.load8_u
            local.get 6
            local.get 2
            i32.store offset=16
            i32.const 256
            i32.or
            local.set 5
            br 1 (;@3;)
          end
          i32.const 11
          i32.const 14
          local.get 6
          i32.load offset=4176
          select
          local.set 5
        end
        local.get 6
        i32.const 8
        i32.add
        local.set 2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 5
                i32.const 15
                i32.sub
                br_table 1 (;@5;) 0 (;@6;) 2 (;@4;)
              end
              local.get 2
              call $fn_4813
              br 2 (;@3;)
            end
            block (result f64)  ;; label = @5
              local.get 2
              i32.load offset=20
              local.tee 0
              if  ;; label = @6
                local.get 0
                i32.const 3
                i32.shl
                local.get 2
                i32.add
                f64.load offset=16
                br 1 (;@5;)
              end
              local.get 2
              i32.const 1
              i32.store8 offset=16
              i32.const 1858944
              i32.const 810032
              i64.load
              local.tee 25
              i64.store
              local.get 25
              f64.reinterpret_i64
            end
            i32.trunc_sat_f64_s
            local.tee 1
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 2
              i32.const 1
              i32.store8 offset=16
              i32.const 0
              local.set 1
            end
            block (result i32)  ;; label = @5
              local.get 2
              i32.load8_u offset=4437
              i32.eqz
              if  ;; label = @6
                i32.const 4424
                local.get 2
                i32.load8_u offset=4438
                i32.const 1
                i32.and
                i32.eqz
                br_if 1 (;@5;)
                drop
              end
              local.get 2
              i32.load offset=4
              i32.const 1
              i32.add
              local.set 1
              i32.const 8
            end
            local.get 2
            i32.add
            local.get 1
            i32.store
            local.get 2
            i32.const 0
            i32.store offset=20
            local.get 2
            i32.const 1
            i32.store8 offset=4437
            br 1 (;@3;)
          end
          i32.const 0
          local.set 1
          global.get 0
          i32.const 16
          i32.sub
          local.tee 11
          global.set 0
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
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  local.get 5
                                                                  i32.const 1
                                                                  i32.sub
                                                                  br_table 6 (;@25;) 26 (;@5;) 7 (;@24;) 11 (;@20;) 12 (;@19;) 13 (;@18;) 14 (;@17;) 15 (;@16;) 26 (;@5;) 4 (;@27;) 1 (;@30;) 26 (;@5;) 26 (;@5;) 2 (;@29;) 26 (;@5;) 26 (;@5;) 26 (;@5;) 6 (;@25;) 8 (;@23;) 8 (;@23;) 9 (;@22;) 10 (;@21;) 7 (;@24;) 16 (;@15;) 17 (;@14;) 18 (;@13;) 19 (;@12;) 26 (;@5;) 5 (;@26;) 20 (;@11;) 21 (;@10;) 0 (;@31;)
                                                                end
                                                                local.get 5
                                                                i32.const 255
                                                                i32.sub
                                                                br_table 2 (;@28;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 25 (;@5;) 21 (;@9;) 22 (;@8;) 23 (;@7;) 24 (;@6;) 25 (;@5;)
                                                              end
                                                              local.get 2
                                                              i32.load offset=4
                                                              local.tee 0
                                                              local.get 2
                                                              i32.load offset=8
                                                              i32.lt_u
                                                              if  ;; label = @30
                                                                local.get 2
                                                                local.get 0
                                                                i32.const 1
                                                                i32.add
                                                                i32.store offset=8
                                                              end
                                                              block  ;; label = @30
                                                                local.get 2
                                                                i32.load offset=4168
                                                                local.tee 0
                                                                if  ;; label = @31
                                                                  local.get 2
                                                                  local.get 0
                                                                  i32.const 1
                                                                  i32.sub
                                                                  i32.store offset=4168
                                                                  local.get 0
                                                                  i32.const 20
                                                                  i32.mul
                                                                  local.get 2
                                                                  i32.add
                                                                  i32.const 4152
                                                                  i32.add
                                                                  local.set 0
                                                                  br 1 (;@30;)
                                                                end
                                                                local.get 2
                                                                i32.const 1
                                                                i32.store8 offset=4164
                                                                i32.const 1858944
                                                                local.tee 0
                                                                i32.const 810032
                                                                v128.load
                                                                v128.store
                                                                i32.const 1858960
                                                                i32.const 810048
                                                                i32.load
                                                                i32.store
                                                              end
                                                              local.get 2
                                                              local.get 0
                                                              v128.load align=4
                                                              v128.store offset=4128 align=4
                                                              local.get 2
                                                              i32.const 4144
                                                              i32.add
                                                              local.get 0
                                                              i32.load offset=16
                                                              i32.store
                                                              local.get 0
                                                              i32.load offset=8
                                                              local.set 1
                                                              local.get 2
                                                              local.get 0
                                                              i64.load align=4
                                                              i64.store align=4
                                                              local.get 2
                                                              local.get 1
                                                              i32.store offset=8
                                                              br 25 (;@4;)
                                                            end
                                                            local.get 2
                                                            i32.const 0
                                                            i32.store offset=20
                                                            local.get 2
                                                            i32.const 1
                                                            i32.store8 offset=4148
                                                            br 24 (;@4;)
                                                          end
                                                          local.get 2
                                                          i32.load offset=4
                                                          local.tee 1
                                                          local.get 2
                                                          i32.load offset=8
                                                          local.tee 0
                                                          i32.const 4
                                                          i32.add
                                                          i32.lt_u
                                                          br_if 23 (;@4;)
                                                          block (result i32)  ;; label = @28
                                                            local.get 0
                                                            local.get 1
                                                            i32.ge_u
                                                            if  ;; label = @29
                                                              local.get 1
                                                              i32.const 1
                                                              i32.add
                                                              local.set 0
                                                              i32.const 810032
                                                              br 1 (;@28;)
                                                            end
                                                            local.get 2
                                                            i32.load
                                                            local.get 0
                                                            i32.add
                                                          end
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
                                                          local.set 3
                                                          block  ;; label = @28
                                                            local.get 2
                                                            i32.load offset=20
                                                            local.tee 1
                                                            i32.const 512
                                                            i32.le_u
                                                            if  ;; label = @29
                                                              local.get 2
                                                              local.get 1
                                                              i32.const 1
                                                              i32.add
                                                              i32.store offset=20
                                                              local.get 2
                                                              local.get 1
                                                              i32.const 3
                                                              i32.shl
                                                              i32.add
                                                              i32.const 24
                                                              i32.add
                                                              local.set 1
                                                              br 1 (;@28;)
                                                            end
                                                            local.get 2
                                                            i32.const 1
                                                            i32.store8 offset=16
                                                            i32.const 1858944
                                                            local.tee 1
                                                            i32.const 810032
                                                            i64.load
                                                            i64.store
                                                          end
                                                          local.get 1
                                                          local.get 3
                                                          f64.convert_i32_s
                                                          f64.const 0x1p-16 (;=1.52588e-05;)
                                                          f64.mul
                                                          f64.store
                                                          local.get 2
                                                          local.get 0
                                                          i32.const 4
                                                          i32.add
                                                          i32.store offset=8
                                                          br 23 (;@4;)
                                                        end
                                                        block (result f64)  ;; label = @27
                                                          local.get 2
                                                          i32.load offset=20
                                                          local.tee 0
                                                          if  ;; label = @28
                                                            local.get 2
                                                            local.get 0
                                                            i32.const 1
                                                            i32.sub
                                                            local.tee 0
                                                            i32.store offset=20
                                                            local.get 2
                                                            local.get 0
                                                            i32.const 3
                                                            i32.shl
                                                            i32.add
                                                            f64.load offset=24
                                                            br 1 (;@27;)
                                                          end
                                                          local.get 2
                                                          i32.const 1
                                                          i32.store8 offset=16
                                                          i32.const 1858944
                                                          i32.const 810032
                                                          i64.load
                                                          local.tee 25
                                                          i64.store
                                                          local.get 25
                                                          f64.reinterpret_i64
                                                        end
                                                        local.set 16
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            local.get 2
                                                            i32.load offset=4380
                                                            local.get 16
                                                            i32.trunc_sat_f64_s
                                                            i32.add
                                                            local.tee 0
                                                            i32.const 0
                                                            i32.lt_s
                                                            br_if 0 (;@28;)
                                                            local.get 2
                                                            i32.load offset=4384
                                                            local.tee 1
                                                            i32.eqz
                                                            br_if 0 (;@28;)
                                                            local.get 0
                                                            local.get 1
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
                                                            i32.ge_u
                                                            br_if 0 (;@28;)
                                                            local.get 2
                                                            i32.load offset=4168
                                                            local.tee 1
                                                            i32.const 10
                                                            i32.lt_u
                                                            br_if 1 (;@27;)
                                                          end
                                                          local.get 2
                                                          local.get 2
                                                          i32.load offset=4
                                                          i32.const 1
                                                          i32.add
                                                          i32.store offset=8
                                                          br 23 (;@4;)
                                                        end
                                                        local.get 2
                                                        local.get 2
                                                        i64.load
                                                        i64.store offset=4128
                                                        local.get 2
                                                        local.get 1
                                                        i32.const 1
                                                        i32.add
                                                        i32.store offset=4168
                                                        local.get 2
                                                        i32.const 4136
                                                        i32.add
                                                        local.get 2
                                                        i32.load offset=8
                                                        i32.store
                                                        local.get 2
                                                        local.get 1
                                                        i32.const 20
                                                        i32.mul
                                                        i32.add
                                                        local.tee 1
                                                        i32.const 4188
                                                        i32.add
                                                        local.get 2
                                                        i32.const 4144
                                                        i32.add
                                                        i32.load
                                                        i32.store
                                                        local.get 1
                                                        local.get 2
                                                        v128.load offset=4128 align=4
                                                        v128.store offset=4172 align=4
                                                        local.get 2
                                                        i32.const 4128
                                                        i32.add
                                                        local.set 3
                                                        i64.const 0
                                                        local.set 25
                                                        block  ;; label = @27
                                                          local.get 2
                                                          i32.load offset=4384
                                                          local.tee 5
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          local.get 0
                                                          local.get 5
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
                                                          i32.ge_u
                                                          br_if 0 (;@27;)
                                                          local.get 11
                                                          local.get 5
                                                          local.get 0
                                                          call $fn_681
                                                          local.get 11
                                                          i64.load
                                                          local.set 25
                                                        end
                                                        local.get 2
                                                        local.get 0
                                                        i32.store offset=4144
                                                        local.get 2
                                                        i64.const 8589934592
                                                        i64.store offset=4136
                                                        local.get 2
                                                        local.get 25
                                                        i64.store offset=4128
                                                        local.get 2
                                                        local.get 3
                                                        i32.load offset=8
                                                        i32.store offset=8
                                                        local.get 2
                                                        local.get 3
                                                        i64.load
                                                        i64.store
                                                        br 22 (;@4;)
                                                      end
                                                      block (result f64)  ;; label = @26
                                                        local.get 2
                                                        i32.load offset=20
                                                        local.tee 0
                                                        if  ;; label = @27
                                                          local.get 2
                                                          local.get 0
                                                          i32.const 1
                                                          i32.sub
                                                          local.tee 0
                                                          i32.store offset=20
                                                          local.get 2
                                                          local.get 0
                                                          i32.const 3
                                                          i32.shl
                                                          i32.add
                                                          f64.load offset=24
                                                          br 1 (;@26;)
                                                        end
                                                        local.get 2
                                                        i32.const 1
                                                        i32.store8 offset=16
                                                        i32.const 1858944
                                                        i32.const 810032
                                                        i64.load
                                                        local.tee 25
                                                        i64.store
                                                        local.get 25
                                                        f64.reinterpret_i64
                                                      end
                                                      local.set 16
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          local.get 2
                                                          i32.load offset=4372
                                                          local.get 16
                                                          i32.trunc_sat_f64_s
                                                          i32.add
                                                          local.tee 0
                                                          i32.const 0
                                                          i32.lt_s
                                                          br_if 0 (;@27;)
                                                          local.get 2
                                                          i32.load offset=4376
                                                          local.tee 1
                                                          i32.eqz
                                                          br_if 0 (;@27;)
                                                          local.get 0
                                                          local.get 1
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
                                                          i32.ge_u
                                                          br_if 0 (;@27;)
                                                          local.get 2
                                                          i32.load offset=4168
                                                          local.tee 1
                                                          i32.const 10
                                                          i32.lt_u
                                                          br_if 1 (;@26;)
                                                        end
                                                        local.get 2
                                                        local.get 2
                                                        i32.load offset=4
                                                        i32.const 1
                                                        i32.add
                                                        i32.store offset=8
                                                        br 22 (;@4;)
                                                      end
                                                      local.get 2
                                                      local.get 2
                                                      i64.load
                                                      i64.store offset=4128
                                                      local.get 2
                                                      local.get 1
                                                      i32.const 1
                                                      i32.add
                                                      i32.store offset=4168
                                                      local.get 2
                                                      i32.const 4136
                                                      i32.add
                                                      local.get 2
                                                      i32.load offset=8
                                                      i32.store
                                                      local.get 2
                                                      local.get 1
                                                      i32.const 20
                                                      i32.mul
                                                      i32.add
                                                      local.tee 1
                                                      i32.const 4188
                                                      i32.add
                                                      local.get 2
                                                      i32.const 4144
                                                      i32.add
                                                      i32.load
                                                      i32.store
                                                      local.get 1
                                                      local.get 2
                                                      v128.load offset=4128 align=4
                                                      v128.store offset=4172 align=4
                                                      local.get 2
                                                      i32.const 4128
                                                      i32.add
                                                      local.set 3
                                                      i64.const 0
                                                      local.set 25
                                                      block  ;; label = @26
                                                        local.get 2
                                                        i32.load offset=4376
                                                        local.tee 5
                                                        i32.eqz
                                                        br_if 0 (;@26;)
                                                        local.get 0
                                                        local.get 5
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
                                                        i32.ge_u
                                                        br_if 0 (;@26;)
                                                        local.get 11
                                                        local.get 5
                                                        local.get 0
                                                        call $fn_681
                                                        local.get 11
                                                        i64.load
                                                        local.set 25
                                                      end
                                                      local.get 2
                                                      local.get 0
                                                      i32.store offset=4144
                                                      local.get 2
                                                      i64.const 4294967296
                                                      i64.store offset=4136
                                                      local.get 2
                                                      local.get 25
                                                      i64.store offset=4128
                                                      local.get 2
                                                      local.get 3
                                                      i32.load offset=8
                                                      i32.store offset=8
                                                      local.get 2
                                                      local.get 3
                                                      i64.load
                                                      i64.store
                                                      br 21 (;@4;)
                                                    end
                                                    local.get 2
                                                    i32.load offset=20
                                                    local.set 0
                                                    local.get 2
                                                    i32.const 0
                                                    i32.store offset=20
                                                    local.get 2
                                                    local.get 2
                                                    i32.load offset=4152
                                                    local.get 0
                                                    i32.const 1
                                                    i32.shr_u
                                                    i32.add
                                                    i32.store offset=4152
                                                    br 20 (;@4;)
                                                  end
                                                  local.get 2
                                                  i32.load offset=20
                                                  local.set 0
                                                  local.get 2
                                                  i32.const 0
                                                  i32.store offset=20
                                                  local.get 2
                                                  local.get 2
                                                  i32.load offset=4156
                                                  local.get 0
                                                  i32.const 1
                                                  i32.shr_u
                                                  i32.add
                                                  i32.store offset=4156
                                                  br 19 (;@4;)
                                                end
                                                block  ;; label = @23
                                                  local.get 2
                                                  i32.load8_u offset=4150
                                                  i32.const 1
                                                  i32.eq
                                                  if  ;; label = @24
                                                    local.get 2
                                                    i32.load offset=4160
                                                    local.set 0
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 2
                                                  i32.const 1
                                                  i32.store8 offset=4150
                                                  local.get 2
                                                  local.get 2
                                                  i32.load offset=4156
                                                  local.get 2
                                                  i32.load offset=20
                                                  i32.const 1
                                                  i32.shr_u
                                                  i32.add
                                                  local.tee 0
                                                  i32.store offset=4156
                                                  local.get 2
                                                  local.get 0
                                                  local.get 2
                                                  i32.load offset=4152
                                                  i32.add
                                                  i32.const 7
                                                  i32.add
                                                  i32.const 3
                                                  i32.shr_u
                                                  local.tee 0
                                                  i32.store offset=4160
                                                end
                                                local.get 2
                                                i32.load offset=8
                                                local.get 0
                                                i32.add
                                                local.tee 0
                                                local.get 2
                                                i32.load offset=4
                                                i32.gt_u
                                                br_if 18 (;@4;)
                                                local.get 2
                                                local.get 0
                                                i32.store offset=8
                                                local.get 2
                                                i32.const 0
                                                i32.store offset=20
                                                br 18 (;@4;)
                                              end
                                              local.get 2
                                              f64.load offset=4400
                                              local.set 16
                                              local.get 2
                                              f64.load offset=4392
                                              local.set 17
                                              block (result f64)  ;; label = @22
                                                block  ;; label = @23
                                                  local.get 2
                                                  i32.load offset=20
                                                  local.tee 0
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    i32.const 1858944
                                                    local.set 1
                                                    br 1 (;@23;)
                                                  end
                                                  local.get 2
                                                  local.get 0
                                                  i32.const 1
                                                  i32.sub
                                                  local.tee 3
                                                  i32.store offset=20
                                                  local.get 2
                                                  local.get 3
                                                  i32.const 3
                                                  i32.shl
                                                  i32.add
                                                  i32.const 24
                                                  i32.add
                                                  local.set 1
                                                  local.get 3
                                                  i32.eqz
                                                  br_if 0 (;@23;)
                                                  local.get 2
                                                  local.get 0
                                                  i32.const 2
                                                  i32.sub
                                                  local.tee 0
                                                  i32.store offset=20
                                                  local.get 2
                                                  local.get 0
                                                  i32.const 3
                                                  i32.shl
                                                  i32.add
                                                  f64.load offset=24
                                                  br 1 (;@22;)
                                                end
                                                local.get 2
                                                i32.const 1
                                                i32.store8 offset=16
                                                i32.const 1858944
                                                i32.const 810032
                                                i64.load
                                                local.tee 25
                                                i64.store
                                                local.get 25
                                                f64.reinterpret_i64
                                              end
                                              local.set 18
                                              local.get 1
                                              f64.load
                                              local.set 19
                                              local.get 6
                                              i32.load offset=4
                                              local.tee 0
                                              f32.load offset=72
                                              local.set 13
                                              local.get 0
                                              f32.load offset=68
                                              local.set 14
                                              local.get 6
                                              i32.load
                                              local.tee 0
                                              i32.load offset=8
                                              if  ;; label = @22
                                                local.get 0
                                                i32.const 8
                                                i32.add
                                                local.set 3
                                                local.get 0
                                                i32.load offset=4
                                                local.set 5
                                                local.get 0
                                                i32.load
                                                local.set 1
                                                local.get 0
                                                f32.load offset=16
                                                local.set 12
                                                block  ;; label = @23
                                                  local.get 0
                                                  f32.load offset=12
                                                  local.tee 15
                                                  local.get 0
                                                  f32.load offset=20
                                                  f32.eq
                                                  if  ;; label = @24
                                                    local.get 12
                                                    local.get 0
                                                    f32.load offset=24
                                                    f32.eq
                                                    br_if 1 (;@23;)
                                                  end
                                                  local.get 1
                                                  i32.load offset=16
                                                  local.set 7
                                                  local.get 1
                                                  local.get 5
                                                  local.get 3
                                                  local.get 15
                                                  local.get 12
                                                  local.get 1
                                                  i32.load offset=32
                                                  local.tee 8
                                                  if (result i32)  ;; label = @24
                                                    local.get 8
                                                    i32.load offset=4
                                                  else
                                                    i32.const 0
                                                  end
                                                  local.get 7
                                                  call_indirect (type 23)
                                                end
                                                local.get 1
                                                i32.load offset=28
                                                local.set 7
                                                local.get 1
                                                local.get 5
                                                local.get 3
                                                local.get 1
                                                i32.load offset=32
                                                local.tee 1
                                                if (result i32)  ;; label = @23
                                                  local.get 1
                                                  i32.load offset=16
                                                else
                                                  i32.const 0
                                                end
                                                local.get 7
                                                call_indirect (type 6)
                                                local.get 3
                                                i32.const 0
                                                i32.store offset=8
                                                local.get 3
                                                i64.const 0
                                                i64.store align=4
                                              end
                                              local.get 0
                                              local.get 13
                                              local.get 16
                                              local.get 19
                                              f64.add
                                              local.tee 16
                                              f32.demote_f64
                                              f32.mul
                                              f32.store offset=24
                                              local.get 0
                                              local.get 14
                                              local.get 17
                                              local.get 18
                                              f64.add
                                              local.tee 17
                                              f32.demote_f64
                                              f32.mul
                                              f32.store offset=20
                                              local.get 2
                                              local.get 16
                                              f64.store offset=4400
                                              local.get 2
                                              local.get 17
                                              f64.store offset=4392
                                              local.get 2
                                              i32.load8_u offset=4149
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 2
                                                i32.load8_u offset=4150
                                                i32.eqz
                                                if  ;; label = @23
                                                  local.get 2
                                                  i32.const 1
                                                  i32.store8 offset=4150
                                                  local.get 2
                                                  local.get 2
                                                  i32.load offset=4156
                                                  local.get 2
                                                  i32.load offset=20
                                                  i32.const 1
                                                  i32.shr_u
                                                  i32.add
                                                  local.tee 0
                                                  i32.store offset=4156
                                                  local.get 2
                                                  local.get 0
                                                  local.get 2
                                                  i32.load offset=4152
                                                  i32.add
                                                  i32.const 7
                                                  i32.add
                                                  i32.const 3
                                                  i32.shr_u
                                                  i32.store offset=4160
                                                end
                                                local.get 2
                                                i32.const 1
                                                i32.store8 offset=4149
                                              end
                                              local.get 2
                                              i32.const 0
                                              i32.store offset=20
                                              br 17 (;@4;)
                                            end
                                            local.get 2
                                            f64.load offset=4400
                                            local.set 16
                                            local.get 2
                                            f64.load offset=4392
                                            local.set 17
                                            block (result f64)  ;; label = @21
                                              local.get 2
                                              i32.load offset=20
                                              local.tee 0
                                              if  ;; label = @22
                                                local.get 2
                                                local.get 0
                                                i32.const 1
                                                i32.sub
                                                local.tee 0
                                                i32.store offset=20
                                                local.get 2
                                                local.get 0
                                                i32.const 3
                                                i32.shl
                                                i32.add
                                                f64.load offset=24
                                                br 1 (;@21;)
                                              end
                                              local.get 2
                                              i32.const 1
                                              i32.store8 offset=16
                                              i32.const 1858944
                                              i32.const 810032
                                              i64.load
                                              local.tee 25
                                              i64.store
                                              local.get 25
                                              f64.reinterpret_i64
                                            end
                                            local.set 18
                                            local.get 6
                                            i32.load offset=4
                                            local.tee 0
                                            f32.load offset=72
                                            local.set 13
                                            local.get 0
                                            f32.load offset=68
                                            local.set 14
                                            local.get 6
                                            i32.load
                                            local.tee 0
                                            i32.load offset=8
                                            if  ;; label = @21
                                              local.get 0
                                              i32.const 8
                                              i32.add
                                              local.set 3
                                              local.get 0
                                              i32.load offset=4
                                              local.set 5
                                              local.get 0
                                              i32.load
                                              local.set 1
                                              local.get 0
                                              f32.load offset=16
                                              local.set 12
                                              block  ;; label = @22
                                                local.get 0
                                                f32.load offset=12
                                                local.tee 15
                                                local.get 0
                                                f32.load offset=20
                                                f32.eq
                                                if  ;; label = @23
                                                  local.get 12
                                                  local.get 0
                                                  f32.load offset=24
                                                  f32.eq
                                                  br_if 1 (;@22;)
                                                end
                                                local.get 1
                                                i32.load offset=16
                                                local.set 7
                                                local.get 1
                                                local.get 5
                                                local.get 3
                                                local.get 15
                                                local.get 12
                                                local.get 1
                                                i32.load offset=32
                                                local.tee 8
                                                if (result i32)  ;; label = @23
                                                  local.get 8
                                                  i32.load offset=4
                                                else
                                                  i32.const 0
                                                end
                                                local.get 7
                                                call_indirect (type 23)
                                              end
                                              local.get 1
                                              i32.load offset=28
                                              local.set 7
                                              local.get 1
                                              local.get 5
                                              local.get 3
                                              local.get 1
                                              i32.load offset=32
                                              local.tee 1
                                              if (result i32)  ;; label = @22
                                                local.get 1
                                                i32.load offset=16
                                              else
                                                i32.const 0
                                              end
                                              local.get 7
                                              call_indirect (type 6)
                                              local.get 3
                                              i32.const 0
                                              i32.store offset=8
                                              local.get 3
                                              i64.const 0
                                              i64.store align=4
                                            end
                                            local.get 0
                                            local.get 13
                                            local.get 16
                                            f32.demote_f64
                                            f32.mul
                                            f32.store offset=24
                                            local.get 0
                                            local.get 14
                                            local.get 17
                                            local.get 18
                                            f64.add
                                            local.tee 17
                                            f32.demote_f64
                                            f32.mul
                                            f32.store offset=20
                                            local.get 2
                                            local.get 16
                                            f64.store offset=4400
                                            local.get 2
                                            local.get 17
                                            f64.store offset=4392
                                            local.get 2
                                            i32.load8_u offset=4149
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.load8_u offset=4150
                                              i32.eqz
                                              if  ;; label = @22
                                                local.get 2
                                                i32.const 1
                                                i32.store8 offset=4150
                                                local.get 2
                                                local.get 2
                                                i32.load offset=4156
                                                local.get 2
                                                i32.load offset=20
                                                i32.const 1
                                                i32.shr_u
                                                i32.add
                                                local.tee 0
                                                i32.store offset=4156
                                                local.get 2
                                                local.get 0
                                                local.get 2
                                                i32.load offset=4152
                                                i32.add
                                                i32.const 7
                                                i32.add
                                                i32.const 3
                                                i32.shr_u
                                                i32.store offset=4160
                                              end
                                              local.get 2
                                              i32.const 1
                                              i32.store8 offset=4149
                                            end
                                            local.get 2
                                            i32.const 0
                                            i32.store offset=20
                                            br 16 (;@4;)
                                          end
                                          local.get 2
                                          f64.load offset=4400
                                          local.set 17
                                          local.get 2
                                          f64.load offset=4392
                                          local.set 16
                                          block (result f64)  ;; label = @20
                                            local.get 2
                                            i32.load offset=20
                                            local.tee 0
                                            if  ;; label = @21
                                              local.get 2
                                              local.get 0
                                              i32.const 1
                                              i32.sub
                                              local.tee 0
                                              i32.store offset=20
                                              local.get 2
                                              local.get 0
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              f64.load offset=24
                                              br 1 (;@20;)
                                            end
                                            local.get 2
                                            i32.const 1
                                            i32.store8 offset=16
                                            i32.const 1858944
                                            i32.const 810032
                                            i64.load
                                            local.tee 25
                                            i64.store
                                            local.get 25
                                            f64.reinterpret_i64
                                          end
                                          local.set 18
                                          local.get 6
                                          i32.load offset=4
                                          local.tee 0
                                          f32.load offset=72
                                          local.set 13
                                          local.get 0
                                          f32.load offset=68
                                          local.set 14
                                          local.get 6
                                          i32.load
                                          local.tee 0
                                          i32.load offset=8
                                          if  ;; label = @20
                                            local.get 0
                                            i32.const 8
                                            i32.add
                                            local.set 3
                                            local.get 0
                                            i32.load offset=4
                                            local.set 5
                                            local.get 0
                                            i32.load
                                            local.set 1
                                            local.get 0
                                            f32.load offset=16
                                            local.set 12
                                            block  ;; label = @21
                                              local.get 0
                                              f32.load offset=12
                                              local.tee 15
                                              local.get 0
                                              f32.load offset=20
                                              f32.eq
                                              if  ;; label = @22
                                                local.get 12
                                                local.get 0
                                                f32.load offset=24
                                                f32.eq
                                                br_if 1 (;@21;)
                                              end
                                              local.get 1
                                              i32.load offset=16
                                              local.set 7
                                              local.get 1
                                              local.get 5
                                              local.get 3
                                              local.get 15
                                              local.get 12
                                              local.get 1
                                              i32.load offset=32
                                              local.tee 8
                                              if (result i32)  ;; label = @22
                                                local.get 8
                                                i32.load offset=4
                                              else
                                                i32.const 0
                                              end
                                              local.get 7
                                              call_indirect (type 23)
                                            end
                                            local.get 1
                                            i32.load offset=28
                                            local.set 7
                                            local.get 1
                                            local.get 5
                                            local.get 3
                                            local.get 1
                                            i32.load offset=32
                                            local.tee 1
                                            if (result i32)  ;; label = @21
                                              local.get 1
                                              i32.load offset=16
                                            else
                                              i32.const 0
                                            end
                                            local.get 7
                                            call_indirect (type 6)
                                            local.get 3
                                            i32.const 0
                                            i32.store offset=8
                                            local.get 3
                                            i64.const 0
                                            i64.store align=4
                                          end
                                          local.get 0
                                          local.get 14
                                          local.get 16
                                          f32.demote_f64
                                          f32.mul
                                          f32.store offset=20
                                          local.get 0
                                          local.get 13
                                          local.get 17
                                          local.get 18
                                          f64.add
                                          local.tee 17
                                          f32.demote_f64
                                          f32.mul
                                          f32.store offset=24
                                          local.get 2
                                          local.get 17
                                          f64.store offset=4400
                                          local.get 2
                                          local.get 16
                                          f64.store offset=4392
                                          local.get 2
                                          i32.load8_u offset=4149
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 2
                                            i32.load8_u offset=4150
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 2
                                              i32.const 1
                                              i32.store8 offset=4150
                                              local.get 2
                                              local.get 2
                                              i32.load offset=4156
                                              local.get 2
                                              i32.load offset=20
                                              i32.const 1
                                              i32.shr_u
                                              i32.add
                                              local.tee 0
                                              i32.store offset=4156
                                              local.get 2
                                              local.get 0
                                              local.get 2
                                              i32.load offset=4152
                                              i32.add
                                              i32.const 7
                                              i32.add
                                              i32.const 3
                                              i32.shr_u
                                              i32.store offset=4160
                                            end
                                            local.get 2
                                            i32.const 1
                                            i32.store8 offset=4149
                                          end
                                          local.get 2
                                          i32.const 0
                                          i32.store offset=20
                                          br 15 (;@4;)
                                        end
                                        i32.const 0
                                        local.set 0
                                        local.get 2
                                        i32.load offset=20
                                        local.tee 3
                                        i32.const 2
                                        i32.ge_u
                                        if  ;; label = @19
                                          local.get 2
                                          i32.const 24
                                          i32.add
                                          local.set 7
                                          i32.const 810032
                                          i64.load
                                          local.tee 25
                                          f64.reinterpret_i64
                                          local.set 18
                                          local.get 2
                                          f64.load offset=4400
                                          local.set 16
                                          local.get 2
                                          f64.load offset=4392
                                          local.set 17
                                          i32.const 2
                                          local.set 1
                                          loop  ;; label = @20
                                            block  ;; label = @21
                                              local.get 0
                                              local.get 3
                                              i32.ge_u
                                              if  ;; label = @22
                                                local.get 2
                                                i32.const 1
                                                i32.store8 offset=16
                                                i32.const 1858944
                                                local.tee 5
                                                local.get 25
                                                i64.store
                                                br 1 (;@21;)
                                              end
                                              local.get 7
                                              local.get 0
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              local.set 5
                                            end
                                            block (result f64)  ;; label = @21
                                              local.get 3
                                              local.get 0
                                              i32.const 1
                                              i32.or
                                              local.tee 0
                                              i32.le_u
                                              if  ;; label = @22
                                                local.get 2
                                                i32.const 1
                                                i32.store8 offset=16
                                                i32.const 1858944
                                                local.get 25
                                                i64.store
                                                local.get 18
                                                br 1 (;@21;)
                                              end
                                              local.get 7
                                              local.get 0
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              f64.load
                                            end
                                            local.set 19
                                            local.get 6
                                            i32.load
                                            local.tee 3
                                            i32.const 8
                                            i32.add
                                            local.set 8
                                            local.get 5
                                            f64.load
                                            local.set 20
                                            local.get 3
                                            i32.load offset=4
                                            local.set 9
                                            local.get 3
                                            i32.load
                                            local.set 5
                                            local.get 6
                                            i32.load offset=4
                                            local.tee 0
                                            f32.load offset=72
                                            local.set 12
                                            local.get 0
                                            f32.load offset=68
                                            local.set 13
                                            local.get 3
                                            i32.load offset=8
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 5
                                              local.get 9
                                              local.get 8
                                              call $fn_302
                                            end
                                            local.get 1
                                            local.set 0
                                            local.get 5
                                            i32.load offset=16
                                            local.set 1
                                            local.get 5
                                            local.get 9
                                            local.get 8
                                            local.get 13
                                            local.get 17
                                            local.get 20
                                            f64.add
                                            local.tee 17
                                            f32.demote_f64
                                            f32.mul
                                            local.tee 13
                                            local.get 12
                                            local.get 16
                                            local.get 19
                                            f64.add
                                            local.tee 16
                                            f32.demote_f64
                                            f32.mul
                                            local.tee 12
                                            local.get 5
                                            i32.load offset=32
                                            local.tee 5
                                            if (result i32)  ;; label = @21
                                              local.get 5
                                              i32.load offset=4
                                            else
                                              i32.const 0
                                            end
                                            local.get 1
                                            call_indirect (type 23)
                                            local.get 3
                                            local.get 12
                                            f32.store offset=24
                                            local.get 3
                                            local.get 13
                                            f32.store offset=20
                                            local.get 2
                                            local.get 16
                                            f64.store offset=4400
                                            local.get 2
                                            local.get 17
                                            f64.store offset=4392
                                            local.get 0
                                            i32.const 2
                                            i32.add
                                            local.tee 1
                                            local.get 2
                                            i32.load offset=20
                                            local.tee 3
                                            i32.le_u
                                            br_if 0 (;@20;)
                                          end
                                        end
                                        local.get 2
                                        i32.const 0
                                        i32.store offset=20
                                        br 14 (;@4;)
                                      end
                                      i32.const 0
                                      local.set 0
                                      local.get 2
                                      i32.load offset=20
                                      local.tee 5
                                      i32.const 2
                                      i32.ge_u
                                      if  ;; label = @18
                                        local.get 2
                                        i32.const 24
                                        i32.add
                                        local.set 7
                                        i32.const 810032
                                        i64.load
                                        local.tee 25
                                        f64.reinterpret_i64
                                        local.set 18
                                        local.get 2
                                        f64.load offset=4400
                                        local.set 16
                                        local.get 2
                                        f64.load offset=4392
                                        local.set 17
                                        i32.const 2
                                        local.set 3
                                        loop  ;; label = @19
                                          local.get 3
                                          local.set 0
                                          block (result f64)  ;; label = @20
                                            local.get 1
                                            local.get 5
                                            i32.ge_u
                                            if  ;; label = @21
                                              local.get 2
                                              i32.const 1
                                              i32.store8 offset=16
                                              i32.const 1858944
                                              local.get 25
                                              i64.store
                                              local.get 18
                                              br 1 (;@20;)
                                            end
                                            local.get 7
                                            local.get 1
                                            i32.const 3
                                            i32.shl
                                            i32.add
                                            f64.load
                                          end
                                          local.set 19
                                          local.get 6
                                          i32.load
                                          local.tee 3
                                          i32.const 8
                                          i32.add
                                          local.set 8
                                          local.get 3
                                          i32.load offset=4
                                          local.set 9
                                          local.get 3
                                          i32.load
                                          local.set 5
                                          local.get 6
                                          i32.load offset=4
                                          local.tee 10
                                          f32.load offset=72
                                          local.set 12
                                          local.get 10
                                          f32.load offset=68
                                          local.set 13
                                          local.get 3
                                          i32.load offset=8
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 5
                                            local.get 9
                                            local.get 8
                                            call $fn_302
                                          end
                                          local.get 5
                                          i32.load offset=16
                                          local.set 10
                                          local.get 5
                                          local.get 9
                                          local.get 8
                                          local.get 13
                                          local.get 17
                                          local.get 19
                                          f64.add
                                          local.tee 17
                                          f32.demote_f64
                                          local.tee 13
                                          f32.mul
                                          local.tee 14
                                          local.get 12
                                          local.get 16
                                          f32.demote_f64
                                          f32.mul
                                          local.tee 12
                                          local.get 5
                                          i32.load offset=32
                                          local.tee 5
                                          if (result i32)  ;; label = @20
                                            local.get 5
                                            i32.load offset=4
                                          else
                                            i32.const 0
                                          end
                                          local.get 10
                                          call_indirect (type 23)
                                          local.get 3
                                          local.get 12
                                          f32.store offset=24
                                          local.get 3
                                          local.get 14
                                          f32.store offset=20
                                          local.get 2
                                          local.get 16
                                          f64.store offset=4400
                                          local.get 2
                                          local.get 17
                                          f64.store offset=4392
                                          block (result f64)  ;; label = @20
                                            local.get 1
                                            i32.const 1
                                            i32.or
                                            local.tee 1
                                            local.get 2
                                            i32.load offset=20
                                            i32.ge_u
                                            if  ;; label = @21
                                              local.get 2
                                              i32.const 1
                                              i32.store8 offset=16
                                              i32.const 1858944
                                              local.get 25
                                              i64.store
                                              local.get 18
                                              br 1 (;@20;)
                                            end
                                            local.get 7
                                            local.get 1
                                            i32.const 3
                                            i32.shl
                                            i32.add
                                            f64.load
                                          end
                                          local.set 19
                                          local.get 6
                                          i32.load
                                          local.tee 1
                                          i32.const 8
                                          i32.add
                                          local.set 5
                                          local.get 1
                                          i32.load offset=4
                                          local.set 8
                                          local.get 1
                                          i32.load
                                          local.set 3
                                          local.get 6
                                          i32.load offset=4
                                          local.tee 9
                                          f32.load offset=72
                                          local.set 12
                                          local.get 9
                                          f32.load offset=68
                                          local.set 14
                                          local.get 1
                                          i32.load offset=8
                                          i32.eqz
                                          if  ;; label = @20
                                            local.get 3
                                            local.get 8
                                            local.get 5
                                            call $fn_302
                                          end
                                          local.get 3
                                          i32.load offset=16
                                          local.set 9
                                          local.get 3
                                          local.get 8
                                          local.get 5
                                          local.get 14
                                          local.get 13
                                          f32.mul
                                          local.tee 13
                                          local.get 12
                                          local.get 16
                                          local.get 19
                                          f64.add
                                          local.tee 16
                                          f32.demote_f64
                                          f32.mul
                                          local.tee 12
                                          local.get 3
                                          i32.load offset=32
                                          local.tee 3
                                          if (result i32)  ;; label = @20
                                            local.get 3
                                            i32.load offset=4
                                          else
                                            i32.const 0
                                          end
                                          local.get 9
                                          call_indirect (type 23)
                                          local.get 1
                                          local.get 12
                                          f32.store offset=24
                                          local.get 1
                                          local.get 13
                                          f32.store offset=20
                                          local.get 2
                                          local.get 16
                                          f64.store offset=4400
                                          local.get 2
                                          local.get 17
                                          f64.store offset=4392
                                          local.get 0
                                          local.tee 1
                                          i32.const 2
                                          i32.add
                                          local.tee 3
                                          local.get 2
                                          i32.load offset=20
                                          local.tee 5
                                          i32.le_u
                                          br_if 0 (;@19;)
                                        end
                                      end
                                      local.get 0
                                      local.get 5
                                      i32.lt_u
                                      if  ;; label = @18
                                        local.get 6
                                        i32.load
                                        local.tee 1
                                        i32.const 8
                                        i32.add
                                        local.set 3
                                        local.get 2
                                        local.get 0
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        f64.load offset=24
                                        local.set 17
                                        local.get 2
                                        f64.load offset=4392
                                        local.set 18
                                        local.get 2
                                        f64.load offset=4400
                                        local.set 16
                                        local.get 1
                                        i32.load offset=4
                                        local.set 5
                                        local.get 1
                                        i32.load
                                        local.set 0
                                        local.get 6
                                        i32.load offset=4
                                        local.tee 7
                                        f32.load offset=72
                                        local.set 12
                                        local.get 7
                                        f32.load offset=68
                                        local.set 13
                                        local.get 1
                                        i32.load offset=8
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 0
                                          local.get 5
                                          local.get 3
                                          call $fn_302
                                        end
                                        local.get 0
                                        i32.load offset=16
                                        local.set 7
                                        local.get 0
                                        local.get 5
                                        local.get 3
                                        local.get 13
                                        local.get 18
                                        local.get 17
                                        f64.add
                                        local.tee 17
                                        f32.demote_f64
                                        f32.mul
                                        local.tee 13
                                        local.get 12
                                        local.get 16
                                        f32.demote_f64
                                        f32.mul
                                        local.tee 12
                                        local.get 0
                                        i32.load offset=32
                                        local.tee 0
                                        if (result i32)  ;; label = @19
                                          local.get 0
                                          i32.load offset=4
                                        else
                                          i32.const 0
                                        end
                                        local.get 7
                                        call_indirect (type 23)
                                        local.get 1
                                        local.get 12
                                        f32.store offset=24
                                        local.get 1
                                        local.get 13
                                        f32.store offset=20
                                        local.get 2
                                        local.get 16
                                        f64.store offset=4400
                                        local.get 2
                                        local.get 17
                                        f64.store offset=4392
                                      end
                                      local.get 2
                                      i32.const 0
                                      i32.store offset=20
                                      br 13 (;@4;)
                                    end
                                    i32.const 0
                                    local.set 0
                                    local.get 2
                                    i32.load offset=20
                                    local.tee 5
                                    i32.const 2
                                    i32.ge_u
                                    if  ;; label = @17
                                      local.get 2
                                      i32.const 24
                                      i32.add
                                      local.set 7
                                      i32.const 810032
                                      i64.load
                                      local.tee 25
                                      f64.reinterpret_i64
                                      local.set 18
                                      local.get 2
                                      f64.load offset=4400
                                      local.set 17
                                      local.get 2
                                      f64.load offset=4392
                                      local.set 16
                                      i32.const 2
                                      local.set 3
                                      loop  ;; label = @18
                                        local.get 3
                                        local.set 0
                                        block (result f64)  ;; label = @19
                                          local.get 1
                                          local.get 5
                                          i32.ge_u
                                          if  ;; label = @20
                                            local.get 2
                                            i32.const 1
                                            i32.store8 offset=16
                                            i32.const 1858944
                                            local.get 25
                                            i64.store
                                            local.get 18
                                            br 1 (;@19;)
                                          end
                                          local.get 7
                                          local.get 1
                                          i32.const 3
                                          i32.shl
                                          i32.add
                                          f64.load
                                        end
                                        local.set 19
                                        local.get 6
                                        i32.load
                                        local.tee 3
                                        i32.const 8
                                        i32.add
                                        local.set 8
                                        local.get 3
                                        i32.load offset=4
                                        local.set 9
                                        local.get 3
                                        i32.load
                                        local.set 5
                                        local.get 6
                                        i32.load offset=4
                                        local.tee 10
                                        f32.load offset=72
                                        local.set 12
                                        local.get 10
                                        f32.load offset=68
                                        local.set 13
                                        local.get 3
                                        i32.load offset=8
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 5
                                          local.get 9
                                          local.get 8
                                          call $fn_302
                                        end
                                        local.get 5
                                        i32.load offset=16
                                        local.set 10
                                        local.get 5
                                        local.get 9
                                        local.get 8
                                        local.get 13
                                        local.get 16
                                        f32.demote_f64
                                        f32.mul
                                        local.tee 13
                                        local.get 12
                                        local.get 17
                                        local.get 19
                                        f64.add
                                        local.tee 17
                                        f32.demote_f64
                                        local.tee 12
                                        f32.mul
                                        local.tee 14
                                        local.get 5
                                        i32.load offset=32
                                        local.tee 5
                                        if (result i32)  ;; label = @19
                                          local.get 5
                                          i32.load offset=4
                                        else
                                          i32.const 0
                                        end
                                        local.get 10
                                        call_indirect (type 23)
                                        local.get 3
                                        local.get 14
                                        f32.store offset=24
                                        local.get 3
                                        local.get 13
                                        f32.store offset=20
                                        local.get 2
                                        local.get 17
                                        f64.store offset=4400
                                        local.get 2
                                        local.get 16
                                        f64.store offset=4392
                                        block (result f64)  ;; label = @19
                                          local.get 1
                                          i32.const 1
                                          i32.or
                                          local.tee 1
                                          local.get 2
                                          i32.load offset=20
                                          i32.ge_u
                                          if  ;; label = @20
                                            local.get 2
                                            i32.const 1
                                            i32.store8 offset=16
                                            i32.const 1858944
                                            local.get 25
                                            i64.store
                                            local.get 18
                                            br 1 (;@19;)
                                          end
                                          local.get 7
                                          local.get 1
                                          i32.const 3
                                          i32.shl
                                          i32.add
                                          f64.load
                                        end
                                        local.set 19
                                        local.get 6
                                        i32.load
                                        local.tee 1
                                        i32.const 8
                                        i32.add
                                        local.set 5
                                        local.get 1
                                        i32.load offset=4
                                        local.set 8
                                        local.get 1
                                        i32.load
                                        local.set 3
                                        local.get 6
                                        i32.load offset=4
                                        local.tee 9
                                        f32.load offset=72
                                        local.set 13
                                        local.get 9
                                        f32.load offset=68
                                        local.set 14
                                        local.get 1
                                        i32.load offset=8
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 3
                                          local.get 8
                                          local.get 5
                                          call $fn_302
                                        end
                                        local.get 3
                                        i32.load offset=16
                                        local.set 9
                                        local.get 3
                                        local.get 8
                                        local.get 5
                                        local.get 14
                                        local.get 16
                                        local.get 19
                                        f64.add
                                        local.tee 16
                                        f32.demote_f64
                                        f32.mul
                                        local.tee 14
                                        local.get 13
                                        local.get 12
                                        f32.mul
                                        local.tee 12
                                        local.get 3
                                        i32.load offset=32
                                        local.tee 3
                                        if (result i32)  ;; label = @19
                                          local.get 3
                                          i32.load offset=4
                                        else
                                          i32.const 0
                                        end
                                        local.get 9
                                        call_indirect (type 23)
                                        local.get 1
                                        local.get 12
                                        f32.store offset=24
                                        local.get 1
                                        local.get 14
                                        f32.store offset=20
                                        local.get 2
                                        local.get 17
                                        f64.store offset=4400
                                        local.get 2
                                        local.get 16
                                        f64.store offset=4392
                                        local.get 0
                                        local.tee 1
                                        i32.const 2
                                        i32.add
                                        local.tee 3
                                        local.get 2
                                        i32.load offset=20
                                        local.tee 5
                                        i32.le_u
                                        br_if 0 (;@18;)
                                      end
                                    end
                                    local.get 0
                                    local.get 5
                                    i32.lt_u
                                    if  ;; label = @17
                                      local.get 6
                                      i32.load
                                      local.tee 1
                                      i32.const 8
                                      i32.add
                                      local.set 3
                                      local.get 2
                                      local.get 0
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      f64.load offset=24
                                      local.set 17
                                      local.get 2
                                      f64.load offset=4400
                                      local.set 18
                                      local.get 2
                                      f64.load offset=4392
                                      local.set 16
                                      local.get 1
                                      i32.load offset=4
                                      local.set 5
                                      local.get 1
                                      i32.load
                                      local.set 0
                                      local.get 6
                                      i32.load offset=4
                                      local.tee 7
                                      f32.load offset=72
                                      local.set 12
                                      local.get 7
                                      f32.load offset=68
                                      local.set 13
                                      local.get 1
                                      i32.load offset=8
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 5
                                        local.get 3
                                        call $fn_302
                                      end
                                      local.get 0
                                      i32.load offset=16
                                      local.set 7
                                      local.get 0
                                      local.get 5
                                      local.get 3
                                      local.get 13
                                      local.get 16
                                      f32.demote_f64
                                      f32.mul
                                      local.tee 13
                                      local.get 12
                                      local.get 18
                                      local.get 17
                                      f64.add
                                      local.tee 17
                                      f32.demote_f64
                                      f32.mul
                                      local.tee 12
                                      local.get 0
                                      i32.load offset=32
                                      local.tee 0
                                      if (result i32)  ;; label = @18
                                        local.get 0
                                        i32.load offset=4
                                      else
                                        i32.const 0
                                      end
                                      local.get 7
                                      call_indirect (type 23)
                                      local.get 1
                                      local.get 12
                                      f32.store offset=24
                                      local.get 1
                                      local.get 13
                                      f32.store offset=20
                                      local.get 2
                                      local.get 17
                                      f64.store offset=4400
                                      local.get 2
                                      local.get 16
                                      f64.store offset=4392
                                    end
                                    local.get 2
                                    i32.const 0
                                    i32.store offset=20
                                    br 12 (;@4;)
                                  end
                                  i32.const 0
                                  local.set 0
                                  local.get 2
                                  i32.load offset=20
                                  local.tee 5
                                  i32.const 6
                                  i32.ge_u
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 24
                                    i32.add
                                    local.set 7
                                    i32.const 810032
                                    i64.load
                                    local.tee 25
                                    f64.reinterpret_i64
                                    local.set 18
                                    local.get 2
                                    f64.load offset=4400
                                    local.set 16
                                    local.get 2
                                    f64.load offset=4392
                                    local.set 17
                                    i32.const 6
                                    local.set 1
                                    loop  ;; label = @17
                                      block  ;; label = @18
                                        local.get 0
                                        local.get 5
                                        i32.ge_u
                                        if  ;; label = @19
                                          local.get 2
                                          i32.const 1
                                          i32.store8 offset=16
                                          i32.const 1858944
                                          local.tee 3
                                          local.get 25
                                          i64.store
                                          br 1 (;@18;)
                                        end
                                        local.get 7
                                        local.get 0
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        local.set 3
                                      end
                                      block (result f64)  ;; label = @18
                                        local.get 5
                                        local.get 0
                                        i32.const 1
                                        i32.or
                                        local.tee 8
                                        i32.le_u
                                        if  ;; label = @19
                                          local.get 2
                                          i32.const 1
                                          i32.store8 offset=16
                                          i32.const 1858944
                                          local.get 25
                                          i64.store
                                          local.get 18
                                          br 1 (;@18;)
                                        end
                                        local.get 7
                                        local.get 8
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        f64.load
                                      end
                                      local.set 19
                                      local.get 3
                                      f64.load
                                      local.set 20
                                      block  ;; label = @18
                                        local.get 5
                                        local.get 0
                                        i32.const 2
                                        i32.add
                                        local.tee 3
                                        i32.le_u
                                        if  ;; label = @19
                                          local.get 2
                                          i32.const 1
                                          i32.store8 offset=16
                                          i32.const 1858944
                                          local.tee 3
                                          local.get 25
                                          i64.store
                                          br 1 (;@18;)
                                        end
                                        local.get 7
                                        local.get 3
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        local.set 3
                                      end
                                      block (result f64)  ;; label = @18
                                        local.get 5
                                        local.get 0
                                        i32.const 3
                                        i32.add
                                        local.tee 8
                                        i32.le_u
                                        if  ;; label = @19
                                          local.get 2
                                          i32.const 1
                                          i32.store8 offset=16
                                          i32.const 1858944
                                          local.get 25
                                          i64.store
                                          local.get 18
                                          br 1 (;@18;)
                                        end
                                        local.get 7
                                        local.get 8
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        f64.load
                                      end
                                      local.set 21
                                      local.get 3
                                      f64.load
                                      local.set 22
                                      block  ;; label = @18
                                        local.get 5
                                        local.get 0
                                        i32.const 4
                                        i32.add
                                        local.tee 3
                                        i32.le_u
                                        if  ;; label = @19
                                          local.get 2
                                          i32.const 1
                                          i32.store8 offset=16
                                          i32.const 1858944
                                          local.tee 3
                                          local.get 25
                                          i64.store
                                          br 1 (;@18;)
                                        end
                                        local.get 7
                                        local.get 3
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        local.set 3
                                      end
                                      block (result f64)  ;; label = @18
                                        local.get 5
                                        local.get 0
                                        i32.const 5
                                        i32.add
                                        local.tee 0
                                        i32.le_u
                                        if  ;; label = @19
                                          local.get 2
                                          i32.const 1
                                          i32.store8 offset=16
                                          i32.const 1858944
                                          local.get 25
                                          i64.store
                                          local.get 18
                                          br 1 (;@18;)
                                        end
                                        local.get 7
                                        local.get 0
                                        i32.const 3
                                        i32.shl
                                        i32.add
                                        f64.load
                                      end
                                      local.set 23
                                      local.get 6
                                      i32.load
                                      local.tee 5
                                      i32.const 8
                                      i32.add
                                      local.set 8
                                      local.get 3
                                      f64.load
                                      local.set 24
                                      local.get 5
                                      i32.load offset=4
                                      local.set 9
                                      local.get 5
                                      i32.load
                                      local.set 3
                                      local.get 6
                                      i32.load offset=4
                                      local.tee 0
                                      f32.load offset=72
                                      local.set 12
                                      local.get 0
                                      f32.load offset=68
                                      local.set 13
                                      local.get 5
                                      i32.load offset=8
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 3
                                        local.get 9
                                        local.get 8
                                        call $fn_302
                                      end
                                      local.get 1
                                      local.set 0
                                      local.get 16
                                      local.get 19
                                      f64.add
                                      local.tee 19
                                      local.get 21
                                      f64.add
                                      local.tee 21
                                      local.get 23
                                      f64.add
                                      local.set 16
                                      local.get 17
                                      local.get 20
                                      f64.add
                                      local.tee 20
                                      local.get 22
                                      f64.add
                                      local.tee 22
                                      local.get 24
                                      f64.add
                                      local.set 17
                                      local.get 3
                                      i32.load offset=24
                                      local.set 1
                                      local.get 3
                                      local.get 9
                                      local.get 8
                                      local.get 13
                                      local.get 20
                                      f32.demote_f64
                                      f32.mul
                                      local.get 12
                                      local.get 19
                                      f32.demote_f64
                                      f32.mul
                                      local.get 13
                                      local.get 22
                                      f32.demote_f64
                                      f32.mul
                                      local.get 12
                                      local.get 21
                                      f32.demote_f64
                                      f32.mul
                                      local.get 13
                                      local.get 17
                                      f32.demote_f64
                                      f32.mul
                                      local.tee 13
                                      local.get 12
                                      local.get 16
                                      f32.demote_f64
                                      f32.mul
                                      local.tee 12
                                      local.get 3
                                      i32.load offset=32
                                      local.tee 3
                                      if (result i32)  ;; label = @18
                                        local.get 3
                                        i32.load offset=12
                                      else
                                        i32.const 0
                                      end
                                      local.get 1
                                      call_indirect (type 22)
                                      local.get 5
                                      local.get 12
                                      f32.store offset=24
                                      local.get 5
                                      local.get 13
                                      f32.store offset=20
                                      local.get 2
                                      local.get 16
                                      f64.store offset=4400
                                      local.get 2
                                      local.get 17
                                      f64.store offset=4392
                                      local.get 0
                                      i32.const 6
                                      i32.add
                                      local.tee 1
                                      local.get 2
                                      i32.load offset=20
                                      local.tee 5
                                      i32.le_u
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 2
                                  i32.const 0
                                  i32.store offset=20
                                  br 11 (;@4;)
                                end
                                i32.const 0
                                local.set 0
                                local.get 2
                                i32.load offset=20
                                local.tee 1
                                i32.const 8
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 2
                                  i32.const 24
                                  i32.add
                                  local.set 5
                                  local.get 1
                                  i32.const 2
                                  i32.sub
                                  local.set 9
                                  i32.const 810032
                                  i64.load
                                  local.tee 25
                                  f64.reinterpret_i64
                                  local.set 18
                                  local.get 2
                                  f64.load offset=4400
                                  local.set 16
                                  local.get 2
                                  f64.load offset=4392
                                  local.set 17
                                  i32.const 6
                                  local.set 1
                                  loop  ;; label = @16
                                    block  ;; label = @17
                                      local.get 2
                                      i32.load offset=20
                                      local.tee 7
                                      local.get 0
                                      i32.le_u
                                      if  ;; label = @18
                                        local.get 2
                                        i32.const 1
                                        i32.store8 offset=16
                                        i32.const 1858944
                                        local.tee 3
                                        local.get 25
                                        i64.store
                                        br 1 (;@17;)
                                      end
                                      local.get 5
                                      local.get 0
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      local.set 3
                                    end
                                    block (result f64)  ;; label = @17
                                      local.get 7
                                      local.get 0
                                      i32.const 1
                                      i32.or
                                      local.tee 8
                                      i32.le_u
                                      if  ;; label = @18
                                        local.get 2
                                        i32.const 1
                                        i32.store8 offset=16
                                        i32.const 1858944
                                        local.get 25
                                        i64.store
                                        local.get 18
                                        br 1 (;@17;)
                                      end
                                      local.get 5
                                      local.get 8
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      f64.load
                                    end
                                    local.set 19
                                    local.get 3
                                    f64.load
                                    local.set 20
                                    block  ;; label = @17
                                      local.get 7
                                      local.get 0
                                      i32.const 2
                                      i32.add
                                      local.tee 3
                                      i32.le_u
                                      if  ;; label = @18
                                        local.get 2
                                        i32.const 1
                                        i32.store8 offset=16
                                        i32.const 1858944
                                        local.tee 3
                                        local.get 25
                                        i64.store
                                        br 1 (;@17;)
                                      end
                                      local.get 5
                                      local.get 3
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      local.set 3
                                    end
                                    block (result f64)  ;; label = @17
                                      local.get 7
                                      local.get 0
                                      i32.const 3
                                      i32.add
                                      local.tee 8
                                      i32.le_u
                                      if  ;; label = @18
                                        local.get 2
                                        i32.const 1
                                        i32.store8 offset=16
                                        i32.const 1858944
                                        local.get 25
                                        i64.store
                                        local.get 18
                                        br 1 (;@17;)
                                      end
                                      local.get 5
                                      local.get 8
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      f64.load
                                    end
                                    local.set 21
                                    local.get 3
                                    f64.load
                                    local.set 22
                                    block  ;; label = @17
                                      local.get 7
                                      local.get 0
                                      i32.const 4
                                      i32.add
                                      local.tee 3
                                      i32.le_u
                                      if  ;; label = @18
                                        local.get 2
                                        i32.const 1
                                        i32.store8 offset=16
                                        i32.const 1858944
                                        local.tee 3
                                        local.get 25
                                        i64.store
                                        br 1 (;@17;)
                                      end
                                      local.get 5
                                      local.get 3
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      local.set 3
                                    end
                                    block (result f64)  ;; label = @17
                                      local.get 7
                                      local.get 0
                                      i32.const 5
                                      i32.add
                                      local.tee 0
                                      i32.le_u
                                      if  ;; label = @18
                                        local.get 2
                                        i32.const 1
                                        i32.store8 offset=16
                                        i32.const 1858944
                                        local.get 25
                                        i64.store
                                        local.get 18
                                        br 1 (;@17;)
                                      end
                                      local.get 5
                                      local.get 0
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      f64.load
                                    end
                                    local.set 23
                                    local.get 6
                                    i32.load
                                    local.tee 0
                                    i32.const 8
                                    i32.add
                                    local.set 7
                                    local.get 3
                                    f64.load
                                    local.set 24
                                    local.get 0
                                    i32.load offset=4
                                    local.set 8
                                    local.get 0
                                    i32.load
                                    local.set 3
                                    local.get 6
                                    i32.load offset=4
                                    local.tee 10
                                    f32.load offset=72
                                    local.set 12
                                    local.get 10
                                    f32.load offset=68
                                    local.set 13
                                    local.get 0
                                    i32.load offset=8
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 3
                                      local.get 8
                                      local.get 7
                                      call $fn_302
                                    end
                                    local.get 16
                                    local.get 19
                                    f64.add
                                    local.tee 19
                                    local.get 21
                                    f64.add
                                    local.tee 21
                                    local.get 23
                                    f64.add
                                    local.set 16
                                    local.get 17
                                    local.get 20
                                    f64.add
                                    local.tee 20
                                    local.get 22
                                    f64.add
                                    local.tee 22
                                    local.get 24
                                    f64.add
                                    local.set 17
                                    local.get 3
                                    i32.load offset=24
                                    local.set 10
                                    local.get 3
                                    local.get 8
                                    local.get 7
                                    local.get 13
                                    local.get 20
                                    f32.demote_f64
                                    f32.mul
                                    local.get 12
                                    local.get 19
                                    f32.demote_f64
                                    f32.mul
                                    local.get 13
                                    local.get 22
                                    f32.demote_f64
                                    f32.mul
                                    local.get 12
                                    local.get 21
                                    f32.demote_f64
                                    f32.mul
                                    local.get 13
                                    local.get 17
                                    f32.demote_f64
                                    f32.mul
                                    local.tee 13
                                    local.get 12
                                    local.get 16
                                    f32.demote_f64
                                    f32.mul
                                    local.tee 12
                                    local.get 3
                                    i32.load offset=32
                                    local.tee 3
                                    if (result i32)  ;; label = @17
                                      local.get 3
                                      i32.load offset=12
                                    else
                                      i32.const 0
                                    end
                                    local.get 10
                                    call_indirect (type 22)
                                    local.get 0
                                    local.get 12
                                    f32.store offset=24
                                    local.get 0
                                    local.get 13
                                    f32.store offset=20
                                    local.get 2
                                    local.get 16
                                    f64.store offset=4400
                                    local.get 2
                                    local.get 17
                                    f64.store offset=4392
                                    local.get 1
                                    local.tee 0
                                    i32.const 6
                                    i32.add
                                    local.tee 1
                                    local.get 9
                                    i32.le_u
                                    br_if 0 (;@16;)
                                  end
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load offset=20
                                    local.tee 1
                                    local.get 0
                                    i32.le_u
                                    if  ;; label = @17
                                      local.get 2
                                      i32.const 1
                                      i32.store8 offset=16
                                      i32.const 1858944
                                      local.tee 3
                                      i32.const 810032
                                      i64.load
                                      i64.store
                                      br 1 (;@16;)
                                    end
                                    local.get 2
                                    local.get 0
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    i32.const 24
                                    i32.add
                                    local.set 3
                                  end
                                  block (result f64)  ;; label = @16
                                    local.get 1
                                    local.get 0
                                    i32.const 1
                                    i32.or
                                    local.tee 0
                                    i32.le_u
                                    if  ;; label = @17
                                      local.get 2
                                      i32.const 1
                                      i32.store8 offset=16
                                      i32.const 1858944
                                      i32.const 810032
                                      i64.load
                                      local.tee 25
                                      i64.store
                                      local.get 25
                                      f64.reinterpret_i64
                                      br 1 (;@16;)
                                    end
                                    local.get 2
                                    local.get 0
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    f64.load offset=24
                                  end
                                  local.set 18
                                  local.get 6
                                  i32.load
                                  local.tee 0
                                  i32.const 8
                                  i32.add
                                  local.set 5
                                  local.get 3
                                  f64.load
                                  local.set 19
                                  local.get 0
                                  i32.load offset=4
                                  local.set 3
                                  local.get 0
                                  i32.load
                                  local.set 1
                                  local.get 6
                                  i32.load offset=4
                                  local.tee 7
                                  f32.load offset=72
                                  local.set 12
                                  local.get 7
                                  f32.load offset=68
                                  local.set 13
                                  local.get 0
                                  i32.load offset=8
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 1
                                    local.get 3
                                    local.get 5
                                    call $fn_302
                                  end
                                  local.get 1
                                  i32.load offset=16
                                  local.set 7
                                  local.get 1
                                  local.get 3
                                  local.get 5
                                  local.get 13
                                  local.get 17
                                  local.get 19
                                  f64.add
                                  local.tee 17
                                  f32.demote_f64
                                  f32.mul
                                  local.tee 13
                                  local.get 12
                                  local.get 16
                                  local.get 18
                                  f64.add
                                  local.tee 16
                                  f32.demote_f64
                                  f32.mul
                                  local.tee 12
                                  local.get 1
                                  i32.load offset=32
                                  local.tee 1
                                  if (result i32)  ;; label = @16
                                    local.get 1
                                    i32.load offset=4
                                  else
                                    i32.const 0
                                  end
                                  local.get 7
                                  call_indirect (type 23)
                                  local.get 0
                                  local.get 12
                                  f32.store offset=24
                                  local.get 0
                                  local.get 13
                                  f32.store offset=20
                                  local.get 2
                                  local.get 16
                                  f64.store offset=4400
                                  local.get 2
                                  local.get 17
                                  f64.store offset=4392
                                end
                                local.get 2
                                i32.const 0
                                i32.store offset=20
                                br 10 (;@4;)
                              end
                              i32.const 0
                              local.set 0
                              local.get 2
                              i32.load offset=20
                              local.tee 1
                              i32.const 8
                              i32.ge_u
                              if  ;; label = @14
                                local.get 2
                                i32.const 24
                                i32.add
                                local.set 5
                                local.get 1
                                i32.const 6
                                i32.sub
                                local.set 9
                                i32.const 810032
                                i64.load
                                local.tee 25
                                f64.reinterpret_i64
                                local.set 18
                                local.get 2
                                f64.load offset=4400
                                local.set 16
                                local.get 2
                                f64.load offset=4392
                                local.set 17
                                i32.const 2
                                local.set 1
                                loop  ;; label = @15
                                  block  ;; label = @16
                                    local.get 2
                                    i32.load offset=20
                                    local.tee 7
                                    local.get 0
                                    i32.le_u
                                    if  ;; label = @17
                                      local.get 2
                                      i32.const 1
                                      i32.store8 offset=16
                                      i32.const 1858944
                                      local.tee 3
                                      local.get 25
                                      i64.store
                                      br 1 (;@16;)
                                    end
                                    local.get 5
                                    local.get 0
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    local.set 3
                                  end
                                  block (result f64)  ;; label = @16
                                    local.get 7
                                    local.get 0
                                    i32.const 1
                                    i32.or
                                    local.tee 0
                                    i32.le_u
                                    if  ;; label = @17
                                      local.get 2
                                      i32.const 1
                                      i32.store8 offset=16
                                      i32.const 1858944
                                      local.get 25
                                      i64.store
                                      local.get 18
                                      br 1 (;@16;)
                                    end
                                    local.get 5
                                    local.get 0
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    f64.load
                                  end
                                  local.set 19
                                  local.get 6
                                  i32.load
                                  local.tee 0
                                  i32.const 8
                                  i32.add
                                  local.set 7
                                  local.get 3
                                  f64.load
                                  local.set 20
                                  local.get 0
                                  i32.load offset=4
                                  local.set 8
                                  local.get 0
                                  i32.load
                                  local.set 3
                                  local.get 6
                                  i32.load offset=4
                                  local.tee 10
                                  f32.load offset=72
                                  local.set 12
                                  local.get 10
                                  f32.load offset=68
                                  local.set 13
                                  local.get 0
                                  i32.load offset=8
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 3
                                    local.get 8
                                    local.get 7
                                    call $fn_302
                                  end
                                  local.get 3
                                  i32.load offset=16
                                  local.set 10
                                  local.get 3
                                  local.get 8
                                  local.get 7
                                  local.get 13
                                  local.get 17
                                  local.get 20
                                  f64.add
                                  local.tee 17
                                  f32.demote_f64
                                  f32.mul
                                  local.tee 13
                                  local.get 12
                                  local.get 16
                                  local.get 19
                                  f64.add
                                  local.tee 16
                                  f32.demote_f64
                                  f32.mul
                                  local.tee 12
                                  local.get 3
                                  i32.load offset=32
                                  local.tee 3
                                  if (result i32)  ;; label = @16
                                    local.get 3
                                    i32.load offset=4
                                  else
                                    i32.const 0
                                  end
                                  local.get 10
                                  call_indirect (type 23)
                                  local.get 0
                                  local.get 12
                                  f32.store offset=24
                                  local.get 0
                                  local.get 13
                                  f32.store offset=20
                                  local.get 2
                                  local.get 16
                                  f64.store offset=4400
                                  local.get 2
                                  local.get 17
                                  f64.store offset=4392
                                  local.get 1
                                  local.tee 0
                                  i32.const 2
                                  i32.add
                                  local.tee 1
                                  local.get 9
                                  i32.le_u
                                  br_if 0 (;@15;)
                                end
                                block  ;; label = @15
                                  local.get 2
                                  i32.load offset=20
                                  local.tee 3
                                  local.get 0
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.tee 5
                                    i32.const 810032
                                    i64.load
                                    i64.store
                                    br 1 (;@15;)
                                  end
                                  local.get 2
                                  local.get 0
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  i32.const 24
                                  i32.add
                                  local.set 5
                                end
                                block (result f64)  ;; label = @15
                                  local.get 3
                                  local.get 0
                                  i32.const 1
                                  i32.or
                                  local.tee 7
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    i32.const 810032
                                    i64.load
                                    local.tee 25
                                    i64.store
                                    local.get 25
                                    f64.reinterpret_i64
                                    br 1 (;@15;)
                                  end
                                  local.get 2
                                  local.get 7
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  f64.load offset=24
                                end
                                local.set 18
                                local.get 5
                                f64.load
                                local.set 19
                                block  ;; label = @15
                                  local.get 1
                                  local.get 3
                                  i32.ge_u
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.tee 1
                                    i32.const 810032
                                    i64.load
                                    i64.store
                                    br 1 (;@15;)
                                  end
                                  local.get 2
                                  local.get 1
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  i32.const 24
                                  i32.add
                                  local.set 1
                                end
                                block (result f64)  ;; label = @15
                                  local.get 3
                                  local.get 0
                                  i32.const 3
                                  i32.add
                                  local.tee 5
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    i32.const 810032
                                    i64.load
                                    local.tee 25
                                    i64.store
                                    local.get 25
                                    f64.reinterpret_i64
                                    br 1 (;@15;)
                                  end
                                  local.get 2
                                  local.get 5
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  f64.load offset=24
                                end
                                local.set 20
                                local.get 1
                                f64.load
                                local.set 21
                                block  ;; label = @15
                                  local.get 3
                                  local.get 0
                                  i32.const 4
                                  i32.add
                                  local.tee 1
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.tee 1
                                    i32.const 810032
                                    i64.load
                                    i64.store
                                    br 1 (;@15;)
                                  end
                                  local.get 2
                                  local.get 1
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  i32.const 24
                                  i32.add
                                  local.set 1
                                end
                                block (result f64)  ;; label = @15
                                  local.get 3
                                  local.get 0
                                  i32.const 5
                                  i32.add
                                  local.tee 0
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    i32.const 810032
                                    i64.load
                                    local.tee 25
                                    i64.store
                                    local.get 25
                                    f64.reinterpret_i64
                                    br 1 (;@15;)
                                  end
                                  local.get 2
                                  local.get 0
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  f64.load offset=24
                                end
                                local.set 22
                                local.get 6
                                i32.load
                                local.tee 0
                                i32.const 8
                                i32.add
                                local.set 3
                                local.get 1
                                f64.load
                                local.set 23
                                local.get 0
                                i32.load offset=4
                                local.set 5
                                local.get 0
                                i32.load
                                local.set 1
                                local.get 6
                                i32.load offset=4
                                local.tee 7
                                f32.load offset=72
                                local.set 12
                                local.get 7
                                f32.load offset=68
                                local.set 13
                                local.get 0
                                i32.load offset=8
                                i32.eqz
                                if  ;; label = @15
                                  local.get 1
                                  local.get 5
                                  local.get 3
                                  call $fn_302
                                end
                                local.get 16
                                local.get 18
                                f64.add
                                local.tee 18
                                local.get 20
                                f64.add
                                local.tee 20
                                local.get 22
                                f64.add
                                local.set 16
                                local.get 17
                                local.get 19
                                f64.add
                                local.tee 19
                                local.get 21
                                f64.add
                                local.tee 21
                                local.get 23
                                f64.add
                                local.set 17
                                local.get 1
                                i32.load offset=24
                                local.set 7
                                local.get 1
                                local.get 5
                                local.get 3
                                local.get 13
                                local.get 19
                                f32.demote_f64
                                f32.mul
                                local.get 12
                                local.get 18
                                f32.demote_f64
                                f32.mul
                                local.get 13
                                local.get 21
                                f32.demote_f64
                                f32.mul
                                local.get 12
                                local.get 20
                                f32.demote_f64
                                f32.mul
                                local.get 13
                                local.get 17
                                f32.demote_f64
                                f32.mul
                                local.tee 13
                                local.get 12
                                local.get 16
                                f32.demote_f64
                                f32.mul
                                local.tee 12
                                local.get 1
                                i32.load offset=32
                                local.tee 1
                                if (result i32)  ;; label = @15
                                  local.get 1
                                  i32.load offset=12
                                else
                                  i32.const 0
                                end
                                local.get 7
                                call_indirect (type 22)
                                local.get 0
                                local.get 12
                                f32.store offset=24
                                local.get 0
                                local.get 13
                                f32.store offset=20
                                local.get 2
                                local.get 16
                                f64.store offset=4400
                                local.get 2
                                local.get 17
                                f64.store offset=4392
                              end
                              local.get 2
                              i32.const 0
                              i32.store offset=20
                              br 9 (;@4;)
                            end
                            local.get 2
                            i32.load offset=20
                            local.tee 3
                            i32.const 1
                            i32.and
                            local.tee 0
                            i32.const 4
                            i32.or
                            local.tee 1
                            local.get 3
                            i32.le_u
                            if  ;; label = @13
                              local.get 2
                              f64.load offset=4392
                              local.tee 16
                              local.get 2
                              f64.load offset=24
                              f64.add
                              local.get 16
                              local.get 0
                              select
                              local.set 16
                              local.get 2
                              i32.const 24
                              i32.add
                              local.set 7
                              i32.const 810032
                              i64.load
                              local.tee 25
                              f64.reinterpret_i64
                              local.set 18
                              local.get 2
                              f64.load offset=4400
                              local.set 17
                              loop  ;; label = @14
                                block (result f64)  ;; label = @15
                                  local.get 0
                                  local.get 3
                                  i32.ge_u
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.get 25
                                    i64.store
                                    local.get 18
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 0
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  f64.load
                                end
                                local.set 19
                                block  ;; label = @15
                                  local.get 3
                                  local.get 0
                                  i32.const 1
                                  i32.add
                                  local.tee 5
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.tee 5
                                    local.get 25
                                    i64.store
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 5
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.set 5
                                end
                                block (result f64)  ;; label = @15
                                  local.get 3
                                  local.get 0
                                  i32.const 2
                                  i32.add
                                  local.tee 8
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.get 25
                                    i64.store
                                    local.get 18
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 8
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  f64.load
                                end
                                local.set 20
                                local.get 5
                                f64.load
                                local.set 21
                                block (result f64)  ;; label = @15
                                  local.get 3
                                  local.get 0
                                  i32.const 3
                                  i32.add
                                  local.tee 0
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.get 25
                                    i64.store
                                    local.get 18
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 0
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  f64.load
                                end
                                local.set 22
                                local.get 6
                                i32.load
                                local.tee 3
                                i32.const 8
                                i32.add
                                local.set 8
                                local.get 3
                                i32.load offset=4
                                local.set 9
                                local.get 3
                                i32.load
                                local.set 5
                                local.get 6
                                i32.load offset=4
                                local.tee 0
                                f32.load offset=72
                                local.set 12
                                local.get 0
                                f32.load offset=68
                                local.set 13
                                local.get 3
                                i32.load offset=8
                                i32.eqz
                                if  ;; label = @15
                                  local.get 5
                                  local.get 9
                                  local.get 8
                                  call $fn_302
                                end
                                local.get 1
                                local.set 0
                                local.get 17
                                local.get 19
                                f64.add
                                local.tee 19
                                local.get 20
                                f64.add
                                local.tee 20
                                local.get 22
                                f64.add
                                local.set 17
                                local.get 5
                                i32.load offset=24
                                local.set 1
                                local.get 5
                                local.get 9
                                local.get 8
                                local.get 13
                                local.get 16
                                f32.demote_f64
                                f32.mul
                                local.get 12
                                local.get 19
                                f32.demote_f64
                                f32.mul
                                local.get 13
                                local.get 16
                                local.get 21
                                f64.add
                                local.tee 16
                                f32.demote_f64
                                f32.mul
                                local.tee 13
                                local.get 12
                                local.get 20
                                f32.demote_f64
                                f32.mul
                                local.get 13
                                local.get 12
                                local.get 17
                                f32.demote_f64
                                f32.mul
                                local.tee 12
                                local.get 5
                                i32.load offset=32
                                local.tee 5
                                if (result i32)  ;; label = @15
                                  local.get 5
                                  i32.load offset=12
                                else
                                  i32.const 0
                                end
                                local.get 1
                                call_indirect (type 22)
                                local.get 3
                                local.get 12
                                f32.store offset=24
                                local.get 3
                                local.get 13
                                f32.store offset=20
                                local.get 2
                                local.get 17
                                f64.store offset=4400
                                local.get 2
                                local.get 16
                                f64.store offset=4392
                                local.get 0
                                i32.const 4
                                i32.add
                                local.tee 1
                                local.get 2
                                i32.load offset=20
                                local.tee 3
                                i32.le_u
                                br_if 0 (;@14;)
                              end
                            end
                            local.get 2
                            i32.const 0
                            i32.store offset=20
                            br 8 (;@4;)
                          end
                          local.get 2
                          i32.load offset=20
                          local.tee 3
                          i32.const 1
                          i32.and
                          local.tee 0
                          i32.const 4
                          i32.or
                          local.tee 1
                          local.get 3
                          i32.le_u
                          if  ;; label = @12
                            local.get 2
                            f64.load offset=4400
                            local.tee 16
                            local.get 2
                            f64.load offset=24
                            f64.add
                            local.get 16
                            local.get 0
                            select
                            local.set 16
                            local.get 2
                            i32.const 24
                            i32.add
                            local.set 7
                            i32.const 810032
                            i64.load
                            local.tee 25
                            f64.reinterpret_i64
                            local.set 18
                            local.get 2
                            f64.load offset=4392
                            local.set 17
                            loop  ;; label = @13
                              block (result f64)  ;; label = @14
                                local.get 0
                                local.get 3
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 2
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 18
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 0
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              local.set 19
                              block  ;; label = @14
                                local.get 3
                                local.get 0
                                i32.const 1
                                i32.add
                                local.tee 5
                                i32.le_u
                                if  ;; label = @15
                                  local.get 2
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.tee 5
                                  local.get 25
                                  i64.store
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 5
                                i32.const 3
                                i32.shl
                                i32.add
                                local.set 5
                              end
                              block (result f64)  ;; label = @14
                                local.get 3
                                local.get 0
                                i32.const 2
                                i32.add
                                local.tee 8
                                i32.le_u
                                if  ;; label = @15
                                  local.get 2
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 18
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 8
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              local.set 20
                              local.get 5
                              f64.load
                              local.set 21
                              block (result f64)  ;; label = @14
                                local.get 3
                                local.get 0
                                i32.const 3
                                i32.add
                                local.tee 0
                                i32.le_u
                                if  ;; label = @15
                                  local.get 2
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 18
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 0
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              local.set 22
                              local.get 6
                              i32.load
                              local.tee 3
                              i32.const 8
                              i32.add
                              local.set 8
                              local.get 3
                              i32.load offset=4
                              local.set 9
                              local.get 3
                              i32.load
                              local.set 5
                              local.get 6
                              i32.load offset=4
                              local.tee 0
                              f32.load offset=72
                              local.set 13
                              local.get 0
                              f32.load offset=68
                              local.set 12
                              local.get 3
                              i32.load offset=8
                              i32.eqz
                              if  ;; label = @14
                                local.get 5
                                local.get 9
                                local.get 8
                                call $fn_302
                              end
                              local.get 1
                              local.set 0
                              local.get 17
                              local.get 19
                              f64.add
                              local.tee 19
                              local.get 21
                              f64.add
                              local.tee 21
                              local.get 22
                              f64.add
                              local.set 17
                              local.get 5
                              i32.load offset=24
                              local.set 1
                              local.get 5
                              local.get 9
                              local.get 8
                              local.get 12
                              local.get 19
                              f32.demote_f64
                              f32.mul
                              local.get 13
                              local.get 16
                              f32.demote_f64
                              f32.mul
                              local.get 12
                              local.get 21
                              f32.demote_f64
                              f32.mul
                              local.get 13
                              local.get 16
                              local.get 20
                              f64.add
                              local.tee 16
                              f32.demote_f64
                              f32.mul
                              local.tee 13
                              local.get 12
                              local.get 17
                              f32.demote_f64
                              f32.mul
                              local.tee 12
                              local.get 13
                              local.get 5
                              i32.load offset=32
                              local.tee 5
                              if (result i32)  ;; label = @14
                                local.get 5
                                i32.load offset=12
                              else
                                i32.const 0
                              end
                              local.get 1
                              call_indirect (type 22)
                              local.get 3
                              local.get 13
                              f32.store offset=24
                              local.get 3
                              local.get 12
                              f32.store offset=20
                              local.get 2
                              local.get 16
                              f64.store offset=4400
                              local.get 2
                              local.get 17
                              f64.store offset=4392
                              local.get 0
                              i32.const 4
                              i32.add
                              local.tee 1
                              local.get 2
                              i32.load offset=20
                              local.tee 3
                              i32.le_u
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 2
                          i32.const 0
                          i32.store offset=20
                          br 7 (;@4;)
                        end
                        i32.const 0
                        local.set 0
                        i32.const 4
                        local.set 1
                        block  ;; label = @11
                          local.get 2
                          local.tee 3
                          i32.load offset=20
                          local.tee 5
                          i32.const 4
                          i32.and
                          i32.eqz
                          if  ;; label = @12
                            local.get 5
                            i32.const 8
                            i32.ge_u
                            if  ;; label = @13
                              local.get 2
                              i32.const 24
                              i32.add
                              local.set 7
                              i32.const 810032
                              i64.load
                              local.tee 25
                              f64.reinterpret_i64
                              local.set 17
                              local.get 2
                              f64.load offset=4400
                              local.set 16
                              local.get 2
                              f64.load offset=4392
                              local.set 18
                              i32.const 8
                              local.set 2
                              loop  ;; label = @14
                                local.get 2
                                local.set 1
                                block (result f64)  ;; label = @15
                                  local.get 0
                                  local.get 5
                                  i32.ge_u
                                  if  ;; label = @16
                                    local.get 3
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.get 25
                                    i64.store
                                    local.get 17
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 0
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  f64.load
                                end
                                local.set 19
                                block  ;; label = @15
                                  local.get 5
                                  local.get 0
                                  i32.const 1
                                  i32.or
                                  local.tee 2
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 3
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.tee 2
                                    local.get 25
                                    i64.store
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 2
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.set 2
                                end
                                block (result f64)  ;; label = @15
                                  local.get 5
                                  local.get 0
                                  i32.const 2
                                  i32.or
                                  local.tee 8
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 3
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.get 25
                                    i64.store
                                    local.get 17
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 8
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  f64.load
                                end
                                local.set 20
                                local.get 2
                                f64.load
                                local.set 21
                                block (result f64)  ;; label = @15
                                  local.get 5
                                  local.get 0
                                  i32.const 3
                                  i32.or
                                  local.tee 2
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 3
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.get 25
                                    i64.store
                                    local.get 17
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 2
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  f64.load
                                end
                                local.set 22
                                local.get 6
                                i32.load
                                local.tee 2
                                i32.const 8
                                i32.add
                                local.set 8
                                local.get 2
                                i32.load offset=4
                                local.set 9
                                local.get 2
                                i32.load
                                local.set 5
                                local.get 6
                                i32.load offset=4
                                local.tee 10
                                f32.load offset=72
                                local.set 13
                                local.get 10
                                f32.load offset=68
                                local.set 12
                                local.get 2
                                i32.load offset=8
                                i32.eqz
                                if  ;; label = @15
                                  local.get 5
                                  local.get 9
                                  local.get 8
                                  call $fn_302
                                end
                                local.get 16
                                local.get 19
                                f64.add
                                local.tee 23
                                local.get 20
                                f64.add
                                local.set 16
                                local.get 18
                                local.get 21
                                f64.add
                                local.tee 20
                                local.get 22
                                f64.add
                                local.set 19
                                local.get 5
                                i32.load offset=24
                                local.set 10
                                local.get 5
                                local.get 9
                                local.get 8
                                local.get 12
                                local.get 18
                                f32.demote_f64
                                f32.mul
                                local.get 13
                                local.get 23
                                f32.demote_f64
                                f32.mul
                                local.get 12
                                local.get 20
                                f32.demote_f64
                                f32.mul
                                local.get 13
                                local.get 16
                                f32.demote_f64
                                local.tee 14
                                f32.mul
                                local.tee 13
                                local.get 12
                                local.get 19
                                f32.demote_f64
                                f32.mul
                                local.tee 12
                                local.get 13
                                local.get 5
                                i32.load offset=32
                                local.tee 5
                                if (result i32)  ;; label = @15
                                  local.get 5
                                  i32.load offset=12
                                else
                                  i32.const 0
                                end
                                local.get 10
                                call_indirect (type 22)
                                local.get 2
                                local.get 13
                                f32.store offset=24
                                local.get 2
                                local.get 12
                                f32.store offset=20
                                local.get 3
                                local.get 16
                                f64.store offset=4400
                                local.get 3
                                local.get 19
                                f64.store offset=4392
                                block (result f64)  ;; label = @15
                                  local.get 0
                                  i32.const 4
                                  i32.or
                                  local.tee 2
                                  local.get 3
                                  i32.load offset=20
                                  local.tee 5
                                  i32.ge_u
                                  if  ;; label = @16
                                    local.get 3
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.get 25
                                    i64.store
                                    local.get 17
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 2
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  f64.load
                                end
                                local.set 18
                                block  ;; label = @15
                                  local.get 5
                                  local.get 0
                                  i32.const 5
                                  i32.or
                                  local.tee 2
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 3
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.tee 2
                                    local.get 25
                                    i64.store
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 2
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  local.set 2
                                end
                                block (result f64)  ;; label = @15
                                  local.get 5
                                  local.get 0
                                  i32.const 6
                                  i32.or
                                  local.tee 8
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 3
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.get 25
                                    i64.store
                                    local.get 17
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 8
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  f64.load
                                end
                                local.set 21
                                local.get 19
                                local.get 18
                                f64.add
                                local.set 20
                                local.get 2
                                f64.load
                                local.set 18
                                block (result f64)  ;; label = @15
                                  local.get 5
                                  local.get 0
                                  i32.const 7
                                  i32.or
                                  local.tee 2
                                  i32.le_u
                                  if  ;; label = @16
                                    local.get 3
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.get 25
                                    i64.store
                                    local.get 17
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 2
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  f64.load
                                end
                                local.set 22
                                block (result f64)  ;; label = @15
                                  local.get 20
                                  local.get 18
                                  f64.add
                                  local.tee 19
                                  local.get 5
                                  local.get 0
                                  i32.sub
                                  i32.const 15
                                  i32.gt_u
                                  br_if 0 (;@15;)
                                  drop
                                  local.get 19
                                  local.get 5
                                  i32.const 1
                                  i32.and
                                  i32.eqz
                                  br_if 0 (;@15;)
                                  drop
                                  local.get 19
                                  block (result f64)  ;; label = @16
                                    local.get 1
                                    local.get 5
                                    i32.ge_u
                                    if  ;; label = @17
                                      local.get 3
                                      i32.const 1
                                      i32.store8 offset=16
                                      i32.const 1858944
                                      local.get 25
                                      i64.store
                                      local.get 17
                                      br 1 (;@16;)
                                    end
                                    local.get 7
                                    local.get 1
                                    i32.const 3
                                    i32.shl
                                    i32.add
                                    f64.load
                                  end
                                  f64.add
                                end
                                local.set 18
                                local.get 6
                                i32.load
                                local.tee 0
                                i32.const 8
                                i32.add
                                local.set 5
                                local.get 0
                                i32.load offset=4
                                local.set 8
                                local.get 0
                                i32.load
                                local.set 2
                                local.get 6
                                i32.load offset=4
                                local.tee 9
                                f32.load offset=72
                                local.set 12
                                local.get 9
                                f32.load offset=68
                                local.set 13
                                local.get 0
                                i32.load offset=8
                                i32.eqz
                                if  ;; label = @15
                                  local.get 2
                                  local.get 8
                                  local.get 5
                                  call $fn_302
                                end
                                local.get 16
                                local.get 21
                                f64.add
                                local.tee 21
                                local.get 22
                                f64.add
                                local.set 16
                                local.get 2
                                i32.load offset=24
                                local.set 9
                                local.get 2
                                local.get 8
                                local.get 5
                                local.get 13
                                local.get 20
                                f32.demote_f64
                                f32.mul
                                local.get 12
                                local.get 14
                                f32.mul
                                local.get 13
                                local.get 19
                                f32.demote_f64
                                f32.mul
                                local.get 12
                                local.get 21
                                f32.demote_f64
                                f32.mul
                                local.get 13
                                local.get 18
                                f32.demote_f64
                                f32.mul
                                local.tee 13
                                local.get 12
                                local.get 16
                                f32.demote_f64
                                f32.mul
                                local.tee 12
                                local.get 2
                                i32.load offset=32
                                local.tee 2
                                if (result i32)  ;; label = @15
                                  local.get 2
                                  i32.load offset=12
                                else
                                  i32.const 0
                                end
                                local.get 9
                                call_indirect (type 22)
                                local.get 0
                                local.get 12
                                f32.store offset=24
                                local.get 0
                                local.get 13
                                f32.store offset=20
                                local.get 3
                                local.get 16
                                f64.store offset=4400
                                local.get 3
                                local.get 18
                                f64.store offset=4392
                                local.get 1
                                local.tee 0
                                i32.const 8
                                i32.add
                                local.tee 2
                                local.get 3
                                i32.load offset=20
                                local.tee 5
                                i32.le_u
                                br_if 0 (;@14;)
                              end
                            end
                            br 1 (;@11;)
                          end
                          local.get 3
                          f64.load offset=4392
                          local.tee 18
                          local.get 3
                          f64.load offset=32
                          f64.add
                          local.tee 20
                          local.get 3
                          f64.load offset=48
                          f64.add
                          local.set 19
                          local.get 3
                          f64.load offset=4400
                          local.get 3
                          f64.load offset=24
                          f64.add
                          local.tee 21
                          local.get 3
                          f64.load offset=40
                          f64.add
                          local.set 16
                          i32.const 12
                          local.set 2
                          local.get 5
                          i32.const 12
                          i32.ge_u
                          if  ;; label = @12
                            local.get 3
                            i32.const 24
                            i32.add
                            local.set 7
                            i32.const 810032
                            i64.load
                            local.tee 25
                            f64.reinterpret_i64
                            local.set 17
                            i32.const 4
                            local.set 0
                            loop  ;; label = @13
                              local.get 2
                              local.set 1
                              local.get 6
                              i32.load
                              local.tee 2
                              i32.const 8
                              i32.add
                              local.set 8
                              local.get 2
                              i32.load offset=4
                              local.set 9
                              local.get 2
                              i32.load
                              local.set 5
                              local.get 6
                              i32.load offset=4
                              local.tee 10
                              f32.load offset=72
                              local.set 13
                              local.get 10
                              f32.load offset=68
                              local.set 12
                              local.get 2
                              i32.load offset=8
                              i32.eqz
                              if  ;; label = @14
                                local.get 5
                                local.get 9
                                local.get 8
                                call $fn_302
                              end
                              local.get 5
                              i32.load offset=24
                              local.set 10
                              local.get 5
                              local.get 9
                              local.get 8
                              local.get 12
                              local.get 18
                              f32.demote_f64
                              f32.mul
                              local.get 13
                              local.get 21
                              f32.demote_f64
                              f32.mul
                              local.get 12
                              local.get 20
                              f32.demote_f64
                              f32.mul
                              local.get 13
                              local.get 16
                              f32.demote_f64
                              local.tee 14
                              f32.mul
                              local.tee 13
                              local.get 12
                              local.get 19
                              f32.demote_f64
                              f32.mul
                              local.tee 12
                              local.get 13
                              local.get 5
                              i32.load offset=32
                              local.tee 5
                              if (result i32)  ;; label = @14
                                local.get 5
                                i32.load offset=12
                              else
                                i32.const 0
                              end
                              local.get 10
                              call_indirect (type 22)
                              local.get 2
                              local.get 13
                              f32.store offset=24
                              local.get 2
                              local.get 12
                              f32.store offset=20
                              local.get 3
                              local.get 16
                              f64.store offset=4400
                              local.get 3
                              local.get 19
                              f64.store offset=4392
                              block (result f64)  ;; label = @14
                                local.get 3
                                i32.load offset=20
                                local.tee 5
                                local.get 0
                                i32.le_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 17
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 0
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              local.set 18
                              block  ;; label = @14
                                local.get 5
                                local.get 0
                                i32.const 1
                                i32.or
                                local.tee 2
                                i32.le_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.tee 2
                                  local.get 25
                                  i64.store
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 2
                                i32.const 3
                                i32.shl
                                i32.add
                                local.set 2
                              end
                              block (result f64)  ;; label = @14
                                local.get 5
                                local.get 0
                                i32.const 2
                                i32.or
                                local.tee 8
                                i32.le_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 17
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 8
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              local.set 20
                              local.get 2
                              f64.load
                              local.set 21
                              block (result f64)  ;; label = @14
                                local.get 5
                                local.get 0
                                i32.const 3
                                i32.or
                                local.tee 2
                                i32.le_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 17
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 2
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              local.set 22
                              local.get 6
                              i32.load
                              local.tee 2
                              i32.const 8
                              i32.add
                              local.set 8
                              local.get 2
                              i32.load offset=4
                              local.set 9
                              local.get 2
                              i32.load
                              local.set 5
                              local.get 6
                              i32.load offset=4
                              local.tee 10
                              f32.load offset=72
                              local.set 12
                              local.get 10
                              f32.load offset=68
                              local.set 13
                              local.get 2
                              i32.load offset=8
                              i32.eqz
                              if  ;; label = @14
                                local.get 5
                                local.get 9
                                local.get 8
                                call $fn_302
                              end
                              local.get 19
                              local.get 18
                              f64.add
                              local.tee 19
                              local.get 21
                              f64.add
                              local.set 18
                              local.get 16
                              local.get 20
                              f64.add
                              local.tee 20
                              local.get 22
                              f64.add
                              local.set 16
                              local.get 5
                              i32.load offset=24
                              local.set 10
                              local.get 5
                              local.get 9
                              local.get 8
                              local.get 13
                              local.get 19
                              f32.demote_f64
                              f32.mul
                              local.get 12
                              local.get 14
                              f32.mul
                              local.get 13
                              local.get 18
                              f32.demote_f64
                              f32.mul
                              local.tee 13
                              local.get 12
                              local.get 20
                              f32.demote_f64
                              f32.mul
                              local.get 13
                              local.get 12
                              local.get 16
                              f32.demote_f64
                              f32.mul
                              local.tee 12
                              local.get 5
                              i32.load offset=32
                              local.tee 5
                              if (result i32)  ;; label = @14
                                local.get 5
                                i32.load offset=12
                              else
                                i32.const 0
                              end
                              local.get 10
                              call_indirect (type 22)
                              local.get 2
                              local.get 12
                              f32.store offset=24
                              local.get 2
                              local.get 13
                              f32.store offset=20
                              local.get 3
                              local.get 16
                              f64.store offset=4400
                              local.get 3
                              local.get 18
                              f64.store offset=4392
                              block (result f64)  ;; label = @14
                                local.get 0
                                i32.const 4
                                i32.add
                                local.tee 2
                                local.get 3
                                i32.load offset=20
                                local.tee 5
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 17
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 2
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              local.set 19
                              block  ;; label = @14
                                local.get 5
                                local.get 0
                                i32.const 5
                                i32.add
                                local.tee 2
                                i32.le_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.tee 2
                                  local.get 25
                                  i64.store
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 2
                                i32.const 3
                                i32.shl
                                i32.add
                                local.set 2
                              end
                              local.get 16
                              local.get 19
                              f64.add
                              local.tee 21
                              block (result f64)  ;; label = @14
                                local.get 5
                                local.get 0
                                i32.const 6
                                i32.add
                                local.tee 8
                                i32.le_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 17
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 8
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              f64.add
                              local.set 16
                              local.get 18
                              local.get 2
                              f64.load
                              f64.add
                              local.tee 20
                              block (result f64)  ;; label = @14
                                local.get 5
                                local.get 0
                                i32.const 7
                                i32.add
                                local.tee 0
                                i32.le_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 17
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 0
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              f64.add
                              local.set 19
                              local.get 1
                              local.tee 0
                              i32.const 8
                              i32.add
                              local.tee 2
                              local.get 5
                              i32.le_u
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 16
                          local.set 17
                          local.get 1
                          local.get 5
                          i32.lt_u
                          if  ;; label = @12
                            local.get 16
                            local.get 3
                            local.get 1
                            i32.const 3
                            i32.shl
                            i32.add
                            f64.load offset=24
                            f64.add
                            local.set 17
                          end
                          local.get 6
                          i32.load
                          local.tee 0
                          i32.const 8
                          i32.add
                          local.set 2
                          local.get 0
                          i32.load offset=4
                          local.set 5
                          local.get 0
                          i32.load
                          local.set 1
                          local.get 6
                          i32.load offset=4
                          local.tee 7
                          f32.load offset=72
                          local.set 12
                          local.get 7
                          f32.load offset=68
                          local.set 13
                          local.get 0
                          i32.load offset=8
                          i32.eqz
                          if  ;; label = @12
                            local.get 1
                            local.get 5
                            local.get 2
                            call $fn_302
                          end
                          local.get 1
                          i32.load offset=24
                          local.set 7
                          local.get 1
                          local.get 5
                          local.get 2
                          local.get 13
                          local.get 18
                          f32.demote_f64
                          f32.mul
                          local.get 12
                          local.get 21
                          f32.demote_f64
                          f32.mul
                          local.get 13
                          local.get 20
                          f32.demote_f64
                          f32.mul
                          local.get 12
                          local.get 16
                          f32.demote_f64
                          f32.mul
                          local.get 13
                          local.get 19
                          f32.demote_f64
                          f32.mul
                          local.tee 13
                          local.get 12
                          local.get 17
                          f32.demote_f64
                          f32.mul
                          local.tee 12
                          local.get 1
                          i32.load offset=32
                          local.tee 1
                          if (result i32)  ;; label = @12
                            local.get 1
                            i32.load offset=12
                          else
                            i32.const 0
                          end
                          local.get 7
                          call_indirect (type 22)
                          local.get 0
                          local.get 12
                          f32.store offset=24
                          local.get 0
                          local.get 13
                          f32.store offset=20
                          local.get 3
                          local.get 17
                          f64.store offset=4400
                          local.get 3
                          local.get 19
                          f64.store offset=4392
                        end
                        local.get 3
                        i32.const 0
                        i32.store offset=20
                        br 6 (;@4;)
                      end
                      i32.const 0
                      local.set 0
                      i32.const 4
                      local.set 1
                      block  ;; label = @10
                        local.get 2
                        local.tee 3
                        i32.load offset=20
                        local.tee 5
                        i32.const 4
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          local.get 5
                          i32.const 8
                          i32.ge_u
                          if  ;; label = @12
                            local.get 2
                            i32.const 24
                            i32.add
                            local.set 7
                            i32.const 810032
                            i64.load
                            local.tee 25
                            f64.reinterpret_i64
                            local.set 17
                            local.get 2
                            f64.load offset=4400
                            local.set 18
                            local.get 2
                            f64.load offset=4392
                            local.set 16
                            i32.const 8
                            local.set 2
                            loop  ;; label = @13
                              local.get 2
                              local.set 1
                              block (result f64)  ;; label = @14
                                local.get 0
                                local.get 5
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 17
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 0
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              local.set 19
                              block  ;; label = @14
                                local.get 5
                                local.get 0
                                i32.const 1
                                i32.or
                                local.tee 2
                                i32.le_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.tee 2
                                  local.get 25
                                  i64.store
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 2
                                i32.const 3
                                i32.shl
                                i32.add
                                local.set 2
                              end
                              block (result f64)  ;; label = @14
                                local.get 5
                                local.get 0
                                i32.const 2
                                i32.or
                                local.tee 8
                                i32.le_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 17
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 8
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              local.set 20
                              local.get 2
                              f64.load
                              local.set 21
                              block (result f64)  ;; label = @14
                                local.get 5
                                local.get 0
                                i32.const 3
                                i32.or
                                local.tee 2
                                i32.le_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 17
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 2
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              local.set 22
                              local.get 6
                              i32.load
                              local.tee 2
                              i32.const 8
                              i32.add
                              local.set 8
                              local.get 2
                              i32.load offset=4
                              local.set 9
                              local.get 2
                              i32.load
                              local.set 5
                              local.get 6
                              i32.load offset=4
                              local.tee 10
                              f32.load offset=72
                              local.set 12
                              local.get 10
                              f32.load offset=68
                              local.set 13
                              local.get 2
                              i32.load offset=8
                              i32.eqz
                              if  ;; label = @14
                                local.get 5
                                local.get 9
                                local.get 8
                                call $fn_302
                              end
                              local.get 16
                              local.get 19
                              f64.add
                              local.tee 23
                              local.get 21
                              f64.add
                              local.set 16
                              local.get 18
                              local.get 20
                              f64.add
                              local.tee 20
                              local.get 22
                              f64.add
                              local.set 19
                              local.get 5
                              i32.load offset=24
                              local.set 10
                              local.get 5
                              local.get 9
                              local.get 8
                              local.get 13
                              local.get 23
                              f32.demote_f64
                              f32.mul
                              local.get 12
                              local.get 18
                              f32.demote_f64
                              f32.mul
                              local.get 13
                              local.get 16
                              f32.demote_f64
                              local.tee 14
                              f32.mul
                              local.tee 13
                              local.get 12
                              local.get 20
                              f32.demote_f64
                              f32.mul
                              local.get 13
                              local.get 12
                              local.get 19
                              f32.demote_f64
                              f32.mul
                              local.tee 12
                              local.get 5
                              i32.load offset=32
                              local.tee 5
                              if (result i32)  ;; label = @14
                                local.get 5
                                i32.load offset=12
                              else
                                i32.const 0
                              end
                              local.get 10
                              call_indirect (type 22)
                              local.get 2
                              local.get 12
                              f32.store offset=24
                              local.get 2
                              local.get 13
                              f32.store offset=20
                              local.get 3
                              local.get 19
                              f64.store offset=4400
                              local.get 3
                              local.get 16
                              f64.store offset=4392
                              block (result f64)  ;; label = @14
                                local.get 0
                                i32.const 4
                                i32.or
                                local.tee 2
                                local.get 3
                                i32.load offset=20
                                local.tee 5
                                i32.ge_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 17
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 2
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              local.set 18
                              block  ;; label = @14
                                local.get 5
                                local.get 0
                                i32.const 5
                                i32.or
                                local.tee 2
                                i32.le_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.tee 2
                                  local.get 25
                                  i64.store
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 2
                                i32.const 3
                                i32.shl
                                i32.add
                                local.set 2
                              end
                              block (result f64)  ;; label = @14
                                local.get 5
                                local.get 0
                                i32.const 6
                                i32.or
                                local.tee 8
                                i32.le_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 17
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 8
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              local.set 21
                              local.get 19
                              local.get 18
                              f64.add
                              local.set 20
                              local.get 2
                              f64.load
                              local.set 22
                              block (result f64)  ;; label = @14
                                local.get 5
                                local.get 0
                                i32.const 7
                                i32.or
                                local.tee 2
                                i32.le_u
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.store8 offset=16
                                  i32.const 1858944
                                  local.get 25
                                  i64.store
                                  local.get 17
                                  br 1 (;@14;)
                                end
                                local.get 7
                                local.get 2
                                i32.const 3
                                i32.shl
                                i32.add
                                f64.load
                              end
                              local.set 23
                              block (result f64)  ;; label = @14
                                local.get 20
                                local.get 21
                                f64.add
                                local.tee 19
                                local.get 5
                                local.get 0
                                i32.sub
                                i32.const 15
                                i32.gt_u
                                br_if 0 (;@14;)
                                drop
                                local.get 19
                                local.get 5
                                i32.const 1
                                i32.and
                                i32.eqz
                                br_if 0 (;@14;)
                                drop
                                local.get 19
                                block (result f64)  ;; label = @15
                                  local.get 1
                                  local.get 5
                                  i32.ge_u
                                  if  ;; label = @16
                                    local.get 3
                                    i32.const 1
                                    i32.store8 offset=16
                                    i32.const 1858944
                                    local.get 25
                                    i64.store
                                    local.get 17
                                    br 1 (;@15;)
                                  end
                                  local.get 7
                                  local.get 1
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  f64.load
                                end
                                f64.add
                              end
                              local.set 18
                              local.get 6
                              i32.load
                              local.tee 0
                              i32.const 8
                              i32.add
                              local.set 5
                              local.get 0
                              i32.load offset=4
                              local.set 8
                              local.get 0
                              i32.load
                              local.set 2
                              local.get 6
                              i32.load offset=4
                              local.tee 9
                              f32.load offset=72
                              local.set 12
                              local.get 9
                              f32.load offset=68
                              local.set 13
                              local.get 0
                              i32.load offset=8
                              i32.eqz
                              if  ;; label = @14
                                local.get 2
                                local.get 8
                                local.get 5
                                call $fn_302
                              end
                              local.get 16
                              local.get 22
                              f64.add
                              local.tee 21
                              local.get 23
                              f64.add
                              local.set 16
                              local.get 2
                              i32.load offset=24
                              local.set 9
                              local.get 2
                              local.get 8
                              local.get 5
                              local.get 13
                              local.get 14
                              f32.mul
                              local.get 12
                              local.get 20
                              f32.demote_f64
                              f32.mul
                              local.get 13
                              local.get 21
                              f32.demote_f64
                              f32.mul
                              local.get 12
                              local.get 19
                              f32.demote_f64
                              f32.mul
                              local.get 13
                              local.get 16
                              f32.demote_f64
                              f32.mul
                              local.tee 13
                              local.get 12
                              local.get 18
                              f32.demote_f64
                              f32.mul
                              local.tee 12
                              local.get 2
                              i32.load offset=32
                              local.tee 2
                              if (result i32)  ;; label = @14
                                local.get 2
                                i32.load offset=12
                              else
                                i32.const 0
                              end
                              local.get 9
                              call_indirect (type 22)
                              local.get 0
                              local.get 12
                              f32.store offset=24
                              local.get 0
                              local.get 13
                              f32.store offset=20
                              local.get 3
                              local.get 18
                              f64.store offset=4400
                              local.get 3
                              local.get 16
                              f64.store offset=4392
                              local.get 1
                              local.tee 0
                              i32.const 8
                              i32.add
                              local.tee 2
                              local.get 3
                              i32.load offset=20
                              local.tee 5
                              i32.le_u
                              br_if 0 (;@13;)
                            end
                          end
                          br 1 (;@10;)
                        end
                        local.get 3
                        f64.load offset=4400
                        local.tee 18
                        local.get 3
                        f64.load offset=40
                        f64.add
                        local.tee 20
                        local.get 3
                        f64.load offset=48
                        f64.add
                        local.set 19
                        local.get 3
                        f64.load offset=4392
                        local.get 3
                        f64.load offset=24
                        f64.add
                        local.tee 21
                        local.get 3
                        f64.load offset=32
                        f64.add
                        local.set 16
                        i32.const 12
                        local.set 2
                        local.get 5
                        i32.const 12
                        i32.ge_u
                        if  ;; label = @11
                          local.get 3
                          i32.const 24
                          i32.add
                          local.set 7
                          i32.const 810032
                          i64.load
                          local.tee 25
                          f64.reinterpret_i64
                          local.set 17
                          i32.const 4
                          local.set 0
                          loop  ;; label = @12
                            local.get 2
                            local.set 1
                            local.get 6
                            i32.load
                            local.tee 2
                            i32.const 8
                            i32.add
                            local.set 8
                            local.get 2
                            i32.load offset=4
                            local.set 9
                            local.get 2
                            i32.load
                            local.set 5
                            local.get 6
                            i32.load offset=4
                            local.tee 10
                            f32.load offset=72
                            local.set 12
                            local.get 10
                            f32.load offset=68
                            local.set 13
                            local.get 2
                            i32.load offset=8
                            i32.eqz
                            if  ;; label = @13
                              local.get 5
                              local.get 9
                              local.get 8
                              call $fn_302
                            end
                            local.get 5
                            i32.load offset=24
                            local.set 10
                            local.get 5
                            local.get 9
                            local.get 8
                            local.get 13
                            local.get 21
                            f32.demote_f64
                            f32.mul
                            local.get 12
                            local.get 18
                            f32.demote_f64
                            f32.mul
                            local.get 13
                            local.get 16
                            f32.demote_f64
                            local.tee 14
                            f32.mul
                            local.tee 13
                            local.get 12
                            local.get 20
                            f32.demote_f64
                            f32.mul
                            local.get 13
                            local.get 12
                            local.get 19
                            f32.demote_f64
                            f32.mul
                            local.tee 12
                            local.get 5
                            i32.load offset=32
                            local.tee 5
                            if (result i32)  ;; label = @13
                              local.get 5
                              i32.load offset=12
                            else
                              i32.const 0
                            end
                            local.get 10
                            call_indirect (type 22)
                            local.get 2
                            local.get 12
                            f32.store offset=24
                            local.get 2
                            local.get 13
                            f32.store offset=20
                            local.get 3
                            local.get 19
                            f64.store offset=4400
                            local.get 3
                            local.get 16
                            f64.store offset=4392
                            block (result f64)  ;; label = @13
                              local.get 3
                              i32.load offset=20
                              local.tee 5
                              local.get 0
                              i32.le_u
                              if  ;; label = @14
                                local.get 3
                                i32.const 1
                                i32.store8 offset=16
                                i32.const 1858944
                                local.get 25
                                i64.store
                                local.get 17
                                br 1 (;@13;)
                              end
                              local.get 7
                              local.get 0
                              i32.const 3
                              i32.shl
                              i32.add
                              f64.load
                            end
                            local.set 18
                            block  ;; label = @13
                              local.get 5
                              local.get 0
                              i32.const 1
                              i32.or
                              local.tee 2
                              i32.le_u
                              if  ;; label = @14
                                local.get 3
                                i32.const 1
                                i32.store8 offset=16
                                i32.const 1858944
                                local.tee 2
                                local.get 25
                                i64.store
                                br 1 (;@13;)
                              end
                              local.get 7
                              local.get 2
                              i32.const 3
                              i32.shl
                              i32.add
                              local.set 2
                            end
                            block (result f64)  ;; label = @13
                              local.get 5
                              local.get 0
                              i32.const 2
                              i32.or
                              local.tee 8
                              i32.le_u
                              if  ;; label = @14
                                local.get 3
                                i32.const 1
                                i32.store8 offset=16
                                i32.const 1858944
                                local.get 25
                                i64.store
                                local.get 17
                                br 1 (;@13;)
                              end
                              local.get 7
                              local.get 8
                              i32.const 3
                              i32.shl
                              i32.add
                              f64.load
                            end
                            local.set 20
                            local.get 2
                            f64.load
                            local.set 21
                            block (result f64)  ;; label = @13
                              local.get 5
                              local.get 0
                              i32.const 3
                              i32.or
                              local.tee 2
                              i32.le_u
                              if  ;; label = @14
                                local.get 3
                                i32.const 1
                                i32.store8 offset=16
                                i32.const 1858944
                                local.get 25
                                i64.store
                                local.get 17
                                br 1 (;@13;)
                              end
                              local.get 7
                              local.get 2
                              i32.const 3
                              i32.shl
                              i32.add
                              f64.load
                            end
                            local.set 22
                            local.get 6
                            i32.load
                            local.tee 2
                            i32.const 8
                            i32.add
                            local.set 8
                            local.get 2
                            i32.load offset=4
                            local.set 9
                            local.get 2
                            i32.load
                            local.set 5
                            local.get 6
                            i32.load offset=4
                            local.tee 10
                            f32.load offset=72
                            local.set 13
                            local.get 10
                            f32.load offset=68
                            local.set 12
                            local.get 2
                            i32.load offset=8
                            i32.eqz
                            if  ;; label = @13
                              local.get 5
                              local.get 9
                              local.get 8
                              call $fn_302
                            end
                            local.get 19
                            local.get 18
                            f64.add
                            local.tee 19
                            local.get 20
                            f64.add
                            local.set 18
                            local.get 16
                            local.get 21
                            f64.add
                            local.tee 20
                            local.get 22
                            f64.add
                            local.set 16
                            local.get 5
                            i32.load offset=24
                            local.set 10
                            local.get 5
                            local.get 9
                            local.get 8
                            local.get 12
                            local.get 14
                            f32.mul
                            local.get 13
                            local.get 19
                            f32.demote_f64
                            f32.mul
                            local.get 12
                            local.get 20
                            f32.demote_f64
                            f32.mul
                            local.get 13
                            local.get 18
                            f32.demote_f64
                            f32.mul
                            local.tee 13
                            local.get 12
                            local.get 16
                            f32.demote_f64
                            f32.mul
                            local.tee 12
                            local.get 13
                            local.get 5
                            i32.load offset=32
                            local.tee 5
                            if (result i32)  ;; label = @13
                              local.get 5
                              i32.load offset=12
                            else
                              i32.const 0
                            end
                            local.get 10
                            call_indirect (type 22)
                            local.get 2
                            local.get 13
                            f32.store offset=24
                            local.get 2
                            local.get 12
                            f32.store offset=20
                            local.get 3
                            local.get 18
                            f64.store offset=4400
                            local.get 3
                            local.get 16
                            f64.store offset=4392
                            block (result f64)  ;; label = @13
                              local.get 0
                              i32.const 4
                              i32.add
                              local.tee 2
                              local.get 3
                              i32.load offset=20
                              local.tee 5
                              i32.ge_u
                              if  ;; label = @14
                                local.get 3
                                i32.const 1
                                i32.store8 offset=16
                                i32.const 1858944
                                local.get 25
                                i64.store
                                local.get 17
                                br 1 (;@13;)
                              end
                              local.get 7
                              local.get 2
                              i32.const 3
                              i32.shl
                              i32.add
                              f64.load
                            end
                            local.set 19
                            block  ;; label = @13
                              local.get 5
                              local.get 0
                              i32.const 5
                              i32.add
                              local.tee 2
                              i32.le_u
                              if  ;; label = @14
                                local.get 3
                                i32.const 1
                                i32.store8 offset=16
                                i32.const 1858944
                                local.tee 2
                                local.get 25
                                i64.store
                                br 1 (;@13;)
                              end
                              local.get 7
                              local.get 2
                              i32.const 3
                              i32.shl
                              i32.add
                              local.set 2
                            end
                            local.get 16
                            local.get 19
                            f64.add
                            local.set 21
                            local.get 18
                            block (result f64)  ;; label = @13
                              local.get 5
                              local.get 0
                              i32.const 6
                              i32.add
                              local.tee 8
                              i32.le_u
                              if  ;; label = @14
                                local.get 3
                                i32.const 1
                                i32.store8 offset=16
                                i32.const 1858944
                                local.get 25
                                i64.store
                                local.get 17
                                br 1 (;@13;)
                              end
                              local.get 7
                              local.get 8
                              i32.const 3
                              i32.shl
                              i32.add
                              f64.load
                            end
                            f64.add
                            local.set 20
                            local.get 21
                            local.get 2
                            f64.load
                            f64.add
                            local.set 16
                            local.get 20
                            block (result f64)  ;; label = @13
                              local.get 5
                              local.get 0
                              i32.const 7
                              i32.add
                              local.tee 0
                              i32.le_u
                              if  ;; label = @14
                                local.get 3
                                i32.const 1
                                i32.store8 offset=16
                                i32.const 1858944
                                local.get 25
                                i64.store
                                local.get 17
                                br 1 (;@13;)
                              end
                              local.get 7
                              local.get 0
                              i32.const 3
                              i32.shl
                              i32.add
                              f64.load
                            end
                            f64.add
                            local.set 19
                            local.get 1
                            local.tee 0
                            i32.const 8
                            i32.add
                            local.tee 2
                            local.get 5
                            i32.le_u
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 16
                        local.set 17
                        local.get 1
                        local.get 5
                        i32.lt_u
                        if  ;; label = @11
                          local.get 16
                          local.get 3
                          local.get 1
                          i32.const 3
                          i32.shl
                          i32.add
                          f64.load offset=24
                          f64.add
                          local.set 17
                        end
                        local.get 6
                        i32.load
                        local.tee 0
                        i32.const 8
                        i32.add
                        local.set 2
                        local.get 0
                        i32.load offset=4
                        local.set 5
                        local.get 0
                        i32.load
                        local.set 1
                        local.get 6
                        i32.load offset=4
                        local.tee 7
                        f32.load offset=72
                        local.set 12
                        local.get 7
                        f32.load offset=68
                        local.set 13
                        local.get 0
                        i32.load offset=8
                        i32.eqz
                        if  ;; label = @11
                          local.get 1
                          local.get 5
                          local.get 2
                          call $fn_302
                        end
                        local.get 1
                        i32.load offset=24
                        local.set 7
                        local.get 1
                        local.get 5
                        local.get 2
                        local.get 13
                        local.get 21
                        f32.demote_f64
                        f32.mul
                        local.get 12
                        local.get 18
                        f32.demote_f64
                        f32.mul
                        local.get 13
                        local.get 16
                        f32.demote_f64
                        f32.mul
                        local.get 12
                        local.get 20
                        f32.demote_f64
                        f32.mul
                        local.get 13
                        local.get 17
                        f32.demote_f64
                        f32.mul
                        local.tee 13
                        local.get 12
                        local.get 19
                        f32.demote_f64
                        f32.mul
                        local.tee 12
                        local.get 1
                        i32.load offset=32
                        local.tee 1
                        if (result i32)  ;; label = @11
                          local.get 1
                          i32.load offset=12
                        else
                          i32.const 0
                        end
                        local.get 7
                        call_indirect (type 22)
                        local.get 0
                        local.get 12
                        f32.store offset=24
                        local.get 0
                        local.get 13
                        f32.store offset=20
                        local.get 3
                        local.get 19
                        f64.store offset=4400
                        local.get 3
                        local.get 17
                        f64.store offset=4392
                      end
                      local.get 3
                      i32.const 0
                      i32.store offset=20
                      br 5 (;@4;)
                    end
                    global.get 0
                    i32.const 96
                    i32.sub
                    local.tee 0
                    global.set 0
                    block  ;; label = @9
                      local.get 2
                      i32.load offset=20
                      i32.const 7
                      i32.eq
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        v128.load offset=4392 align=8
                        v128.store offset=80 align=8
                        local.get 0
                        local.get 0
                        f64.load offset=80
                        local.get 2
                        f64.load offset=24
                        f64.add
                        f64.store offset=80
                        local.get 0
                        local.get 0
                        v128.load offset=80 align=8
                        v128.store offset=64
                        local.get 0
                        local.get 0
                        v128.load offset=64
                        local.get 2
                        v128.load offset=32 align=8
                        f64x2.add
                        v128.store offset=64
                        local.get 0
                        local.get 0
                        v128.load offset=64
                        v128.store offset=48 align=8
                        local.get 0
                        local.get 0
                        f64.load offset=48
                        local.get 2
                        f64.load offset=48
                        f64.add
                        f64.store offset=48
                        local.get 0
                        local.get 0
                        v128.load offset=48 align=8
                        v128.store offset=32 align=8
                        local.get 0
                        local.get 0
                        f64.load offset=32
                        local.get 2
                        f64.load offset=56
                        f64.add
                        f64.store offset=32
                        local.get 0
                        local.get 0
                        v128.load offset=32 align=8
                        v128.store offset=16 align=8
                        local.get 0
                        local.get 0
                        f64.load offset=16
                        local.get 2
                        f64.load offset=64
                        f64.add
                        f64.store offset=16
                        local.get 0
                        local.get 0
                        i64.load offset=88
                        i64.store offset=24
                        local.get 0
                        local.get 0
                        v128.load offset=16 align=8
                        v128.store align=8
                        local.get 0
                        local.get 0
                        f64.load
                        local.get 2
                        f64.load offset=72
                        f64.add
                        f64.store
                        local.get 2
                        local.get 6
                        local.get 0
                        i32.const 80
                        i32.add
                        local.get 0
                        i32.const -64
                        i32.sub
                        local.get 0
                        i32.const 48
                        i32.add
                        local.get 0
                        i32.const 32
                        i32.add
                        local.get 0
                        i32.const 16
                        i32.add
                        local.get 0
                        call $fn_2387
                        br 1 (;@9;)
                      end
                      local.get 2
                      local.get 2
                      i32.load offset=4
                      i32.const 1
                      i32.add
                      i32.store offset=8
                    end
                    local.get 0
                    i32.const 96
                    i32.add
                    global.set 0
                    local.get 2
                    i32.const 0
                    i32.store offset=20
                    br 4 (;@4;)
                  end
                  global.get 0
                  i32.const 96
                  i32.sub
                  local.tee 0
                  global.set 0
                  block  ;; label = @8
                    local.get 2
                    i32.load offset=20
                    i32.const 13
                    i32.eq
                    if  ;; label = @9
                      local.get 0
                      local.get 2
                      v128.load offset=4392 align=8
                      v128.store offset=80
                      local.get 0
                      local.get 0
                      v128.load offset=80
                      local.get 2
                      v128.load offset=24 align=8
                      f64x2.add
                      v128.store offset=80
                      local.get 0
                      local.get 0
                      v128.load offset=80
                      v128.store offset=64
                      local.get 0
                      local.get 0
                      v128.load offset=64
                      local.get 2
                      v128.load offset=40 align=8
                      f64x2.add
                      v128.store offset=64
                      local.get 0
                      local.get 0
                      v128.load offset=64
                      v128.store offset=48
                      local.get 0
                      local.get 0
                      v128.load offset=48
                      local.get 2
                      v128.load offset=56 align=8
                      f64x2.add
                      v128.store offset=48
                      local.get 0
                      local.get 0
                      v128.load offset=48
                      v128.store offset=32
                      local.get 0
                      local.get 0
                      v128.load offset=32
                      local.get 2
                      v128.load offset=72 align=8
                      f64x2.add
                      v128.store offset=32
                      local.get 0
                      local.get 0
                      v128.load offset=32
                      v128.store offset=16
                      local.get 0
                      local.get 0
                      v128.load offset=16
                      local.get 2
                      v128.load offset=88 align=8
                      f64x2.add
                      v128.store offset=16
                      local.get 0
                      local.get 0
                      v128.load offset=16
                      v128.store
                      local.get 0
                      local.get 0
                      v128.load
                      local.get 2
                      v128.load offset=104 align=8
                      f64x2.add
                      v128.store
                      local.get 2
                      local.get 6
                      local.get 0
                      i32.const 80
                      i32.add
                      local.get 0
                      i32.const -64
                      i32.sub
                      local.get 0
                      i32.const 48
                      i32.add
                      local.get 0
                      i32.const 32
                      i32.add
                      local.get 0
                      i32.const 16
                      i32.add
                      local.get 0
                      call $fn_2387
                      br 1 (;@8;)
                    end
                    local.get 2
                    local.get 2
                    i32.load offset=4
                    i32.const 1
                    i32.add
                    i32.store offset=8
                  end
                  local.get 0
                  i32.const 96
                  i32.add
                  global.set 0
                  local.get 2
                  i32.const 0
                  i32.store offset=20
                  br 3 (;@4;)
                end
                global.get 0
                i32.const 96
                i32.sub
                local.tee 0
                global.set 0
                block  ;; label = @7
                  local.get 2
                  i32.load offset=20
                  i32.const 9
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    v128.load offset=4392 align=8
                    v128.store offset=80
                    local.get 0
                    local.get 0
                    v128.load offset=80
                    local.get 2
                    v128.load offset=24 align=8
                    f64x2.add
                    v128.store offset=80
                    local.get 0
                    local.get 0
                    v128.load offset=80
                    v128.store offset=64
                    local.get 0
                    local.get 0
                    v128.load offset=64
                    local.get 2
                    v128.load offset=40 align=8
                    f64x2.add
                    v128.store offset=64
                    local.get 0
                    local.get 0
                    v128.load offset=64
                    v128.store offset=48 align=8
                    local.get 0
                    local.get 0
                    f64.load offset=48
                    local.get 2
                    f64.load offset=56
                    f64.add
                    f64.store offset=48
                    local.get 0
                    local.get 0
                    v128.load offset=48 align=8
                    v128.store offset=32 align=8
                    local.get 0
                    local.get 0
                    f64.load offset=32
                    local.get 2
                    f64.load offset=64
                    f64.add
                    f64.store offset=32
                    local.get 0
                    local.get 0
                    v128.load offset=32 align=8
                    v128.store offset=16
                    local.get 0
                    local.get 0
                    v128.load offset=16
                    local.get 2
                    v128.load offset=72 align=8
                    f64x2.add
                    v128.store offset=16
                    local.get 0
                    local.get 0
                    v128.load offset=16
                    v128.store align=8
                    local.get 0
                    local.get 0
                    f64.load
                    local.get 2
                    f64.load offset=88
                    f64.add
                    f64.store
                    local.get 0
                    local.get 2
                    i64.load offset=4400
                    i64.store offset=8
                    local.get 2
                    local.get 6
                    local.get 0
                    i32.const 80
                    i32.add
                    local.get 0
                    i32.const -64
                    i32.sub
                    local.get 0
                    i32.const 48
                    i32.add
                    local.get 0
                    i32.const 32
                    i32.add
                    local.get 0
                    i32.const 16
                    i32.add
                    local.get 0
                    call $fn_2387
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 2
                  i32.load offset=4
                  i32.const 1
                  i32.add
                  i32.store offset=8
                end
                local.get 0
                i32.const 96
                i32.add
                global.set 0
                local.get 2
                i32.const 0
                i32.store offset=20
                br 2 (;@4;)
              end
              global.get 0
              i32.const 96
              i32.sub
              local.tee 0
              global.set 0
              block  ;; label = @6
                local.get 2
                i32.load offset=20
                i32.const 11
                i32.eq
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  v128.load offset=4392 align=8
                  v128.store offset=80
                  local.get 0
                  local.get 0
                  v128.load offset=80
                  local.get 2
                  v128.load offset=24 align=8
                  f64x2.add
                  v128.store offset=80
                  local.get 0
                  local.get 0
                  v128.load offset=80
                  v128.store offset=64
                  local.get 0
                  local.get 0
                  v128.load offset=64
                  local.get 2
                  v128.load offset=40 align=8
                  f64x2.add
                  v128.store offset=64
                  local.get 0
                  local.get 0
                  v128.load offset=64
                  v128.store offset=48
                  local.get 0
                  local.get 0
                  v128.load offset=48
                  local.get 2
                  v128.load offset=56 align=8
                  f64x2.add
                  v128.store offset=48
                  local.get 0
                  local.get 0
                  v128.load offset=48
                  v128.store offset=32
                  local.get 0
                  local.get 0
                  v128.load offset=32
                  local.get 2
                  v128.load offset=72 align=8
                  f64x2.add
                  v128.store offset=32
                  local.get 0
                  local.get 0
                  v128.load offset=32
                  v128.store offset=16
                  local.get 0
                  local.get 0
                  v128.load offset=16
                  local.get 2
                  v128.load offset=88 align=8
                  f64x2.add
                  v128.store offset=16
                  local.get 0
                  local.get 0
                  v128.load offset=16
                  v128.store align=8
                  block  ;; label = @8
                    local.get 2
                    v128.load offset=24 align=8
                    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                    f64x2.add
                    local.get 2
                    v128.load offset=40 align=8
                    f64x2.add
                    local.get 2
                    v128.load offset=56 align=8
                    f64x2.add
                    local.get 2
                    v128.load offset=72 align=8
                    f64x2.add
                    local.get 2
                    v128.load offset=88 align=8
                    f64x2.add
                    f64x2.abs
                    local.tee 26
                    f64x2.extract_lane 0
                    local.get 26
                    f64x2.extract_lane 1
                    f64.gt
                    if  ;; label = @9
                      local.get 0
                      local.get 0
                      f64.load
                      local.get 2
                      f64.load offset=104
                      f64.add
                      f64.store
                      local.get 0
                      local.get 2
                      i64.load offset=4400
                      i64.store offset=8
                      br 1 (;@8;)
                    end
                    local.get 0
                    local.get 2
                    i64.load offset=4392
                    i64.store
                    local.get 0
                    local.get 0
                    f64.load offset=8
                    local.get 2
                    f64.load offset=104
                    f64.add
                    f64.store offset=8
                  end
                  local.get 2
                  local.get 6
                  local.get 0
                  i32.const 80
                  i32.add
                  local.get 0
                  i32.const -64
                  i32.sub
                  local.get 0
                  i32.const 48
                  i32.add
                  local.get 0
                  i32.const 32
                  i32.add
                  local.get 0
                  i32.const 16
                  i32.add
                  local.get 0
                  call $fn_2387
                  br 1 (;@6;)
                end
                local.get 2
                local.get 2
                i32.load offset=4
                i32.const 1
                i32.add
                i32.store offset=8
              end
              local.get 0
              i32.const 96
              i32.add
              global.set 0
              local.get 2
              i32.const 0
              i32.store offset=20
              br 1 (;@4;)
            end
            local.get 5
            local.get 2
            call $fn_1464
          end
          local.get 11
          i32.const 16
          i32.add
          global.set 0
        end
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 6
              i32.load8_u offset=4172
              i32.const 1
              i32.eq
              if  ;; label = @6
                local.get 6
                i32.load offset=12
                local.set 0
                br 1 (;@5;)
              end
              local.get 6
              i32.load8_u offset=24
              local.get 6
              i32.load offset=16
              local.tee 2
              local.get 6
              i32.load offset=12
              local.tee 0
              i32.gt_u
              i32.or
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              local.get 4
              i32.const 1
              i32.sub
              local.tee 4
              br_if 1 (;@4;)
            end
            local.get 6
            local.get 0
            i32.const 1
            i32.add
            i32.store offset=16
            i32.const 0
            local.set 5
            br 1 (;@3;)
          end
          i32.const 1
          local.set 5
          local.get 6
          i32.load8_u offset=4156
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
        end
      end
      local.get 6
      i32.load offset=4436
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.const 0
      call $fn_242
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=4
      end
      local.get 6
      i32.load offset=4440
      i32.const 0
      local.get 0
      i32.atomic.rmw.cmpxchg
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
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
      local.get 0
      call $free
    end
    local.get 6
    i32.const 4464
    i32.add
    global.set 0
    local.get 5)
  ;; Function 4815
  ;; Public source: OT::cff2::accelerator_t::get_extents_at(hb_font_t*, unsigned int, hb_glyph_extents_t*, hb_array_t<int const>) const | third_party/externals/harfbuzz/src/hb-ot-cff2-table.cc | match: close
  (func $fn_4815 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64 i64 f64 f64 v128 v128)
    global.get 0
    i32.const 4496
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=44
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=132
      i32.ge_u
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=96
      local.get 2
      call $fn_1471
      local.set 6
      local.get 5
      i32.const 4480
      i32.add
      local.get 0
      i32.load offset=88
      local.get 2
      call $fn_681
      i32.const 810032
      local.get 0
      i32.load offset=124
      local.get 6
      i32.const 28
      i32.mul
      i32.add
      local.get 6
      local.get 0
      i32.load offset=120
      i32.ge_u
      select
      local.tee 7
      i32.load offset=20
      local.set 2
      local.get 4
      i32.load offset=4
      local.set 8
      local.get 4
      i32.load
      local.set 9
      local.get 0
      i32.load offset=80
      local.set 4
      local.get 5
      i32.const 0
      i32.store8 offset=56
      local.get 5
      i32.const 60
      i32.add
      i32.const 0
      i32.const 4108
      memory.fill
      local.get 5
      i32.const 4240
      i32.add
      i32.const 0
      i32.store
      local.get 5
      i32.const 4260
      i32.add
      i32.const 0
      i32.store
      local.get 5
      i32.const 4280
      i32.add
      i32.const 0
      i32.store
      local.get 5
      i32.const 4300
      i32.add
      i32.const 0
      i32.store
      local.get 5
      i32.const 4320
      i32.add
      i32.const 0
      i32.store
      local.get 5
      i32.const 4340
      i32.add
      i32.const 0
      i32.store
      local.get 5
      i32.const 4360
      i32.add
      i32.const 0
      i32.store
      local.get 5
      i32.const 4380
      i32.add
      i32.const 0
      i32.store
      local.get 5
      i64.const 0
      i64.store offset=4232
      local.get 5
      i32.const 0
      i32.store8 offset=4204
      local.get 5
      i32.const 0
      i32.store offset=48
      local.get 5
      i64.const 0
      i64.store offset=4252 align=4
      local.get 5
      i64.const 0
      i64.store offset=4272
      local.get 5
      i64.const 0
      i64.store offset=4292 align=4
      local.get 5
      i64.const 0
      i64.store offset=4312
      local.get 5
      i64.const 0
      i64.store offset=4332 align=4
      local.get 5
      i64.const 0
      i64.store offset=4352
      local.get 5
      i64.const 0
      i64.store offset=4372 align=4
      local.get 5
      local.get 5
      i64.load offset=4480
      local.tee 10
      i64.store offset=40
      local.get 5
      i32.const 4400
      i32.add
      i32.const 0
      i32.store
      local.get 5
      i64.const 0
      i64.store offset=4392
      local.get 5
      i32.const 4208
      i32.add
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      local.get 5
      i32.const 0
      i32.store offset=4200
      local.get 5
      i64.const 0
      i64.store offset=4192
      local.get 5
      i32.const 1
      i32.store16 offset=4189 align=1
      local.get 5
      i32.const 0
      i32.store offset=4184
      local.get 5
      i64.const 0
      i64.store offset=4176
      local.get 5
      local.get 10
      i64.store offset=4168
      local.get 5
      local.get 4
      i32.store offset=4416
      local.get 5
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=4432 align=8
      i32.const 107
      local.set 6
      block (result i32)  ;; label = @2
        i32.const 107
        local.get 4
        i32.eqz
        br_if 0 (;@2;)
        drop
        i32.const 107
        local.get 4
        i32.load align=1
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
        local.tee 4
        i32.const 1240
        i32.lt_u
        br_if 0 (;@2;)
        drop
        i32.const 1131
        i32.const 32768
        local.get 4
        i32.const 33900
        i32.lt_u
        select
      end
      local.set 4
      local.get 5
      local.get 2
      i32.store offset=4424
      local.get 5
      local.get 4
      i32.store offset=4412
      block  ;; label = @2
        local.get 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load align=1
        local.tee 2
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
        local.tee 2
        i32.const 1240
        i32.lt_u
        br_if 0 (;@2;)
        i32.const 1131
        i32.const 32768
        local.get 2
        i32.const 33900
        i32.lt_u
        select
        local.set 6
      end
      i32.const 0
      local.set 2
      local.get 5
      i32.const 0
      i32.store16 offset=4477 align=1
      local.get 5
      i32.const 0
      i32.store offset=4468
      local.get 5
      i32.const 0
      i32.store offset=4460
      local.get 5
      local.get 6
      i32.store offset=4420
      local.get 5
      local.get 8
      i32.store offset=4452
      local.get 5
      local.get 9
      i32.store offset=4448
      local.get 5
      local.get 0
      i32.const 128
      i32.add
      i32.store offset=4472
      local.get 5
      local.get 0
      i32.load offset=84
      local.tee 0
      i32.store offset=4456
      local.get 10
      i64.const 32
      i64.shr_u
      i32.wrap_i64
      local.set 6
      local.get 5
      local.get 8
      if (result i32)  ;; label = @2
        local.get 0
        i32.load16_u align=1
        i32.const 0
        i32.ne
      else
        i32.const 0
      end
      i32.store8 offset=4476
      local.get 5
      local.get 7
      i32.load offset=24
      i32.store offset=4464
      local.get 5
      i32.const 0
      i32.store8 offset=4188
      local.get 5
      v128.const i32x4 0x00000000 0xc1e00000 0x00000000 0xc1e00000
      v128.store offset=24 align=8
      local.get 5
      v128.const i32x4 0xffc00000 0x41dfffff 0xffc00000 0x41dfffff
      v128.store offset=8 align=8
      local.get 5
      i32.const 0
      i32.store8
      i32.const 200000
      local.set 4
      block (result i32)  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 6
              local.get 2
              i32.const 1
              i32.add
              local.tee 8
              i32.ge_u
              if  ;; label = @6
                local.get 5
                i32.load offset=40
                local.tee 7
                local.get 2
                i32.add
                i32.load8_u
                local.set 0
                local.get 5
                local.get 8
                i32.store offset=48
                local.get 0
                i32.const 12
                i32.ne
                br_if 1 (;@5;)
                local.get 6
                local.get 2
                i32.const 2
                i32.add
                local.tee 0
                i32.lt_u
                if  ;; label = @7
                  i32.const 65535
                  local.set 0
                  br 2 (;@5;)
                end
                local.get 7
                local.get 8
                i32.add
                i32.load8_u
                local.get 5
                local.get 0
                i32.store offset=48
                i32.const 256
                i32.or
                local.set 0
                br 1 (;@5;)
              end
              i32.const 11
              i32.const 14
              local.get 5
              i32.load offset=4208
              select
              local.set 0
            end
            local.get 5
            i32.const 40
            i32.add
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.const 15
                    i32.sub
                    br_table 1 (;@7;) 0 (;@8;) 2 (;@6;)
                  end
                  local.get 2
                  call $fn_4813
                  br 2 (;@5;)
                end
                block (result f64)  ;; label = @7
                  local.get 2
                  i32.load offset=20
                  local.tee 0
                  if  ;; label = @8
                    local.get 0
                    i32.const 3
                    i32.shl
                    local.get 2
                    i32.add
                    f64.load offset=16
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.const 1
                  i32.store8 offset=16
                  i32.const 1858944
                  i32.const 810032
                  i64.load
                  local.tee 10
                  i64.store
                  local.get 10
                  f64.reinterpret_i64
                end
                i32.trunc_sat_f64_s
                local.tee 0
                i32.const 0
                i32.lt_s
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.store8 offset=16
                  i32.const 0
                  local.set 0
                end
                block (result i32)  ;; label = @7
                  local.get 2
                  i32.load8_u offset=4437
                  i32.eqz
                  if  ;; label = @8
                    i32.const 4424
                    local.get 2
                    i32.load8_u offset=4438
                    i32.const 1
                    i32.and
                    i32.eqz
                    br_if 1 (;@7;)
                    drop
                  end
                  local.get 2
                  i32.load offset=4
                  i32.const 1
                  i32.add
                  local.set 0
                  i32.const 8
                end
                local.get 2
                i32.add
                local.get 0
                i32.store
                local.get 2
                i32.const 0
                i32.store offset=20
                local.get 2
                i32.const 1
                i32.store8 offset=4437
                br 1 (;@5;)
              end
              i32.const 0
              local.set 6
              global.get 0
              i32.const 16
              i32.sub
              local.tee 8
              global.set 0
              block  ;; label = @6
                block (result f64)  ;; label = @7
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
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          local.get 0
                                                                          i32.const 1
                                                                          i32.sub
                                                                          br_table 6 (;@29;) 26 (;@9;) 7 (;@28;) 11 (;@24;) 12 (;@23;) 13 (;@22;) 14 (;@21;) 15 (;@20;) 26 (;@9;) 4 (;@31;) 1 (;@34;) 26 (;@9;) 26 (;@9;) 2 (;@33;) 26 (;@9;) 26 (;@9;) 26 (;@9;) 6 (;@29;) 8 (;@27;) 8 (;@27;) 9 (;@26;) 10 (;@25;) 7 (;@28;) 16 (;@19;) 17 (;@18;) 18 (;@17;) 19 (;@16;) 26 (;@9;) 5 (;@30;) 20 (;@15;) 21 (;@14;) 0 (;@35;)
                                                                        end
                                                                        local.get 0
                                                                        i32.const 255
                                                                        i32.sub
                                                                        br_table 2 (;@32;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 25 (;@9;) 21 (;@13;) 22 (;@12;) 23 (;@11;) 24 (;@10;) 25 (;@9;)
                                                                      end
                                                                      local.get 2
                                                                      i32.load offset=4
                                                                      local.tee 0
                                                                      local.get 2
                                                                      i32.load offset=8
                                                                      i32.lt_u
                                                                      if  ;; label = @34
                                                                        local.get 2
                                                                        local.get 0
                                                                        i32.const 1
                                                                        i32.add
                                                                        i32.store offset=8
                                                                      end
                                                                      block  ;; label = @34
                                                                        local.get 2
                                                                        i32.load offset=4168
                                                                        local.tee 0
                                                                        if  ;; label = @35
                                                                          local.get 2
                                                                          local.get 0
                                                                          i32.const 1
                                                                          i32.sub
                                                                          i32.store offset=4168
                                                                          local.get 0
                                                                          i32.const 20
                                                                          i32.mul
                                                                          local.get 2
                                                                          i32.add
                                                                          i32.const 4152
                                                                          i32.add
                                                                          local.set 0
                                                                          br 1 (;@34;)
                                                                        end
                                                                        local.get 2
                                                                        i32.const 1
                                                                        i32.store8 offset=4164
                                                                        i32.const 1858944
                                                                        local.tee 0
                                                                        i32.const 810032
                                                                        v128.load
                                                                        v128.store
                                                                        i32.const 1858960
                                                                        i32.const 810048
                                                                        i32.load
                                                                        i32.store
                                                                      end
                                                                      local.get 2
                                                                      local.get 0
                                                                      v128.load align=4
                                                                      v128.store offset=4128 align=4
                                                                      local.get 2
                                                                      i32.const 4144
                                                                      i32.add
                                                                      local.get 0
                                                                      i32.load offset=16
                                                                      i32.store
                                                                      local.get 0
                                                                      i32.load offset=8
                                                                      local.set 6
                                                                      local.get 2
                                                                      local.get 0
                                                                      i64.load align=4
                                                                      i64.store align=4
                                                                      local.get 2
                                                                      local.get 6
                                                                      i32.store offset=8
                                                                      br 27 (;@6;)
                                                                    end
                                                                    local.get 2
                                                                    i32.const 0
                                                                    i32.store offset=20
                                                                    local.get 2
                                                                    i32.const 1
                                                                    i32.store8 offset=4148
                                                                    br 26 (;@6;)
                                                                  end
                                                                  local.get 2
                                                                  i32.load offset=4
                                                                  local.tee 6
                                                                  local.get 2
                                                                  i32.load offset=8
                                                                  local.tee 0
                                                                  i32.const 4
                                                                  i32.add
                                                                  i32.lt_u
                                                                  br_if 25 (;@6;)
                                                                  block (result i32)  ;; label = @32
                                                                    local.get 0
                                                                    local.get 6
                                                                    i32.ge_u
                                                                    if  ;; label = @33
                                                                      local.get 6
                                                                      i32.const 1
                                                                      i32.add
                                                                      local.set 0
                                                                      i32.const 810032
                                                                      br 1 (;@32;)
                                                                    end
                                                                    local.get 2
                                                                    i32.load
                                                                    local.get 0
                                                                    i32.add
                                                                  end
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
                                                                  local.set 7
                                                                  block  ;; label = @32
                                                                    local.get 2
                                                                    i32.load offset=20
                                                                    local.tee 6
                                                                    i32.const 512
                                                                    i32.le_u
                                                                    if  ;; label = @33
                                                                      local.get 2
                                                                      local.get 6
                                                                      i32.const 1
                                                                      i32.add
                                                                      i32.store offset=20
                                                                      local.get 2
                                                                      local.get 6
                                                                      i32.const 3
                                                                      i32.shl
                                                                      i32.add
                                                                      i32.const 24
                                                                      i32.add
                                                                      local.set 6
                                                                      br 1 (;@32;)
                                                                    end
                                                                    local.get 2
                                                                    i32.const 1
                                                                    i32.store8 offset=16
                                                                    i32.const 1858944
                                                                    local.tee 6
                                                                    i32.const 810032
                                                                    i64.load
                                                                    i64.store
                                                                  end
                                                                  local.get 6
                                                                  local.get 7
                                                                  f64.convert_i32_s
                                                                  f64.const 0x1p-16 (;=1.52588e-05;)
                                                                  f64.mul
                                                                  f64.store
                                                                  local.get 2
                                                                  local.get 0
                                                                  i32.const 4
                                                                  i32.add
                                                                  i32.store offset=8
                                                                  br 25 (;@6;)
                                                                end
                                                                block (result f64)  ;; label = @31
                                                                  local.get 2
                                                                  i32.load offset=20
                                                                  local.tee 0
                                                                  if  ;; label = @32
                                                                    local.get 2
                                                                    local.get 0
                                                                    i32.const 1
                                                                    i32.sub
                                                                    local.tee 0
                                                                    i32.store offset=20
                                                                    local.get 2
                                                                    local.get 0
                                                                    i32.const 3
                                                                    i32.shl
                                                                    i32.add
                                                                    f64.load offset=24
                                                                    br 1 (;@31;)
                                                                  end
                                                                  local.get 2
                                                                  i32.const 1
                                                                  i32.store8 offset=16
                                                                  i32.const 1858944
                                                                  i32.const 810032
                                                                  i64.load
                                                                  local.tee 10
                                                                  i64.store
                                                                  local.get 10
                                                                  f64.reinterpret_i64
                                                                end
                                                                local.set 12
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    local.get 2
                                                                    i32.load offset=4380
                                                                    local.get 12
                                                                    i32.trunc_sat_f64_s
                                                                    i32.add
                                                                    local.tee 0
                                                                    i32.const 0
                                                                    i32.lt_s
                                                                    br_if 0 (;@32;)
                                                                    local.get 2
                                                                    i32.load offset=4384
                                                                    local.tee 6
                                                                    i32.eqz
                                                                    br_if 0 (;@32;)
                                                                    local.get 0
                                                                    local.get 6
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
                                                                    i32.ge_u
                                                                    br_if 0 (;@32;)
                                                                    local.get 2
                                                                    i32.load offset=4168
                                                                    local.tee 6
                                                                    i32.const 10
                                                                    i32.lt_u
                                                                    br_if 1 (;@31;)
                                                                  end
                                                                  local.get 2
                                                                  local.get 2
                                                                  i32.load offset=4
                                                                  i32.const 1
                                                                  i32.add
                                                                  i32.store offset=8
                                                                  br 25 (;@6;)
                                                                end
                                                                local.get 2
                                                                local.get 2
                                                                i64.load
                                                                i64.store offset=4128
                                                                local.get 2
                                                                local.get 6
                                                                i32.const 1
                                                                i32.add
                                                                i32.store offset=4168
                                                                local.get 2
                                                                i32.const 4136
                                                                i32.add
                                                                local.get 2
                                                                i32.load offset=8
                                                                i32.store
                                                                local.get 2
                                                                local.get 6
                                                                i32.const 20
                                                                i32.mul
                                                                i32.add
                                                                local.tee 6
                                                                i32.const 4188
                                                                i32.add
                                                                local.get 2
                                                                i32.const 4144
                                                                i32.add
                                                                i32.load
                                                                i32.store
                                                                local.get 6
                                                                local.get 2
                                                                v128.load offset=4128 align=4
                                                                v128.store offset=4172 align=4
                                                                local.get 2
                                                                i32.const 4128
                                                                i32.add
                                                                local.set 7
                                                                i64.const 0
                                                                local.set 10
                                                                block  ;; label = @31
                                                                  local.get 2
                                                                  i32.load offset=4384
                                                                  local.tee 9
                                                                  i32.eqz
                                                                  br_if 0 (;@31;)
                                                                  local.get 0
                                                                  local.get 9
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
                                                                  i32.ge_u
                                                                  br_if 0 (;@31;)
                                                                  local.get 8
                                                                  local.get 9
                                                                  local.get 0
                                                                  call $fn_681
                                                                  local.get 8
                                                                  i64.load
                                                                  local.set 10
                                                                end
                                                                local.get 2
                                                                local.get 0
                                                                i32.store offset=4144
                                                                local.get 2
                                                                i64.const 8589934592
                                                                i64.store offset=4136
                                                                local.get 2
                                                                local.get 10
                                                                i64.store offset=4128
                                                                local.get 2
                                                                local.get 7
                                                                i32.load offset=8
                                                                i32.store offset=8
                                                                local.get 2
                                                                local.get 7
                                                                i64.load
                                                                i64.store
                                                                br 24 (;@6;)
                                                              end
                                                              block (result f64)  ;; label = @30
                                                                local.get 2
                                                                i32.load offset=20
                                                                local.tee 0
                                                                if  ;; label = @31
                                                                  local.get 2
                                                                  local.get 0
                                                                  i32.const 1
                                                                  i32.sub
                                                                  local.tee 0
                                                                  i32.store offset=20
                                                                  local.get 2
                                                                  local.get 0
                                                                  i32.const 3
                                                                  i32.shl
                                                                  i32.add
                                                                  f64.load offset=24
                                                                  br 1 (;@30;)
                                                                end
                                                                local.get 2
                                                                i32.const 1
                                                                i32.store8 offset=16
                                                                i32.const 1858944
                                                                i32.const 810032
                                                                i64.load
                                                                local.tee 10
                                                                i64.store
                                                                local.get 10
                                                                f64.reinterpret_i64
                                                              end
                                                              local.set 12
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  local.get 2
                                                                  i32.load offset=4372
                                                                  local.get 12
                                                                  i32.trunc_sat_f64_s
                                                                  i32.add
                                                                  local.tee 0
                                                                  i32.const 0
                                                                  i32.lt_s
                                                                  br_if 0 (;@31;)
                                                                  local.get 2
                                                                  i32.load offset=4376
                                                                  local.tee 6
                                                                  i32.eqz
                                                                  br_if 0 (;@31;)
                                                                  local.get 0
                                                                  local.get 6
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
                                                                  i32.ge_u
                                                                  br_if 0 (;@31;)
                                                                  local.get 2
                                                                  i32.load offset=4168
                                                                  local.tee 6
                                                                  i32.const 10
                                                                  i32.lt_u
                                                                  br_if 1 (;@30;)
                                                                end
                                                                local.get 2
                                                                local.get 2
                                                                i32.load offset=4
                                                                i32.const 1
                                                                i32.add
                                                                i32.store offset=8
                                                                br 24 (;@6;)
                                                              end
                                                              local.get 2
                                                              local.get 2
                                                              i64.load
                                                              i64.store offset=4128
                                                              local.get 2
                                                              local.get 6
                                                              i32.const 1
                                                              i32.add
                                                              i32.store offset=4168
                                                              local.get 2
                                                              i32.const 4136
                                                              i32.add
                                                              local.get 2
                                                              i32.load offset=8
                                                              i32.store
                                                              local.get 2
                                                              local.get 6
                                                              i32.const 20
                                                              i32.mul
                                                              i32.add
                                                              local.tee 6
                                                              i32.const 4188
                                                              i32.add
                                                              local.get 2
                                                              i32.const 4144
                                                              i32.add
                                                              i32.load
                                                              i32.store
                                                              local.get 6
                                                              local.get 2
                                                              v128.load offset=4128 align=4
                                                              v128.store offset=4172 align=4
                                                              local.get 2
                                                              i32.const 4128
                                                              i32.add
                                                              local.set 7
                                                              i64.const 0
                                                              local.set 10
                                                              block  ;; label = @30
                                                                local.get 2
                                                                i32.load offset=4376
                                                                local.tee 9
                                                                i32.eqz
                                                                br_if 0 (;@30;)
                                                                local.get 0
                                                                local.get 9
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
                                                                i32.ge_u
                                                                br_if 0 (;@30;)
                                                                local.get 8
                                                                local.get 9
                                                                local.get 0
                                                                call $fn_681
                                                                local.get 8
                                                                i64.load
                                                                local.set 10
                                                              end
                                                              local.get 2
                                                              local.get 0
                                                              i32.store offset=4144
                                                              local.get 2
                                                              i64.const 4294967296
                                                              i64.store offset=4136
                                                              local.get 2
                                                              local.get 10
                                                              i64.store offset=4128
                                                              local.get 2
                                                              local.get 7
                                                              i32.load offset=8
                                                              i32.store offset=8
                                                              local.get 2
                                                              local.get 7
                                                              i64.load
                                                              i64.store
                                                              br 23 (;@6;)
                                                            end
                                                            local.get 2
                                                            i32.load offset=20
                                                            local.set 0
                                                            local.get 2
                                                            i32.const 0
                                                            i32.store offset=20
                                                            local.get 2
                                                            local.get 2
                                                            i32.load offset=4152
                                                            local.get 0
                                                            i32.const 1
                                                            i32.shr_u
                                                            i32.add
                                                            i32.store offset=4152
                                                            br 22 (;@6;)
                                                          end
                                                          local.get 2
                                                          i32.load offset=20
                                                          local.set 0
                                                          local.get 2
                                                          i32.const 0
                                                          i32.store offset=20
                                                          local.get 2
                                                          local.get 2
                                                          i32.load offset=4156
                                                          local.get 0
                                                          i32.const 1
                                                          i32.shr_u
                                                          i32.add
                                                          i32.store offset=4156
                                                          br 21 (;@6;)
                                                        end
                                                        block  ;; label = @27
                                                          local.get 2
                                                          i32.load8_u offset=4150
                                                          i32.const 1
                                                          i32.eq
                                                          if  ;; label = @28
                                                            local.get 2
                                                            i32.load offset=4160
                                                            local.set 0
                                                            br 1 (;@27;)
                                                          end
                                                          local.get 2
                                                          i32.const 1
                                                          i32.store8 offset=4150
                                                          local.get 2
                                                          local.get 2
                                                          i32.load offset=4156
                                                          local.get 2
                                                          i32.load offset=20
                                                          i32.const 1
                                                          i32.shr_u
                                                          i32.add
                                                          local.tee 0
                                                          i32.store offset=4156
                                                          local.get 2
                                                          local.get 0
                                                          local.get 2
                                                          i32.load offset=4152
                                                          i32.add
                                                          i32.const 7
                                                          i32.add
                                                          i32.const 3
                                                          i32.shr_u
                                                          local.tee 0
                                                          i32.store offset=4160
                                                        end
                                                        local.get 2
                                                        i32.load offset=8
                                                        local.get 0
                                                        i32.add
                                                        local.tee 0
                                                        local.get 2
                                                        i32.load offset=4
                                                        i32.gt_u
                                                        br_if 20 (;@6;)
                                                        local.get 2
                                                        local.get 0
                                                        i32.store offset=8
                                                        local.get 2
                                                        i32.const 0
                                                        i32.store offset=20
                                                        br 20 (;@6;)
                                                      end
                                                      local.get 2
                                                      v128.load offset=4392 align=8
                                                      local.set 14
                                                      local.get 2
                                                      i32.load offset=20
                                                      local.tee 0
                                                      i32.eqz
                                                      if  ;; label = @26
                                                        i32.const 1858944
                                                        local.set 7
                                                        br 18 (;@8;)
                                                      end
                                                      local.get 2
                                                      local.get 0
                                                      i32.const 1
                                                      i32.sub
                                                      local.tee 6
                                                      i32.store offset=20
                                                      local.get 2
                                                      i32.const 24
                                                      i32.add
                                                      local.tee 9
                                                      local.get 6
                                                      i32.const 3
                                                      i32.shl
                                                      i32.add
                                                      local.set 7
                                                      local.get 6
                                                      i32.eqz
                                                      br_if 17 (;@8;)
                                                      local.get 0
                                                      i32.const 2
                                                      i32.sub
                                                      local.tee 0
                                                      i32.const 1
                                                      i32.shr_u
                                                      local.set 6
                                                      local.get 9
                                                      local.get 0
                                                      i32.const 3
                                                      i32.shl
                                                      i32.add
                                                      f64.load
                                                      br 18 (;@7;)
                                                    end
                                                    local.get 2
                                                    f64.load offset=4392
                                                    local.set 12
                                                    block (result f64)  ;; label = @25
                                                      local.get 2
                                                      i32.load offset=20
                                                      local.tee 0
                                                      if  ;; label = @26
                                                        local.get 0
                                                        i32.const 1
                                                        i32.sub
                                                        local.tee 0
                                                        i32.const 1
                                                        i32.shr_u
                                                        local.set 6
                                                        local.get 2
                                                        local.get 0
                                                        i32.const 3
                                                        i32.shl
                                                        i32.add
                                                        f64.load offset=24
                                                        br 1 (;@25;)
                                                      end
                                                      local.get 2
                                                      i32.const 1
                                                      i32.store8 offset=16
                                                      i32.const 1858944
                                                      i32.const 810032
                                                      i64.load
                                                      local.tee 10
                                                      i64.store
                                                      local.get 10
                                                      f64.reinterpret_i64
                                                    end
                                                    local.set 13
                                                    local.get 5
                                                    i32.const 0
                                                    i32.store8
                                                    local.get 2
                                                    local.get 12
                                                    local.get 13
                                                    f64.add
                                                    f64.store offset=4392
                                                    local.get 2
                                                    i32.load8_u offset=4149
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 2
                                                      i32.load8_u offset=4150
                                                      i32.eqz
                                                      if  ;; label = @26
                                                        local.get 2
                                                        i32.const 1
                                                        i32.store8 offset=4150
                                                        local.get 2
                                                        local.get 2
                                                        i32.load offset=4156
                                                        local.get 6
                                                        i32.add
                                                        local.tee 0
                                                        i32.store offset=4156
                                                        local.get 2
                                                        local.get 0
                                                        local.get 2
                                                        i32.load offset=4152
                                                        i32.add
                                                        i32.const 7
                                                        i32.add
                                                        i32.const 3
                                                        i32.shr_u
                                                        i32.store offset=4160
                                                      end
                                                      local.get 2
                                                      i32.const 1
                                                      i32.store8 offset=4149
                                                    end
                                                    local.get 2
                                                    i32.const 0
                                                    i32.store offset=20
                                                    br 18 (;@6;)
                                                  end
                                                  local.get 2
                                                  f64.load offset=4400
                                                  local.set 12
                                                  block (result f64)  ;; label = @24
                                                    local.get 2
                                                    i32.load offset=20
                                                    local.tee 0
                                                    if  ;; label = @25
                                                      local.get 0
                                                      i32.const 1
                                                      i32.sub
                                                      local.tee 0
                                                      i32.const 1
                                                      i32.shr_u
                                                      local.set 6
                                                      local.get 2
                                                      local.get 0
                                                      i32.const 3
                                                      i32.shl
                                                      i32.add
                                                      f64.load offset=24
                                                      br 1 (;@24;)
                                                    end
                                                    local.get 2
                                                    i32.const 1
                                                    i32.store8 offset=16
                                                    i32.const 1858944
                                                    i32.const 810032
                                                    i64.load
                                                    local.tee 10
                                                    i64.store
                                                    local.get 10
                                                    f64.reinterpret_i64
                                                  end
                                                  local.set 13
                                                  local.get 5
                                                  i32.const 0
                                                  i32.store8
                                                  local.get 2
                                                  local.get 12
                                                  local.get 13
                                                  f64.add
                                                  f64.store offset=4400
                                                  local.get 2
                                                  i32.load8_u offset=4149
                                                  i32.eqz
                                                  if  ;; label = @24
                                                    local.get 2
                                                    i32.load8_u offset=4150
                                                    i32.eqz
                                                    if  ;; label = @25
                                                      local.get 2
                                                      i32.const 1
                                                      i32.store8 offset=4150
                                                      local.get 2
                                                      local.get 2
                                                      i32.load offset=4156
                                                      local.get 6
                                                      i32.add
                                                      local.tee 0
                                                      i32.store offset=4156
                                                      local.get 2
                                                      local.get 0
                                                      local.get 2
                                                      i32.load offset=4152
                                                      i32.add
                                                      i32.const 7
                                                      i32.add
                                                      i32.const 3
                                                      i32.shr_u
                                                      i32.store offset=4160
                                                    end
                                                    local.get 2
                                                    i32.const 1
                                                    i32.store8 offset=4149
                                                  end
                                                  local.get 2
                                                  i32.const 0
                                                  i32.store offset=20
                                                  br 17 (;@6;)
                                                end
                                                local.get 2
                                                local.get 5
                                                call $fn_4812
                                                local.get 2
                                                i32.const 0
                                                i32.store offset=20
                                                br 16 (;@6;)
                                              end
                                              local.get 2
                                              local.get 5
                                              call $fn_4811
                                              local.get 2
                                              i32.const 0
                                              i32.store offset=20
                                              br 15 (;@6;)
                                            end
                                            local.get 2
                                            local.get 5
                                            call $fn_4810
                                            local.get 2
                                            i32.const 0
                                            i32.store offset=20
                                            br 14 (;@6;)
                                          end
                                          local.get 2
                                          local.get 5
                                          call $fn_4809
                                          local.get 2
                                          i32.const 0
                                          i32.store offset=20
                                          br 13 (;@6;)
                                        end
                                        local.get 2
                                        local.get 5
                                        call $fn_4808
                                        local.get 2
                                        i32.const 0
                                        i32.store offset=20
                                        br 12 (;@6;)
                                      end
                                      local.get 2
                                      local.get 5
                                      call $fn_4807
                                      local.get 2
                                      i32.const 0
                                      i32.store offset=20
                                      br 11 (;@6;)
                                    end
                                    local.get 2
                                    local.get 5
                                    call $fn_4806
                                    local.get 2
                                    i32.const 0
                                    i32.store offset=20
                                    br 10 (;@6;)
                                  end
                                  local.get 2
                                  local.get 5
                                  call $fn_4805
                                  local.get 2
                                  i32.const 0
                                  i32.store offset=20
                                  br 9 (;@6;)
                                end
                                local.get 2
                                local.get 5
                                call $fn_4804
                                local.get 2
                                i32.const 0
                                i32.store offset=20
                                br 8 (;@6;)
                              end
                              local.get 2
                              local.get 5
                              call $fn_4803
                              local.get 2
                              i32.const 0
                              i32.store offset=20
                              br 7 (;@6;)
                            end
                            local.get 2
                            local.get 5
                            call $fn_4802
                            local.get 2
                            i32.const 0
                            i32.store offset=20
                            br 6 (;@6;)
                          end
                          local.get 2
                          local.get 5
                          call $fn_4801
                          local.get 2
                          i32.const 0
                          i32.store offset=20
                          br 5 (;@6;)
                        end
                        local.get 2
                        local.get 5
                        call $fn_4800
                        local.get 2
                        i32.const 0
                        i32.store offset=20
                        br 4 (;@6;)
                      end
                      local.get 2
                      local.get 5
                      call $fn_4799
                      local.get 2
                      i32.const 0
                      i32.store offset=20
                      br 3 (;@6;)
                    end
                    local.get 0
                    local.get 2
                    call $fn_1464
                    br 2 (;@6;)
                  end
                  local.get 2
                  i32.const 1
                  i32.store8 offset=16
                  i32.const 1858944
                  i32.const 810032
                  i64.load
                  local.tee 10
                  i64.store
                  i32.const 0
                  local.set 6
                  local.get 10
                  f64.reinterpret_i64
                end
                local.set 12
                local.get 7
                local.get 12
                f64x2.splat
                v128.load64_lane 1
                local.set 15
                local.get 5
                i32.const 0
                i32.store8
                local.get 2
                local.get 14
                local.get 15
                f64x2.add
                v128.store offset=4392 align=8
                local.get 2
                i32.load8_u offset=4149
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.load8_u offset=4150
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i32.const 1
                    i32.store8 offset=4150
                    local.get 2
                    local.get 2
                    i32.load offset=4156
                    local.get 6
                    i32.add
                    local.tee 0
                    i32.store offset=4156
                    local.get 2
                    local.get 0
                    local.get 2
                    i32.load offset=4152
                    i32.add
                    i32.const 7
                    i32.add
                    i32.const 3
                    i32.shr_u
                    i32.store offset=4160
                  end
                  local.get 2
                  i32.const 1
                  i32.store8 offset=4149
                end
                local.get 2
                i32.const 0
                i32.store offset=20
              end
              local.get 8
              i32.const 16
              i32.add
              global.set 0
            end
            local.get 5
            i32.load8_u offset=4204
            i32.const 1
            i32.eq
            if  ;; label = @5
              local.get 5
              i32.load offset=44
              local.set 6
              br 2 (;@3;)
            end
            local.get 5
            i32.load8_u offset=56
            local.get 5
            i32.load offset=48
            local.tee 2
            local.get 5
            i32.load offset=44
            local.tee 6
            i32.gt_u
            i32.or
            i32.const 1
            i32.and
            br_if 1 (;@3;)
            local.get 4
            i32.const 1
            i32.sub
            local.tee 4
            i32.eqz
            br_if 1 (;@3;)
            local.get 5
            i32.load8_u offset=4188
            i32.eqz
            br_if 0 (;@4;)
          end
          i32.const 0
          local.set 6
          i32.const 0
          local.set 4
          i32.const 0
          local.set 2
          local.get 5
          f64.load offset=24
          local.tee 12
          local.get 5
          f64.load offset=8
          local.tee 13
          f64.gt
          if  ;; label = @4
            local.get 12
            local.get 13
            f64.const 0x1p-1 (;=0.5;)
            f64.add
            f64.floor
            i32.trunc_sat_f64_s
            local.tee 2
            f64.convert_i32_s
            f64.sub
            f64.const 0x1p-1 (;=0.5;)
            f64.add
            f64.floor
            i32.trunc_sat_f64_s
            local.set 4
          end
          i32.const 0
          local.set 0
          local.get 5
          f64.load offset=32
          local.tee 12
          local.get 5
          f64.load offset=16
          local.tee 13
          f64.gt
          if  ;; label = @4
            local.get 13
            local.get 12
            f64.const 0x1p-1 (;=0.5;)
            f64.add
            f64.floor
            i32.trunc_sat_f64_s
            local.tee 0
            f64.convert_i32_s
            f64.sub
            f64.const 0x1p-1 (;=0.5;)
            f64.add
            f64.floor
            i32.trunc_sat_f64_s
            local.set 6
          end
          local.get 1
          i64.load offset=80
          local.set 10
          local.get 3
          local.get 1
          i64.load offset=88
          local.tee 11
          local.get 0
          i64.extend_i32_u
          i64.extend16_s
          i64.mul
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          f32.convert_i32_s
          f32.const 0x1p-1 (;=0.5;)
          f32.add
          f32.floor
          i32.trunc_sat_f32_s
          local.tee 1
          i32.store offset=4
          local.get 3
          local.get 10
          local.get 2
          i64.extend_i32_u
          i64.extend16_s
          i64.mul
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          f32.convert_i32_s
          f32.const 0x1p-1 (;=0.5;)
          f32.add
          f32.floor
          i32.trunc_sat_f32_s
          local.tee 8
          i32.store
          local.get 3
          local.get 11
          local.get 0
          local.get 6
          i32.add
          i64.extend_i32_u
          i64.extend16_s
          i64.mul
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          f32.convert_i32_s
          f32.const 0x1p-1 (;=0.5;)
          f32.add
          f32.floor
          local.get 1
          f32.convert_i32_s
          f32.sub
          i32.trunc_sat_f32_s
          i32.store offset=12
          local.get 3
          local.get 10
          local.get 2
          local.get 4
          i32.add
          i64.extend_i32_u
          i64.extend16_s
          i64.mul
          i64.const 32768
          i64.add
          i64.const 16
          i64.shr_u
          i32.wrap_i64
          f32.convert_i32_s
          f32.const 0x1p-1 (;=0.5;)
          f32.add
          f32.floor
          local.get 8
          f32.convert_i32_s
          f32.sub
          i32.trunc_sat_f32_s
          i32.store offset=8
          i32.const 1
          br 1 (;@2;)
        end
        local.get 5
        local.get 6
        i32.const 1
        i32.add
        i32.store offset=48
        i32.const 0
      end
      local.set 6
      local.get 5
      i32.load offset=4468
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.const 0
      call $fn_242
      if  ;; label = @2
        local.get 0
        i32.const 0
        i32.store offset=4
      end
      local.get 5
      i32.load offset=4472
      i32.const 0
      local.get 0
      i32.atomic.rmw.cmpxchg
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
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
      local.get 0
      call $free
    end
    local.get 5
    i32.const 4496
    i32.add
    global.set 0
    local.get 6)
  ;; Function 4816
  ;; Public source: OT::cff2::accelerator_t::get_extents(hb_font_t*, unsigned int, hb_glyph_extents_t*) const | third_party/externals/harfbuzz/src/hb-ot-cff2-table.cc | match: exact
  (func $fn_4816 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i64.load offset=116 align=4
    local.set 5
    local.get 4
    i32.const 0
    i32.store offset=28
    local.get 4
    i32.const 0
    i32.store offset=16
    local.get 4
    local.get 5
    i64.const 32
    i64.rotl
    local.tee 5
    i64.store offset=20 align=4
    local.get 4
    local.get 5
    i64.store offset=8
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    i32.const 8
    i32.add
    call $fn_4815
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 4817
  ;; Public source: hb_blob_t* hb_sanitize_context_t::sanitize_blob<OT::MVAR>(hb_blob_t*) | third_party/externals/harfbuzz/src/hb-ot-metrics.cc (shared by several files) | match: close
  (func $fn_4817 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.atomic.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 1
    local.set 4
    local.get 0
    i32.const 0
    i32.store8 offset=28
    local.get 0
    local.get 1
    i32.store offset=32
    block  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.set 3
        local.get 0
        i32.load offset=8
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      local.get 4
      i32.load offset=12
      local.tee 3
      i32.store offset=4
      local.get 0
      local.get 3
      local.get 4
      i32.load offset=16
      i32.add
      local.tee 2
      i32.store offset=8
    end
    local.get 0
    local.get 2
    local.get 3
    i32.sub
    local.tee 2
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    local.get 2
    i32.const 67108863
    i32.gt_u
    if (result i32)  ;; label = @1
      i32.const 1073741823
    else
      i32.const 1073741823
      i32.const 16384
      local.get 2
      i32.const 6
      i32.shl
      local.tee 2
      local.get 2
      i32.const 16384
      i32.le_u
      select
      local.tee 2
      local.get 2
      i32.const 1073741823
      i32.ge_u
      select
    end
    i32.store offset=16
    local.get 3
    i32.eqz
    if  ;; label = @1
      local.get 4
      call $via_font_collection_clear_caches_210
      local.get 0
      i32.const 0
      i32.store offset=32
      local.get 0
      i32.const 0
      i32.store offset=12
      local.get 0
      i64.const 0
      i64.store offset=4 align=4
      local.get 1
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 6
      local.get 3
      local.get 0
      i32.load offset=4
      local.tee 7
      i32.sub
      i32.lt_u
      local.tee 8
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 4
      local.get 3
      i32.sub
      local.tee 2
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      i32.load16_u align=1
      i32.const 256
      i32.ne
      br_if 0 (;@1;)
      local.get 8
      br_if 0 (;@1;)
      local.get 2
      i32.const 12
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      i32.load16_u offset=6 align=1
      local.tee 2
      i32.const 8
      i32.shl
      local.get 2
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      i32.const 8
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      i32.const 10
      i32.add
      local.tee 2
      local.get 7
      i32.sub
      local.get 6
      i32.gt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 2
      i32.sub
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      i32.load16_u align=1
      local.tee 2
      if  ;; label = @2
        local.get 3
        local.get 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.add
        local.get 0
        call $fn_1316
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=12
      local.get 3
      i32.const 12
      i32.add
      local.tee 4
      local.get 0
      i32.load offset=4
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      i32.load16_u offset=6 align=1
      local.tee 2
      i32.const 8
      i32.shl
      local.get 2
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.get 3
      i32.load16_u offset=8 align=1
      local.tee 3
      i32.const 8
      i32.shl
      local.get 3
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      i32.mul
      local.tee 3
      local.get 0
      i32.load offset=8
      local.get 4
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=16
      local.get 3
      i32.sub
      local.tee 3
      i32.store offset=16
      local.get 3
      i32.const 0
      i32.gt_s
      local.set 5
    end
    local.get 0
    i32.load offset=32
    call $via_font_collection_clear_caches_210
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 5
    if  ;; label = @1
      local.get 1
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.atomic.store8 offset=4
      end
      local.get 1
      return
    end
    local.get 1
    call $via_font_collection_clear_caches_210
    i32.const 810032)
  ;; Function 4818
  ;; Public source: hb_lazy_loader_t<hb_draw_funcs_t, OT::hb_transforming_pen_funcs_lazy_loader_t, void, 0u, hb_draw_funcs_t>::do_destroy(hb_draw_funcs_t*) | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc | match: exact
  (func $fn_4818 (type 0) (param i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1824964
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      call $fn_4826
    end)
  ;; Function 4819
  ;; Public source: hb_outline_t::translate(float, float) | third_party/externals/harfbuzz/src/hb-outline.cc | match: exact
  (func $fn_4819 (type 31) (param i32 f32 f32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8
      local.tee 4
      local.set 0
      local.get 3
      i32.const 12
      i32.mul
      local.tee 5
      i32.const 12
      i32.sub
      local.tee 6
      i32.const 12
      i32.div_u
      local.tee 3
      i32.const 3
      i32.and
      i32.const 3
      i32.ne
      if  ;; label = @2
        local.get 3
        i32.const 1
        i32.add
        i32.const 3
        i32.and
        local.set 7
        i32.const 0
        local.set 3
        loop  ;; label = @3
          local.get 0
          local.get 1
          local.get 0
          f32.load
          f32.add
          f32.store
          local.get 0
          local.get 2
          local.get 0
          f32.load offset=4
          f32.add
          f32.store offset=4
          local.get 0
          i32.const 12
          i32.add
          local.set 0
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 7
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 6
      i32.const 35
      i32.le_u
      br_if 0 (;@1;)
      local.get 4
      local.get 5
      i32.add
      local.set 4
      loop  ;; label = @2
        local.get 0
        local.get 1
        local.get 0
        f32.load
        f32.add
        f32.store
        local.get 0
        local.get 2
        local.get 0
        f32.load offset=4
        f32.add
        f32.store offset=4
        local.get 0
        local.get 1
        local.get 0
        f32.load offset=12
        f32.add
        f32.store offset=12
        local.get 0
        local.get 2
        local.get 0
        f32.load offset=16
        f32.add
        f32.store offset=16
        local.get 0
        local.get 1
        local.get 0
        f32.load offset=24
        f32.add
        f32.store offset=24
        local.get 0
        local.get 2
        local.get 0
        f32.load offset=28
        f32.add
        f32.store offset=28
        local.get 0
        local.get 1
        local.get 0
        f32.load offset=36
        f32.add
        f32.store offset=36
        local.get 0
        local.get 2
        local.get 0
        f32.load offset=40
        f32.add
        f32.store offset=40
        local.get 0
        i32.const 48
        i32.add
        local.tee 0
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4820
  ;; Initial table slot: 4534, 4535
  (func $fn_4820 (type 22) (param i32 i32 i32 f32 f32 f32 f32 f32 f32 i32)
    local.get 1
    call $fn_2388)
  ;; Function 4821
  ;; Initial table slot: 4526, 4549
  (func $fn_4821 (type 4) (param i32 i32 i32)
    local.get 1
    i32.load offset=4
    local.tee 0
    if  ;; label = @1
      local.get 1
      local.get 0
      i32.const 1
      i32.sub
      i32.store offset=4
    end)
  ;; Function 4822
  ;; Public source: hb_lazy_loader_t<hb_paint_funcs_t, hb_paint_bounded_funcs_lazy_loader_t, void, 0u, hb_paint_funcs_t>::do_destroy(hb_paint_funcs_t*) | third_party/externals/harfbuzz/src/hb-paint-bounded.cc | match: close
  (func $fn_4822 (type 0) (param i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      local.tee 1
      br_if 0 (;@1;)
      local.get 0
      i32.const 1824888
      i32.eq
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
        local.get 0
        i32.atomic.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.const -57005
        i32.atomic.store
        local.get 0
        i32.atomic.load offset=8
        local.tee 1
        if  ;; label = @3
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
        block  ;; label = @3
          local.get 0
          i32.load offset=72
          local.tee 1
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 1
            br 1 (;@3;)
          end
          local.get 1
          i32.load
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
            local.get 0
            i32.load offset=72
            local.set 1
          end
          local.get 1
          i32.load offset=4
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=4
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
            local.get 0
            i32.load offset=72
            local.set 1
          end
          local.get 1
          i32.load offset=8
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=8
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
            local.get 0
            i32.load offset=72
            local.set 1
          end
          local.get 1
          i32.load offset=12
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=12
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
            local.get 0
            i32.load offset=72
            local.set 1
          end
          local.get 1
          i32.load offset=16
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=16
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
            local.get 0
            i32.load offset=72
            local.set 1
          end
          local.get 1
          i32.load offset=20
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=20
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
            local.get 0
            i32.load offset=72
            local.set 1
          end
          local.get 1
          i32.load offset=24
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=24
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
            local.get 0
            i32.load offset=72
            local.set 1
          end
          local.get 1
          i32.load offset=28
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=28
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
            local.get 0
            i32.load offset=72
            local.set 1
          end
          local.get 1
          i32.load offset=32
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=32
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
            local.get 0
            i32.load offset=72
            local.set 1
          end
          local.get 1
          i32.load offset=36
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=36
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
            local.get 0
            i32.load offset=72
            local.set 1
          end
          local.get 1
          i32.load offset=40
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=40
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
            local.get 0
            i32.load offset=72
            local.set 1
          end
          local.get 1
          i32.load offset=44
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=44
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
            local.get 0
            i32.load offset=72
            local.set 1
          end
          local.get 1
          i32.load offset=48
          local.tee 2
          if  ;; label = @4
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=48
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
            local.get 0
            i32.load offset=72
            local.set 1
          end
          local.get 1
          i32.load offset=52
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=68
          local.tee 1
          if (result i32)  ;; label = @4
            local.get 1
            i32.load offset=52
          else
            i32.const 0
          end
          local.get 2
          call_indirect (type 0)
          local.get 0
          i32.load offset=72
          local.set 1
        end
        local.get 1
        call $free
        local.get 0
        i32.load offset=68
        call $free
        local.get 0
        call $free
      end
    end)
  ;; Function 4823
  ;; Public source: hb_paint_extents_get_funcs() | third_party/externals/harfbuzz/src/hb-paint-extents.cc | match: likely
  (func $fn_4823 (type 19) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      i32.const 1858912
      i32.atomic.load
      local.tee 0
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          call $fn_4836
          local.tee 0
          i32.atomic.load8_u offset=4
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            i32.load offset=72
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
          end
          local.get 0
          i32.const 4525
          i32.store offset=12
          local.get 0
          i32.load offset=68
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 0
          i32.load offset=72
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          i32.store
        end
        block  ;; label = @3
          local.get 0
          i32.atomic.load8_u offset=4
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            i32.load offset=72
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=68
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=4
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
          end
          local.get 0
          i32.const 4526
          i32.store offset=16
          local.get 0
          i32.load offset=68
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store offset=4
          end
          local.get 0
          i32.load offset=72
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          i32.store offset=4
        end
        local.get 0
        i32.const 4527
        call $fn_4846
        local.get 0
        i32.const 4528
        call $fn_4845
        local.get 0
        i32.const 4529
        call $fn_4844
        local.get 0
        i32.const 4530
        call $fn_4838
        local.get 0
        i32.const 4531
        call $fn_4837
        local.get 0
        i32.const 4532
        call $fn_4843
        local.get 0
        i32.const 4533
        call $fn_4842
        local.get 0
        i32.const 4534
        call $fn_4841
        local.get 0
        i32.const 4535
        call $fn_4840
        local.get 0
        i32.const 4536
        call $fn_4839
        local.get 0
        i32.atomic.load8_u offset=4
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.atomic.store8 offset=4
        end
        i32.const 1858912
        i32.const 0
        local.get 0
        i32.const 1824888
        local.get 0
        select
        local.tee 0
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        call $fn_4822
        i32.const 1858912
        i32.atomic.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    local.get 0)
  ;; Function 4824
  ;; Public source: hb_draw_extents_move_to(hb_draw_funcs_t*, void*, hb_draw_state_t*, float, float, void*) | third_party/externals/harfbuzz/src/hb-draw.cc | match: exact
  ;; Initial table slot: 4521, 4522
  (func $fn_4824 (type 23) (param i32 i32 i32 f32 f32 i32)
    (local f32 f32)
    local.get 1
    f32.load
    local.tee 6
    local.get 1
    f32.load offset=8
    local.tee 7
    f32.gt
    if  ;; label = @1
      local.get 1
      local.get 4
      f32.store offset=12
      local.get 1
      local.get 3
      f32.store
      local.get 1
      local.get 3
      f32.store offset=8
      local.get 1
      local.get 4
      f32.store offset=4
      return
    end
    local.get 1
    local.get 6
    local.get 3
    local.get 3
    local.get 6
    f32.ge
    select
    f32.store
    local.get 1
    local.get 7
    local.get 3
    local.get 3
    local.get 7
    f32.le
    select
    f32.store offset=8
    local.get 1
    local.get 1
    f32.load offset=4
    local.tee 3
    local.get 4
    local.get 3
    local.get 4
    f32.le
    select
    f32.store offset=4
    local.get 1
    local.get 1
    f32.load offset=12
    local.tee 3
    local.get 4
    local.get 3
    local.get 4
    f32.ge
    select
    f32.store offset=12)
  ;; Function 4825
  ;; Public source: hb_draw_extents_get_funcs() | third_party/externals/harfbuzz/src/hb-draw.cc | match: likely
  (func $fn_4825 (type 19) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      i32.const 1858908
      i32.atomic.load
      local.tee 0
      br_if 0 (;@1;)
      loop  ;; label = @2
        block  ;; label = @3
          i32.const 1
          i32.const 40
          call $fn_289
          local.tee 0
          i32.eqz
          if  ;; label = @4
            i32.const 1824964
            local.set 0
            br 1 (;@3;)
          end
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=4 align=4
          local.get 0
          i32.const 0
          i32.store offset=36
          local.get 0
          v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
          v128.store offset=20 align=4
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
          local.get 0
          i32.const 1824992
          i32.load
          i32.store offset=28
          local.get 0
          i32.const 1824976
          v128.load align=4
          v128.store offset=12 align=4
        end
        block  ;; label = @3
          local.get 0
          i32.atomic.load8_u offset=4
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            i32.load offset=36
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=32
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
          end
          local.get 0
          i32.const 4521
          i32.store offset=12
          local.get 0
          i32.load offset=32
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 0
          i32.load offset=36
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          i32.store
        end
        block  ;; label = @3
          local.get 0
          i32.atomic.load8_u offset=4
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            i32.load offset=36
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=32
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=4
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
          end
          local.get 0
          i32.const 4522
          i32.store offset=16
          local.get 0
          i32.load offset=32
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store offset=4
          end
          local.get 0
          i32.load offset=36
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          i32.store offset=4
        end
        block  ;; label = @3
          local.get 0
          i32.atomic.load8_u offset=4
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            i32.load offset=36
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=8
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=32
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=8
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
          end
          local.get 0
          i32.const 4523
          i32.store offset=20
          local.get 0
          i32.load offset=32
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store offset=8
          end
          local.get 0
          i32.load offset=36
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          i32.store offset=8
        end
        block  ;; label = @3
          local.get 0
          i32.atomic.load8_u offset=4
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 0
            i32.load offset=36
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=12
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=32
            local.tee 1
            if (result i32)  ;; label = @5
              local.get 1
              i32.load offset=12
            else
              i32.const 0
            end
            local.get 2
            call_indirect (type 0)
          end
          local.get 0
          i32.const 4524
          i32.store offset=24
          local.get 0
          i32.load offset=32
          local.tee 1
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store offset=12
          end
          local.get 0
          i32.load offset=36
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.const 0
          i32.store offset=12
        end
        local.get 0
        i32.atomic.load8_u offset=4
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.atomic.store8 offset=4
        end
        block  ;; label = @3
          local.get 0
          if  ;; label = @4
            i32.const 1858908
            i32.const 0
            local.get 0
            i32.atomic.rmw.cmpxchg
            i32.eqz
            br_if 3 (;@1;)
            local.get 0
            i32.const 1824964
            i32.eq
            br_if 1 (;@3;)
            local.get 0
            call $fn_4826
            br 1 (;@3;)
          end
          i32.const 1858908
          i32.const 0
          i32.const 1824964
          local.tee 0
          i32.atomic.rmw.cmpxchg
          i32.eqz
          br_if 2 (;@1;)
        end
        i32.const 1858908
        i32.atomic.load
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    local.get 0)
  ;; Function 4826
  ;; Public source: hb_draw_funcs_destroy | third_party/externals/harfbuzz/src/hb-draw.cc | match: likely
  (func $fn_4826 (type 0) (param i32)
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
      block  ;; label = @2
        local.get 0
        i32.load offset=36
        local.tee 1
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 1
          br 1 (;@2;)
        end
        local.get 1
        i32.load
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 1
          if (result i32)  ;; label = @4
            local.get 1
            i32.load
          else
            i32.const 0
          end
          local.get 2
          call_indirect (type 0)
          local.get 0
          i32.load offset=36
          local.set 1
        end
        local.get 1
        i32.load offset=4
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 1
          if (result i32)  ;; label = @4
            local.get 1
            i32.load offset=4
          else
            i32.const 0
          end
          local.get 2
          call_indirect (type 0)
          local.get 0
          i32.load offset=36
          local.set 1
        end
        local.get 1
        i32.load offset=8
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 1
          if (result i32)  ;; label = @4
            local.get 1
            i32.load offset=8
          else
            i32.const 0
          end
          local.get 2
          call_indirect (type 0)
          local.get 0
          i32.load offset=36
          local.set 1
        end
        local.get 1
        i32.load offset=12
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 1
          if (result i32)  ;; label = @4
            local.get 1
            i32.load offset=12
          else
            i32.const 0
          end
          local.get 2
          call_indirect (type 0)
          local.get 0
          i32.load offset=36
          local.set 1
        end
        local.get 1
        i32.load offset=16
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        local.tee 1
        if (result i32)  ;; label = @3
          local.get 1
          i32.load offset=16
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
        local.get 0
        i32.load offset=36
        local.set 1
      end
      local.get 1
      call $free
      local.get 0
      i32.load offset=32
      call $free
      local.get 0
      call $free
    end)
  ;; Function 4827
  ;; Public source: hb_draw_funcs_create | third_party/externals/harfbuzz/src/hb-draw.cc | match: likely
  (func $fn_4827 (type 19) (result i32)
    (local i32)
    i32.const 1
    i32.const 40
    call $fn_289
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 1824964
      return
    end
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=4 align=4
    local.get 0
    i32.const 0
    i32.store offset=36
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=20 align=4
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
    local.get 0
    i32.const 1824992
    i32.load
    i32.store offset=28
    local.get 0
    i32.const 1824976
    v128.load align=4
    v128.store offset=12 align=4
    local.get 0)
  ;; Function 4828
  ;; Public source: hb_draw_funcs_set_close_path_func | third_party/externals/harfbuzz/src/hb-draw.cc | match: likely
  (func $fn_4828 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=36
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=16
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=16
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4520
      local.get 1
      select
      i32.store offset=28
      local.get 0
      i32.load offset=32
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=16
      end
      local.get 0
      i32.load offset=36
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=16
    end)
  ;; Function 4829
  ;; Public source: hb_draw_funcs_set_cubic_to_func | third_party/externals/harfbuzz/src/hb-draw.cc | match: likely
  (func $fn_4829 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=36
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=12
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=12
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4519
      local.get 1
      select
      i32.store offset=24
      local.get 0
      i32.load offset=32
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=12
      end
      local.get 0
      i32.load offset=36
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=12
    end)
  ;; Function 4830
  ;; Public source: hb_draw_funcs_set_quadratic_to_func | third_party/externals/harfbuzz/src/hb-draw.cc | match: likely
  (func $fn_4830 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=36
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=8
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=8
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4518
      local.get 1
      select
      i32.store offset=20
      local.get 0
      i32.load offset=32
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=8
      end
      local.get 0
      i32.load offset=36
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=8
    end)
  ;; Function 4831
  ;; Public source: hb_draw_funcs_set_line_to_func | third_party/externals/harfbuzz/src/hb-draw.cc | match: likely
  (func $fn_4831 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=36
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=4
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=4
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4517
      local.get 1
      select
      i32.store offset=16
      local.get 0
      i32.load offset=32
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=4
      end
      local.get 0
      i32.load offset=36
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=4
    end)
  ;; Function 4832
  ;; Initial table slot: 4516, 4517
  (func $fn_4832 (type 23) (param i32 i32 i32 f32 f32 i32))
  ;; Function 4833
  ;; Public source: hb_draw_funcs_set_move_to_func | third_party/externals/harfbuzz/src/hb-draw.cc | match: likely
  (func $fn_4833 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=36
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=32
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4516
      local.get 1
      select
      i32.store offset=12
      local.get 0
      i32.load offset=32
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store
      end
      local.get 0
      i32.load offset=36
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store
    end)
  ;; Function 4834
  ;; Public source: hb_paint_pop_transform | third_party/externals/harfbuzz/src/hb-paint.cc | match: exact
  (func $fn_4834 (type 2) (param i32 i32)
    (local i32 i32)
    local.get 0
    i32.load offset=16
    local.set 2
    local.get 0
    i32.load offset=68
    local.tee 3
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 1
      i32.const 0
      local.get 2
      call_indirect (type 4)
      return
    end
    local.get 0
    local.get 1
    local.get 3
    i32.load offset=4
    local.get 2
    call_indirect (type 4))
  ;; Function 4835
  ;; Public source: hb_paint_push_transform | third_party/externals/harfbuzz/src/hb-paint.cc | match: exact
  (func $fn_4835 (type 34) (param i32 i32 f32)
    (local i32)
    local.get 0
    i32.load offset=12
    local.set 3
    local.get 0
    local.get 1
    f32.const 0x1p+0 (;=1;)
    f32.const 0x0p+0 (;=0;)
    local.get 2
    f32.const 0x1p+0 (;=1;)
    f32.const 0x0p+0 (;=0;)
    f32.const 0x0p+0 (;=0;)
    local.get 0
    i32.load offset=68
    local.tee 0
    if (result i32)  ;; label = @1
      local.get 0
      i32.load
    else
      i32.const 0
    end
    local.get 3
    call_indirect (type 39))
  ;; Function 4836
  ;; Public source: hb_paint_funcs_create | third_party/externals/harfbuzz/src/hb-paint.cc | match: likely
  (func $fn_4836 (type 19) (result i32)
    (local i32)
    i32.const 1
    i32.const 76
    call $fn_289
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 1824888
      return
    end
    local.get 0
    i32.const 4
    i32.add
    i32.const 0
    i32.const 72
    memory.fill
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
    local.get 0
    i32.const 1824948
    i64.load align=4
    i64.store offset=60 align=4
    local.get 0
    i32.const 1824932
    v128.load align=4
    v128.store offset=44 align=4
    local.get 0
    i32.const 1824916
    v128.load align=4
    v128.store offset=28 align=4
    local.get 0
    i32.const 1824900
    v128.load align=4
    v128.store offset=12 align=4
    local.get 0)
  ;; Function 4837
  ;; Public source: hb_paint_funcs_set_pop_group_func | third_party/externals/harfbuzz/src/hb-paint.cc | match: likely
  (func $fn_4837 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=48
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=68
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=48
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4513
      local.get 1
      select
      i32.store offset=60
      local.get 0
      i32.load offset=68
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=48
      end
      local.get 0
      i32.load offset=72
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=48
    end)
  ;; Function 4838
  ;; Public source: hb_paint_funcs_set_push_group_func | third_party/externals/harfbuzz/src/hb-paint.cc | match: likely
  (func $fn_4838 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=44
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=68
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=44
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4512
      local.get 1
      select
      i32.store offset=56
      local.get 0
      i32.load offset=68
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=44
      end
      local.get 0
      i32.load offset=72
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=44
    end)
  ;; Function 4839
  ;; Public source: hb_paint_funcs_set_sweep_gradient_func | third_party/externals/harfbuzz/src/hb-paint.cc | match: likely
  (func $fn_4839 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=40
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=68
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=40
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4511
      local.get 1
      select
      i32.store offset=52
      local.get 0
      i32.load offset=68
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=40
      end
      local.get 0
      i32.load offset=72
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=40
    end)
  ;; Function 4840
  ;; Public source: hb_paint_funcs_set_radial_gradient_func | third_party/externals/harfbuzz/src/hb-paint.cc | match: likely
  (func $fn_4840 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=36
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=68
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=36
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4510
      local.get 1
      select
      i32.store offset=48
      local.get 0
      i32.load offset=68
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=36
      end
      local.get 0
      i32.load offset=72
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=36
    end)
  ;; Function 4841
  ;; Public source: hb_paint_funcs_set_linear_gradient_func | third_party/externals/harfbuzz/src/hb-paint.cc | match: likely
  (func $fn_4841 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=32
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=68
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=32
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4509
      local.get 1
      select
      i32.store offset=44
      local.get 0
      i32.load offset=68
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=32
      end
      local.get 0
      i32.load offset=72
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=32
    end)
  ;; Function 4842
  ;; Public source: hb_paint_funcs_set_image_func | third_party/externals/harfbuzz/src/hb-paint.cc | match: likely
  (func $fn_4842 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=28
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=68
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=28
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4508
      local.get 1
      select
      i32.store offset=40
      local.get 0
      i32.load offset=68
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=28
      end
      local.get 0
      i32.load offset=72
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=28
    end)
  ;; Function 4843
  ;; Public source: hb_paint_funcs_set_color_func | third_party/externals/harfbuzz/src/hb-paint.cc | match: likely
  (func $fn_4843 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=24
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=68
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=24
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4507
      local.get 1
      select
      i32.store offset=36
      local.get 0
      i32.load offset=68
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=24
      end
      local.get 0
      i32.load offset=72
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=24
    end)
  ;; Function 4844
  ;; Public source: hb_paint_funcs_set_pop_clip_func | third_party/externals/harfbuzz/src/hb-paint.cc | match: likely
  (func $fn_4844 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=20
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=68
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=20
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4506
      local.get 1
      select
      i32.store offset=32
      local.get 0
      i32.load offset=68
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=20
      end
      local.get 0
      i32.load offset=72
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=20
    end)
  ;; Function 4845
  ;; Public source: hb_paint_funcs_set_push_clip_rectangle_func | third_party/externals/harfbuzz/src/hb-paint.cc | match: likely
  (func $fn_4845 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=16
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=68
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=16
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4505
      local.get 1
      select
      i32.store offset=28
      local.get 0
      i32.load offset=68
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=16
      end
      local.get 0
      i32.load offset=72
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=16
    end)
  ;; Function 4846
  ;; Public source: hb_paint_funcs_set_push_clip_glyph_func | third_party/externals/harfbuzz/src/hb-paint.cc | match: likely
  (func $fn_4846 (type 2) (param i32 i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 1
        br_if 0 (;@2;)
      end
      block  ;; label = @2
        local.get 0
        i32.load offset=72
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 2
        i32.load offset=12
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=68
        local.tee 3
        if (result i32)  ;; label = @3
          local.get 3
          i32.load offset=12
        else
          i32.const 0
        end
        local.get 2
        call_indirect (type 0)
      end
      local.get 0
      local.get 1
      i32.const 4504
      local.get 1
      select
      i32.store offset=24
      local.get 0
      i32.load offset=68
      local.tee 1
      if  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=12
      end
      local.get 0
      i32.load offset=72
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 0
      i32.store offset=12
    end)
  ;; Function 4847
  ;; Public source: compose_khmer(hb_ot_shape_normalize_context_t const*, unsigned int, unsigned int, unsigned int*) | third_party/externals/harfbuzz/src/hb-ot-shaper-khmer.cc | match: exact
  ;; Initial table slot: 4495, 4638
  (func $fn_4847 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.tee 4
      local.get 1
      local.get 4
      i32.load offset=56
      local.get 4
      i32.load offset=24
      call_indirect (type 5)
      i32.const 31
      i32.le_u
      if  ;; label = @2
        i32.const 0
        local.set 4
        i32.const 1
        local.get 0
        i32.load offset=12
        local.tee 5
        local.get 1
        local.get 5
        i32.load offset=56
        local.get 5
        i32.load offset=24
        call_indirect (type 5)
        i32.shl
        i32.const 7168
        i32.and
        br_if 1 (;@1;)
      end
      local.get 0
      i32.load offset=12
      local.set 0
      i32.const 0
      local.set 4
      local.get 3
      i32.const 0
      i32.store
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 2
      local.get 3
      local.get 0
      i32.load offset=68
      local.get 0
      i32.load offset=36
      call_indirect (type 10)
      i32.const 0
      i32.ne
      local.set 4
    end
    local.get 4)
  ;; Function 4848
  ;; Public source: hb_buffer_t::output_info(hb_glyph_info_t const&) | third_party/externals/harfbuzz/src/hb-ot-shaper-syllabic.cc | match: exact
  (func $fn_4848 (type 2) (param i32 i32)
    (local i32)
    local.get 0
    i32.const 0
    i32.const 1
    call $fn_575
    if  ;; label = @1
      local.get 0
      i32.load offset=88
      local.get 0
      i32.load offset=76
      i32.const 20
      i32.mul
      i32.add
      local.tee 2
      local.get 1
      v128.load align=4
      v128.store align=4
      local.get 2
      local.get 1
      i32.load offset=16
      i32.store offset=16
      local.get 0
      local.get 0
      i32.load offset=76
      i32.const 1
      i32.add
      i32.store offset=76
    end)
  ;; Function 4849
  ;; Initial table slot: 4485, 4751
  (func $fn_4849 (type 3) (param i32 i32) (result i32)
    local.get 0
    i32.load
    local.tee 0
    local.get 1
    i32.load
    local.tee 1
    i32.gt_u
    local.get 0
    local.get 1
    i32.lt_u
    i32.sub)
  ;; Function 4850
  ;; Public source: hb_vector_t<hb_ot_map_builder_t::feature_info_t, false>::alloc(unsigned int, bool) | third_party/externals/harfbuzz/src/hb-ot-map.cc | match: exact
  (func $fn_4850 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.load
    local.tee 3
    i32.const 0
    i32.ge_s
    if  ;; label = @1
      block  ;; label = @2
        local.get 2
        if  ;; label = @3
          local.get 1
          local.get 0
          i32.load offset=4
          local.tee 2
          local.get 1
          local.get 2
          i32.gt_u
          select
          local.tee 2
          local.get 3
          i32.gt_u
          br_if 1 (;@2;)
          local.get 2
          local.get 3
          i32.const 2
          i32.shr_u
          i32.lt_u
          br_if 1 (;@2;)
          i32.const 1
          return
        end
        local.get 1
        local.get 3
        i32.le_u
        if  ;; label = @3
          i32.const 1
          return
        end
        local.get 3
        local.set 2
        loop  ;; label = @3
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
          br_if 0 (;@3;)
        end
      end
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 153391690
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
              i32.const 28
              i32.mul
              call $fn_229
              local.tee 1
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
            local.get 2
            i32.const 28
            i32.mul
            call $malloc
            local.tee 1
            i32.eqz
            br_if 1 (;@3;)
            local.get 0
            i32.load offset=4
            i32.const 28
            i32.mul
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
  ;; Function 4851
  ;; Public source: hb_set_add_range | third_party/externals/harfbuzz/src/hb-set.cc | match: exact
  (func $fn_4851 (type 4) (param i32 i32 i32)
    (local i32)
    local.get 0
    i32.const 12
    i32.add
    local.set 3
    local.get 0
    i32.load8_u offset=48
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 3
      local.get 1
      local.get 2
      call $fn_504
      return
    end
    local.get 3
    local.get 1
    local.get 2
    call $fn_474
    drop)
  ;; Function 4852
  ;; Public source: AAT::TrackData::sanitize(hb_sanitize_context_t*, void const*) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: close
  (func $fn_4852 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 5
      local.get 0
      local.get 1
      i32.load offset=4
      local.tee 6
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 7
      local.get 0
      i32.sub
      i32.const 8
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.tee 3
      local.get 6
      i32.sub
      local.get 5
      i32.gt_u
      br_if 0 (;@1;)
      local.get 7
      local.get 3
      i32.sub
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.load offset=4 align=1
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
      i32.add
      local.tee 3
      local.get 6
      i32.sub
      local.get 5
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u offset=2 align=1
      local.tee 8
      i32.const 8
      i32.shl
      local.get 8
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      i32.const 2
      i32.shl
      local.tee 8
      local.get 7
      local.get 3
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=16
      local.get 8
      i32.sub
      local.tee 3
      i32.store offset=16
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      i32.const 8
      i32.add
      local.tee 8
      local.get 6
      i32.sub
      local.get 5
      i32.gt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load16_u align=1
      local.tee 5
      i32.const 8
      i32.shl
      local.get 5
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.tee 6
      i32.const 3
      i32.shl
      local.tee 9
      local.get 7
      local.get 8
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 3
      local.get 9
      i32.sub
      local.tee 3
      i32.store offset=16
      local.get 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1
      local.set 4
      local.get 5
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1
      local.get 6
      local.get 6
      i32.const 1
      i32.le_u
      select
      local.set 9
      local.get 1
      i32.load offset=8
      local.set 7
      local.get 1
      i32.load offset=12
      local.set 3
      local.get 1
      i32.load offset=4
      local.set 5
      i32.const 0
      local.set 6
      loop  ;; label = @2
        local.get 3
        local.get 8
        local.get 6
        i32.const 3
        i32.shl
        i32.add
        local.tee 4
        local.get 5
        i32.sub
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 7
        local.get 4
        i32.sub
        i32.const 8
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 3
        local.get 4
        i32.const 6
        i32.add
        local.get 5
        i32.sub
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 0
        i32.load16_u offset=2 align=1
        local.set 7
        local.get 1
        i32.load offset=12
        local.tee 3
        local.get 2
        local.get 4
        i32.load16_u offset=6 align=1
        local.tee 4
        i32.const 8
        i32.shl
        local.get 4
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.add
        local.tee 4
        local.get 1
        i32.load offset=4
        local.tee 5
        i32.sub
        i32.lt_u
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 7
        i32.const 8
        i32.shl
        local.get 7
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        i32.const 1
        i32.shl
        local.tee 10
        local.get 1
        i32.load offset=8
        local.tee 7
        local.get 4
        i32.sub
        i32.gt_u
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 1
        local.get 1
        i32.load offset=16
        local.get 10
        i32.sub
        local.tee 10
        i32.store offset=16
        i32.const 0
        local.set 4
        local.get 10
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        i32.const 1
        local.set 4
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 9
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 4)
  ;; Function 4853
  ;; Public source: AAT::Lookup<OT::NumType<true, unsigned int, 4u>>::get_value(unsigned int, unsigned int) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: close
  (func $fn_4853 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load16_u align=1
                local.tee 4
                i32.const 8
                i32.shl
                local.get 4
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                br_table 0 (;@6;) 5 (;@1;) 1 (;@5;) 5 (;@1;) 4 (;@2;) 5 (;@1;) 3 (;@3;) 5 (;@1;) 2 (;@4;) 5 (;@1;)
              end
              local.get 0
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.const 2
              i32.add
              i32.const 0
              local.get 1
              local.get 2
              i32.lt_u
              select
              return
            end
            local.get 0
            i32.load16_u offset=4 align=1
            local.tee 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.set 3
            local.get 0
            i32.const 12
            i32.add
            local.set 5
            local.get 0
            i32.load16_u offset=2 align=1
            local.set 0
            block (result i32)  ;; label = @5
              local.get 2
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 8
                i32.shl
                local.get 0
                i32.const 65280
                i32.and
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.set 4
                i32.const 0
                br 1 (;@5;)
              end
              i32.const 0
              local.get 5
              local.get 0
              i32.const 8
              i32.shl
              local.get 0
              i32.const 65280
              i32.and
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.tee 4
              local.get 3
              i32.const 1
              i32.sub
              i32.mul
              i32.add
              local.tee 0
              i32.load16_u align=1
              i32.const 65535
              i32.ne
              br_if 0 (;@5;)
              drop
              i32.const -1
              i32.const 0
              local.get 0
              i32.load16_u offset=2 align=1
              i32.const 65535
              i32.eq
              select
            end
            local.set 2
            i32.const 0
            local.set 0
            block  ;; label = @5
              local.get 2
              local.get 3
              i32.add
              local.tee 2
              i32.const 0
              i32.le_s
              br_if 0 (;@5;)
              local.get 2
              i32.const 1
              i32.sub
              local.set 2
              i32.const 0
              local.set 3
              loop  ;; label = @6
                block  ;; label = @7
                  local.get 5
                  local.get 2
                  local.get 3
                  i32.add
                  i32.const 1
                  i32.shr_u
                  local.tee 7
                  local.get 4
                  i32.mul
                  i32.add
                  local.tee 0
                  i32.load16_u offset=2 align=1
                  local.tee 6
                  i32.const 8
                  i32.shl
                  local.get 6
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.get 1
                  i32.le_u
                  if  ;; label = @8
                    local.get 1
                    local.get 0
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
                    i32.le_u
                    br_if 3 (;@5;)
                    local.get 7
                    i32.const 1
                    i32.add
                    local.set 3
                    br 1 (;@7;)
                  end
                  local.get 7
                  i32.const 1
                  i32.sub
                  local.set 2
                end
                local.get 2
                local.get 3
                i32.ge_s
                br_if 0 (;@6;)
              end
              i32.const 0
              local.set 0
            end
            local.get 0
            i32.const 4
            i32.add
            i32.const 0
            local.get 0
            select
            return
          end
          local.get 1
          local.get 0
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
          local.tee 2
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 2
          i32.sub
          local.tee 1
          local.get 0
          i32.load16_u offset=4 align=1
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
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.const 6
          i32.add
          local.set 3
          br 2 (;@1;)
        end
        local.get 0
        i32.load16_u offset=4 align=1
        local.tee 2
        i32.const 8
        i32.shl
        local.get 2
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 3
        local.get 0
        i32.const 12
        i32.add
        local.set 5
        local.get 0
        i32.load16_u offset=2 align=1
        local.set 0
        block (result i32)  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 8
            i32.shl
            local.get 0
            i32.const 65280
            i32.and
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.set 4
            i32.const 0
            br 1 (;@3;)
          end
          i32.const -1
          i32.const 0
          local.get 5
          local.get 0
          i32.const 8
          i32.shl
          local.get 0
          i32.const 65280
          i32.and
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 4
          local.get 3
          i32.const 1
          i32.sub
          i32.mul
          i32.add
          i32.load16_u align=1
          i32.const 65535
          i32.eq
          select
        end
        local.set 2
        i32.const 0
        local.set 0
        block  ;; label = @3
          local.get 2
          local.get 3
          i32.add
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
          i32.const 0
          local.set 3
          loop  ;; label = @4
            block  ;; label = @5
              local.get 5
              local.get 2
              local.get 3
              i32.add
              i32.const 1
              i32.shr_u
              local.tee 7
              local.get 4
              i32.mul
              i32.add
              local.tee 0
              i32.load16_u align=1
              local.tee 6
              i32.const 8
              i32.shl
              local.get 6
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.tee 6
              local.get 1
              i32.gt_u
              if  ;; label = @6
                local.get 7
                i32.const 1
                i32.sub
                local.set 2
                br 1 (;@5;)
              end
              local.get 1
              local.get 6
              i32.eq
              br_if 2 (;@3;)
              local.get 7
              i32.const 1
              i32.add
              local.set 3
            end
            local.get 2
            local.get 3
            i32.ge_s
            br_if 0 (;@4;)
          end
          i32.const 0
          local.set 0
        end
        local.get 0
        i32.const 2
        i32.add
        i32.const 0
        local.get 0
        select
        return
      end
      local.get 0
      i32.load16_u offset=4 align=1
      local.tee 2
      i32.const 8
      i32.shl
      local.get 2
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.set 5
      local.get 0
      i32.const 12
      i32.add
      local.set 7
      local.get 0
      i32.load16_u offset=2 align=1
      local.set 4
      block (result i32)  ;; label = @2
        local.get 2
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const 8
          i32.shl
          local.get 4
          i32.const 65280
          i32.and
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.set 4
          i32.const 0
          br 1 (;@2;)
        end
        i32.const 0
        local.get 7
        local.get 4
        i32.const 8
        i32.shl
        local.get 4
        i32.const 65280
        i32.and
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.tee 4
        local.get 5
        i32.const 1
        i32.sub
        i32.mul
        i32.add
        local.tee 6
        i32.load16_u align=1
        i32.const 65535
        i32.ne
        br_if 0 (;@2;)
        drop
        i32.const -1
        i32.const 0
        local.get 6
        i32.load16_u offset=2 align=1
        i32.const 65535
        i32.eq
        select
      end
      local.get 5
      i32.add
      local.tee 2
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 1
      i32.sub
      local.set 2
      loop  ;; label = @2
        block  ;; label = @3
          local.get 7
          local.get 2
          local.get 3
          i32.add
          i32.const 1
          i32.shr_u
          local.tee 5
          local.get 4
          i32.mul
          i32.add
          local.tee 6
          i32.load16_u offset=2 align=1
          local.tee 8
          i32.const 8
          i32.shl
          local.get 8
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 8
          local.get 1
          i32.le_u
          if  ;; label = @4
            local.get 6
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
            local.get 1
            i32.lt_u
            if  ;; label = @5
              local.get 5
              i32.const 1
              i32.add
              local.set 3
              br 2 (;@3;)
            end
            local.get 0
            local.get 6
            i32.load16_u offset=4 align=1
            local.tee 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
            local.get 1
            local.get 8
            i32.sub
            i32.const 2
            i32.shl
            i32.add
            return
          end
          local.get 5
          i32.const 1
          i32.sub
          local.set 2
        end
        local.get 2
        local.get 3
        i32.ge_s
        br_if 0 (;@2;)
      end
      i32.const 0
      return
    end
    local.get 3)
  ;; Function 4854
  ;; Public source: AAT::ankr::get_anchor(unsigned int, unsigned int, unsigned int) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: likely
  (func $fn_4854 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4 align=1
    local.tee 4
    if (result i32)  ;; label = @1
      local.get 0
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
      i32.add
    else
      i32.const 810703
    end
    local.get 1
    local.get 3
    call $fn_663
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i32.const 810032
      return
    end
    local.get 0
    local.get 0
    i32.load offset=8 align=1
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
    i32.add
    local.get 3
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
    i32.add
    local.tee 1
    i32.load align=1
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
    local.get 2
    i32.le_u
    if  ;; label = @1
      i32.const 810032
      return
    end
    local.get 1
    local.get 2
    i32.const 2
    i32.shl
    i32.add
    i32.const 4
    i32.add)
  ;; Function 4855
  ;; Public source: AAT::Lookup<OT::NumType<true, unsigned int, 4u>>::sanitize(hb_sanitize_context_t*) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: exact
  (func $fn_4855 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.load offset=12
        local.get 0
        local.get 1
        i32.load offset=4
        i32.sub
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        local.get 0
        i32.sub
        i32.const 2
        i32.lt_u
        br_if 0 (;@2;)
        i32.const 1
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 0
                      i32.load16_u align=1
                      local.tee 4
                      i32.const 8
                      i32.shl
                      local.get 4
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      br_table 0 (;@9;) 6 (;@3;) 1 (;@8;) 6 (;@3;) 2 (;@7;) 6 (;@3;) 3 (;@6;) 6 (;@3;) 4 (;@5;) 6 (;@3;) 5 (;@4;) 6 (;@3;)
                    end
                    local.get 1
                    i32.load offset=36
                    local.tee 4
                    i32.const 1073741823
                    i32.gt_u
                    br_if 6 (;@2;)
                    local.get 1
                    i32.load offset=12
                    local.get 0
                    i32.const 2
                    i32.add
                    local.tee 0
                    local.get 1
                    i32.load offset=4
                    i32.sub
                    i32.lt_u
                    br_if 6 (;@2;)
                    i32.const 0
                    local.set 3
                    local.get 4
                    i32.const 2
                    i32.shl
                    local.tee 4
                    local.get 1
                    i32.load offset=8
                    local.get 0
                    i32.sub
                    i32.gt_u
                    br_if 5 (;@3;)
                    local.get 1
                    local.get 1
                    i32.load offset=16
                    local.get 4
                    i32.sub
                    local.tee 0
                    i32.store offset=16
                    local.get 0
                    i32.const 0
                    i32.gt_s
                    return
                  end
                  local.get 1
                  i32.load offset=12
                  local.tee 2
                  local.get 0
                  i32.const 2
                  i32.add
                  local.tee 3
                  local.get 1
                  i32.load offset=4
                  local.tee 6
                  i32.sub
                  i32.lt_u
                  br_if 5 (;@2;)
                  local.get 1
                  i32.load offset=8
                  local.tee 7
                  local.get 3
                  i32.sub
                  i32.const 10
                  i32.lt_u
                  br_if 5 (;@2;)
                  local.get 3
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
                  local.tee 4
                  i32.const 8
                  i32.lt_u
                  br_if 5 (;@2;)
                  local.get 0
                  i32.const 12
                  i32.add
                  local.tee 5
                  local.get 6
                  i32.sub
                  local.get 2
                  i32.gt_u
                  br_if 5 (;@2;)
                  i32.const 0
                  local.set 3
                  local.get 0
                  i32.load16_u offset=4 align=1
                  local.tee 0
                  i32.const 8
                  i32.shl
                  local.get 0
                  i32.const 8
                  i32.shr_u
                  i32.or
                  i32.const 65535
                  i32.and
                  local.get 4
                  i32.mul
                  local.tee 0
                  local.get 7
                  local.get 5
                  i32.sub
                  i32.gt_u
                  br_if 4 (;@3;)
                  br 6 (;@1;)
                end
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=12
                    local.tee 4
                    local.get 0
                    i32.const 2
                    i32.add
                    local.tee 3
                    local.get 1
                    i32.load offset=4
                    local.tee 5
                    i32.sub
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=8
                    local.tee 2
                    local.get 3
                    i32.sub
                    i32.const 10
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load16_u align=1
                    local.tee 6
                    i32.const 8
                    i32.shl
                    local.get 6
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    local.tee 6
                    i32.const 6
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 0
                    i32.const 12
                    i32.add
                    local.tee 4
                    local.get 5
                    i32.sub
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 6
                    local.get 0
                    i32.load16_u offset=4 align=1
                    local.tee 5
                    i32.const 8
                    i32.shl
                    local.get 5
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    i32.mul
                    local.tee 5
                    local.get 2
                    local.get 4
                    i32.sub
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 1
                    i32.load offset=16
                    local.get 5
                    i32.sub
                    local.tee 5
                    i32.store offset=16
                    local.get 5
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    local.get 0
                    i32.load16_u offset=4 align=1
                    local.tee 2
                    i32.const 8
                    i32.shl
                    local.get 2
                    i32.const 8
                    i32.shr_u
                    i32.or
                    i32.const 65535
                    i32.and
                    local.set 7
                    i32.const 0
                    local.set 5
                    i32.const 1
                    block (result i32)  ;; label = @9
                      i32.const 0
                      local.get 2
                      i32.eqz
                      br_if 0 (;@9;)
                      drop
                      i32.const 0
                      local.get 4
                      local.get 7
                      i32.const 1
                      i32.sub
                      local.get 3
                      i32.load16_u align=1
                      local.tee 2
                      i32.const 8
                      i32.shl
                      local.get 2
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.mul
                      i32.add
                      local.tee 2
                      i32.load16_u align=1
                      i32.const 65535
                      i32.ne
                      br_if 0 (;@9;)
                      drop
                      i32.const -1
                      i32.const 0
                      local.get 2
                      i32.load16_u offset=2 align=1
                      i32.const 65535
                      i32.eq
                      select
                    end
                    local.get 7
                    i32.add
                    local.tee 11
                    i32.eqz
                    br_if 1 (;@7;)
                    drop
                    loop  ;; label = @9
                      local.get 0
                      i32.load16_u offset=4 align=1
                      local.tee 2
                      i32.const 8
                      i32.shl
                      local.get 2
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      local.set 6
                      i32.const 0
                      local.set 7
                      local.get 1
                      i32.load offset=12
                      local.tee 10
                      block (result i32)  ;; label = @10
                        i32.const 0
                        local.get 2
                        i32.eqz
                        br_if 0 (;@10;)
                        drop
                        i32.const 0
                        local.get 4
                        local.get 6
                        i32.const 1
                        i32.sub
                        local.get 3
                        i32.load16_u align=1
                        local.tee 2
                        i32.const 8
                        i32.shl
                        local.get 2
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 65535
                        i32.and
                        i32.mul
                        i32.add
                        local.tee 2
                        i32.load16_u align=1
                        i32.const 65535
                        i32.ne
                        br_if 0 (;@10;)
                        drop
                        i32.const -1
                        i32.const 0
                        local.get 2
                        i32.load16_u offset=2 align=1
                        i32.const 65535
                        i32.eq
                        select
                      end
                      local.get 6
                      i32.add
                      local.get 5
                      i32.le_u
                      if (result i32)  ;; label = @10
                        i32.const 810032
                      else
                        local.get 4
                        local.get 5
                        local.get 3
                        i32.load16_u align=1
                        local.tee 2
                        i32.const 8
                        i32.shl
                        local.get 2
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 65535
                        i32.and
                        i32.mul
                        i32.add
                      end
                      local.tee 2
                      local.get 1
                      i32.load offset=4
                      local.tee 6
                      i32.sub
                      i32.lt_u
                      br_if 1 (;@8;)
                      local.get 1
                      i32.load offset=8
                      local.get 2
                      i32.sub
                      i32.const 6
                      i32.lt_u
                      br_if 1 (;@8;)
                      local.get 2
                      i32.load16_u align=1
                      local.tee 8
                      i32.const 8
                      i32.shl
                      local.get 8
                      i32.const 8
                      i32.shr_u
                      i32.or
                      local.tee 8
                      i32.const 65535
                      i32.and
                      local.get 2
                      i32.load16_u offset=2 align=1
                      local.tee 9
                      i32.const 8
                      i32.shl
                      local.get 9
                      i32.const 8
                      i32.shr_u
                      i32.or
                      local.tee 9
                      i32.const 65535
                      i32.and
                      i32.lt_u
                      br_if 1 (;@8;)
                      local.get 2
                      i32.const 4
                      i32.add
                      local.tee 2
                      local.get 6
                      i32.sub
                      local.get 10
                      i32.gt_u
                      br_if 1 (;@8;)
                      local.get 1
                      i32.load offset=8
                      local.get 2
                      i32.sub
                      i32.const 2
                      i32.lt_u
                      br_if 1 (;@8;)
                      local.get 0
                      local.get 2
                      i32.load16_u align=1
                      local.tee 2
                      i32.const 8
                      i32.shl
                      local.get 2
                      i32.const 8
                      i32.shr_u
                      i32.or
                      i32.const 65535
                      i32.and
                      i32.add
                      local.tee 2
                      local.get 6
                      i32.sub
                      local.get 10
                      i32.gt_u
                      br_if 1 (;@8;)
                      local.get 8
                      local.get 9
                      i32.sub
                      i32.const 65535
                      i32.and
                      i32.const 2
                      i32.shl
                      i32.const 4
                      i32.add
                      local.tee 6
                      local.get 1
                      i32.load offset=8
                      local.get 2
                      i32.sub
                      i32.gt_u
                      br_if 1 (;@8;)
                      local.get 1
                      local.get 1
                      i32.load offset=16
                      local.get 6
                      i32.sub
                      local.tee 2
                      i32.store offset=16
                      local.get 2
                      i32.const 0
                      i32.le_s
                      br_if 1 (;@8;)
                      i32.const 1
                      local.set 7
                      local.get 5
                      i32.const 1
                      i32.add
                      local.tee 5
                      local.get 11
                      i32.ne
                      br_if 0 (;@9;)
                    end
                  end
                  local.get 7
                end
                return
              end
              local.get 1
              i32.load offset=12
              local.tee 2
              local.get 0
              i32.const 2
              i32.add
              local.tee 3
              local.get 1
              i32.load offset=4
              local.tee 6
              i32.sub
              i32.lt_u
              br_if 3 (;@2;)
              local.get 1
              i32.load offset=8
              local.tee 7
              local.get 3
              i32.sub
              i32.const 10
              i32.lt_u
              br_if 3 (;@2;)
              local.get 3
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
              local.tee 4
              i32.const 6
              i32.lt_u
              br_if 3 (;@2;)
              local.get 0
              i32.const 12
              i32.add
              local.tee 5
              local.get 6
              i32.sub
              local.get 2
              i32.gt_u
              br_if 3 (;@2;)
              i32.const 0
              local.set 3
              local.get 0
              i32.load16_u offset=4 align=1
              local.tee 0
              i32.const 8
              i32.shl
              local.get 0
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              local.get 4
              i32.mul
              local.tee 0
              local.get 7
              local.get 5
              i32.sub
              i32.gt_u
              br_if 2 (;@3;)
              br 4 (;@1;)
            end
            local.get 1
            i32.load offset=12
            local.tee 3
            local.get 0
            local.get 1
            i32.load offset=4
            local.tee 4
            i32.sub
            i32.lt_u
            br_if 2 (;@2;)
            local.get 1
            i32.load offset=8
            local.tee 5
            local.get 0
            i32.sub
            i32.const 6
            i32.lt_u
            br_if 2 (;@2;)
            local.get 3
            local.get 0
            i32.const 6
            i32.add
            local.tee 2
            local.get 4
            i32.sub
            i32.lt_u
            br_if 2 (;@2;)
            i32.const 0
            local.set 3
            local.get 0
            i32.load16_u offset=4 align=1
            local.tee 0
            i32.const 8
            i32.shl
            local.get 0
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.const 2
            i32.shl
            local.tee 0
            local.get 5
            local.get 2
            i32.sub
            i32.gt_u
            br_if 1 (;@3;)
            br 3 (;@1;)
          end
          local.get 1
          i32.load offset=12
          local.tee 2
          local.get 0
          local.get 1
          i32.load offset=4
          local.tee 6
          i32.sub
          i32.lt_u
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=8
          local.tee 7
          local.get 0
          i32.sub
          i32.const 8
          i32.lt_u
          br_if 1 (;@2;)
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
          local.tee 4
          i32.const 4
          i32.gt_u
          br_if 1 (;@2;)
          local.get 0
          i32.const 8
          i32.add
          local.tee 5
          local.get 6
          i32.sub
          local.get 2
          i32.gt_u
          br_if 1 (;@2;)
          i32.const 0
          local.set 3
          local.get 0
          i32.load16_u offset=6 align=1
          local.tee 0
          i32.const 8
          i32.shl
          local.get 0
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.get 4
          i32.mul
          local.tee 0
          local.get 7
          local.get 5
          i32.sub
          i32.gt_u
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load offset=16
          local.get 0
          i32.sub
          local.tee 0
          i32.store offset=16
          local.get 0
          i32.const 0
          i32.gt_s
          local.set 3
        end
        local.get 3
        return
      end
      i32.const 0
      return
    end
    local.get 1
    local.get 1
    i32.load offset=16
    local.get 0
    i32.sub
    local.tee 0
    i32.store offset=16
    local.get 0
    i32.const 0
    i32.gt_s)
  ;; Function 4856
  ;; Public source: bool AAT::hb_aat_apply_context_t::output_glyphs<OT::HBGlyphID16>(unsigned int, OT::HBGlyphID16 const*) | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: close
  (func $fn_4856 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    i32.const 1
    local.set 9
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=85
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=88
          local.tee 7
          i32.load8_u
          i32.const 1
          i32.and
          i32.eqz
          br_if 0 (;@3;)
          local.get 7
          i32.const -1
          i32.store offset=4
          local.get 7
          local.get 2
          i32.load16_u align=1
          local.tee 6
          i32.const 8
          i32.shl
          local.get 6
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 4
          call $fn_243
          local.tee 5
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          local.set 3
          local.get 2
          local.set 6
          loop  ;; label = @4
            local.get 5
            i32.const 8
            i32.add
            local.set 8
            local.get 4
            i32.const 65024
            i32.and
            local.tee 10
            i32.const 512
            i32.add
            local.set 11
            block  ;; label = @5
              loop  ;; label = @6
                local.get 8
                local.get 4
                i32.const 3
                i32.shr_u
                i32.const 56
                i32.and
                i32.add
                local.tee 12
                local.get 12
                i64.load
                i64.const 1
                local.get 4
                i32.const 63
                i32.and
                i64.extend_i32_u
                i64.shl
                i64.or
                i64.store
                local.get 3
                i32.const 1
                i32.sub
                local.tee 3
                i32.eqz
                br_if 1 (;@5;)
                local.get 6
                i32.load16_u offset=2 align=1
                local.set 4
                local.get 6
                i32.const 2
                i32.add
                local.set 6
                local.get 4
                i32.const 8
                i32.shl
                local.get 4
                i32.const 8
                i32.shr_u
                i32.or
                i32.const 65535
                i32.and
                local.tee 4
                local.get 10
                i32.ge_u
                local.get 4
                local.get 11
                i32.lt_u
                i32.and
                br_if 0 (;@6;)
              end
              local.get 5
              i32.const -1
              i32.store
              local.get 7
              local.get 4
              call $fn_243
              local.tee 5
              br_if 1 (;@4;)
              br 2 (;@3;)
            end
          end
          local.get 5
          i32.const -1
          i32.store
        end
        local.get 1
        i32.eqz
        br_if 1 (;@1;)
      end
      i32.const 0
      local.set 6
      loop  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 6
          i32.const 1
          i32.shl
          i32.add
          local.tee 4
          i32.load16_u align=1
          local.tee 3
          i32.const 65535
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 3
            local.get 3
            i32.load offset=176
            i32.const 16777216
            i32.or
            i32.store offset=176
            local.get 3
            i32.load offset=84
            local.get 3
            i32.load offset=68
            i32.const 20
            i32.mul
            i32.add
            local.tee 3
            i32.const 16
            i32.add
            local.get 3
            i32.load16_u offset=16
            i32.const 160
            i32.and
            i32.const 2113
            i32.or
            i32.store16
            br 1 (;@3;)
          end
          local.get 0
          i32.load8_u offset=72
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          local.tee 5
          i32.load offset=68
          local.set 7
          local.get 5
          i32.load offset=84
          i32.const 0
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load offset=68
                  local.tee 8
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
                  call $fn_1685
                  i32.const 1
                  i32.sub
                  br_table 0 (;@7;) 1 (;@6;) 2 (;@5;) 3 (;@4;)
                end
                i32.const 2
                local.set 5
                br 2 (;@4;)
              end
              i32.const 4
              local.set 5
              br 1 (;@4;)
            end
            local.get 8
            local.get 3
            call $fn_1684
            i32.const 8
            i32.shl
            i32.const 8
            i32.or
            local.set 5
          end
          local.get 7
          i32.const 20
          i32.mul
          i32.add
          local.get 5
          i32.store16 offset=12
        end
        local.get 4
        i32.load16_u align=1
        local.set 3
        local.get 0
        i32.load offset=16
        local.tee 4
        i32.const 0
        i32.const 1
        call $fn_575
        local.tee 9
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 8
        block (result i32)  ;; label = @3
          local.get 4
          i32.load offset=68
          local.tee 3
          local.get 4
          i32.load offset=72
          i32.lt_u
          if  ;; label = @4
            local.get 4
            i32.load offset=76
            local.set 5
            local.get 4
            i32.load offset=88
            local.set 7
            local.get 4
            i32.load offset=84
            local.get 3
            i32.const 20
            i32.mul
            i32.add
            br 1 (;@3;)
          end
          local.get 4
          i32.load offset=88
          local.tee 7
          local.get 4
          i32.load offset=76
          local.tee 5
          i32.const 1
          i32.sub
          local.tee 3
          i32.const 0
          local.get 3
          local.get 5
          i32.le_u
          select
          i32.const 20
          i32.mul
          i32.add
        end
        local.set 3
        local.get 7
        local.get 5
        i32.const 20
        i32.mul
        i32.add
        local.tee 5
        local.get 3
        v128.load align=4
        v128.store align=4
        local.get 5
        local.get 3
        i32.load offset=16
        i32.store offset=16
        local.get 5
        local.get 8
        i32.store
        local.get 4
        local.get 4
        i32.load offset=76
        i32.const 1
        i32.add
        i32.store offset=76
        local.get 6
        i32.const 1
        i32.add
        local.tee 6
        local.get 1
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 9)
  ;; Function 4857
  ;; Public source: AAT::hb_aat_apply_context_t::replace_glyph(unsigned int) | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: exact
  (func $fn_4857 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.const 65535
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 2
      local.get 2
      i32.load offset=176
      i32.const 16777216
      i32.or
      i32.store offset=176
      local.get 2
      i32.load offset=84
      local.get 2
      i32.load offset=68
      i32.const 20
      i32.mul
      i32.add
      local.tee 2
      i32.const 16
      i32.add
      local.get 2
      i32.load16_u offset=16
      i32.const 160
      i32.and
      i32.const 2113
      i32.or
      i32.store16
    end
    block  ;; label = @1
      local.get 0
      i32.load8_u offset=85
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 1
      i32.const -1
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=88
      local.tee 2
      i32.load8_u
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.const -1
      i32.store offset=4
      local.get 2
      local.get 1
      call $fn_243
      local.tee 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 1
      i32.const 3
      i32.shr_u
      i32.const 56
      i32.and
      i32.add
      local.tee 3
      local.get 3
      i64.load offset=8
      i64.const 1
      local.get 1
      i32.const 63
      i32.and
      i64.extend_i32_u
      i64.shl
      i64.or
      i64.store offset=8
      local.get 2
      i32.const -1
      i32.store
    end
    local.get 0
    i32.load8_u offset=72
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 2
      i32.load offset=68
      local.set 3
      local.get 2
      i32.load offset=84
      i32.const 0
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=68
              local.tee 5
              local.get 1
              call $fn_1685
              i32.const 1
              i32.sub
              br_table 0 (;@5;) 1 (;@4;) 2 (;@3;) 3 (;@2;)
            end
            i32.const 2
            local.set 2
            br 2 (;@2;)
          end
          i32.const 4
          local.set 2
          br 1 (;@2;)
        end
        local.get 5
        local.get 1
        call $fn_1684
        i32.const 8
        i32.shl
        i32.const 8
        i32.or
        local.set 2
      end
      local.get 3
      i32.const 20
      i32.mul
      i32.add
      local.get 2
      i32.store16 offset=12
    end
    local.get 0
    i32.load offset=16
    local.tee 0
    i32.const 1
    i32.const 1
    call $fn_575
    local.tee 5
    if  ;; label = @1
      block (result i32)  ;; label = @2
        local.get 0
        i32.load offset=68
        local.tee 2
        local.get 0
        i32.load offset=72
        i32.lt_u
        if  ;; label = @3
          local.get 0
          i32.load offset=76
          local.set 3
          local.get 0
          i32.load offset=88
          local.set 4
          local.get 0
          i32.load offset=84
          local.get 2
          i32.const 20
          i32.mul
          i32.add
          br 1 (;@2;)
        end
        local.get 0
        i32.load offset=88
        local.tee 4
        local.get 0
        i32.load offset=76
        local.tee 3
        i32.const 1
        i32.sub
        local.tee 2
        i32.const 0
        local.get 2
        local.get 3
        i32.le_u
        select
        i32.const 20
        i32.mul
        i32.add
      end
      local.set 2
      local.get 4
      local.get 3
      i32.const 20
      i32.mul
      i32.add
      local.tee 3
      local.get 2
      v128.load align=4
      v128.store align=4
      local.get 3
      local.get 2
      i32.load offset=16
      i32.store offset=16
      local.get 3
      local.get 1
      i32.store
      local.get 0
      local.get 0
      i32.load offset=68
      i32.const 1
      i32.add
      i32.store offset=68
      local.get 0
      local.get 0
      i32.load offset=76
      i32.const 1
      i32.add
      i32.store offset=76
    end
    local.get 5)
  ;; Function 4858
  ;; Public source: AAT::NoncontextualSubtable<AAT::ExtendedTypes>::apply(AAT::hb_aat_apply_context_t*) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: close
  (func $fn_4858 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 1
    i32.load offset=12
    local.tee 2
    i32.atomic.load offset=20
    local.tee 6
    i32.const -1
    i32.eq
    if  ;; label = @1
      local.get 2
      call $fn_318
      local.set 6
    end
    local.get 1
    i32.load offset=16
    local.tee 2
    i32.load offset=72
    local.set 7
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 1
      i32.load offset=76
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 3
      i32.load offset=4
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      drop
      local.get 3
      i32.load offset=8
    end
    local.set 4
    local.get 7
    if  ;; label = @1
      local.get 2
      i32.load offset=84
      local.set 8
      loop  ;; label = @2
        i32.const 0
        local.set 3
        block  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 8
            local.get 5
            i32.const 20
            i32.mul
            i32.add
            i32.load offset=8
            local.set 9
            loop  ;; label = @5
              local.get 4
              local.tee 2
              i32.const 12
              i32.sub
              local.set 4
              local.get 9
              local.get 2
              i32.load offset=4
              i32.lt_u
              br_if 0 (;@5;)
            end
            loop  ;; label = @5
              local.get 2
              local.tee 3
              i32.const 12
              i32.add
              local.set 2
              local.get 9
              local.get 3
              i32.load offset=8
              i32.gt_u
              br_if 0 (;@5;)
            end
            local.get 1
            i32.load offset=80
            local.get 3
            i32.load
            i32.and
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 8
          local.get 5
          i32.const 20
          i32.mul
          i32.add
          i32.load
          local.get 6
          call $fn_663
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 5
          local.get 2
          i32.load16_u align=1
          local.tee 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          call $fn_1961
        end
        local.get 3
        local.set 4
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 7
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4859
  ;; Public source: void AAT::LookupFormat2<OT::NumType<true, unsigned short, 2u>>::collect_glyphs<hb_bit_set_t>(hb_bit_set_t&) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: exact
  (func $fn_4859 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load16_u offset=4 align=1
    local.tee 2
    i32.const 8
    i32.shl
    local.get 2
    i32.const 8
    i32.shr_u
    i32.or
    i32.const 65535
    i32.and
    local.set 4
    block  ;; label = @1
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      i32.const 1
      i32.sub
      local.get 0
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
      i32.mul
      i32.add
      local.tee 2
      i32.load16_u offset=12 align=1
      i32.const 65535
      i32.ne
      br_if 0 (;@1;)
      i32.const -1
      i32.const 0
      local.get 2
      i32.load16_u offset=14 align=1
      i32.const 65535
      i32.eq
      select
      local.set 5
    end
    local.get 4
    local.get 5
    i32.add
    local.tee 6
    if  ;; label = @1
      local.get 0
      i32.const 12
      i32.add
      local.set 5
      i32.const 0
      local.set 4
      loop  ;; label = @2
        local.get 0
        i32.load16_u offset=4 align=1
        local.tee 3
        i32.const 8
        i32.shl
        local.get 3
        i32.const 8
        i32.shr_u
        i32.or
        i32.const 65535
        i32.and
        local.set 2
        block (result i32)  ;; label = @3
          i32.const 0
          local.get 3
          i32.eqz
          br_if 0 (;@3;)
          drop
          i32.const 0
          local.get 5
          local.get 2
          i32.const 1
          i32.sub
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
          i32.mul
          i32.add
          local.tee 3
          i32.load16_u align=1
          i32.const 65535
          i32.ne
          br_if 0 (;@3;)
          drop
          i32.const -1
          i32.const 0
          local.get 3
          i32.load16_u offset=2 align=1
          i32.const 65535
          i32.eq
          select
        end
        local.get 2
        i32.add
        local.get 4
        i32.le_u
        if (result i32)  ;; label = @3
          i32.const 810032
        else
          local.get 5
          local.get 4
          local.get 0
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
          i32.mul
          i32.add
        end
        local.tee 2
        i32.load16_u offset=2 align=1
        local.tee 3
        i32.const 65535
        i32.ne
        if  ;; label = @3
          local.get 1
          local.get 3
          i32.const 8
          i32.shl
          local.get 3
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.get 2
          i32.load16_u align=1
          local.tee 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          call $fn_474
          drop
        end
        local.get 4
        i32.const 1
        i32.add
        local.tee 4
        local.get 6
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4860
  ;; Public source: AAT::StateTable<AAT::ObsoleteTypes, AAT::ContextualSubtable<AAT::ObsoleteTypes>::EntryData>::sanitize(hb_sanitize_context_t*, unsigned int*) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: exact
  (func $fn_4860 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128 v128 v128 v128 i64)
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 11
      local.get 0
      local.get 1
      i32.load offset=4
      local.tee 6
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 7
      local.get 0
      i32.sub
      i32.const 8
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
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
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 2
      i32.add
      local.tee 3
      local.get 6
      i32.sub
      local.get 11
      i32.gt_u
      br_if 0 (;@1;)
      local.get 7
      local.get 3
      i32.sub
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 11
      local.tee 4
      local.get 0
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
      i32.add
      local.tee 3
      local.get 6
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 7
      local.get 3
      i32.sub
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 4
      local.get 3
      i32.const 2
      i32.add
      local.tee 4
      local.get 6
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 7
      local.get 4
      i32.sub
      i32.const 2
      i32.lt_u
      br_if 0 (;@1;)
      local.get 3
      i32.const 4
      i32.add
      local.tee 4
      local.get 6
      local.tee 19
      i32.sub
      local.get 11
      i32.gt_u
      br_if 0 (;@1;)
      local.get 3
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
      local.tee 3
      local.get 7
      local.tee 20
      local.get 4
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=16
      local.get 3
      i32.sub
      local.tee 8
      i32.store offset=16
      local.get 8
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load16_u offset=4 align=1
      local.tee 3
      i32.const 8
      i32.shl
      local.get 3
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.tee 17
      i32.add
      local.tee 13
      i32.const 1
      i32.add
      local.set 21
      local.get 0
      local.get 0
      i32.load16_u offset=6 align=1
      local.tee 3
      i32.const 8
      i32.shl
      local.get 3
      i32.const 8
      i32.shr_u
      i32.or
      i32.const 65535
      i32.and
      local.tee 22
      i32.add
      local.tee 15
      i32.const 8
      i32.add
      local.set 23
      local.get 7
      local.get 15
      i32.sub
      local.set 24
      local.get 7
      local.get 13
      i32.sub
      local.set 25
      local.get 0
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
      local.tee 14
      i32x4.splat
      local.set 30
      local.get 17
      i32x4.splat
      local.set 32
      local.get 0
      i32.const -1
      i32.xor
      local.set 26
      i32.const 0
      local.set 0
      local.get 14
      i64.extend_i32_u
      local.set 34
      local.get 15
      local.get 6
      i32.sub
      local.get 11
      i32.gt_u
      local.set 27
      local.get 13
      local.get 6
      i32.sub
      local.get 11
      i32.gt_u
      local.set 28
      i32.const 0
      local.set 7
      i32.const 0
      local.set 6
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 0
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 6
          i64.extend_i32_u
          local.get 34
          i64.mul
          i64.const 32
          i64.shr_u
          i64.const 0
          i64.ne
          if  ;; label = @4
            i32.const 0
            return
          end
          i32.const 0
          local.set 5
          local.get 13
          local.get 6
          local.get 14
          i32.mul
          local.tee 0
          i32.add
          local.tee 4
          local.get 19
          i32.sub
          local.get 11
          i32.gt_u
          br_if 2 (;@1;)
          local.get 20
          local.get 4
          i32.sub
          i32.const 0
          local.get 0
          i32.sub
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 0
          local.get 8
          i32.add
          local.tee 4
          i32.store offset=16
          local.get 4
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          local.get 4
          local.get 6
          local.get 16
          i32.sub
          i32.add
          local.tee 8
          i32.store offset=16
          local.get 0
          br_if 2 (;@1;)
          local.get 6
          local.set 16
          local.get 8
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
        end
        block  ;; label = @3
          local.get 7
          local.get 9
          i32.gt_s
          if  ;; label = @4
            local.get 3
            local.set 4
            br 1 (;@3;)
          end
          i32.const 0
          local.set 5
          local.get 28
          br_if 2 (;@1;)
          local.get 25
          local.get 9
          i32.const 1
          i32.add
          local.tee 10
          local.get 14
          i32.mul
          local.tee 0
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 8
          local.get 0
          i32.sub
          local.tee 4
          i32.store offset=16
          local.get 4
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          local.get 7
          local.get 9
          i32.const -1
          i32.xor
          i32.add
          local.get 4
          i32.add
          local.tee 8
          i32.store offset=16
          local.get 8
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 0
            local.get 7
            local.get 14
            i32.mul
            local.tee 4
            i32.le_u
            if  ;; label = @5
              local.get 3
              local.set 4
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 4
              local.get 21
              i32.add
              local.tee 5
              local.get 0
              local.get 13
              i32.add
              local.tee 7
              local.get 5
              local.get 7
              i32.gt_u
              select
              local.get 4
              local.get 13
              i32.add
              local.tee 4
              i32.sub
              local.tee 12
              i32.const 4
              i32.lt_u
              if  ;; label = @6
                local.get 4
                local.set 0
                local.get 3
                local.set 4
                br 1 (;@5;)
              end
              local.get 4
              local.get 12
              i32.const -4
              i32.and
              local.tee 18
              i32.add
              local.set 0
              local.get 3
              i32x4.splat
              local.set 29
              i32.const 0
              local.set 5
              loop  ;; label = @6
                local.get 29
                local.get 4
                local.get 5
                i32.add
                v128.load32_zero align=1
                i16x8.extend_low_i8x16_u
                i32x4.extend_low_i16x8_u
                v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
                i32x4.add
                i32x4.max_u
                local.set 29
                local.get 5
                i32.const 4
                i32.add
                local.tee 5
                local.get 18
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 29
              local.get 29
              local.get 30
              i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
              i32x4.max_u
              local.tee 29
              local.get 29
              local.get 30
              i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
              i32x4.max_u
              i32x4.extract_lane 0
              local.set 4
              local.get 12
              local.get 18
              i32.eq
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              local.get 4
              local.get 0
              i32.load8_u
              i32.const 1
              i32.add
              local.tee 5
              local.get 4
              local.get 5
              i32.gt_u
              select
              local.set 4
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              local.get 7
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 10
          local.set 7
        end
        i32.const 0
        local.set 5
        local.get 27
        br_if 1 (;@1;)
        local.get 24
        local.get 4
        i32.const 3
        i32.shl
        local.tee 0
        i32.lt_u
        br_if 1 (;@1;)
        local.get 1
        local.get 8
        local.get 0
        i32.sub
        local.tee 10
        i32.store offset=16
        local.get 10
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        local.get 10
        local.get 3
        local.get 4
        i32.sub
        i32.add
        local.tee 8
        i32.store offset=16
        local.get 8
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 3
        local.get 4
        i32.lt_u
        if  ;; label = @3
          local.get 15
          local.get 3
          i32.const 3
          i32.shl
          local.tee 5
          i32.add
          local.set 3
          block  ;; label = @4
            local.get 5
            local.get 23
            i32.add
            local.tee 12
            local.get 0
            local.get 15
            i32.add
            local.tee 10
            local.get 10
            local.get 12
            i32.lt_u
            select
            local.get 26
            i32.add
            local.get 5
            local.get 22
            i32.add
            i32.sub
            local.tee 0
            i32.const 32
            i32.lt_u
            if  ;; label = @5
              local.get 3
              local.set 5
              br 1 (;@4;)
            end
            local.get 3
            local.get 0
            i32.const 3
            i32.shr_u
            i32.const 1
            i32.add
            local.tee 0
            local.get 0
            i32.const 3
            i32.and
            local.tee 0
            i32.const 4
            local.get 0
            select
            i32.sub
            local.tee 12
            i32.const 3
            i32.shl
            i32.add
            local.set 5
            local.get 9
            i32x4.splat
            local.set 29
            local.get 6
            i32x4.splat
            local.set 31
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 29
              local.get 3
              local.get 0
              i32.const 3
              i32.shl
              i32.add
              local.tee 6
              v128.load align=1
              local.get 6
              v128.load offset=16 align=1
              i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
              local.get 30
              i8x16.shuffle 1 0 3 2 5 4 7 6 9 8 11 10 13 12 15 14
              i32x4.extend_low_i16x8_u
              local.get 32
              i32x4.sub
              local.tee 29
              i32x4.extract_lane 0
              local.get 30
              i32x4.extract_lane 0
              i32.div_s
              i32x4.splat
              local.get 29
              i32x4.extract_lane 1
              local.get 30
              i32x4.extract_lane 1
              i32.div_s
              i32x4.replace_lane 1
              local.get 29
              i32x4.extract_lane 2
              local.get 30
              i32x4.extract_lane 2
              i32.div_s
              i32x4.replace_lane 2
              local.get 29
              i32x4.extract_lane 3
              local.get 30
              i32x4.extract_lane 3
              i32.div_s
              i32x4.replace_lane 3
              local.tee 33
              i32x4.max_s
              local.set 29
              local.get 31
              local.get 33
              i32x4.min_s
              local.set 31
              local.get 0
              i32.const 4
              i32.add
              local.tee 0
              local.get 12
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 29
            local.get 29
            local.get 30
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            i32x4.max_s
            local.tee 29
            local.get 29
            local.get 30
            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
            i32x4.max_s
            i32x4.extract_lane 0
            local.set 9
            local.get 31
            local.get 31
            local.get 30
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            i32x4.min_s
            local.tee 29
            local.get 29
            local.get 30
            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
            i32x4.min_s
            i32x4.extract_lane 0
            local.set 6
          end
          loop  ;; label = @4
            local.get 9
            local.get 5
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
            local.get 17
            i32.sub
            local.get 14
            i32.div_s
            local.tee 0
            local.get 0
            local.get 9
            i32.lt_s
            select
            local.set 9
            local.get 6
            local.get 0
            local.get 0
            local.get 6
            i32.gt_s
            select
            local.set 6
            local.get 5
            i32.const 8
            i32.add
            local.tee 5
            local.get 10
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 4
        local.set 3
        local.get 6
        local.get 16
        i32.lt_s
        local.tee 0
        br_if 0 (;@2;)
        local.get 7
        local.get 9
        i32.le_s
        br_if 0 (;@2;)
      end
      i32.const 1
      local.set 5
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.store
    end
    local.get 5)
  ;; Function 4861
  ;; Public source: hb_blob_t* hb_sanitize_context_t::sanitize_blob<AAT::ltag>(hb_blob_t*) | third_party/externals/harfbuzz/src/hb-aat-layout.cc (shared by several files) | match: likely
  (func $fn_4861 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      local.tee 5
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.atomic.load
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 5
    local.set 3
    local.get 0
    i32.const 0
    i32.store8 offset=28
    local.get 0
    local.get 3
    i32.store offset=32
    block  ;; label = @1
      local.get 3
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=4
        local.set 1
        local.get 0
        i32.load offset=8
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.load offset=12
      local.tee 1
      i32.store offset=4
      local.get 0
      local.get 1
      local.get 3
      i32.load offset=16
      i32.add
      local.tee 2
      i32.store offset=8
    end
    local.get 0
    local.get 2
    local.get 1
    i32.sub
    local.tee 2
    i32.store offset=12
    local.get 0
    i32.const 0
    i32.store offset=24
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    local.get 2
    i32.const 67108863
    i32.gt_u
    if (result i32)  ;; label = @1
      i32.const 1073741823
    else
      i32.const 1073741823
      i32.const 16384
      local.get 2
      i32.const 6
      i32.shl
      local.tee 2
      local.get 2
      i32.const 16384
      i32.le_u
      select
      local.tee 2
      local.get 2
      i32.const 1073741823
      i32.ge_u
      select
    end
    i32.store offset=16
    local.get 1
    i32.eqz
    if  ;; label = @1
      local.get 3
      call $via_font_collection_clear_caches_210
      local.get 0
      i32.const 0
      i32.store offset=32
      local.get 0
      i32.const 0
      i32.store offset=12
      local.get 0
      i64.const 0
      i64.store offset=4 align=4
      local.get 5
      return
    end
    block (result i32)  ;; label = @1
      i32.const 0
      local.set 3
      block  ;; label = @2
        local.get 0
        i32.load offset=12
        local.tee 4
        local.get 1
        local.get 0
        i32.load offset=4
        local.tee 7
        i32.sub
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=8
        local.tee 8
        local.get 1
        i32.sub
        i32.const 12
        i32.lt_u
        br_if 0 (;@2;)
        local.get 1
        i32.load align=1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.const 8
        i32.add
        local.tee 2
        local.get 7
        i32.sub
        local.get 4
        i32.gt_u
        br_if 0 (;@2;)
        local.get 8
        local.get 2
        i32.sub
        i32.const 4
        i32.lt_u
        br_if 0 (;@2;)
        local.get 2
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
        local.tee 9
        i32.const 1073741823
        i32.gt_u
        br_if 0 (;@2;)
        local.get 1
        i32.const 12
        i32.add
        local.tee 6
        local.get 7
        i32.sub
        local.get 4
        i32.gt_u
        br_if 0 (;@2;)
        local.get 9
        i32.const 2
        i32.shl
        local.tee 4
        local.get 8
        local.get 6
        i32.sub
        i32.gt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=16
        local.get 4
        i32.sub
        local.tee 4
        i32.store offset=16
        local.get 4
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        i32.const 1
        local.set 3
        local.get 2
        i32.load align=1
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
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
        local.tee 3
        local.get 3
        i32.const 1
        i32.le_u
        select
        local.set 9
        local.get 0
        i32.load offset=8
        local.set 4
        local.get 0
        i32.load offset=12
        local.set 7
        local.get 0
        i32.load offset=4
        local.set 8
        i32.const 0
        local.set 2
        loop  ;; label = @3
          i32.const 0
          local.get 7
          local.get 6
          local.get 2
          i32.const 2
          i32.shl
          i32.add
          local.tee 3
          local.get 8
          i32.sub
          i32.lt_u
          br_if 2 (;@1;)
          drop
          i32.const 0
          local.get 4
          local.get 3
          i32.sub
          i32.const 4
          i32.lt_u
          br_if 2 (;@1;)
          drop
          i32.const 0
          local.get 0
          i32.load offset=12
          local.tee 7
          local.get 1
          local.get 3
          i32.load16_u align=1
          local.tee 4
          i32.const 8
          i32.shl
          local.get 4
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.add
          local.tee 10
          local.get 0
          i32.load offset=4
          local.tee 8
          i32.sub
          i32.lt_u
          br_if 2 (;@1;)
          drop
          i32.const 0
          local.get 3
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
          local.tee 3
          local.get 0
          i32.load offset=8
          local.tee 4
          local.get 10
          i32.sub
          i32.gt_u
          br_if 2 (;@1;)
          drop
          local.get 0
          local.get 0
          i32.load offset=16
          local.get 3
          i32.sub
          local.tee 10
          i32.store offset=16
          i32.const 0
          local.set 3
          local.get 10
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          i32.const 1
          local.set 3
          local.get 2
          i32.const 1
          i32.add
          local.tee 2
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
    end
    local.get 0
    i32.load offset=32
    call $via_font_collection_clear_caches_210
    local.get 0
    i32.const 0
    i32.store offset=32
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    if  ;; label = @1
      local.get 5
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      if  ;; label = @2
        local.get 5
        i32.const 0
        i32.atomic.store8 offset=4
      end
      local.get 5
      return
    end
    local.get 5
    call $via_font_collection_clear_caches_210
    i32.const 810032)
  ;; Function 4862
  ;; Public source: AAT::StateTable<AAT::ExtendedTypes, AAT::InsertionSubtable<AAT::ExtendedTypes>::EntryData>::sanitize(hb_sanitize_context_t*, unsigned int*) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: close
  (func $fn_4862 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 i64 i64 i64)
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 13
      local.get 0
      local.get 1
      i32.load offset=4
      local.tee 7
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 6
      local.get 0
      i32.sub
      i32.const 16
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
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
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.add
      local.tee 3
      local.get 7
      i32.sub
      local.get 13
      i32.gt_u
      br_if 0 (;@1;)
      local.get 6
      local.get 3
      i32.sub
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=4 align=1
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
      i32.add
      local.get 1
      call $fn_1100
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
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
      local.tee 11
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8 align=1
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
      local.tee 6
      i32.const -1
      i32.xor
      local.set 15
      local.get 0
      i32.load offset=12 align=1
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
      local.tee 3
      i32.const -1
      i32.xor
      local.set 16
      local.get 0
      local.get 6
      i32.add
      local.tee 10
      i32.const 2
      i32.add
      local.set 17
      local.get 0
      local.get 3
      i32.add
      local.tee 12
      i32.const 8
      i32.add
      local.set 18
      i32.const 0
      local.set 7
      local.get 11
      i32.const 1
      i32.shl
      local.tee 19
      i64.extend_i32_u
      local.set 21
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 3
        local.set 6
        local.get 7
        local.get 8
        i32.le_s
        if  ;; label = @3
          i32.const 0
          local.set 4
          local.get 8
          i32.const 1
          i32.add
          local.tee 9
          i64.extend_i32_u
          local.tee 22
          local.get 21
          i64.mul
          local.tee 23
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=12
          local.get 10
          local.get 1
          i32.load offset=4
          i32.sub
          i32.lt_u
          br_if 2 (;@1;)
          local.get 23
          i32.wrap_i64
          local.tee 5
          local.get 1
          i32.load offset=8
          local.get 10
          i32.sub
          i32.gt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 1
          i32.load offset=16
          local.get 5
          i32.sub
          local.tee 3
          i32.store offset=16
          local.get 3
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          local.get 7
          local.get 8
          i32.const -1
          i32.xor
          i32.add
          local.get 3
          i32.add
          local.tee 3
          i32.store offset=16
          local.get 3
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 22
          local.get 11
          i64.extend_i32_u
          i64.mul
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 7
            local.get 11
            i32.mul
            local.tee 3
            local.get 9
            local.get 11
            i32.mul
            local.tee 14
            i32.ge_u
            if  ;; label = @5
              local.get 6
              local.set 3
              br 1 (;@4;)
            end
            local.get 10
            local.get 3
            i32.const 1
            i32.shl
            i32.add
            local.set 3
            block  ;; label = @5
              local.get 17
              local.get 7
              local.get 19
              i32.mul
              local.tee 4
              i32.add
              local.tee 7
              local.get 5
              local.get 10
              i32.add
              local.tee 5
              local.get 5
              local.get 7
              i32.lt_u
              select
              local.get 15
              i32.add
              local.get 0
              local.get 4
              i32.add
              i32.sub
              local.tee 4
              i32.const 6
              i32.lt_u
              if  ;; label = @6
                local.get 3
                local.set 4
                local.get 6
                local.set 3
                br 1 (;@5;)
              end
              local.get 3
              local.get 4
              i32.const 1
              i32.shr_u
              i32.const 1
              i32.add
              local.tee 13
              i32.const -4
              i32.and
              local.tee 5
              i32.const 1
              i32.shl
              i32.add
              local.set 4
              local.get 6
              i32x4.splat
              local.set 20
              i32.const 0
              local.set 7
              loop  ;; label = @6
                local.get 20
                local.get 3
                local.get 7
                i32.const 1
                i32.shl
                i32.add
                v128.load64_zero align=1
                local.get 20
                i8x16.shuffle 1 0 3 2 5 4 7 6 9 8 11 10 13 12 15 14
                i32x4.extend_low_i16x8_u
                v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
                i32x4.add
                i32x4.max_u
                local.set 20
                local.get 7
                i32.const 4
                i32.add
                local.tee 7
                local.get 5
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 20
              local.get 20
              local.get 20
              i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
              i32x4.max_u
              local.tee 20
              local.get 20
              local.get 20
              i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
              i32x4.max_u
              i32x4.extract_lane 0
              local.set 3
              local.get 5
              local.get 13
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 10
            local.get 14
            i32.const 1
            i32.shl
            i32.add
            local.set 7
            loop  ;; label = @5
              local.get 3
              local.get 4
              i32.load16_u align=1
              local.tee 5
              i32.const 8
              i32.shl
              local.get 5
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.const 1
              i32.add
              local.tee 5
              local.get 3
              local.get 5
              i32.gt_u
              select
              local.set 3
              local.get 4
              i32.const 2
              i32.add
              local.tee 4
              local.get 7
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 9
          local.set 7
        end
        i32.const 0
        local.set 4
        local.get 1
        i32.load offset=12
        local.get 12
        local.get 1
        i32.load offset=4
        i32.sub
        i32.lt_u
        br_if 1 (;@1;)
        local.get 3
        i32.const 3
        i32.shl
        local.tee 9
        local.get 1
        i32.load offset=8
        local.get 12
        i32.sub
        i32.gt_u
        br_if 1 (;@1;)
        local.get 1
        local.get 1
        i32.load offset=16
        local.get 9
        i32.sub
        local.tee 5
        i32.store offset=16
        local.get 5
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        local.get 5
        local.get 6
        local.get 3
        i32.sub
        i32.add
        local.tee 5
        i32.store offset=16
        local.get 5
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 3
        local.get 6
        i32.gt_u
        if  ;; label = @3
          local.get 12
          local.get 6
          i32.const 3
          i32.shl
          local.tee 4
          i32.add
          local.set 6
          block  ;; label = @4
            local.get 4
            local.get 18
            i32.add
            local.tee 5
            local.get 9
            local.get 12
            i32.add
            local.tee 9
            local.get 5
            local.get 9
            i32.gt_u
            select
            local.get 16
            i32.add
            local.get 0
            local.get 4
            i32.add
            i32.sub
            local.tee 4
            i32.const 32
            i32.lt_u
            if  ;; label = @5
              local.get 6
              local.set 4
              br 1 (;@4;)
            end
            local.get 6
            local.get 4
            i32.const 3
            i32.shr_u
            i32.const 1
            i32.add
            local.tee 4
            local.get 4
            i32.const 3
            i32.and
            local.tee 4
            i32.const 4
            local.get 4
            select
            i32.sub
            local.tee 5
            i32.const 3
            i32.shl
            i32.add
            local.set 4
            local.get 8
            i32x4.splat
            local.set 20
            i32.const 0
            local.set 8
            loop  ;; label = @5
              local.get 20
              local.get 6
              local.get 8
              i32.const 3
              i32.shl
              i32.add
              local.tee 14
              v128.load align=1
              local.get 14
              v128.load offset=16 align=1
              i8x16.shuffle 0 1 8 9 16 17 24 25 0 1 0 1 0 1 0 1
              local.get 20
              i8x16.shuffle 1 0 3 2 5 4 7 6 9 8 11 10 13 12 15 14
              i32x4.extend_low_i16x8_u
              i32x4.max_u
              local.set 20
              local.get 8
              i32.const 4
              i32.add
              local.tee 8
              local.get 5
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 20
            local.get 20
            local.get 20
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            i32x4.max_u
            local.tee 20
            local.get 20
            local.get 20
            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
            i32x4.max_u
            i32x4.extract_lane 0
            local.set 8
          end
          loop  ;; label = @4
            local.get 8
            local.get 4
            i32.load16_u align=1
            local.tee 6
            i32.const 8
            i32.shl
            local.get 6
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 6
            local.get 6
            local.get 8
            i32.lt_u
            select
            local.set 8
            local.get 4
            i32.const 8
            i32.add
            local.tee 4
            local.get 9
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 7
        local.get 8
        i32.le_s
        br_if 0 (;@2;)
      end
      i32.const 1
      local.set 4
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 3
      i32.store
    end
    local.get 4)
  ;; Function 4863
  ;; Public source: AAT::StateTable<AAT::ExtendedTypes, AAT::LigatureEntry<true>::EntryData>::sanitize(hb_sanitize_context_t*, unsigned int*) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: close
  (func $fn_4863 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 i64 i64 i64)
    block  ;; label = @1
      local.get 1
      i32.load offset=12
      local.tee 2
      local.get 0
      local.get 1
      i32.load offset=4
      local.tee 7
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=8
      local.tee 5
      local.get 0
      i32.sub
      i32.const 16
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      i32.load align=1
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
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      i32.const 4
      i32.add
      local.tee 2
      local.get 7
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 5
      local.get 2
      i32.sub
      i32.const 4
      i32.lt_u
      br_if 0 (;@1;)
      local.get 0
      local.get 0
      i32.load offset=4 align=1
      local.tee 2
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
      i32.add
      local.get 1
      call $fn_1100
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load align=1
      local.tee 2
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
      local.tee 13
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=8 align=1
      local.tee 2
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
      local.tee 2
      i32.const -1
      i32.xor
      local.set 14
      local.get 0
      local.get 2
      i32.add
      local.tee 10
      i32.const 2
      i32.add
      local.set 15
      local.get 0
      local.get 0
      i32.load offset=12 align=1
      local.tee 2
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
      i32.add
      local.tee 11
      i32.const 6
      i32.add
      local.set 16
      i32.const 0
      local.set 4
      local.get 13
      i32.const 1
      i32.shl
      local.tee 17
      i64.extend_i32_u
      local.set 19
      i32.const 0
      local.set 5
      loop  ;; label = @2
        local.get 5
        local.set 2
        local.get 4
        local.get 8
        i32.le_s
        if  ;; label = @3
          i32.const 0
          local.set 3
          local.get 8
          i32.const 1
          i32.add
          local.tee 7
          i64.extend_i32_u
          local.tee 20
          local.get 19
          i64.mul
          local.tee 21
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=12
          local.get 10
          local.get 1
          i32.load offset=4
          i32.sub
          i32.lt_u
          br_if 2 (;@1;)
          local.get 21
          i32.wrap_i64
          local.tee 12
          local.get 1
          i32.load offset=8
          local.get 10
          i32.sub
          i32.gt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 1
          i32.load offset=16
          local.get 12
          i32.sub
          local.tee 6
          i32.store offset=16
          local.get 6
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          local.get 4
          local.get 8
          i32.const -1
          i32.xor
          i32.add
          local.get 6
          i32.add
          local.tee 6
          i32.store offset=16
          local.get 6
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 20
          local.get 13
          i64.extend_i32_u
          i64.mul
          i64.const 32
          i64.shr_u
          i32.wrap_i64
          br_if 2 (;@1;)
          block  ;; label = @4
            local.get 4
            local.get 13
            i32.mul
            local.tee 3
            local.get 7
            local.get 13
            i32.mul
            local.tee 9
            i32.ge_u
            br_if 0 (;@4;)
            local.get 10
            local.get 3
            i32.const 1
            i32.shl
            i32.add
            local.set 5
            block  ;; label = @5
              local.get 15
              local.get 4
              local.get 17
              i32.mul
              local.tee 6
              i32.add
              local.tee 4
              local.get 10
              local.get 12
              i32.add
              local.tee 3
              local.get 3
              local.get 4
              i32.lt_u
              select
              local.get 14
              i32.add
              local.get 0
              local.get 6
              i32.add
              i32.sub
              local.tee 3
              i32.const 6
              i32.lt_u
              if  ;; label = @6
                local.get 5
                local.set 3
                local.get 2
                local.set 5
                br 1 (;@5;)
              end
              local.get 5
              local.get 3
              i32.const 1
              i32.shr_u
              i32.const 1
              i32.add
              local.tee 6
              i32.const -4
              i32.and
              local.tee 12
              i32.const 1
              i32.shl
              i32.add
              local.set 3
              local.get 2
              i32x4.splat
              local.set 18
              i32.const 0
              local.set 4
              loop  ;; label = @6
                local.get 18
                local.get 5
                local.get 4
                i32.const 1
                i32.shl
                i32.add
                v128.load64_zero align=1
                local.get 18
                i8x16.shuffle 1 0 3 2 5 4 7 6 9 8 11 10 13 12 15 14
                i32x4.extend_low_i16x8_u
                v128.const i32x4 0x00000001 0x00000001 0x00000001 0x00000001
                i32x4.add
                i32x4.max_u
                local.set 18
                local.get 4
                i32.const 4
                i32.add
                local.tee 4
                local.get 12
                i32.ne
                br_if 0 (;@6;)
              end
              local.get 18
              local.get 18
              local.get 18
              i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
              i32x4.max_u
              local.tee 18
              local.get 18
              local.get 18
              i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
              i32x4.max_u
              i32x4.extract_lane 0
              local.set 5
              local.get 6
              local.get 12
              i32.eq
              br_if 1 (;@4;)
            end
            local.get 10
            local.get 9
            i32.const 1
            i32.shl
            i32.add
            local.set 6
            loop  ;; label = @5
              local.get 5
              local.get 3
              i32.load16_u align=1
              local.tee 4
              i32.const 8
              i32.shl
              local.get 4
              i32.const 8
              i32.shr_u
              i32.or
              i32.const 65535
              i32.and
              i32.const 1
              i32.add
              local.tee 4
              local.get 4
              local.get 5
              i32.lt_u
              select
              local.set 5
              local.get 3
              i32.const 2
              i32.add
              local.tee 3
              local.get 6
              i32.lt_u
              br_if 0 (;@5;)
            end
          end
          local.get 7
          local.set 4
        end
        i32.const 0
        local.set 3
        local.get 1
        i32.load offset=12
        local.get 11
        local.get 1
        i32.load offset=4
        i32.sub
        i32.lt_u
        br_if 1 (;@1;)
        local.get 5
        i32.const 6
        i32.mul
        local.tee 9
        local.get 1
        i32.load offset=8
        local.get 11
        i32.sub
        i32.gt_u
        br_if 1 (;@1;)
        local.get 1
        local.get 1
        i32.load offset=16
        local.get 9
        i32.sub
        local.tee 7
        i32.store offset=16
        local.get 7
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        local.get 7
        local.get 2
        local.get 5
        i32.sub
        i32.add
        local.tee 7
        i32.store offset=16
        local.get 7
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        local.get 5
        i32.lt_u
        if  ;; label = @3
          block  ;; label = @4
            i32.const 2
            i32.const 1
            local.get 16
            local.get 2
            i32.const 6
            i32.mul
            local.tee 6
            i32.add
            local.tee 2
            local.get 9
            local.get 11
            i32.add
            local.tee 9
            local.get 2
            local.get 9
            i32.gt_u
            select
            local.tee 7
            i32.const 6
            i32.sub
            local.get 6
            local.get 11
            i32.add
            local.tee 2
            i32.ne
            local.tee 3
            select
            local.get 7
            local.get 11
            i32.sub
            local.get 3
            i32.sub
            local.get 6
            i32.sub
            i32.const 6
            i32.sub
            i32.const 6
            i32.div_u
            i32.add
            local.tee 3
            i32.const 5
            i32.lt_u
            if  ;; label = @5
              local.get 2
              local.set 3
              br 1 (;@4;)
            end
            local.get 2
            local.get 3
            local.get 3
            i32.const 3
            i32.and
            local.tee 3
            i32.const 4
            local.get 3
            select
            i32.sub
            local.tee 6
            i32.const 6
            i32.mul
            i32.add
            local.set 3
            local.get 8
            i32x4.splat
            local.set 18
            i32.const 0
            local.set 8
            loop  ;; label = @5
              local.get 18
              local.get 2
              local.get 8
              i32.const 6
              i32.mul
              i32.add
              local.tee 7
              v128.load align=1
              local.get 18
              i8x16.shuffle 0 1 6 7 12 13 0 1 0 1 0 1 0 1 0 1
              local.get 7
              i32.load offset=18 align=1
              i16x8.replace_lane 3
              local.get 18
              i8x16.shuffle 1 0 3 2 5 4 7 6 9 8 11 10 13 12 15 14
              i32x4.extend_low_i16x8_u
              i32x4.max_u
              local.set 18
              local.get 8
              i32.const 4
              i32.add
              local.tee 8
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 18
            local.get 18
            local.get 18
            i8x16.shuffle 8 9 10 11 12 13 14 15 0 1 2 3 0 1 2 3
            i32x4.max_u
            local.tee 18
            local.get 18
            local.get 18
            i8x16.shuffle 4 5 6 7 0 1 2 3 0 1 2 3 0 1 2 3
            i32x4.max_u
            i32x4.extract_lane 0
            local.set 8
          end
          loop  ;; label = @4
            local.get 8
            local.get 3
            i32.load16_u align=1
            local.tee 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 2
            local.get 2
            local.get 8
            i32.lt_u
            select
            local.set 8
            local.get 3
            i32.const 6
            i32.add
            local.tee 3
            local.get 9
            i32.lt_u
            br_if 0 (;@4;)
          end
        end
        local.get 4
        local.get 8
        i32.le_s
        br_if 0 (;@2;)
      end
      i32.const 1
      local.set 3
    end
    local.get 3)
  ;; Function 4864
  ;; Public source: AAT::SubtableGlyphCoverage::sanitize(hb_sanitize_context_t*, unsigned int) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: close
  (func $fn_4864 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 1073741823
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=12
      local.tee 6
      local.get 0
      local.get 1
      i32.load offset=4
      local.tee 7
      i32.sub
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.shl
      local.tee 5
      local.get 1
      i32.load offset=8
      local.tee 8
      local.get 0
      i32.sub
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      local.get 1
      i32.load offset=16
      local.get 5
      i32.sub
      local.tee 5
      i32.store offset=16
      local.get 5
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1
      local.set 4
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      i32.load offset=36
      i32.const 7
      i32.add
      i32.const 3
      i32.shr_u
      local.set 9
      i32.const 0
      local.set 5
      loop  ;; label = @2
        local.get 0
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.tee 3
        i32.load align=1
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
        i32.const 1
        i32.add
        i32.const 2
        i32.ge_u
        if  ;; label = @3
          i32.const 0
          local.set 4
          local.get 3
          local.get 7
          i32.sub
          local.get 6
          i32.gt_u
          br_if 2 (;@1;)
          local.get 8
          local.get 3
          i32.sub
          i32.const 4
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=12
          local.tee 6
          local.get 0
          local.get 3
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
          i32.add
          local.tee 3
          local.get 1
          i32.load offset=4
          local.tee 7
          i32.sub
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          i32.load offset=8
          local.tee 8
          local.get 3
          i32.sub
          local.get 9
          i32.lt_u
          br_if 2 (;@1;)
          local.get 1
          local.get 1
          i32.load offset=16
          local.get 9
          i32.sub
          local.tee 3
          i32.store offset=16
          local.get 3
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
        end
        i32.const 1
        local.set 4
        local.get 5
        i32.const 1
        i32.add
        local.tee 5
        local.get 2
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 4)
  ;; Function 4865
  ;; Public source: AAT::TrackData::get_tracking(void const*, float, float) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: close
  (func $fn_4865 (type 224) (param i32 i32 f32) (result f32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 f32 f32)
    global.get 0
    i32.const 112
    i32.sub
    local.tee 3
    global.set 0
    local.get 1
    local.get 0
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
    i32.add
    local.set 7
    local.get 0
    i32.load16_u offset=2 align=1
    local.tee 4
    i32.const 8
    i32.shl
    local.get 4
    i32.const 8
    i32.shr_u
    i32.or
    i32.const 65535
    i32.and
    local.set 8
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load16_u align=1
          local.tee 4
          i32.const 8
          i32.shl
          local.get 4
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          local.tee 4
          br_table 2 (;@1;) 0 (;@3;) 1 (;@2;)
        end
        local.get 3
        i32.const 0
        i32.store offset=108
        local.get 3
        i32.const 0
        i32.store offset=56
        local.get 3
        local.get 8
        i32.store offset=104
        local.get 3
        local.get 7
        i32.store offset=100
        local.get 3
        local.get 3
        i64.load offset=100 align=4
        i64.store offset=48
        local.get 0
        i32.const 8
        i32.add
        local.get 2
        local.get 1
        local.get 3
        i32.const 48
        i32.add
        call $fn_2396
        local.set 11
        br 1 (;@1;)
      end
      local.get 4
      i32.const 1
      i32.sub
      local.tee 6
      i32.const 0
      local.get 4
      local.get 6
      i32.ge_u
      select
      local.set 6
      local.get 0
      i32.const 8
      i32.add
      local.set 9
      loop  ;; label = @2
        block  ;; label = @3
          local.get 6
          local.get 5
          local.tee 0
          i32.eq
          if  ;; label = @4
            local.get 6
            local.set 0
            br 1 (;@3;)
          end
          local.get 9
          local.get 0
          i32.const 1
          i32.add
          local.tee 5
          i32.const 3
          i32.shl
          i32.add
          i32.load align=1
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
          f32.convert_i32_s
          f32.const 0x1p-16 (;=1.52588e-05;)
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.le
          br_if 1 (;@2;)
        end
      end
      loop  ;; label = @2
        local.get 4
        i32.const 1
        i32.sub
        local.tee 6
        if  ;; label = @3
          local.get 4
          i32.const 3
          i32.shl
          local.get 6
          local.set 4
          local.get 9
          i32.add
          i32.const 16
          i32.sub
          i32.load align=1
          local.tee 5
          i32.const 24
          i32.shl
          local.get 5
          i32.const 65280
          i32.and
          i32.const 8
          i32.shl
          i32.or
          local.get 5
          i32.const 8
          i32.shr_u
          i32.const 65280
          i32.and
          local.get 5
          i32.const 24
          i32.shr_u
          i32.or
          i32.or
          f32.convert_i32_s
          f32.const 0x1p-16 (;=1.52588e-05;)
          f32.mul
          f32.const 0x0p+0 (;=0;)
          f32.ge
          br_if 1 (;@2;)
        end
      end
      local.get 9
      local.get 0
      i32.const 3
      i32.shl
      i32.add
      local.set 5
      local.get 0
      local.get 6
      i32.eq
      if  ;; label = @2
        local.get 3
        i32.const 0
        i32.store offset=96
        local.get 3
        i32.const 0
        i32.store offset=8
        local.get 3
        local.get 8
        i32.store offset=92
        local.get 3
        local.get 7
        i32.store offset=88
        local.get 3
        local.get 3
        i64.load offset=88 align=4
        i64.store
        local.get 5
        local.get 2
        local.get 1
        local.get 3
        call $fn_2396
        local.set 11
        br 1 (;@1;)
      end
      local.get 9
      local.get 6
      i32.const 3
      i32.shl
      i32.add
      local.tee 6
      i32.load align=1
      local.set 0
      local.get 5
      i32.load align=1
      local.set 4
      local.get 3
      i32.const 0
      i32.store offset=84
      local.get 3
      i32.const 0
      i32.store offset=40
      local.get 3
      local.get 8
      i32.store offset=80
      local.get 3
      local.get 7
      i32.store offset=76
      local.get 3
      local.get 3
      i64.load offset=76 align=4
      i64.store offset=32
      local.get 5
      local.get 2
      local.get 1
      local.get 3
      i32.const 32
      i32.add
      call $fn_2396
      local.set 11
      local.get 3
      i32.const 0
      i32.store offset=72
      local.get 3
      i32.const 0
      i32.store offset=24
      local.get 3
      local.get 8
      i32.store offset=68
      local.get 3
      local.get 7
      i32.store offset=64
      local.get 3
      local.get 3
      i64.load offset=64 align=4
      i64.store offset=16
      local.get 11
      f32.const 0x0p+0 (;=0;)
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
      f32.convert_i32_s
      f32.const 0x1p-16 (;=1.52588e-05;)
      f32.mul
      local.tee 12
      f32.sub
      local.get 0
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
      f32.convert_i32_s
      f32.const 0x1p-16 (;=1.52588e-05;)
      f32.mul
      local.get 12
      f32.sub
      f32.div
      local.get 6
      local.get 2
      local.get 1
      local.get 3
      i32.const 16
      i32.add
      call $fn_2396
      local.get 11
      f32.sub
      f32.mul
      f32.add
      local.set 11
    end
    local.get 3
    i32.const 112
    i32.add
    global.set 0
    local.get 11)
  ;; Function 4866
  ;; Public source: hb_blob_t* hb_data_wrapper_t<hb_face_t, 33u>::call_create<hb_blob_t, hb_table_lazy_loader_t<AAT::trak, 33u, false>>() const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: close
  (func $fn_4866 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    i32.const 132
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
    i32.const 0
    i32.store offset=32
    local.get 1
    i32.const 0
    i32.store8 offset=41
    local.get 0
    call $fn_324
    local.set 2
    local.get 1
    i32.const 1
    i32.store8 offset=40
    local.get 1
    local.get 2
    i32.store offset=36
    block (result i32)  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.const 1953653099
        call $fn_288
        local.tee 4
        local.tee 0
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.atomic.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.const 1
        i32.atomic.rmw.add
        drop
      end
      local.get 0
      local.set 3
      local.get 1
      i32.const 0
      i32.store8 offset=28
      local.get 1
      local.get 0
      i32.store offset=32
      block  ;; label = @2
        local.get 0
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load offset=4
          local.set 2
          local.get 1
          i32.load offset=8
          local.set 0
          br 1 (;@2;)
        end
        local.get 1
        local.get 3
        i32.load offset=12
        local.tee 2
        i32.store offset=4
        local.get 1
        local.get 2
        local.get 3
        i32.load offset=16
        i32.add
        local.tee 0
        i32.store offset=8
      end
      local.get 1
      local.get 0
      local.get 2
      i32.sub
      local.tee 0
      i32.store offset=12
      local.get 1
      i32.const 0
      i32.store offset=24
      local.get 1
      i32.const 0
      i32.store
      local.get 1
      local.get 0
      i32.const 67108863
      i32.gt_u
      if (result i32)  ;; label = @2
        i32.const 1073741823
      else
        i32.const 1073741823
        i32.const 16384
        local.get 0
        i32.const 6
        i32.shl
        local.tee 0
        local.get 0
        i32.const 16384
        i32.le_u
        select
        local.tee 0
        local.get 0
        i32.const 1073741823
        i32.ge_u
        select
      end
      i32.store offset=16
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 3
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store offset=32
        local.get 1
        i32.const 0
        i32.store offset=12
        local.get 1
        i64.const 0
        i64.store offset=4 align=4
        local.get 4
        br 1 (;@1;)
      end
      block (result i32)  ;; label = @2
        i32.const 0
        local.set 3
        block  ;; label = @3
          local.get 1
          i32.load offset=12
          local.tee 5
          local.get 2
          local.tee 0
          local.get 1
          i32.load offset=4
          local.tee 6
          i32.sub
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=8
          local.tee 7
          local.get 0
          i32.sub
          i32.const 12
          i32.lt_u
          br_if 0 (;@3;)
          local.get 0
          i32.load16_u align=1
          i32.const 256
          i32.ne
          br_if 0 (;@3;)
          local.get 5
          local.get 0
          i32.const 6
          i32.add
          local.tee 2
          local.get 6
          i32.sub
          i32.lt_u
          br_if 0 (;@3;)
          local.get 7
          local.get 2
          i32.sub
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          local.get 2
          i32.load16_u align=1
          local.tee 2
          if  ;; label = @4
            local.get 0
            local.get 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            i32.add
            local.get 1
            local.get 0
            call $fn_4852
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 1
          i32.load offset=12
          local.get 0
          i32.const 8
          i32.add
          local.tee 2
          local.get 1
          i32.load offset=4
          i32.sub
          i32.lt_u
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=8
          local.get 2
          i32.sub
          i32.const 2
          i32.lt_u
          br_if 0 (;@3;)
          i32.const 1
          local.get 2
          i32.load16_u align=1
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          drop
          local.get 0
          local.get 2
          i32.const 8
          i32.shl
          local.get 2
          i32.const 8
          i32.shr_u
          i32.or
          i32.const 65535
          i32.and
          i32.add
          local.get 1
          local.get 0
          call $fn_4852
          local.set 3
        end
        local.get 3
      end
      local.get 1
      i32.load offset=32
      call $via_font_collection_clear_caches_210
      local.get 1
      i32.const 0
      i32.store offset=32
      local.get 1
      i32.const 0
      i32.store offset=12
      local.get 1
      i64.const 0
      i64.store offset=4 align=4
      if  ;; label = @2
        local.get 4
        i32.atomic.load8_u offset=4
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 4
          i32.const 0
          i32.atomic.store8 offset=4
        end
        local.get 4
        br 1 (;@1;)
      end
      local.get 4
      call $via_font_collection_clear_caches_210
      i32.const 810032
    end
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
  ;; Function 4867
  ;; Public source: AAT::kerx_accelerator_t* hb_data_wrapper_t<hb_face_t, 31u>::call_create<AAT::kerx_accelerator_t, hb_face_lazy_loader_t<AAT::kerx_accelerator_t, 31u>>() const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: likely
  (func $fn_4867 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    local.get 0
    i32.const 124
    i32.sub
    i32.load
    local.set 12
    i32.const 1
    i32.const 24
    call $fn_289
    local.tee 11
    if  ;; label = @1
      global.get 0
      i32.const -64
      i32.add
      local.tee 8
      global.set 0
      local.get 11
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=4
      local.get 11
      i64.const 0
      i64.store offset=16 align=4
      local.get 8
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store offset=24 align=8
      local.get 8
      i64.const 0
      i64.store offset=37 align=1
      local.get 8
      i64.const 0
      i64.store offset=16
      local.get 8
      i32.const 0
      i32.store offset=48
      local.get 8
      i32.const 0
      i32.store8 offset=57
      local.get 12
      call $fn_324
      local.set 0
      local.get 8
      i32.const 1
      i32.store8 offset=56
      local.get 8
      local.get 0
      i32.store offset=52
      local.get 11
      block (result i32)  ;; label = @2
        local.get 8
        i32.const 16
        i32.add
        local.set 1
        block  ;; label = @3
          local.get 12
          i32.const 1801810552
          call $fn_288
          local.tee 0
          local.tee 9
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.atomic.load
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.const 1
          i32.atomic.rmw.add
          drop
        end
        local.get 1
        i32.const 0
        i32.store8 offset=28
        local.get 1
        local.get 0
        i32.store offset=32
        block  ;; label = @3
          local.get 0
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=4
            local.set 6
            local.get 1
            i32.load offset=8
            local.set 5
            br 1 (;@3;)
          end
          local.get 1
          local.get 0
          i32.load offset=12
          local.tee 6
          i32.store offset=4
          local.get 1
          local.get 6
          local.get 0
          i32.load offset=16
          i32.add
          local.tee 5
          i32.store offset=8
        end
        local.get 1
        local.get 5
        local.get 6
        i32.sub
        local.tee 5
        i32.store offset=12
        local.get 1
        i32.const 0
        i32.store offset=24
        local.get 1
        i32.const 0
        i32.store
        local.get 1
        local.get 5
        i32.const 67108863
        i32.gt_u
        if (result i32)  ;; label = @3
          i32.const 1073741823
        else
          i32.const 1073741823
          i32.const 16384
          local.get 5
          i32.const 6
          i32.shl
          local.tee 5
          local.get 5
          i32.const 16384
          i32.le_u
          select
          local.tee 5
          local.get 5
          i32.const 1073741823
          i32.ge_u
          select
        end
        i32.store offset=16
        local.get 6
        i32.eqz
        if  ;; label = @3
          local.get 0
          call $via_font_collection_clear_caches_210
          local.get 1
          i32.const 0
          i32.store offset=32
          local.get 1
          i32.const 0
          i32.store offset=12
          local.get 1
          i64.const 0
          i64.store offset=4 align=4
          local.get 9
          br 1 (;@2;)
        end
        block (result i32)  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=12
            local.tee 4
            local.get 6
            local.get 1
            i32.load offset=4
            local.tee 2
            i32.sub
            i32.lt_u
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=8
            local.tee 7
            local.get 6
            i32.sub
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            local.get 6
            i32.load16_u align=1
            local.tee 0
            i32.const 8
            i32.shl
            local.get 0
            i32.const 8
            i32.shr_u
            i32.or
            local.tee 0
            i32.const 65535
            i32.and
            i32.const 2
            i32.lt_u
            br_if 0 (;@4;)
            local.get 6
            i32.const 4
            i32.add
            local.tee 5
            local.get 2
            i32.sub
            local.get 4
            i32.gt_u
            br_if 0 (;@4;)
            local.get 7
            local.get 5
            i32.sub
            i32.const 4
            i32.lt_u
            br_if 0 (;@4;)
            local.get 6
            i32.load offset=4 align=1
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
            local.set 13
            local.get 6
            i32.const 8
            i32.add
            local.set 3
            i32.const 1
            local.get 10
            if (result i32)  ;; label = @5
              i32.const 1
              local.get 13
              local.get 13
              i32.const 1
              i32.le_u
              select
              local.set 19
              local.get 13
              i32.const 1
              i32.sub
              local.set 20
              block  ;; label = @6
                loop  ;; label = @7
                  i32.const 0
                  local.get 4
                  local.get 3
                  local.get 2
                  i32.sub
                  i32.lt_u
                  br_if 4 (;@3;)
                  drop
                  i32.const 0
                  local.get 7
                  local.get 3
                  i32.sub
                  i32.const 12
                  i32.lt_u
                  br_if 4 (;@3;)
                  drop
                  local.get 3
                  i32.const 0
                  local.get 17
                  local.get 20
                  i32.lt_u
                  select
                  local.set 7
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=32
                    local.tee 0
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=4
                      local.set 2
                      local.get 1
                      i32.load offset=8
                      local.set 5
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 0
                    i32.load offset=12
                    local.tee 2
                    i32.store offset=4
                    local.get 1
                    local.get 2
                    local.get 0
                    i32.load offset=16
                    i32.add
                    local.tee 5
                    i32.store offset=8
                  end
                  local.get 1
                  local.get 5
                  local.get 2
                  i32.sub
                  local.tee 4
                  i32.store offset=12
                  block  ;; label = @8
                    local.get 7
                    i32.eqz
                    if  ;; label = @9
                      local.get 5
                      local.set 0
                      br 1 (;@8;)
                    end
                    i32.const 0
                    local.set 0
                    block (result i32)  ;; label = @9
                      local.get 2
                      local.get 7
                      i32.gt_u
                      if  ;; label = @10
                        i32.const 0
                        local.set 4
                        i32.const 0
                        br 1 (;@9;)
                      end
                      i32.const 0
                      local.set 4
                      i32.const 0
                      local.get 5
                      local.get 7
                      i32.le_u
                      br_if 0 (;@9;)
                      drop
                      local.get 7
                      local.get 5
                      local.get 7
                      i32.sub
                      local.tee 5
                      local.get 3
                      i32.load align=1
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
                      local.tee 0
                      local.get 0
                      local.get 5
                      i32.gt_u
                      select
                      local.tee 4
                      i32.add
                      local.set 0
                      local.get 3
                    end
                    local.set 2
                    local.get 1
                    local.get 4
                    i32.store offset=12
                    local.get 1
                    local.get 2
                    i32.store offset=4
                    local.get 1
                    local.get 0
                    i32.store offset=8
                  end
                  i32.const 0
                  local.set 5
                  block  ;; label = @8
                    local.get 3
                    local.get 2
                    i32.sub
                    local.get 4
                    i32.gt_u
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 3
                    i32.sub
                    i32.const 12
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 3
                    i32.load align=1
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
                    local.tee 0
                    i32.const 12
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=12
                    local.get 3
                    local.get 1
                    i32.load offset=4
                    i32.sub
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 1
                    i32.load offset=8
                    local.get 3
                    i32.sub
                    local.get 0
                    i32.lt_u
                    br_if 0 (;@8;)
                    local.get 1
                    local.get 1
                    i32.load offset=16
                    local.get 0
                    i32.sub
                    local.tee 0
                    i32.store offset=16
                    local.get 0
                    i32.const 0
                    i32.le_s
                    br_if 0 (;@8;)
                    block (result i32)  ;; label = @9
                      i32.const 0
                      local.set 2
                      i32.const 1
                      local.set 0
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 3
                                    i32.load offset=4 align=1
                                    i32.const 24
                                    i32.shr_u
                                    br_table 0 (;@16;) 1 (;@15;) 2 (;@14;) 5 (;@11;) 3 (;@13;) 5 (;@11;) 4 (;@12;) 5 (;@11;)
                                  end
                                  i32.const 0
                                  local.set 0
                                  local.get 1
                                  i32.load offset=12
                                  local.tee 4
                                  local.get 3
                                  i32.const 12
                                  i32.add
                                  local.tee 2
                                  local.get 1
                                  i32.load offset=4
                                  local.tee 7
                                  i32.sub
                                  i32.lt_u
                                  br_if 4 (;@11;)
                                  local.get 1
                                  i32.load offset=8
                                  local.tee 15
                                  local.get 2
                                  i32.sub
                                  i32.const 8
                                  i32.lt_u
                                  br_if 4 (;@11;)
                                  local.get 2
                                  i32.load align=1
                                  local.tee 2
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
                                  i64.extend_i32_u
                                  i64.const 6
                                  i64.mul
                                  local.tee 21
                                  i64.const 32
                                  i64.shr_u
                                  i32.wrap_i64
                                  br_if 4 (;@11;)
                                  local.get 3
                                  i32.const 28
                                  i32.add
                                  local.tee 2
                                  local.get 7
                                  i32.sub
                                  local.get 4
                                  i32.gt_u
                                  br_if 4 (;@11;)
                                  local.get 21
                                  i32.wrap_i64
                                  local.tee 4
                                  local.get 15
                                  local.get 2
                                  i32.sub
                                  i32.gt_u
                                  br_if 4 (;@11;)
                                  local.get 1
                                  local.get 1
                                  i32.load offset=16
                                  local.get 4
                                  i32.sub
                                  local.tee 0
                                  i32.store offset=16
                                  local.get 0
                                  i32.const 0
                                  i32.gt_s
                                  br 6 (;@9;)
                                end
                                i32.const 0
                                local.set 0
                                local.get 1
                                i32.load offset=12
                                local.get 3
                                local.get 1
                                i32.load offset=4
                                i32.sub
                                i32.lt_u
                                br_if 3 (;@11;)
                                local.get 1
                                i32.load offset=8
                                local.get 3
                                i32.sub
                                i32.const 32
                                i32.lt_u
                                br_if 3 (;@11;)
                                br 4 (;@10;)
                              end
                              block  ;; label = @14
                                local.get 1
                                i32.load offset=12
                                local.tee 0
                                local.get 3
                                local.get 1
                                i32.load offset=4
                                local.tee 4
                                i32.sub
                                i32.lt_u
                                br_if 0 (;@14;)
                                local.get 1
                                i32.load offset=8
                                local.tee 7
                                local.get 3
                                i32.sub
                                i32.const 28
                                i32.lt_u
                                br_if 0 (;@14;)
                                local.get 0
                                local.get 3
                                i32.const 16
                                i32.add
                                local.tee 15
                                local.get 4
                                i32.sub
                                i32.lt_u
                                br_if 0 (;@14;)
                                local.get 7
                                local.get 15
                                i32.sub
                                i32.const 4
                                i32.lt_u
                                br_if 0 (;@14;)
                                local.get 3
                                local.get 3
                                i32.load offset=16 align=1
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
                                i32.add
                                local.get 1
                                call $fn_1100
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 1
                                i32.load offset=12
                                local.get 3
                                i32.const 20
                                i32.add
                                local.tee 0
                                local.get 1
                                i32.load offset=4
                                i32.sub
                                i32.lt_u
                                br_if 0 (;@14;)
                                local.get 1
                                i32.load offset=8
                                local.get 0
                                i32.sub
                                i32.const 4
                                i32.lt_u
                                br_if 0 (;@14;)
                                local.get 3
                                local.get 3
                                i32.load offset=20 align=1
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
                                i32.add
                                local.get 1
                                call $fn_1100
                                i32.eqz
                                br_if 0 (;@14;)
                                local.get 1
                                i32.load offset=12
                                local.get 3
                                local.get 1
                                i32.load offset=4
                                i32.sub
                                i32.lt_u
                                br_if 0 (;@14;)
                                local.get 3
                                i32.load offset=24 align=1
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
                                local.tee 0
                                local.get 1
                                i32.load offset=8
                                local.get 3
                                i32.sub
                                i32.gt_u
                                br_if 0 (;@14;)
                                local.get 1
                                local.get 1
                                i32.load offset=16
                                local.get 0
                                i32.sub
                                local.tee 0
                                i32.store offset=16
                                local.get 0
                                i32.const 0
                                i32.gt_s
                                local.set 2
                              end
                              local.get 2
                              br 4 (;@9;)
                            end
                            i32.const 0
                            local.set 0
                            local.get 1
                            i32.load offset=12
                            local.get 3
                            local.get 1
                            i32.load offset=4
                            i32.sub
                            i32.lt_u
                            br_if 1 (;@11;)
                            local.get 1
                            i32.load offset=8
                            local.get 3
                            i32.sub
                            i32.const 32
                            i32.lt_u
                            br_if 1 (;@11;)
                            br 2 (;@10;)
                          end
                          block (result i32)  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              i32.load offset=12
                              local.tee 0
                              local.get 3
                              local.get 1
                              i32.load offset=4
                              local.tee 2
                              i32.sub
                              i32.lt_u
                              br_if 0 (;@13;)
                              local.get 1
                              i32.load offset=8
                              local.tee 4
                              local.get 3
                              i32.sub
                              i32.const 36
                              i32.lt_u
                              br_if 0 (;@13;)
                              local.get 0
                              local.get 3
                              i32.const 20
                              i32.add
                              local.tee 7
                              local.get 2
                              i32.sub
                              i32.ge_u
                              local.get 4
                              local.get 7
                              i32.sub
                              i32.const 3
                              i32.gt_u
                              i32.and
                              local.set 0
                              block (result i32)  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 3
                                    i32.load8_u offset=15
                                    i32.const 1
                                    i32.and
                                    if  ;; label = @17
                                      local.get 0
                                      i32.eqz
                                      br_if 4 (;@13;)
                                      local.get 3
                                      local.get 3
                                      i32.load offset=20 align=1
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
                                      i32.add
                                      local.get 1
                                      call $fn_4855
                                      i32.eqz
                                      br_if 4 (;@13;)
                                      local.get 1
                                      i32.load offset=12
                                      local.get 3
                                      i32.const 24
                                      i32.add
                                      local.tee 0
                                      local.get 1
                                      i32.load offset=4
                                      i32.sub
                                      i32.lt_u
                                      br_if 4 (;@13;)
                                      local.get 1
                                      i32.load offset=8
                                      local.get 0
                                      i32.sub
                                      i32.const 4
                                      i32.lt_u
                                      br_if 4 (;@13;)
                                      local.get 3
                                      local.get 3
                                      i32.load offset=24 align=1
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
                                      i32.add
                                      local.get 1
                                      call $fn_4855
                                      i32.eqz
                                      br_if 4 (;@13;)
                                      local.get 1
                                      i32.load offset=12
                                      local.tee 2
                                      local.get 3
                                      local.get 1
                                      i32.load offset=4
                                      local.tee 4
                                      i32.sub
                                      i32.lt_u
                                      br_if 4 (;@13;)
                                      local.get 3
                                      i32.load offset=28 align=1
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
                                      local.tee 0
                                      local.get 1
                                      i32.load offset=8
                                      local.tee 7
                                      local.get 3
                                      i32.sub
                                      i32.le_u
                                      br_if 1 (;@16;)
                                      br 4 (;@13;)
                                    end
                                    local.get 0
                                    i32.eqz
                                    br_if 3 (;@13;)
                                    local.get 3
                                    local.get 3
                                    i32.load offset=20 align=1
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
                                    i32.add
                                    local.get 1
                                    call $fn_1100
                                    i32.eqz
                                    br_if 3 (;@13;)
                                    local.get 1
                                    i32.load offset=12
                                    local.get 3
                                    i32.const 24
                                    i32.add
                                    local.tee 0
                                    local.get 1
                                    i32.load offset=4
                                    i32.sub
                                    i32.lt_u
                                    br_if 3 (;@13;)
                                    local.get 1
                                    i32.load offset=8
                                    local.get 0
                                    i32.sub
                                    i32.const 4
                                    i32.lt_u
                                    br_if 3 (;@13;)
                                    local.get 3
                                    local.get 3
                                    i32.load offset=24 align=1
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
                                    i32.add
                                    local.get 1
                                    call $fn_1100
                                    i32.eqz
                                    br_if 3 (;@13;)
                                    local.get 1
                                    i32.load offset=12
                                    local.tee 2
                                    local.get 3
                                    local.get 1
                                    i32.load offset=4
                                    local.tee 4
                                    i32.sub
                                    i32.lt_u
                                    br_if 3 (;@13;)
                                    local.get 3
                                    i32.load offset=28 align=1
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
                                    local.tee 0
                                    local.get 1
                                    i32.load offset=8
                                    local.tee 7
                                    local.get 3
                                    i32.sub
                                    i32.gt_u
                                    br_if 3 (;@13;)
                                    local.get 1
                                    local.get 1
                                    i32.load offset=16
                                    local.get 0
                                    i32.sub
                                    local.tee 0
                                    i32.store offset=16
                                    local.get 0
                                    i32.const 0
                                    i32.gt_s
                                    br_if 1 (;@15;)
                                    br 3 (;@13;)
                                  end
                                  local.get 1
                                  local.get 1
                                  i32.load offset=16
                                  local.get 0
                                  i32.sub
                                  local.tee 0
                                  i32.store offset=16
                                  i32.const 0
                                  local.get 0
                                  i32.const 0
                                  i32.le_s
                                  br_if 1 (;@14;)
                                  drop
                                end
                                i32.const 1
                                local.get 3
                                i32.load offset=8 align=1
                                i32.eqz
                                br_if 2 (;@12;)
                                drop
                                local.get 2
                                local.get 3
                                local.get 4
                                i32.sub
                                i32.lt_u
                                br_if 1 (;@13;)
                                i32.const 0
                                local.get 3
                                i32.load offset=32 align=1
                                local.tee 2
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
                                local.tee 2
                                local.get 7
                                local.get 3
                                i32.sub
                                i32.gt_u
                                br_if 0 (;@14;)
                                drop
                                local.get 1
                                local.get 0
                                local.get 2
                                i32.sub
                                local.tee 0
                                i32.store offset=16
                                local.get 0
                                i32.const 0
                                i32.gt_s
                              end
                              br 1 (;@12;)
                            end
                            i32.const 0
                          end
                          local.set 0
                        end
                        local.get 0
                        br 1 (;@9;)
                      end
                      local.get 3
                      i32.const 12
                      i32.add
                      local.get 1
                      call $fn_4863
                    end
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 3
                    i32.load align=1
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
                    i32.add
                    local.set 3
                    i32.const 1
                    local.set 5
                  end
                  block  ;; label = @8
                    local.get 1
                    i32.load offset=32
                    local.tee 0
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=4
                      local.set 2
                      local.get 1
                      i32.load offset=8
                      local.set 7
                      br 1 (;@8;)
                    end
                    local.get 1
                    local.get 0
                    i32.load offset=12
                    local.tee 2
                    i32.store offset=4
                    local.get 1
                    local.get 2
                    local.get 0
                    i32.load offset=16
                    i32.add
                    local.tee 7
                    i32.store offset=8
                  end
                  local.get 1
                  local.get 7
                  local.get 2
                  i32.sub
                  local.tee 4
                  i32.store offset=12
                  local.get 5
                  if  ;; label = @8
                    local.get 17
                    i32.const 1
                    i32.add
                    local.tee 17
                    local.get 19
                    i32.eq
                    br_if 2 (;@6;)
                    br 1 (;@7;)
                  end
                end
                i32.const 0
                br 3 (;@3;)
              end
              local.get 6
              i32.load16_u align=1
              local.tee 0
              i32.const 8
              i32.shl
              local.get 0
              i32.const 8
              i32.shr_u
              i32.or
            else
              local.get 0
            end
            i32.const 65535
            i32.and
            i32.const 3
            i32.lt_u
            br_if 1 (;@3;)
            drop
            local.get 13
            i32.const 1073741823
            i32.gt_u
            br_if 0 (;@4;)
            local.get 3
            local.get 2
            i32.sub
            local.get 4
            i32.gt_u
            br_if 0 (;@4;)
            local.get 13
            i32.const 2
            i32.shl
            local.tee 0
            local.get 7
            local.get 3
            i32.sub
            i32.gt_u
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i32.load offset=16
            local.get 0
            i32.sub
            local.tee 0
            i32.store offset=16
            local.get 0
            i32.const 0
            i32.le_s
            br_if 0 (;@4;)
            i32.const 1
            local.set 14
            local.get 10
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.load offset=36
            i32.const 7
            i32.add
            i32.const 3
            i32.shr_u
            local.set 10
            i32.const 0
            local.set 0
            loop  ;; label = @5
              local.get 3
              local.get 0
              i32.const 2
              i32.shl
              i32.add
              local.tee 5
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
              i32.const 1
              i32.add
              i32.const 2
              i32.ge_u
              if  ;; label = @6
                i32.const 0
                local.set 14
                local.get 5
                local.get 2
                i32.sub
                local.get 4
                i32.gt_u
                br_if 2 (;@4;)
                local.get 7
                local.get 5
                i32.sub
                i32.const 4
                i32.lt_u
                br_if 2 (;@4;)
                local.get 1
                i32.load offset=12
                local.tee 4
                local.get 3
                local.get 5
                i32.load align=1
                local.tee 5
                i32.const 24
                i32.shl
                local.get 5
                i32.const 65280
                i32.and
                i32.const 8
                i32.shl
                i32.or
                local.get 5
                i32.const 8
                i32.shr_u
                i32.const 65280
                i32.and
                local.get 5
                i32.const 24
                i32.shr_u
                i32.or
                i32.or
                i32.add
                local.tee 5
                local.get 1
                i32.load offset=4
                local.tee 2
                i32.sub
                i32.lt_u
                br_if 2 (;@4;)
                local.get 1
                i32.load offset=8
                local.tee 7
                local.get 5
                i32.sub
                local.get 10
                i32.lt_u
                br_if 2 (;@4;)
                local.get 1
                local.get 1
                i32.load offset=16
                local.get 10
                i32.sub
                local.tee 5
                i32.store offset=16
                local.get 5
                i32.const 0
                i32.le_s
                br_if 2 (;@4;)
              end
              i32.const 1
              local.set 14
              local.get 0
              i32.const 1
              i32.add
              local.tee 0
              local.get 13
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 14
        end
        local.get 1
        i32.load offset=32
        call $via_font_collection_clear_caches_210
        local.get 1
        i32.const 0
        i32.store offset=32
        local.get 1
        i32.const 0
        i32.store offset=12
        local.get 1
        i64.const 0
        i64.store offset=4 align=4
        if  ;; label = @3
          local.get 9
          i32.atomic.load8_u offset=4
          i32.const 1
          i32.and
          if  ;; label = @4
            local.get 9
            i32.const 0
            i32.atomic.store8 offset=4
          end
          local.get 9
          br 1 (;@2;)
        end
        local.get 9
        call $via_font_collection_clear_caches_210
        i32.const 810032
      end
      local.tee 0
      i32.store
      i32.const 810032
      local.get 0
      i32.const 810032
      local.get 0
      select
      local.tee 0
      i32.load offset=12
      local.get 0
      i32.load offset=16
      i32.const 8
      i32.lt_u
      select
      local.set 5
      local.get 12
      i32.atomic.load offset=20
      local.tee 0
      i32.const -1
      i32.eq
      if  ;; label = @2
        local.get 12
        call $fn_318
        local.set 0
      end
      local.get 8
      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
      v128.store align=8
      local.get 5
      i32.load offset=4 align=1
      local.tee 1
      if (result i32)  ;; label = @2
        i32.const 1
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
        local.tee 1
        local.get 1
        i32.const 1
        i32.le_u
        select
        local.set 13
        local.get 5
        i32.const 8
        i32.add
        local.set 5
        block  ;; label = @3
          loop  ;; label = @4
            block (result i32)  ;; label = @5
              local.get 8
              local.get 8
              i32.load offset=4
              i32.const 1
              i32.add
              call $fn_3108
              i32.eqz
              if  ;; label = @6
                i32.const 1858944
                i32.const 810032
                i32.const 584
                memory.copy
                i32.const 1858944
                br 1 (;@5;)
              end
              local.get 8
              i32.load offset=8
              local.get 8
              i32.load offset=4
              i32.const 584
              i32.mul
              i32.add
              i32.const 584
              i32.sub
            end
            local.set 1
            local.get 8
            i32.load
            local.tee 18
            i32.const 0
            i32.lt_s
            br_if 1 (;@3;)
            local.get 1
            i32.const 36
            i32.add
            local.set 3
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 5
                      i32.load offset=4 align=1
                      i32.const 24
                      i32.shr_u
                      br_table 0 (;@9;) 3 (;@6;) 1 (;@8;) 4 (;@5;) 3 (;@6;) 4 (;@5;) 2 (;@7;) 4 (;@5;)
                    end
                    local.get 5
                    i32.load offset=12 align=1
                    local.tee 2
                    if  ;; label = @9
                      local.get 5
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
                      i32.const 6
                      i32.mul
                      i32.add
                      i32.const 28
                      i32.add
                      local.set 7
                      local.get 5
                      i32.const 28
                      i32.add
                      local.set 2
                      loop  ;; label = @10
                        block  ;; label = @11
                          local.get 1
                          i32.load8_u
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load16_u align=1
                          local.set 4
                          local.get 1
                          i32.const -1
                          i32.store offset=4
                          local.get 1
                          local.get 4
                          i32.const 8
                          i32.shl
                          local.get 4
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.const 65535
                          i32.and
                          local.tee 4
                          call $fn_243
                          local.tee 6
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 6
                          local.get 4
                          i32.const 3
                          i32.shr_u
                          i32.const 56
                          i32.and
                          i32.add
                          local.tee 9
                          local.get 9
                          i64.load offset=8
                          i64.const 1
                          local.get 4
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
                        block  ;; label = @11
                          local.get 3
                          i32.load8_u
                          i32.const 1
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 2
                          i32.load16_u offset=2 align=1
                          local.set 4
                          local.get 3
                          i32.const -1
                          i32.store offset=4
                          local.get 3
                          local.get 4
                          i32.const 8
                          i32.shl
                          local.get 4
                          i32.const 8
                          i32.shr_u
                          i32.or
                          i32.const 65535
                          i32.and
                          local.tee 4
                          call $fn_243
                          local.tee 6
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 6
                          local.get 4
                          i32.const 3
                          i32.shr_u
                          i32.const 56
                          i32.and
                          i32.add
                          local.tee 9
                          local.get 9
                          i64.load offset=8
                          i64.const 1
                          local.get 4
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
                        local.get 2
                        i32.const 6
                        i32.add
                        local.tee 2
                        local.get 7
                        i32.ne
                        br_if 0 (;@10;)
                      end
                    end
                    br 3 (;@5;)
                  end
                  local.get 5
                  local.get 5
                  i32.load offset=16 align=1
                  local.tee 2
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
                  i32.add
                  local.get 1
                  local.get 0
                  call $fn_900
                  local.get 5
                  local.get 5
                  i32.load offset=20 align=1
                  local.tee 2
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
                  i32.add
                  local.get 3
                  local.get 0
                  call $fn_900
                  br 2 (;@5;)
                end
                local.get 5
                local.get 5
                i32.load offset=20 align=1
                local.tee 2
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
                i32.add
                local.set 2
                local.get 5
                i32.load8_u offset=15
                i32.const 1
                i32.and
                if  ;; label = @7
                  local.get 2
                  local.get 1
                  local.get 0
                  call $fn_900
                  local.get 5
                  local.get 5
                  i32.load offset=24 align=1
                  local.tee 2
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
                  i32.add
                  local.get 3
                  local.get 0
                  call $fn_900
                  br 2 (;@5;)
                end
                local.get 2
                local.get 1
                local.get 0
                call $fn_900
                local.get 5
                local.get 5
                i32.load offset=24 align=1
                local.tee 2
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
                i32.add
                local.get 3
                local.get 0
                call $fn_900
                br 1 (;@5;)
              end
              global.get 0
              i32.const 80
              i32.sub
              local.tee 3
              global.set 0
              block  ;; label = @6
                local.get 5
                i32.const 12
                i32.add
                local.tee 2
                i32.load align=1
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
                local.tee 6
                i32.const 513
                i32.ge_u
                if  ;; label = @7
                  local.get 2
                  local.get 2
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
                  i32.add
                  local.get 1
                  local.get 0
                  call $fn_900
                  br 1 (;@6;)
                end
                local.get 3
                i32.const -64
                i32.sub
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store align=8
                local.get 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=48 align=8
                local.get 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=32 align=8
                local.get 3
                v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                v128.store offset=16 align=8
                block  ;; label = @7
                  local.get 4
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 0
                    i32.store offset=8
                    br 1 (;@7;)
                  end
                  local.get 3
                  i32.const 16
                  i32.add
                  local.set 9
                  local.get 2
                  local.get 2
                  i32.load offset=12 align=1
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
                  i32.add
                  local.set 10
                  local.get 2
                  local.get 2
                  i32.load offset=8 align=1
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
                  i32.add
                  local.set 12
                  i32.const 1
                  local.get 6
                  local.get 6
                  i32.const 1
                  i32.le_u
                  select
                  local.set 14
                  i32.const 0
                  local.set 4
                  i32.const 0
                  local.set 7
                  loop  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 10
                        local.get 12
                        local.get 4
                        i32.const 1
                        i32.shl
                        i32.add
                        i32.load16_u align=1
                        local.tee 6
                        i32.const 8
                        i32.shl
                        local.get 6
                        i32.const 8
                        i32.shr_u
                        i32.or
                        i32.const 65535
                        i32.and
                        i32.const 6
                        i32.mul
                        i32.add
                        local.tee 6
                        i32.load16_u align=1
                        br_if 0 (;@10;)
                        local.get 6
                        i32.load8_u offset=2
                        i32.const 128
                        i32.and
                        br_if 0 (;@10;)
                        local.get 6
                        i32.load16_u offset=4 align=1
                        i32.const 65535
                        i32.eq
                        br_if 1 (;@9;)
                      end
                      local.get 9
                      local.get 4
                      i32.const 3
                      i32.shr_u
                      i32.const 56
                      i32.and
                      i32.add
                      local.tee 6
                      local.get 6
                      i64.load
                      i64.const 1
                      local.get 4
                      i32.const 63
                      i32.and
                      i64.extend_i32_u
                      i64.shl
                      i64.or
                      i64.store
                      i32.const -1
                      local.set 7
                    end
                    local.get 4
                    i32.const 1
                    i32.add
                    local.tee 4
                    local.get 14
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.get 3
                  local.get 7
                  i32.store offset=8
                  local.get 3
                  i64.load offset=16
                  i64.const 4
                  i64.and
                  i64.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.load8_u
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const -1
                  i32.store offset=4
                  local.get 1
                  i32.const 65535
                  call $fn_243
                  local.tee 4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  i32.const -1
                  i32.store
                  local.get 4
                  local.get 4
                  i64.load offset=64
                  i64.const -9223372036854775808
                  i64.or
                  i64.store offset=64
                end
                local.get 2
                local.get 2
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
                i32.add
                local.get 1
                local.get 0
                local.get 3
                i32.const 8
                i32.add
                call $fn_1962
              end
              local.get 3
              i32.const 80
              i32.add
              global.set 0
            end
            local.get 1
            i32.const 86
            i32.add
            local.set 3
            local.get 1
            i32.const 84
            i32.add
            local.set 2
            local.get 1
            i32.const 82
            i32.add
            local.set 4
            local.get 1
            i32.const 80
            i32.add
            local.set 6
            local.get 1
            i32.const 78
            i32.add
            local.set 7
            local.get 1
            i32.const 76
            i32.add
            local.set 9
            local.get 1
            i32.const 74
            i32.add
            local.set 10
            local.get 1
            i32.const 72
            i32.add
            local.set 12
            i32.const 0
            local.set 1
            loop  ;; label = @5
              local.get 1
              local.get 12
              i32.add
              i32.const 65535
              i32.atomic.store16
              local.get 1
              local.get 10
              i32.add
              i32.const 65535
              i32.atomic.store16
              local.get 1
              local.get 9
              i32.add
              i32.const 65535
              i32.atomic.store16
              local.get 1
              local.get 7
              i32.add
              i32.const 65535
              i32.atomic.store16
              local.get 1
              local.get 6
              i32.add
              i32.const 65535
              i32.atomic.store16
              local.get 1
              local.get 4
              i32.add
              i32.const 65535
              i32.atomic.store16
              local.get 1
              local.get 2
              i32.add
              i32.const 65535
              i32.atomic.store16
              local.get 1
              local.get 3
              i32.add
              i32.const 65535
              i32.atomic.store16
              local.get 1
              i32.const 16
              i32.add
              local.tee 1
              i32.const 512
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 5
            local.get 5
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
            i32.add
            local.set 5
            local.get 16
            i32.const 1
            i32.add
            local.tee 16
            local.get 13
            i32.ne
            br_if 0 (;@4;)
          end
          local.get 8
          i32.load
          local.set 18
        end
        local.get 8
        i32.load offset=8
        local.set 16
        local.get 8
        i32.load offset=4
      else
        i32.const 0
      end
      local.set 0
      local.get 11
      i32.load offset=4
      local.set 1
      local.get 11
      local.get 18
      i32.store offset=4
      local.get 8
      local.get 1
      i32.store
      local.get 11
      i32.load offset=8
      local.set 5
      local.get 11
      local.get 0
      i32.store offset=8
      local.get 8
      local.get 5
      i32.store offset=4
      local.get 11
      i32.load offset=12
      local.set 0
      local.get 11
      local.get 16
      i32.store offset=12
      local.get 8
      local.get 0
      i32.store offset=8
      local.get 11
      local.get 8
      i32.atomic.load offset=12
      i32.atomic.store offset=16
      local.get 8
      i32.const 0
      i32.atomic.store offset=12
      local.get 8
      i32.atomic.load offset=12
      local.tee 0
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=12
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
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
        i32.load offset=24
        i32.const 1
        i32.sub
        i32.const -3
        i32.le_u
        if  ;; label = @3
          local.get 0
          i32.const 0
          i32.store offset=28
          local.get 0
          i32.load offset=32
          call $free
        end
        local.get 0
        i32.const 0
        i32.store offset=32
        local.get 0
        i64.const 0
        i64.store offset=24 align=4
        local.get 0
        call $free
        local.get 8
        i32.load
      else
        local.get 1
      end
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
        local.get 8
        i32.const 0
        call $via_font_collection_clear_caches_2398
        local.get 8
        i32.load offset=8
        call $free
      end
      local.get 8
      i32.load offset=48
      local.tee 0
      if  ;; label = @2
        local.get 0
        call $via_font_collection_clear_caches_210
      end
      local.get 8
      i32.const -64
      i32.sub
      global.set 0
    end
    local.get 11)
  ;; Function 4868
  ;; Public source: hb_aat_layout_remove_deleted_glyphs(hb_buffer_t*) | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: likely
  (func $fn_4868 (type 0) (param i32)
    local.get 0
    i32.load8_u offset=179
    i32.const 1
    i32.and
    if  ;; label = @1
      local.get 0
      i32.const 4479
      call $fn_4606
    end)
  ;; Function 4869
  ;; Public source: hb_aat_layout_compile_map(hb_aat_map_builder_t const*, hb_aat_map_t*) | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: close
  (func $fn_4869 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 4
      i32.atomic.load offset=172
      local.tee 2
      br_if 0 (;@1;)
      local.get 4
      i32.const 172
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 4
        i32.load offset=56
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 2
          br 2 (;@1;)
        end
        local.get 3
        call $fn_3165
        local.tee 2
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 2
        end
        local.get 3
        i32.const 0
        local.get 2
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        call $fn_1694
        local.get 3
        i32.atomic.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    i32.const 810032
    local.get 2
    i32.load
    local.tee 2
    i32.const 810032
    local.get 2
    select
    local.tee 2
    i32.load offset=12
    local.get 2
    i32.load offset=16
    i32.const 8
    i32.lt_u
    select
    local.tee 2
    i32.load16_u align=1
    if  ;; label = @1
      local.get 0
      local.set 9
      block  ;; label = @2
        local.get 1
        local.get 2
        local.tee 3
        i32.load offset=4 align=1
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
        local.tee 6
        i32.const 0
        local.get 6
        i32.const 0
        i32.gt_s
        select
        local.tee 5
        i32.const 0
        call $fn_223
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 5
          local.get 1
          i32.load offset=4
          local.tee 0
          i32.gt_u
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.load offset=8
              local.get 0
              i32.const 12
              i32.mul
              i32.add
              local.tee 0
              i64.const 0
              i64.store align=4
              local.get 0
              i32.const 0
              i32.store offset=8
              local.get 1
              local.get 1
              i32.load offset=4
              i32.const 1
              i32.add
              local.tee 0
              i32.store offset=4
              local.get 0
              local.get 5
              i32.lt_u
              br_if 0 (;@5;)
              br 2 (;@3;)
            end
            unreachable
          end
          local.get 0
          local.get 5
          i32.le_u
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          i32.sub
          local.set 4
          local.get 1
          i32.load offset=8
          local.get 0
          i32.const 12
          i32.mul
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 0
            i32.const 12
            i32.sub
            local.tee 2
            i32.load
            i32.const 1
            i32.sub
            i32.const -3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 8
              i32.sub
              i32.const 0
              i32.store
              local.get 0
              i32.const 4
              i32.sub
              i32.load
              call $free
            end
            local.get 0
            i32.const 8
            i32.sub
            i32.const 0
            i32.store
            local.get 2
            i32.const 0
            i32.store
            local.get 0
            i32.const 4
            i32.sub
            i32.const 0
            i32.store
            local.get 2
            local.set 0
            local.get 4
            i32.const 1
            i32.sub
            local.tee 4
            br_if 0 (;@4;)
          end
        end
        local.get 1
        local.get 5
        i32.store offset=4
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.get 6
        local.get 6
        i32.const 1
        i32.le_u
        select
        local.set 16
        local.get 3
        i32.const 8
        i32.add
        local.set 6
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=4
            local.get 10
            i32.le_u
            if  ;; label = @5
              i32.const 1858944
              local.tee 0
              i32.const 810032
              i64.load
              i64.store
              i32.const 1858952
              i32.const 810040
              i32.load
              i32.store
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=8
            local.get 10
            i32.const 12
            i32.mul
            i32.add
            local.set 0
          end
          i32.const 0
          local.set 11
          global.get 0
          i32.const 48
          i32.sub
          local.tee 7
          global.set 0
          local.get 6
          i32.load align=1
          local.tee 2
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
          local.set 12
          local.get 6
          i32.load offset=8 align=1
          local.tee 2
          if  ;; label = @4
            i32.const 1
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
            local.tee 2
            local.get 2
            i32.const 1
            i32.le_u
            select
            local.set 17
            local.get 6
            i32.const 16
            i32.add
            local.set 18
            loop  ;; label = @5
              local.get 18
              local.get 11
              i32.const 12
              i32.mul
              i32.add
              local.tee 13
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
              local.set 4
              local.get 13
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
              local.set 5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    i32.load offset=40
                    local.tee 8
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      local.get 8
                      i32.const 1
                      i32.sub
                      local.set 8
                      local.get 9
                      i32.load offset=44
                      local.set 19
                      local.get 5
                      local.set 3
                      local.get 4
                      local.set 2
                      loop  ;; label = @10
                        local.get 2
                        local.set 4
                        local.get 3
                        local.set 5
                        i32.const 0
                        local.set 3
                        local.get 8
                        local.set 2
                        loop  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 19
                                local.get 2
                                local.get 3
                                i32.add
                                i32.const 1
                                i32.shr_u
                                local.tee 15
                                i32.const 4
                                i32.shl
                                i32.add
                                local.tee 14
                                i32.load
                                local.tee 20
                                local.get 5
                                i32.ne
                                if  ;; label = @15
                                  local.get 5
                                  local.get 20
                                  i32.ge_s
                                  br_if 1 (;@14;)
                                  br 2 (;@13;)
                                end
                                local.get 4
                                local.get 14
                                i32.load offset=4
                                local.tee 14
                                i32.eq
                                br_if 7 (;@7;)
                                local.get 4
                                local.get 14
                                i32.lt_s
                                br_if 1 (;@13;)
                              end
                              local.get 15
                              i32.const 1
                              i32.add
                              local.set 3
                              br 1 (;@12;)
                            end
                            local.get 15
                            i32.const 1
                            i32.sub
                            local.set 2
                          end
                          local.get 2
                          local.get 3
                          i32.ge_s
                          br_if 0 (;@11;)
                        end
                        local.get 5
                        i32.const 3
                        i32.ne
                        br_if 2 (;@8;)
                        i32.const 1
                        local.set 2
                        i32.const 37
                        local.set 3
                        local.get 4
                        i32.const 3
                        i32.eq
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const 768
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 768
                    i32.eq
                    br_if 2 (;@6;)
                  end
                  local.get 5
                  i32.const 39
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 4
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 9
                  i32.load
                  local.set 2
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.atomic.load offset=192
                      local.tee 3
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=56
                      local.tee 3
                      i32.eqz
                      if  ;; label = @10
                        i32.const 810032
                        local.set 3
                        br 1 (;@9;)
                      end
                      local.get 7
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=8 align=8
                      local.get 7
                      i64.const 0
                      i64.store offset=21 align=1
                      local.get 7
                      i64.const 0
                      i64.store
                      local.get 7
                      i32.const 0
                      i32.store offset=32
                      local.get 7
                      i32.const 0
                      i32.store8 offset=41
                      local.get 3
                      call $fn_324
                      local.set 5
                      local.get 7
                      i32.const 1
                      i32.store8 offset=40
                      local.get 7
                      local.get 5
                      i32.store offset=36
                      local.get 7
                      local.get 3
                      i32.const 1819566439
                      call $fn_288
                      call $fn_4861
                      local.set 3
                      local.get 7
                      i32.load offset=32
                      local.tee 5
                      if  ;; label = @10
                        local.get 5
                        call $via_font_collection_clear_caches_210
                      end
                      local.get 2
                      i32.const 0
                      local.get 3
                      i32.const 810032
                      local.get 3
                      select
                      local.tee 3
                      i32.atomic.rmw.cmpxchg offset=192
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      call $fn_316
                      br 1 (;@8;)
                    end
                  end
                  local.get 4
                  i32.const 1
                  i32.sub
                  local.tee 5
                  i32.const 810032
                  local.tee 2
                  local.get 3
                  i32.load offset=12
                  local.get 3
                  i32.load offset=16
                  i32.const 12
                  i32.lt_u
                  select
                  local.tee 4
                  i32.load offset=8 align=1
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
                  i32.lt_u
                  if  ;; label = @8
                    local.get 4
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const 12
                    i32.add
                    local.set 2
                  end
                  local.get 4
                  local.get 2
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
                  i32.add
                  local.get 2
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
                  call $fn_2458
                  local.get 9
                  i32.load offset=12
                  call $fn_5070
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 13
                i32.load offset=8 align=1
                local.tee 2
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
                local.get 12
                i32.and
                local.get 13
                i32.load offset=4 align=1
                local.tee 2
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
                i32.or
                local.set 12
              end
              local.get 11
              i32.const 1
              i32.add
              local.tee 11
              local.get 17
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 7
          i32.const 48
          i32.add
          global.set 0
          local.get 12
          local.set 2
          local.get 9
          i32.load offset=52
          local.set 3
          local.get 9
          i32.load offset=48
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              local.tee 4
              local.get 0
              i32.load
              i32.ge_s
              if  ;; label = @6
                local.get 0
                local.get 4
                i32.const 1
                i32.add
                i32.const 0
                call $fn_223
                i32.eqz
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=4
                local.set 4
              end
              local.get 0
              local.get 4
              i32.const 1
              i32.add
              i32.store offset=4
              local.get 0
              i32.load offset=8
              local.get 4
              i32.const 12
              i32.mul
              i32.add
              local.tee 0
              local.get 3
              i32.store offset=8
              local.get 0
              local.get 5
              i32.store offset=4
              local.get 0
              local.get 2
              i32.store
              br 1 (;@4;)
            end
            i32.const 1858944
            i32.const 810032
            i64.load
            i64.store
            i32.const 1858952
            i32.const 810040
            i32.load
            i32.store
          end
          local.get 6
          local.get 6
          i32.load offset=4 align=1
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
          i32.add
          local.set 6
          local.get 10
          i32.const 1
          i32.add
          local.tee 10
          local.get 16
          i32.ne
          br_if 0 (;@3;)
        end
      end
      return
    end
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 4
      i32.atomic.load offset=176
      local.tee 2
      br_if 0 (;@1;)
      local.get 4
      i32.const 176
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 4
        i32.load offset=56
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 2
          br 2 (;@1;)
        end
        local.get 3
        call $fn_3164
        local.tee 2
        i32.eqz
        if  ;; label = @3
          i32.const 810032
          local.set 2
        end
        local.get 3
        i32.const 0
        local.get 2
        i32.atomic.rmw.cmpxchg
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        call $fn_1694
        local.get 3
        i32.atomic.load
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
      end
    end
    i32.const 810032
    local.get 2
    i32.load
    local.tee 2
    i32.const 810032
    local.get 2
    select
    local.tee 2
    i32.load offset=12
    local.get 2
    i32.load offset=16
    i32.const 8
    i32.lt_u
    select
    local.tee 2
    i32.load16_u align=1
    if  ;; label = @1
      local.get 0
      local.set 9
      block  ;; label = @2
        local.get 1
        local.get 2
        local.tee 3
        i32.load offset=4 align=1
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
        local.tee 6
        i32.const 0
        local.get 6
        i32.const 0
        i32.gt_s
        select
        local.tee 5
        i32.const 0
        call $fn_223
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 5
          local.get 1
          i32.load offset=4
          local.tee 0
          i32.gt_u
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              i32.load offset=8
              local.get 0
              i32.const 12
              i32.mul
              i32.add
              local.tee 0
              i64.const 0
              i64.store align=4
              local.get 0
              i32.const 0
              i32.store offset=8
              local.get 1
              local.get 1
              i32.load offset=4
              i32.const 1
              i32.add
              local.tee 0
              i32.store offset=4
              local.get 0
              local.get 5
              i32.lt_u
              br_if 0 (;@5;)
              br 2 (;@3;)
            end
            unreachable
          end
          local.get 0
          local.get 5
          i32.le_u
          br_if 0 (;@3;)
          local.get 0
          local.get 5
          i32.sub
          local.set 4
          local.get 1
          i32.load offset=8
          local.get 0
          i32.const 12
          i32.mul
          i32.add
          local.set 0
          loop  ;; label = @4
            local.get 0
            i32.const 12
            i32.sub
            local.tee 2
            i32.load
            i32.const 1
            i32.sub
            i32.const -3
            i32.le_u
            if  ;; label = @5
              local.get 0
              i32.const 8
              i32.sub
              i32.const 0
              i32.store
              local.get 0
              i32.const 4
              i32.sub
              i32.load
              call $free
            end
            local.get 0
            i32.const 8
            i32.sub
            i32.const 0
            i32.store
            local.get 2
            i32.const 0
            i32.store
            local.get 0
            i32.const 4
            i32.sub
            i32.const 0
            i32.store
            local.get 2
            local.set 0
            local.get 4
            i32.const 1
            i32.sub
            local.tee 4
            br_if 0 (;@4;)
          end
        end
        local.get 1
        local.get 5
        i32.store offset=4
        local.get 8
        i32.eqz
        br_if 0 (;@2;)
        i32.const 1
        local.get 6
        local.get 6
        i32.const 1
        i32.le_u
        select
        local.set 16
        local.get 3
        i32.const 8
        i32.add
        local.set 6
        loop  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load offset=4
            local.get 10
            i32.le_u
            if  ;; label = @5
              i32.const 1858944
              local.tee 0
              i32.const 810032
              i64.load
              i64.store
              i32.const 1858952
              i32.const 810040
              i32.load
              i32.store
              br 1 (;@4;)
            end
            local.get 1
            i32.load offset=8
            local.get 10
            i32.const 12
            i32.mul
            i32.add
            local.set 0
          end
          i32.const 0
          local.set 11
          global.get 0
          i32.const 48
          i32.sub
          local.tee 7
          global.set 0
          local.get 6
          i32.load align=1
          local.tee 2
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
          local.set 12
          local.get 6
          i32.load16_u offset=8 align=1
          local.tee 2
          if  ;; label = @4
            i32.const 1
            local.get 2
            i32.const 8
            i32.shl
            local.get 2
            i32.const 8
            i32.shr_u
            i32.or
            i32.const 65535
            i32.and
            local.tee 2
            local.get 2
            i32.const 1
            i32.le_u
            select
            local.set 17
            local.get 6
            i32.const 12
            i32.add
            local.set 18
            loop  ;; label = @5
              local.get 18
              local.get 11
              i32.const 12
              i32.mul
              i32.add
              local.tee 13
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
              local.set 4
              local.get 13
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
              local.set 5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    i32.load offset=40
                    local.tee 8
                    i32.const 0
                    i32.gt_s
                    if  ;; label = @9
                      local.get 8
                      i32.const 1
                      i32.sub
                      local.set 8
                      local.get 9
                      i32.load offset=44
                      local.set 19
                      local.get 5
                      local.set 3
                      local.get 4
                      local.set 2
                      loop  ;; label = @10
                        local.get 2
                        local.set 4
                        local.get 3
                        local.set 5
                        i32.const 0
                        local.set 3
                        local.get 8
                        local.set 2
                        loop  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 19
                                local.get 2
                                local.get 3
                                i32.add
                                i32.const 1
                                i32.shr_u
                                local.tee 15
                                i32.const 4
                                i32.shl
                                i32.add
                                local.tee 14
                                i32.load
                                local.tee 20
                                local.get 5
                                i32.ne
                                if  ;; label = @15
                                  local.get 5
                                  local.get 20
                                  i32.ge_s
                                  br_if 1 (;@14;)
                                  br 2 (;@13;)
                                end
                                local.get 4
                                local.get 14
                                i32.load offset=4
                                local.tee 14
                                i32.eq
                                br_if 7 (;@7;)
                                local.get 4
                                local.get 14
                                i32.lt_s
                                br_if 1 (;@13;)
                              end
                              local.get 15
                              i32.const 1
                              i32.add
                              local.set 3
                              br 1 (;@12;)
                            end
                            local.get 15
                            i32.const 1
                            i32.sub
                            local.set 2
                          end
                          local.get 2
                          local.get 3
                          i32.ge_s
                          br_if 0 (;@11;)
                        end
                        local.get 5
                        i32.const 3
                        i32.ne
                        br_if 2 (;@8;)
                        i32.const 1
                        local.set 2
                        i32.const 37
                        local.set 3
                        local.get 4
                        i32.const 3
                        i32.eq
                        br_if 0 (;@10;)
                      end
                      br 1 (;@8;)
                    end
                    local.get 3
                    i32.const 768
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 768
                    i32.eq
                    br_if 2 (;@6;)
                  end
                  local.get 5
                  i32.const 39
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 4
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 9
                  i32.load
                  local.set 2
                  loop  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      i32.atomic.load offset=192
                      local.tee 3
                      br_if 0 (;@9;)
                      local.get 2
                      i32.load offset=56
                      local.tee 3
                      i32.eqz
                      if  ;; label = @10
                        i32.const 810032
                        local.set 3
                        br 1 (;@9;)
                      end
                      local.get 7
                      v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
                      v128.store offset=8 align=8
                      local.get 7
                      i64.const 0
                      i64.store offset=21 align=1
                      local.get 7
                      i64.const 0
                      i64.store
                      local.get 7
                      i32.const 0
                      i32.store offset=32
                      local.get 7
                      i32.const 0
                      i32.store8 offset=41
                      local.get 3
                      call $fn_324
                      local.set 5
                      local.get 7
                      i32.const 1
                      i32.store8 offset=40
                      local.get 7
                      local.get 5
                      i32.store offset=36
                      local.get 7
                      local.get 3
                      i32.const 1819566439
                      call $fn_288
                      call $fn_4861
                      local.set 3
                      local.get 7
                      i32.load offset=32
                      local.tee 5
                      if  ;; label = @10
                        local.get 5
                        call $via_font_collection_clear_caches_210
                      end
                      local.get 2
                      i32.const 0
                      local.get 3
                      i32.const 810032
                      local.get 3
                      select
                      local.tee 3
                      i32.atomic.rmw.cmpxchg offset=192
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      call $fn_316
                      br 1 (;@8;)
                    end
                  end
                  local.get 4
                  i32.const 1
                  i32.sub
                  local.tee 5
                  i32.const 810032
                  local.tee 2
                  local.get 3
                  i32.load offset=12
                  local.get 3
                  i32.load offset=16
                  i32.const 12
                  i32.lt_u
                  select
                  local.tee 4
                  i32.load offset=8 align=1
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
                  i32.lt_u
                  if  ;; label = @8
                    local.get 4
                    local.get 5
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const 12
                    i32.add
                    local.set 2
                  end
                  local.get 4
                  local.get 2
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
                  i32.add
                  local.get 2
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
                  call $fn_2458
                  local.get 9
                  i32.load offset=12
                  call $fn_5070
                  i32.eqz
                  br_if 1 (;@6;)
                end
                local.get 13
                i32.load offset=8 align=1
                local.tee 2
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
                local.get 12
                i32.and
                local.get 13
                i32.load offset=4 align=1
                local.tee 2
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
                i32.or
                local.set 12
              end
              local.get 11
              i32.const 1
              i32.add
              local.tee 11
              local.get 17
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 7
          i32.const 48
          i32.add
          global.set 0
          local.get 12
          local.set 2
          local.get 9
          i32.load offset=52
          local.set 3
          local.get 9
          i32.load offset=48
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              i32.load offset=4
              local.tee 4
              local.get 0
              i32.load
              i32.ge_s
              if  ;; label = @6
                local.get 0
                local.get 4
                i32.const 1
                i32.add
                i32.const 0
                call $fn_223
                i32.eqz
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=4
                local.set 4
              end
              local.get 0
              local.get 4
              i32.const 1
              i32.add
              i32.store offset=4
              local.get 0
              i32.load offset=8
              local.get 4
              i32.const 12
              i32.mul
              i32.add
              local.tee 0
              local.get 3
              i32.store offset=8
              local.get 0
              local.get 5
              i32.store offset=4
              local.get 0
              local.get 2
              i32.store
              br 1 (;@4;)
            end
            i32.const 1858944
            i32.const 810032
            i64.load
            i64.store
            i32.const 1858952
            i32.const 810040
            i32.load
            i32.store
          end
          local.get 6
          local.get 6
          i32.load offset=4 align=1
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
          i32.add
          local.set 6
          local.get 10
          i32.const 1
          i32.add
          local.tee 10
          local.get 16
          i32.ne
          br_if 0 (;@3;)
        end
      end
    end)
  ;; Function 4870
  ;; Public source: hb_aat_map_builder_t::compile(hb_aat_map_t&) | third_party/externals/harfbuzz/src/hb-aat-map.cc | match: close
  (func $fn_4870 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 15
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load offset=28
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_4869
        br 1 (;@1;)
      end
      i32.const -1
      local.set 3
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 1
        i32.shl
        local.tee 6
        i32.const 178956969
        i32.le_u
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.or
          local.tee 3
          i32.const -1
          i32.const 0
          local.get 3
          i32.const 24
          i32.mul
          call $fn_229
          local.tee 4
          select
          local.set 3
          i32.const 0
          local.get 0
          i32.load offset=28
          local.tee 2
          i32.eqz
          br_if 1 (;@2;)
          drop
        end
        loop  ;; label = @3
          local.get 0
          i32.load offset=32
          local.get 9
          i32.const 24
          i32.mul
          i32.add
          local.tee 7
          i32.load offset=16
          local.get 7
          i32.load offset=20
          i32.ne
          if  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 3
                        i32.const 0
                        i32.ge_s
                        if  ;; label = @11
                          local.get 5
                          i32.const 1
                          i32.add
                          local.tee 8
                          i32.const 0
                          local.get 8
                          i32.const 0
                          i32.gt_s
                          select
                          local.set 6
                          local.get 8
                          local.get 3
                          local.tee 2
                          i32.le_s
                          br_if 1 (;@10;)
                          loop  ;; label = @12
                            local.get 6
                            local.get 2
                            local.get 2
                            i32.const 1
                            i32.shr_u
                            i32.add
                            i32.const 8
                            i32.add
                            local.tee 2
                            i32.gt_u
                            br_if 0 (;@12;)
                          end
                          local.get 2
                          i32.const 178956971
                          i32.lt_u
                          if  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                local.get 3
                                if (result i32)  ;; label = @15
                                  local.get 4
                                else
                                  local.get 4
                                  br_if 1 (;@14;)
                                  i32.const 0
                                end
                                local.get 2
                                i32.const 24
                                i32.mul
                                call $fn_229
                                local.tee 10
                                br_if 5 (;@9;)
                                br 1 (;@13;)
                              end
                              local.get 2
                              i32.const 24
                              i32.mul
                              call $malloc
                              local.tee 10
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 5
                              i32.const 24
                              i32.mul
                              local.tee 3
                              i32.eqz
                              br_if 4 (;@9;)
                              local.get 3
                              i32.eqz
                              br_if 4 (;@9;)
                              local.get 10
                              local.get 4
                              local.get 3
                              memory.copy
                              br 4 (;@9;)
                            end
                            local.get 2
                            local.get 3
                            i32.le_u
                            br_if 2 (;@10;)
                          end
                          local.get 3
                          i32.const -1
                          i32.xor
                          local.set 3
                        end
                        i32.const 1858944
                        i32.const 810032
                        v128.load
                        v128.store
                        i32.const 1858960
                        i32.const 810048
                        i64.load
                        i64.store
                        br 2 (;@8;)
                      end
                      local.get 4
                      local.set 10
                      local.get 3
                      local.set 2
                    end
                    block  ;; label = @9
                      local.get 5
                      local.get 6
                      i32.ge_u
                      br_if 0 (;@9;)
                      local.get 6
                      local.get 5
                      i32.sub
                      i32.const 24
                      i32.mul
                      local.tee 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 3
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 10
                      local.get 5
                      i32.const 24
                      i32.mul
                      i32.add
                      i32.const 0
                      local.get 3
                      memory.fill
                    end
                    local.get 7
                    i32.load offset=16
                    local.set 4
                    local.get 10
                    local.get 6
                    i32.const 24
                    i32.mul
                    local.tee 11
                    i32.add
                    local.tee 3
                    i32.const 20
                    i32.sub
                    i32.const 1
                    i32.store8
                    local.get 3
                    i32.const 24
                    i32.sub
                    local.get 4
                    i32.store
                    local.get 3
                    i32.const 16
                    i32.sub
                    local.get 7
                    v128.load align=4
                    v128.store align=4
                    local.get 6
                    i32.const 1
                    i32.add
                    local.tee 4
                    i32.const 0
                    local.get 4
                    i32.const 0
                    i32.gt_s
                    select
                    local.set 5
                    local.get 4
                    local.get 2
                    local.tee 3
                    i32.le_s
                    br_if 1 (;@7;)
                    loop  ;; label = @9
                      local.get 5
                      local.get 3
                      local.get 3
                      i32.const 1
                      i32.shr_u
                      i32.add
                      i32.const 8
                      i32.add
                      local.tee 3
                      i32.gt_u
                      br_if 0 (;@9;)
                    end
                    local.get 3
                    i32.const 178956971
                    i32.lt_u
                    if  ;; label = @9
                      local.get 3
                      i32.const 24
                      i32.mul
                      local.set 4
                      block  ;; label = @10
                        local.get 2
                        i32.eqz
                        if  ;; label = @11
                          local.get 4
                          call $malloc
                          local.tee 4
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 11
                          i32.eqz
                          local.tee 2
                          br_if 5 (;@6;)
                          local.get 2
                          br_if 5 (;@6;)
                          local.get 4
                          local.get 10
                          local.get 11
                          memory.copy
                          br 5 (;@6;)
                        end
                        local.get 10
                        local.get 4
                        call $fn_229
                        local.tee 4
                        br_if 4 (;@6;)
                      end
                      local.get 2
                      local.get 3
                      i32.ge_u
                      br_if 2 (;@7;)
                    end
                    local.get 2
                    i32.const -1
                    i32.xor
                    local.set 3
                    local.get 6
                    local.set 5
                    local.get 10
                    local.set 4
                  end
                  i32.const 1858944
                  local.tee 2
                  i32.const 810032
                  v128.load
                  v128.store
                  i32.const 1858960
                  i32.const 810048
                  i64.load
                  i64.store
                  br 2 (;@5;)
                end
                local.get 10
                local.set 4
                local.get 2
                local.set 3
              end
              block  ;; label = @6
                local.get 8
                i32.const 2147483647
                i32.eq
                br_if 0 (;@6;)
                local.get 5
                local.get 6
                i32.sub
                i32.const 24
                i32.mul
                local.tee 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                local.get 11
                i32.add
                i32.const 0
                local.get 2
                memory.fill
              end
              local.get 4
              local.get 5
              i32.const 24
              i32.mul
              i32.add
              i32.const 24
              i32.sub
              local.set 2
            end
            local.get 7
            i32.load offset=20
            local.set 6
            local.get 2
            i32.const 0
            i32.store8 offset=4
            local.get 2
            local.get 6
            i32.store
            local.get 2
            local.get 7
            v128.load align=4
            v128.store offset=8 align=4
            local.get 0
            i32.load offset=28
            local.set 2
          end
          local.get 9
          i32.const 1
          i32.add
          local.tee 9
          local.get 2
          i32.lt_u
          br_if 0 (;@3;)
        end
        local.get 5
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 5
          local.get 2
          br 1 (;@2;)
        end
        local.get 4
        local.get 5
        i32.const 24
        i32.const 4477
        call $fn_3166
        local.get 0
        i32.load offset=28
      end
      i32.const 1
      i32.add
      local.set 6
      block  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 3
          local.get 3
          i32.const 0
          i32.lt_s
          br_if 0 (;@3;)
          drop
          local.get 5
          i32.const 1
          i32.add
          local.tee 2
          i32.const 0
          local.get 2
          i32.const 0
          i32.gt_s
          select
          local.set 13
          block  ;; label = @4
            block  ;; label = @5
              local.get 2
              local.get 3
              i32.gt_s
              if  ;; label = @6
                local.get 3
                local.set 11
                loop  ;; label = @7
                  local.get 13
                  local.get 11
                  local.get 11
                  i32.const 1
                  i32.shr_u
                  i32.add
                  i32.const 8
                  i32.add
                  local.tee 11
                  i32.gt_u
                  br_if 0 (;@7;)
                end
                local.get 3
                i32.const -1
                i32.xor
                local.get 11
                i32.const 178956971
                i32.ge_u
                br_if 3 (;@3;)
                drop
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 3
                    if (result i32)  ;; label = @9
                      local.get 4
                    else
                      local.get 4
                      br_if 1 (;@8;)
                      i32.const 0
                    end
                    local.get 11
                    i32.const 24
                    i32.mul
                    call $fn_229
                    local.tee 2
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 2
                    local.set 4
                    br 3 (;@5;)
                  end
                  local.get 11
                  i32.const 24
                  i32.mul
                  call $malloc
                  local.tee 2
                  i32.eqz
                  br_if 0 (;@7;)
                  block  ;; label = @8
                    local.get 5
                    i32.const 24
                    i32.mul
                    local.tee 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 3
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 4
                    local.get 3
                    memory.copy
                  end
                  local.get 2
                  local.set 4
                  br 2 (;@5;)
                end
                local.get 3
                local.get 11
                i32.lt_u
                br_if 2 (;@4;)
              end
              local.get 3
              local.set 11
            end
            block  ;; label = @5
              local.get 5
              local.get 13
              i32.ge_u
              br_if 0 (;@5;)
              local.get 13
              local.get 5
              i32.sub
              i32.const 24
              i32.mul
              local.tee 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 3
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 5
              i32.const 24
              i32.mul
              i32.add
              i32.const 0
              local.get 3
              memory.fill
            end
            local.get 4
            local.get 13
            i32.const 24
            i32.mul
            i32.add
            i32.const 24
            i32.sub
            local.set 2
            br 2 (;@2;)
          end
          local.get 3
          i32.const -1
          i32.xor
        end
        local.set 11
        i32.const 1858944
        local.tee 2
        i32.const 810032
        v128.load
        v128.store
        i32.const 1858960
        i32.const 810048
        i64.load
        i64.store
        local.get 5
        local.set 13
      end
      i32.const 0
      local.set 3
      local.get 2
      i32.const 0
      i32.store8 offset=4
      local.get 2
      i32.const -1
      i32.store
      local.get 2
      local.get 15
      i64.load
      i64.store offset=8 align=4
      local.get 2
      local.get 15
      i32.load offset=8
      i32.store offset=16
      local.get 2
      local.get 6
      i32.store offset=20
      local.get 13
      if (result i32)  ;; label = @2
        local.get 0
        i32.const 36
        i32.add
        local.set 14
        i32.const 0
        local.set 10
        i32.const 0
        local.set 2
        i32.const 0
        local.set 9
        loop  ;; label = @3
          local.get 3
          local.set 6
          local.get 9
          local.set 8
          local.get 2
          local.set 7
          local.get 10
          local.get 4
          local.get 16
          i32.const 24
          i32.mul
          i32.add
          local.tee 12
          i32.load
          i32.ne
          if  ;; label = @4
            local.get 14
            i32.load
            local.tee 3
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 14
              local.get 3
              i32.const -1
              i32.xor
              i32.store
            end
            local.get 14
            i32.const 0
            i32.const 0
            call $fn_1472
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store offset=40
            end
            local.get 14
            local.get 8
            i32.const 1
            call $fn_1472
            drop
            block  ;; label = @5
              local.get 14
              i32.load
              i32.const 0
              i32.lt_s
              if  ;; label = @6
                local.get 0
                i32.load offset=40
                local.set 2
                br 1 (;@5;)
              end
              local.get 0
              i32.const 0
              i32.store offset=40
              local.get 0
              local.get 8
              i32.const 4
              i32.shl
              local.tee 3
              if (result i32)  ;; label = @6
                local.get 3
                if  ;; label = @7
                  local.get 0
                  i32.load offset=44
                  local.get 6
                  local.get 3
                  memory.copy
                end
                local.get 0
                i32.load offset=40
              else
                i32.const 0
              end
              local.get 8
              i32.add
              local.tee 2
              i32.store offset=40
            end
            local.get 0
            local.get 10
            i32.store offset=48
            local.get 0
            local.get 12
            i32.load
            i32.const 1
            i32.sub
            i32.store offset=52
            block  ;; label = @5
              local.get 2
              i32.eqz
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=44
              local.get 2
              i32.const 16
              i32.const 4478
              call $fn_3166
              i32.const 1
              local.set 2
              i32.const 0
              local.set 5
              local.get 0
              i32.load offset=40
              local.tee 3
              i32.const 1
              i32.gt_u
              if  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load offset=44
                    local.tee 10
                    local.get 2
                    i32.const 4
                    i32.shl
                    i32.add
                    local.tee 9
                    i32.load
                    local.get 10
                    local.get 5
                    i32.const 4
                    i32.shl
                    i32.add
                    local.tee 17
                    i32.load
                    i32.eq
                    if  ;; label = @9
                      local.get 9
                      i32.load8_u offset=8
                      br_if 1 (;@8;)
                      local.get 17
                      i32.load offset=4
                      local.get 9
                      i32.load offset=4
                      i32.xor
                      i32.const 2
                      i32.lt_u
                      br_if 1 (;@8;)
                    end
                    local.get 10
                    local.get 5
                    i32.const 1
                    i32.add
                    local.tee 5
                    i32.const 4
                    i32.shl
                    i32.add
                    local.get 9
                    v128.load align=4
                    v128.store align=4
                    local.get 0
                    i32.load offset=40
                    local.set 3
                  end
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 2
                  local.get 3
                  i32.lt_u
                  br_if 0 (;@7;)
                end
                local.get 5
                i32.const 1
                i32.add
                local.set 2
              end
              local.get 3
              local.get 2
              i32.const 0
              local.get 2
              i32.const 0
              i32.gt_s
              select
              local.tee 2
              i32.le_u
              br_if 0 (;@5;)
              local.get 0
              local.get 2
              i32.store offset=40
              local.get 0
              i32.load offset=36
              i32.const 1
              i32.sub
              i32.const -3
              i32.gt_u
              br_if 0 (;@5;)
              local.get 14
              local.get 2
              i32.const 1
              call $fn_1472
              drop
            end
            local.get 0
            local.get 1
            call $fn_4869
            local.get 12
            i32.load
            local.set 10
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  block  ;; label = @8
                    local.get 12
                    i32.load8_u offset=4
                    i32.const 1
                    i32.eq
                    if  ;; label = @9
                      local.get 8
                      i32.const 1
                      i32.add
                      local.set 9
                      local.get 7
                      local.get 8
                      i32.gt_s
                      br_if 3 (;@6;)
                      local.get 7
                      local.get 7
                      i32.const 0
                      i32.lt_s
                      br_if 2 (;@7;)
                      drop
                      local.get 7
                      local.tee 2
                      local.get 9
                      i32.ge_u
                      br_if 3 (;@6;)
                      loop  ;; label = @10
                        local.get 9
                        local.get 2
                        local.get 2
                        i32.const 1
                        i32.shr_u
                        i32.add
                        i32.const 8
                        i32.add
                        local.tee 2
                        i32.gt_u
                        br_if 0 (;@10;)
                      end
                      local.get 2
                      i32.const 268435456
                      i32.ge_u
                      br_if 1 (;@8;)
                      block  ;; label = @10
                        local.get 7
                        if (result i32)  ;; label = @11
                          local.get 6
                        else
                          local.get 6
                          br_if 1 (;@10;)
                          i32.const 0
                        end
                        local.get 2
                        i32.const 4
                        i32.shl
                        call $fn_229
                        local.tee 3
                        br_if 5 (;@5;)
                        br 2 (;@8;)
                      end
                      local.get 2
                      i32.const 4
                      i32.shl
                      call $malloc
                      local.tee 3
                      i32.eqz
                      br_if 1 (;@8;)
                      local.get 8
                      i32.const 4
                      i32.shl
                      local.tee 7
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 7
                      i32.eqz
                      br_if 4 (;@5;)
                      local.get 3
                      local.get 6
                      local.get 7
                      memory.copy
                      br 4 (;@5;)
                    end
                    local.get 8
                    if (result i32)  ;; label = @9
                      block (result i32)  ;; label = @10
                        local.get 12
                        i32.load offset=12
                        local.set 9
                        local.get 12
                        i32.load offset=8
                        local.set 5
                        i32.const 0
                        local.set 3
                        block  ;; label = @11
                          loop  ;; label = @12
                            local.get 3
                            i32.const 1
                            i32.add
                            local.set 2
                            local.get 6
                            local.get 3
                            i32.const 4
                            i32.shl
                            i32.add
                            local.tee 12
                            i32.load
                            local.get 5
                            i32.eq
                            if  ;; label = @13
                              local.get 9
                              local.get 12
                              i32.load offset=4
                              i32.eq
                              br_if 2 (;@11;)
                            end
                            local.get 8
                            local.get 2
                            local.tee 3
                            i32.ne
                            br_if 0 (;@12;)
                          end
                          local.get 8
                          br 1 (;@10;)
                        end
                        block  ;; label = @11
                          local.get 2
                          local.get 8
                          i32.ge_u
                          br_if 0 (;@11;)
                          i32.const 0
                          local.set 9
                          local.get 8
                          local.get 3
                          i32.const -1
                          i32.xor
                          i32.add
                          i32.const 3
                          i32.and
                          local.tee 5
                          if  ;; label = @12
                            loop  ;; label = @13
                              local.get 6
                              local.get 2
                              i32.const 4
                              i32.shl
                              i32.add
                              local.tee 12
                              i32.const 16
                              i32.sub
                              local.get 12
                              v128.load align=4
                              v128.store align=4
                              local.get 2
                              i32.const 1
                              i32.add
                              local.set 2
                              local.get 9
                              i32.const 1
                              i32.add
                              local.tee 9
                              local.get 5
                              i32.ne
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 8
                          local.get 3
                          i32.sub
                          i32.const 2
                          i32.sub
                          i32.const 3
                          i32.lt_u
                          br_if 0 (;@11;)
                          loop  ;; label = @12
                            local.get 6
                            local.get 2
                            i32.const 4
                            i32.shl
                            i32.add
                            local.tee 3
                            i32.const 16
                            i32.sub
                            local.get 3
                            v128.load align=4
                            v128.store align=4
                            local.get 3
                            v128.load offset=16 align=4
                            local.set 18
                            local.get 3
                            local.get 3
                            v128.load offset=32 align=4
                            v128.store offset=16 align=4
                            local.get 3
                            local.get 18
                            v128.store align=4
                            local.get 3
                            local.get 3
                            v128.load offset=48 align=4
                            v128.store offset=32 align=4
                            local.get 2
                            i32.const 4
                            i32.add
                            local.tee 2
                            local.get 8
                            i32.ne
                            br_if 0 (;@12;)
                          end
                        end
                        local.get 8
                        i32.const 1
                        i32.sub
                      end
                    else
                      i32.const 0
                    end
                    local.set 9
                    local.get 6
                    local.set 3
                    local.get 7
                    local.set 2
                    br 4 (;@4;)
                  end
                  local.get 7
                  i32.const -1
                  i32.xor
                end
                local.set 2
                i32.const 1858944
                i32.const 810032
                v128.load
                v128.store
                local.get 6
                local.set 3
                local.get 8
                local.set 9
                br 2 (;@4;)
              end
              local.get 6
              local.set 3
              local.get 7
              local.set 2
            end
            local.get 3
            local.get 8
            i32.const 4
            i32.shl
            i32.add
            local.get 12
            v128.load offset=8 align=4
            v128.store align=4
          end
          local.get 16
          i32.const 1
          i32.add
          local.tee 16
          local.get 13
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 2
        i32.const 1
        i32.sub
        i32.const -2
        i32.lt_u
      else
        i32.const 0
      end
      block  ;; label = @2
        local.get 1
        i32.load offset=4
        local.tee 7
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=8
        local.tee 0
        local.set 2
        local.get 7
        i32.const 12
        i32.mul
        local.tee 1
        i32.const 12
        i32.sub
        local.tee 7
        i32.const 12
        i32.div_u
        i32.const 1
        i32.and
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=4
            local.tee 2
            if  ;; label = @5
              local.get 0
              i32.load offset=8
              local.get 2
              i32.const 12
              i32.mul
              i32.add
              i32.const 12
              i32.sub
              local.set 2
              br 1 (;@4;)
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
          local.get 2
          i32.const -1
          i32.store offset=8
          local.get 0
          i32.const 12
          i32.add
          local.set 2
        end
        local.get 7
        i32.const 12
        i32.lt_u
        br_if 0 (;@2;)
        local.get 0
        local.get 1
        i32.add
        local.set 1
        loop  ;; label = @3
          block  ;; label = @4
            local.get 2
            i32.load offset=4
            local.tee 0
            i32.eqz
            if  ;; label = @5
              i32.const 1858944
              local.tee 0
              i32.const 810032
              i64.load
              i64.store
              i32.const 1858952
              i32.const 810040
              i32.load
              i32.store
              br 1 (;@4;)
            end
            local.get 2
            i32.load offset=8
            local.get 0
            i32.const 12
            i32.mul
            i32.add
            i32.const 12
            i32.sub
            local.set 0
          end
          local.get 0
          i32.const -1
          i32.store offset=8
          block  ;; label = @4
            local.get 2
            i32.load offset=16
            local.tee 0
            if  ;; label = @5
              local.get 2
              i32.load offset=20
              local.get 0
              i32.const 12
              i32.mul
              i32.add
              i32.const 12
              i32.sub
              local.set 0
              br 1 (;@4;)
            end
            i32.const 1858944
            local.tee 0
            i32.const 810032
            i64.load
            i64.store
            i32.const 1858952
            i32.const 810040
            i32.load
            i32.store
          end
          local.get 0
          i32.const -1
          i32.store offset=8
          local.get 2
          i32.const 24
          i32.add
          local.tee 2
          local.get 1
          i32.ne
          br_if 0 (;@3;)
        end
      end
      if  ;; label = @2
        local.get 3
        call $free
      end
      local.get 11
      i32.const 1
      i32.sub
      i32.const -3
      i32.gt_u
      br_if 0 (;@1;)
      local.get 4
      call $free
    end
    local.get 15
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 4871
  ;; Public source: hb_lazy_loader_t<OT::SVG_accelerator_t, hb_face_lazy_loader_t<OT::SVG_accelerator_t, 40u>, hb_face_t, 40u, OT::SVG_accelerator_t>::destroy(OT::SVG_accelerator_t*) | third_party/externals/harfbuzz/src/hb-ot-color.cc (shared by several files) | match: close
  ;; Direct call path from pencil_font_collection_clear_caches
  (func $via_font_collection_clear_caches_4871 (type 0) (param i32)
    (local i32 i32 i32)
    local.get 0
    i32.load offset=8
    if  ;; label = @1
      loop  ;; label = @2
        local.get 0
        i32.load offset=12
        local.get 3
        i32.const 2
        i32.shl
        i32.add
        i32.atomic.load
        local.tee 1
        if  ;; label = @3
          local.get 1
          i32.load offset=32
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
            local.get 1
            i32.const 0
            i32.store offset=36
            local.get 1
            i32.load offset=40
            call $free
          end
          local.get 1
          i32.const 0
          i32.store offset=40
          local.get 1
          i64.const 0
          i64.store offset=32 align=4
          local.get 1
          i32.load offset=12
          i32.const 1
          i32.sub
          i32.const -3
          i32.le_u
          if  ;; label = @4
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
          i32.const -57005
          i32.atomic.store offset=44
          local.get 1
          i32.atomic.load offset=52
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.const 24
            i32.add
            local.get 2
            call $via_font_collection_clear_caches_258
            local.get 2
            call $free
            local.get 1
            i32.const 0
            i32.atomic.store offset=52
          end
          local.get 1
          i32.load offset=76
          local.tee 2
          if  ;; label = @4
            local.get 2
            call $free
            local.get 1
            i32.const 0
            i32.store offset=76
          end
          local.get 1
          i64.const 0
          i64.store offset=60 align=4
          local.get 1
          i32.load
          call $via_font_collection_clear_caches_210
          local.get 1
          call $free
        end
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        local.get 0
        i32.load offset=8
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 0
    i32.load offset=4
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.load offset=12
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    i32.load
    call $via_font_collection_clear_caches_210
    local.get 0
    i32.const 0
    i32.store
    local.get 0
    i32.load offset=4
    i32.const 1
    i32.sub
    i32.const -3
    i32.le_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store offset=8
      local.get 0
      i32.load offset=12
      call $free
    end
    local.get 0
    i32.const 0
    i32.store offset=12
    local.get 0
    i64.const 0
    i64.store offset=4 align=4
    local.get 0
    call $free)
  ;; Function 4872
  ;; Public source: OT::VARC::accelerator_t::~accelerator_t() | third_party/externals/harfbuzz/src/OT/Var/VARC/VARC.cc (shared by several files) | match: close
  ;; Direct call path from pencil_font_collection_clear_caches
  (func $via_font_collection_clear_caches_4872 (type 1) (param i32) (result i32)
    (local i32)
    local.get 0
    i32.atomic.load offset=4
    local.tee 1
    if  ;; label = @1
      local.get 1
      i32.const 24
      i32.add
      call $via_font_collection_clear_caches_852
      drop
      local.get 1
      i32.load offset=12
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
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
      i32.load
      i32.const 1
      i32.sub
      i32.const -3
      i32.le_u
      if  ;; label = @2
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
    local.get 0
    i32.load
    call $via_font_collection_clear_caches_210
    local.get 0
    i32.const 0
    i32.store
    local.get 0)
  ;; Function 4873
  (func $fn_4873 (type 1) (param i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 0
      i32.atomic.load8_u offset=4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 2
          i32.store offset=20
          br 1 (;@2;)
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 0
            i32.load offset=20
            i32.const 2
            i32.sub
            br_table 2 (;@2;) 0 (;@4;) 1 (;@3;)
          end
          local.get 0
          i32.const 1
          i32.store offset=20
        end
        local.get 1
        call $malloc
        local.tee 1
        i32.eqz
        br_if 1 (;@1;)
        block  ;; label = @3
          local.get 0
          i32.load offset=16
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 0
          i32.load offset=12
          local.get 2
          memory.copy
        end
        local.get 0
        i32.load offset=28
        local.tee 2
        if  ;; label = @3
          local.get 0
          i32.load offset=24
          local.get 2
          call_indirect (type 0)
        end
        local.get 0
        i32.const 4475
        i32.store offset=28
        local.get 0
        local.get 1
        i32.store offset=24
        local.get 0
        local.get 1
        i32.store offset=12
        local.get 0
        i32.const 2
        i32.store offset=20
      end
      local.get 0
      i32.load offset=12
      return
    end
    i32.const 0)
  ;; Function 4874
  ;; Public source: hb_blob_create_or_fail | third_party/externals/harfbuzz/src/hb-blob.cc | match: likely
  (func $fn_4874 (type 10) (param i32 i32 i32 i32 i32) (result i32)
    (local i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 0
          i32.ge_s
          if  ;; label = @4
            i32.const 1
            i32.const 32
            call $fn_289
            local.tee 5
            br_if 1 (;@3;)
          end
          local.get 4
          i32.eqz
          br_if 1 (;@2;)
          local.get 3
          local.get 4
          call_indirect (type 0)
          br 1 (;@2;)
        end
        local.get 5
        v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
        v128.store offset=4 align=4
        local.get 5
        i32.const 0
        i32.store offset=28
        local.get 5
        i64.const 0
        i64.store offset=20 align=4
        local.get 5
        i32.const 1
        i32.atomic.store
        local.get 5
        i32.const 1
        i32.atomic.store8 offset=4
        local.get 5
        i32.const 0
        i32.atomic.store offset=8
        local.get 5
        i32.atomic.load
        drop
        local.get 5
        local.get 4
        i32.store offset=28
        local.get 5
        local.get 3
        i32.store offset=24
        local.get 5
        local.get 2
        i32.store offset=20
        local.get 5
        local.get 1
        i32.store offset=16
        local.get 5
        local.get 0
        i32.store offset=12
        local.get 2
        br_if 1 (;@1;)
        local.get 5
        i32.const 1
        i32.store offset=20
        local.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          i32.const 2
          i32.store offset=20
          local.get 5
          return
        end
        local.get 1
        call $malloc
        local.tee 0
        if  ;; label = @3
          block  ;; label = @4
            local.get 5
            i32.load offset=16
            local.tee 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            local.get 5
            i32.load offset=12
            local.get 1
            memory.copy
          end
          local.get 5
          i32.load offset=28
          local.tee 1
          if  ;; label = @4
            local.get 5
            i32.load offset=24
            local.get 1
            call_indirect (type 0)
          end
          local.get 5
          i32.const 4475
          i32.store offset=28
          local.get 5
          local.get 0
          i32.store offset=24
          local.get 5
          local.get 0
          i32.store offset=12
          local.get 5
          i32.const 2
          i32.store offset=20
          local.get 5
          return
        end
        local.get 5
        i32.atomic.load
        i32.eqz
        br_if 0 (;@2;)
        local.get 5
        i32.const -1
        i32.atomic.rmw.add
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 5
        i32.const -57005
        i32.atomic.store
        local.get 5
        i32.atomic.load offset=8
        local.tee 0
        if  ;; label = @3
          local.get 0
          i32.const 24
          i32.add
          local.get 0
          call $via_font_collection_clear_caches_258
          local.get 0
          call $free
          local.get 5
          i32.const 0
          i32.atomic.store offset=8
        end
        local.get 5
        i32.load offset=28
        local.tee 0
        if  ;; label = @3
          local.get 5
          i32.load offset=24
          local.get 0
          call_indirect (type 0)
          local.get 5
          i64.const 0
          i64.store offset=24 align=4
        end
        local.get 5
        call $free
      end
      i32.const 0
      local.set 5
    end
    local.get 5)
  ;; Function 4875
  ;; Public source: portable::memset64(unsigned long long*, unsigned long long, int) | src/core/SkMemset_opts.cpp | match: exact
  ;; Initial table slot: 187, 859
  (func $fn_4875 (type 45) (param i32 i64 i32)
    (local i32 i32 i32)
    block  ;; label = @1
      local.get 2
      i32.const 2
      i32.lt_s
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.sub
      local.tee 4
      i32.const 14
      i32.and
      i32.const 14
      i32.ne
      if  ;; label = @2
        local.get 4
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.add
        i32.const 7
        i32.and
        local.set 5
        loop  ;; label = @3
          local.get 0
          local.get 1
          i64.store offset=8 align=1
          local.get 0
          local.get 1
          i64.store align=1
          local.get 2
          i32.const 2
          i32.sub
          local.set 2
          local.get 0
          i32.const 16
          i32.add
          local.set 0
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 5
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 4
      i32.const 13
      i32.le_u
      br_if 0 (;@1;)
      local.get 2
      local.set 3
      loop  ;; label = @2
        local.get 0
        local.get 1
        i64.store offset=120 align=1
        local.get 0
        local.get 1
        i64.store offset=112 align=1
        local.get 0
        local.get 1
        i64.store offset=104 align=1
        local.get 0
        local.get 1
        i64.store offset=96 align=1
        local.get 0
        local.get 1
        i64.store offset=88 align=1
        local.get 0
        local.get 1
        i64.store offset=80 align=1
        local.get 0
        local.get 1
        i64.store offset=72 align=1
        local.get 0
        local.get 1
        i64.store offset=64 align=1
        local.get 0
        local.get 1
        i64.store offset=56 align=1
        local.get 0
        local.get 1
        i64.store offset=48 align=1
        local.get 0
        local.get 1
        i64.store offset=40 align=1
        local.get 0
        local.get 1
        i64.store offset=32 align=1
        local.get 0
        local.get 1
        i64.store offset=24 align=1
        local.get 0
        local.get 1
        i64.store offset=16 align=1
        local.get 0
        local.get 1
        i64.store offset=8 align=1
        local.get 0
        local.get 1
        i64.store align=1
        local.get 0
        i32.const 128
        i32.add
        local.set 0
        local.get 3
        i32.const 18
        i32.sub
        local.get 3
        i32.const 16
        i32.sub
        local.tee 2
        local.set 3
        i32.const -4
        i32.lt_u
        br_if 0 (;@2;)
      end
    end
    local.get 2
    i32.const 0
    i32.gt_s
    if  ;; label = @1
      local.get 0
      local.get 1
      i64.store
    end)
  ;; Function 4876
  (func $fn_4876 (type 0) (param i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    i32.const 1824600
    i32.const 0
    i32.store
    i32.const 1824604
    i32.load
    local.set 5
    i32.const 1824604
    local.get 0
    i32.store
    i32.const 1824608
    i32.load
    local.set 4
    i32.const -1
    i32.const -1
    local.get 0
    i64.extend_i32_u
    i64.const 20
    i64.mul
    local.tee 8
    i32.wrap_i64
    local.tee 1
    i32.const 4
    i32.add
    local.tee 2
    local.get 1
    local.get 2
    i32.gt_u
    select
    local.get 8
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    select
    call $allocate_or_abort_207
    local.tee 2
    local.get 0
    i32.store
    local.get 2
    i32.const 4
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.set 1
      local.get 0
      i32.const 20
      i32.mul
      local.tee 6
      i32.const 20
      i32.sub
      local.tee 7
      i32.const 20
      i32.div_u
      local.tee 0
      i32.const 7
      i32.and
      i32.const 7
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.add
        i32.const 7
        i32.and
        local.set 0
        loop  ;; label = @3
          local.get 1
          i32.const 0
          i32.store
          local.get 1
          i32.const 20
          i32.add
          local.set 1
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 7
      i32.const 140
      i32.lt_u
      br_if 0 (;@1;)
      local.get 2
      local.get 6
      i32.add
      local.set 0
      loop  ;; label = @2
        local.get 1
        i32.const 0
        i32.store offset=140
        local.get 1
        i32.const 0
        i32.store offset=120
        local.get 1
        i32.const 0
        i32.store offset=100
        local.get 1
        i32.const 0
        i32.store offset=80
        local.get 1
        i32.const 0
        i32.store offset=60
        local.get 1
        i32.const 0
        i32.store offset=40
        local.get 1
        i32.const 0
        i32.store offset=20
        local.get 1
        i32.const 0
        i32.store
        local.get 1
        i32.const 160
        i32.add
        local.tee 1
        local.get 0
        i32.ne
        br_if 0 (;@2;)
      end
    end
    i32.const 1824608
    local.get 2
    i32.store
    i32.const 0
    local.set 1
    block  ;; label = @1
      block  ;; label = @2
        local.get 5
        i32.const 0
        i32.gt_s
        if  ;; label = @3
          loop  ;; label = @4
            local.get 4
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.tee 0
            i32.load
            if  ;; label = @5
              local.get 0
              i32.const 4
              i32.add
              call $fn_3170
              drop
            end
            local.get 1
            i32.const 1
            i32.add
            local.tee 1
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
      local.get 4
      i32.const 4
      i32.sub
      local.tee 1
      i32.load
      local.tee 0
      if  ;; label = @2
        local.get 4
        local.get 0
        i32.const 20
        i32.mul
        i32.add
        local.set 3
        loop  ;; label = @3
          local.get 3
          i32.const 20
          i32.sub
          local.tee 0
          i32.load
          if  ;; label = @4
            local.get 3
            i32.const 4
            i32.sub
            i32.load
            local.tee 2
            if  ;; label = @5
              local.get 2
              call $fn_1192
            end
            local.get 3
            i32.const 12
            i32.sub
            call $fn_209
            drop
            local.get 0
            i32.const 0
            i32.store
          end
          local.get 0
          local.tee 3
          local.get 4
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 1
      call $free
    end)
  ;; Function 4877
  (func $fn_4877 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    local.get 0
    i32.load
    i32.store
    local.get 2
    i32.const 4
    i32.add
    local.set 4
    block  ;; label = @1
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get 3
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 4
    local.get 3
    i32.store
    local.get 4
    local.get 2
    local.get 0
    i32.load offset=8
    i32.store offset=8
    local.get 1
    i32.load
    local.set 0
    local.get 1
    i32.const 0
    i32.store
    local.get 2
    local.get 0
    i32.store offset=12
    i32.const 1824604
    i32.load
    local.tee 0
    i32.const 3
    i32.mul
    i32.const 1824600
    i32.load
    i32.const 2
    i32.shl
    i32.le_s
    if  ;; label = @1
      i32.const 4
      local.get 0
      i32.const 1
      i32.shl
      local.get 0
      i32.const 0
      i32.le_s
      select
      call $fn_4876
    end
    local.get 2
    call $fn_3170
    local.set 0
    local.get 2
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      local.get 1
      call $fn_1192
    end
    call $fn_209
    drop
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 0
    i32.const 12
    i32.add)
  ;; Function 4878
  (func $fn_4878 (type 25)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      i32.const 1824600
      i32.load
      i32.const 101
      i32.lt_s
      br_if 0 (;@1;)
      i32.const 1824600
      i64.const 0
      i64.store align=4
      i32.const 1824608
      i32.load
      local.set 0
      i32.const 1824608
      i32.const 0
      i32.store
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 4
      i32.sub
      local.tee 3
      i32.load
      local.tee 1
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 20
        i32.mul
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 2
          i32.const 20
          i32.sub
          local.tee 1
          i32.load
          if  ;; label = @4
            local.get 2
            i32.const 4
            i32.sub
            i32.load
            local.tee 4
            if  ;; label = @5
              local.get 4
              call $fn_1192
            end
            local.get 2
            i32.const 12
            i32.sub
            call $fn_209
            drop
            local.get 1
            i32.const 0
            i32.store
          end
          local.get 1
          local.tee 2
          local.get 0
          i32.ne
          br_if 0 (;@3;)
        end
      end
      local.get 3
      call $free
    end
    block  ;; label = @1
      i32.const 1858368
      i32.load
      i32.const 5
      i32.lt_s
      br_if 0 (;@1;)
      i32.const 1824604
      i32.load
      local.tee 4
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      i32.const 1824608
      i32.load
      local.set 1
      i32.const 0
      local.set 0
      loop  ;; label = @2
        local.get 1
        local.get 0
        i32.const 20
        i32.mul
        i32.add
        i32.load
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.add
          local.tee 0
          local.get 4
          i32.ne
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
      end
      local.get 0
      local.get 4
      i32.ge_s
      br_if 0 (;@1;)
      i32.const 1824608
      i32.load
      local.set 2
      local.get 4
      local.set 3
      loop  ;; label = @2
        local.get 2
        local.get 0
        i32.const 20
        i32.mul
        i32.add
        local.tee 5
        i32.load offset=16
        local.tee 1
        i32.load
        if  ;; label = @3
          block  ;; label = @4
            i32.const 1858364
            i32.atomic.load8_u
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            i32.const 1858364
            call $fn_215
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1858360
            call $fn_335
            i32.store
            i32.const 1858364
            i32.const 257
            i32.store16 align=1
          end
          local.get 1
          i32.load
          i32.const 1858360
          i32.load
          i32.load offset=56
          call_indirect (type 0)
          local.get 5
          i32.load offset=16
          i32.const 0
          i32.store
          i32.const 1824608
          i32.load
          local.set 2
          i32.const 1824604
          i32.load
          local.set 3
        end
        local.get 3
        local.get 0
        i32.const 1
        i32.add
        local.tee 1
        local.get 1
        local.get 3
        i32.lt_s
        select
        local.tee 1
        i32.const 1
        i32.sub
        local.set 5
        loop  ;; label = @3
          block  ;; label = @4
            local.get 0
            local.get 5
            i32.eq
            if  ;; label = @5
              local.get 1
              local.set 0
              br 1 (;@4;)
            end
            local.get 2
            local.get 0
            i32.const 1
            i32.add
            local.tee 0
            i32.const 20
            i32.mul
            i32.add
            i32.load
            i32.eqz
            br_if 1 (;@3;)
          end
        end
        local.get 0
        local.get 3
        local.get 0
        local.get 3
        i32.lt_s
        select
        local.tee 0
        local.get 4
        i32.ne
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4879
  ;; Public source: SkUnicode_icu::extractWords(unsigned short*, int, char const*, std::__2::vector<unsigned long, std::__2::allocator<unsigned long>>*) | modules/skunicode/src/SkUnicode_icu.cpp | match: likely
  (func $fn_4879 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 0
    i32.store offset=12
    block  ;; label = @1
      i32.const 1858372
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858372
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858372
      i32.const 257
      i32.store16 align=1
    end
    block  ;; label = @1
      block  ;; label = @2
        i32.const 0
        local.get 2
        call $fn_3173
        local.tee 2
        if  ;; label = @3
          block  ;; label = @4
            i32.const 1858364
            i32.atomic.load8_u
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            i32.const 1858364
            call $fn_215
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1858360
            call $fn_335
            i32.store
            i32.const 1858364
            i32.const 257
            i32.store16 align=1
          end
          i32.const 0
          local.get 0
          local.get 1
          i64.extend_i32_s
          local.get 5
          i32.const 12
          i32.add
          i32.const 1858360
          i32.load
          i32.load offset=112
          call_indirect (type 68)
          local.set 8
          block  ;; label = @4
            local.get 5
            i32.load offset=12
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            block  ;; label = @5
              i32.const 1858364
              i32.atomic.load8_u
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              i32.const 1858364
              call $fn_215
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1858360
              call $fn_335
              i32.store
              i32.const 1858364
              i32.const 257
              i32.store16 align=1
            end
            local.get 2
            local.get 8
            local.get 5
            i32.const 12
            i32.add
            i32.const 1858360
            i32.load
            i32.load offset=92
            call_indirect (type 4)
            local.get 5
            i32.load offset=12
            i32.const 0
            i32.gt_s
            br_if 0 (;@4;)
            i32.const 1
            local.set 4
            block  ;; label = @5
              i32.const 1858364
              i32.atomic.load8_u
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              i32.const 1858364
              call $fn_215
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1858360
              call $fn_335
              i32.store
              i32.const 1858364
              i32.const 257
              i32.store16 align=1
            end
            local.get 2
            i32.const 1858360
            i32.load
            i32.load offset=64
            call_indirect (type 1)
            local.tee 0
            i32.const -1
            i32.eq
            br_if 0 (;@4;)
            loop  ;; label = @5
              block  ;; label = @6
                local.get 3
                i32.load offset=4
                local.tee 1
                local.get 3
                i32.load offset=8
                local.tee 6
                i32.lt_u
                if  ;; label = @7
                  local.get 1
                  local.get 0
                  i32.store
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 1
                local.get 3
                i32.load
                local.tee 1
                i32.sub
                local.tee 4
                i32.const 2
                i32.shr_s
                local.tee 10
                i32.const 1
                i32.add
                local.tee 7
                i32.const 1073741824
                i32.ge_u
                br_if 4 (;@2;)
                local.get 4
                i32.const 1073741823
                local.get 6
                local.get 1
                i32.sub
                local.tee 6
                i32.const 1
                i32.shr_s
                local.tee 9
                local.get 7
                local.get 7
                local.get 9
                i32.lt_u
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
                  br_if 6 (;@1;)
                  local.get 7
                  i32.const 2
                  i32.shl
                  call $allocate_or_abort_207
                else
                  i32.const 0
                end
                local.tee 9
                i32.add
                local.tee 6
                local.get 0
                i32.store
                local.get 6
                local.get 10
                i32.const 2
                i32.shl
                i32.sub
                local.set 0
                local.get 4
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 4
                  memory.copy
                end
                local.get 3
                local.get 9
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                i32.store offset=8
                local.get 3
                local.get 6
                i32.const 4
                i32.add
                local.tee 4
                i32.store offset=4
                local.get 3
                local.get 0
                i32.store
                local.get 1
                i32.eqz
                br_if 0 (;@6;)
                local.get 1
                call $free
              end
              local.get 3
              local.get 4
              i32.store offset=4
              block  ;; label = @6
                i32.const 1858364
                i32.atomic.load8_u
                i32.const 1
                i32.and
                br_if 0 (;@6;)
                i32.const 1858364
                call $fn_215
                i32.eqz
                br_if 0 (;@6;)
                i32.const 1858360
                call $fn_335
                i32.store
                i32.const 1858364
                i32.const 257
                i32.store16 align=1
              end
              local.get 2
              i32.const 1858360
              i32.load
              i32.load offset=76
              call_indirect (type 1)
              local.tee 0
              i32.const -1
              i32.ne
              br_if 0 (;@5;)
            end
            i32.const 1
            local.set 4
          end
          local.get 8
          if  ;; label = @4
            block  ;; label = @5
              i32.const 1858364
              i32.atomic.load8_u
              i32.const 1
              i32.and
              br_if 0 (;@5;)
              i32.const 1858364
              call $fn_215
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1858360
              call $fn_335
              i32.store
              i32.const 1858364
              i32.const 257
              i32.store16 align=1
            end
            local.get 8
            i32.const 1858360
            i32.load
            i32.load offset=108
            call_indirect (type 1)
            drop
          end
          block  ;; label = @4
            i32.const 1858364
            i32.atomic.load8_u
            i32.const 1
            i32.and
            br_if 0 (;@4;)
            i32.const 1858364
            call $fn_215
            i32.eqz
            br_if 0 (;@4;)
            i32.const 1858360
            call $fn_335
            i32.store
            i32.const 1858364
            i32.const 257
            i32.store16 align=1
          end
          local.get 2
          i32.const 1858360
          i32.load
          i32.load offset=56
          call_indirect (type 0)
        end
        local.get 5
        i32.const 16
        i32.add
        global.set 0
        local.get 4
        return
      end
      call $fn_225
      unreachable
    end
    call $fn_237
    unreachable)
  ;; Function 4880
  ;; Public source: SkStrSplit(char const*, char const*, SkStrSplitMode, skia_private::TArray<SkString, true>*) | src/core/SkStringUtils.cpp | match: exact
  ;; Direct call path from pencil_make_webgl_gr_context
  ;; Direct callers in the API: pencil_make_webgl_gr_context
  (func $via_make_webgl_gr_context_4880 (type 6) (param i32 i32 i32 i32)
    (local i32)
    block  ;; label = @1
      local.get 2
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 1
        call $via_make_webgl_gr_context_6003
        local.get 0
        i32.add
        local.tee 0
        i32.load8_u
        i32.eqz
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 0
          local.get 1
          call $via_make_webgl_gr_context_2145
          local.tee 2
          if  ;; label = @4
            local.get 3
            i32.const 1
            call $fn_408
            local.tee 4
            i32.const 1853300
            i32.store
            local.get 4
            local.get 0
            local.get 2
            call $fn_925
            local.get 0
            local.get 2
            i32.add
            local.set 0
          end
          local.get 0
          i32.load8_u
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          call $via_make_webgl_gr_context_6003
          local.get 0
          i32.add
          local.set 0
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 0
      i32.load8_u
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      if  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 1
          call $via_make_webgl_gr_context_2145
          local.set 2
          local.get 3
          i32.const 1
          call $fn_408
          local.tee 4
          i32.const 1853300
          i32.store
          local.get 4
          local.get 0
          local.get 2
          call $fn_925
          local.get 0
          local.get 2
          i32.add
          local.tee 2
          i32.const 1
          i32.add
          local.set 0
          local.get 2
          i32.load8_u
          br_if 0 (;@3;)
          br 2 (;@1;)
        end
        unreachable
      end
      loop  ;; label = @2
        local.get 0
        local.get 1
        call $via_make_webgl_gr_context_2145
        local.tee 2
        if (result i32)  ;; label = @3
          local.get 3
          i32.const 1
          call $fn_408
          local.tee 4
          i32.const 1853300
          i32.store
          local.get 4
          local.get 0
          local.get 2
          call $fn_925
          local.get 0
          local.get 2
          i32.add
        else
          local.get 0
        end
        local.tee 2
        i32.const 1
        i32.add
        local.set 0
        local.get 2
        i32.load8_u
        br_if 0 (;@2;)
      end
    end)
  ;; Function 4881
  ;; Direct callers in the API: pencil_paragraph_builder_make, pencil_unicode_make_icu
  (func $fn_4881 (type 0) (param i32)
    (local i32 i32)
    block  ;; label = @1
      i32.const 1858364
      i32.atomic.load8_u
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      i32.const 1858364
      call $fn_215
      i32.eqz
      br_if 0 (;@1;)
      i32.const 1858360
      call $fn_335
      i32.store
      i32.const 1858364
      i32.const 257
      i32.store16 align=1
    end
    i32.const 1858360
    i32.load
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store
      return
    end
    i32.const 12
    call $allocate_or_abort_207
    local.tee 1
    i32.const 1
    i32.store offset=4
    local.get 1
    i32.const 1824488
    i32.store
    i32.const 8
    call $allocate_or_abort_207
    local.tee 2
    i64.const 4294967296
    i64.store
    local.get 2
    i32.const 1824412
    i32.store
    local.get 1
    local.get 2
    i32.store offset=8
    local.get 0
    local.get 1
    i32.store)
  ;; Function 4882
  ;; Public source: SkUnicode::convertUtf16ToUtf8(std::__2::basic_string<char16_t, std::__2::char_traits<char16_t>, std::__2::allocator<char16_t>> const&) | modules/skunicode/src/SkUnicode.cpp | match: exact
  (func $fn_4882 (type 2) (param i32 i32)
    (local i32 i32 i32)
    i32.const 0
    i32.const 0
    local.get 1
    i32.load
    local.get 1
    local.get 1
    i32.load8_s offset=11
    local.tee 2
    i32.const 0
    i32.lt_s
    local.tee 3
    select
    local.tee 4
    local.get 1
    i32.load offset=4
    local.get 2
    local.get 3
    select
    local.tee 2
    call $fn_2715
    local.tee 1
    i32.const 0
    i32.lt_s
    if  ;; label = @1
      local.get 0
      i32.const 1853300
      i32.store
      return
    end
    local.get 0
    local.get 1
    call $via_image_encode_to_bytes_2124
    call $fn_364
    local.get 1
    local.get 4
    local.get 2
    call $fn_2715
    drop)
  ;; Function 4883
  (func $fn_4883 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 v128 v128)
    local.get 0
    i32.const 496
    i32.add
    local.tee 10
    local.get 0
    i32.load offset=492
    i32.const 4
    i32.shl
    i32.add
    local.set 6
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 3
        i32.load offset=72
        local.tee 7
        local.get 1
        i32.add
        local.tee 13
        i32.load8_u
        local.tee 9
        i32.const 10
        i32.ne
        br_if 0 (;@2;)
        local.get 3
        i32.load offset=4
        local.get 1
        i32.const 1
        i32.shl
        i32.add
        i32.load16_u
        local.set 2
        local.get 6
        i32.load16_u offset=4
        local.set 14
        local.get 6
        i32.load16_u offset=6
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              local.get 3
              local.tee 4
              local.get 14
              i32.le_s
              br_if 1 (;@4;)
              local.get 3
              i32.const 1
              i32.sub
              local.set 3
              local.get 0
              i32.load offset=484
              local.tee 8
              local.get 4
              i32.const 24
              i32.mul
              i32.add
              i32.const 20
              i32.sub
              i32.load
              local.get 2
              i32.ne
              br_if 0 (;@5;)
            end
            i32.const 1
            local.set 5
            local.get 8
            local.get 3
            i32.const 24
            i32.mul
            i32.add
            local.tee 10
            i32.load16_u offset=12
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                local.get 6
                i32.load8_u offset=8
                i32.const 1
                i32.and
                local.tee 8
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                  br 2 (;@5;)
                end
                i32.const 1
                local.set 11
                local.get 2
                i32.const 2
                i32.and
                br_if 1 (;@5;)
              end
              local.get 2
              i32.const 3
              i32.and
              i32.eqz
              br_if 2 (;@3;)
              local.get 8
              local.get 10
              i32.load offset=16
              local.tee 2
              local.get 2
              local.get 8
              i32.eq
              select
              local.set 11
              local.get 3
              local.get 14
              i32.eq
              local.set 5
            end
            local.get 7
            local.get 10
            i32.load
            i32.add
            local.get 11
            i32.store8
            local.get 0
            i32.load
            i32.load offset=72
            local.get 1
            i32.add
            local.get 11
            i32.store8
            local.get 0
            local.get 3
            local.get 10
            i32.load
            local.get 11
            i32.const 255
            i32.and
            call $fn_3175
            block  ;; label = @5
              local.get 5
              if  ;; label = @6
                local.get 3
                local.set 4
                block  ;; label = @7
                  local.get 6
                  i32.load16_u offset=4
                  local.tee 5
                  local.get 3
                  i32.const 65535
                  i32.and
                  i32.ge_u
                  br_if 0 (;@7;)
                  local.get 0
                  i32.load offset=484
                  i32.const 24
                  i32.sub
                  local.set 8
                  local.get 10
                  i32.load
                  local.set 2
                  loop  ;; label = @8
                    local.get 8
                    local.get 4
                    i32.const 65535
                    i32.and
                    i32.const 24
                    i32.mul
                    i32.add
                    i32.load
                    local.get 2
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 4
                    i32.const 1
                    i32.sub
                    local.tee 4
                    i32.const 65535
                    i32.and
                    local.get 5
                    i32.gt_u
                    br_if 0 (;@8;)
                  end
                  local.get 5
                  local.set 4
                end
                local.get 6
                local.get 4
                i32.store16 offset=6
                br 1 (;@5;)
              end
              local.get 10
              i32.const 0
              local.get 1
              i32.sub
              i32.store offset=4
              block  ;; label = @6
                local.get 3
                local.get 6
                i32.load16_u offset=4
                local.tee 5
                i32.le_u
                br_if 0 (;@6;)
                local.get 10
                i32.load
                local.set 14
                local.get 0
                i32.load offset=484
                local.set 7
                local.get 3
                local.set 2
                loop  ;; label = @7
                  local.get 7
                  local.get 2
                  i32.const 1
                  i32.sub
                  local.tee 2
                  i32.const 24
                  i32.mul
                  i32.add
                  local.tee 8
                  i32.load
                  local.get 14
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 8
                  i32.const 0
                  i32.store offset=4
                  local.get 2
                  local.get 5
                  i32.gt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 4
              local.get 6
              i32.load16_u offset=6
              local.tee 8
              i32.ge_u
              br_if 0 (;@5;)
              local.get 0
              i32.load offset=484
              local.set 2
              loop  ;; label = @6
                local.get 2
                local.get 4
                i32.const 24
                i32.mul
                i32.add
                local.tee 7
                i32.load
                local.get 1
                i32.ge_s
                br_if 1 (;@5;)
                local.get 7
                i32.load offset=4
                i32.const 0
                i32.gt_s
                if  ;; label = @7
                  local.get 7
                  i32.const 0
                  i32.store offset=4
                end
                local.get 4
                i32.const 1
                i32.add
                local.tee 4
                local.get 8
                i32.ne
                br_if 0 (;@6;)
              end
            end
            local.get 11
            i32.const 255
            i32.and
            local.tee 4
            i32.const 10
            i32.eq
            br_if 2 (;@2;)
            local.get 6
            i32.const 10
            i32.store8 offset=10
            local.get 6
            local.get 1
            i32.store
            local.get 6
            local.get 4
            i32.store offset=12
            local.get 0
            i32.load
            i32.load offset=76
            local.tee 4
            local.get 1
            i32.add
            local.tee 15
            i32.load8_s
            local.tee 1
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 6
              local.get 1
              i32.const 1
              i32.and
              local.tee 1
              i32.store8 offset=9
              block  ;; label = @6
                local.get 3
                local.get 5
                i32.le_s
                br_if 0 (;@6;)
                i32.const 1
                local.get 1
                i32.shl
                local.set 16
                local.get 0
                i32.load offset=484
                local.set 17
                local.get 3
                local.get 5
                i32.sub
                local.tee 6
                i32.const 8
                i32.ge_u
                if  ;; label = @7
                  local.get 6
                  i32.const -8
                  i32.and
                  local.tee 11
                  local.get 5
                  i32.add
                  local.get 16
                  i16x8.splat
                  local.set 19
                  i32.const 0
                  local.set 1
                  loop  ;; label = @8
                    local.get 17
                    local.get 1
                    local.get 5
                    i32.add
                    i32.const 24
                    i32.mul
                    i32.add
                    local.tee 12
                    i32.const 36
                    i32.add
                    local.tee 13
                    local.get 12
                    i32.const 180
                    i32.add
                    local.tee 10
                    local.get 12
                    i32.const 156
                    i32.add
                    local.tee 14
                    local.get 12
                    i32.const 132
                    i32.add
                    local.tee 7
                    local.get 12
                    i32.const 108
                    i32.add
                    local.tee 8
                    local.get 12
                    i32.const 84
                    i32.add
                    local.tee 9
                    local.get 12
                    i32.const 60
                    i32.add
                    local.tee 2
                    local.get 13
                    local.get 12
                    v128.load16_splat offset=12
                    v128.load16_lane 1
                    v128.load16_lane 2
                    v128.load16_lane 3
                    v128.load16_lane 4
                    v128.load16_lane 5
                    v128.load16_lane 6
                    v128.load16_lane 7
                    local.get 19
                    v128.or
                    local.tee 18
                    v128.store16_lane 1
                    local.get 12
                    local.get 18
                    v128.store16_lane offset=12 0
                    local.get 2
                    local.get 18
                    v128.store16_lane 2
                    local.get 9
                    local.get 18
                    v128.store16_lane 3
                    local.get 8
                    local.get 18
                    v128.store16_lane 4
                    local.get 7
                    local.get 18
                    v128.store16_lane 5
                    local.get 14
                    local.get 18
                    v128.store16_lane 6
                    local.get 10
                    local.get 18
                    v128.store16_lane 7
                    local.get 1
                    i32.const 8
                    i32.add
                    local.tee 1
                    local.get 11
                    i32.ne
                    br_if 0 (;@8;)
                  end
                  local.set 5
                  local.get 6
                  local.get 11
                  i32.eq
                  br_if 1 (;@6;)
                end
                loop  ;; label = @7
                  local.get 17
                  local.get 5
                  i32.const 24
                  i32.mul
                  i32.add
                  local.tee 1
                  local.get 1
                  i32.load16_u offset=12
                  local.get 16
                  i32.or
                  i32.store16 offset=12
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  local.get 3
                  i32.lt_s
                  br_if 0 (;@7;)
                end
              end
              local.get 15
              local.get 15
              i32.load8_u
              i32.const 127
              i32.and
              i32.store8
              local.get 0
              i32.load
              i32.load offset=76
              local.set 4
            end
            local.get 4
            local.get 0
            i32.load offset=484
            local.get 3
            i32.const 24
            i32.mul
            i32.add
            i32.load
            i32.add
            local.tee 0
            local.get 0
            i32.load8_u
            i32.const 127
            i32.and
            i32.store8
            i32.const 1
            return
          end
          local.get 2
          i32.eqz
          br_if 1 (;@2;)
          local.get 2
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block (result i32)  ;; label = @7
                  local.get 2
                  i32.const 55295
                  i32.le_u
                  if  ;; label = @8
                    local.get 2
                    i32.const 31
                    i32.and
                    local.get 2
                    i32.const 4
                    i32.shr_u
                    i32.const 268435454
                    i32.and
                    i32.const 672992
                    i32.add
                    i32.load16_u
                    i32.const 2
                    i32.shl
                    i32.add
                    br 1 (;@7;)
                  end
                  local.get 2
                  i32.const 65535
                  i32.le_u
                  if  ;; label = @8
                    local.get 2
                    i32.const 31
                    i32.and
                    local.get 2
                    i32.const 4
                    i32.shr_u
                    i32.const 268435454
                    i32.and
                    i32.const 673632
                    i32.const 672992
                    local.get 2
                    i32.const 56320
                    i32.lt_u
                    select
                    i32.add
                    i32.load16_u
                    i32.const 2
                    i32.shl
                    i32.add
                    br 1 (;@7;)
                  end
                  i32.const 3796
                  local.get 2
                  i32.const 1114111
                  i32.gt_u
                  br_if 0 (;@7;)
                  drop
                  local.get 2
                  i32.const 31
                  i32.and
                  local.get 2
                  i32.const 4
                  i32.shr_u
                  i32.const 126
                  i32.and
                  i32.const 672992
                  i32.add
                  local.get 2
                  i32.const 10
                  i32.shr_u
                  i32.const 4194302
                  i32.and
                  i32.const 672992
                  i32.add
                  i32.load16_u offset=4160
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  i32.const 2
                  i32.shl
                  i32.add
                end
                i32.const 1
                i32.shl
                i32.const 672992
                i32.add
                i32.load16_u
                local.tee 3
                i32.const 768
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.extend16_s
                i32.const 13
                i32.shr_s
                local.tee 3
                i32.const -4
                i32.ne
                br_if 1 (;@5;)
                loop  ;; label = @7
                  local.get 5
                  i32.const 2
                  i32.shl
                  i32.const 671104
                  i32.add
                  i32.load
                  local.tee 4
                  i32.const 2097151
                  i32.and
                  local.tee 3
                  local.get 2
                  i32.eq
                  if  ;; label = @8
                    local.get 4
                    i32.const 19
                    i32.shr_u
                    i32.const 8188
                    i32.and
                    i32.const 671104
                    i32.add
                    i32.load
                    i32.const 2097151
                    i32.and
                    br 4 (;@4;)
                  end
                  local.get 2
                  local.get 3
                  i32.lt_s
                  br_if 1 (;@6;)
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  i32.const 40
                  i32.ne
                  br_if 0 (;@7;)
                end
              end
              local.get 2
              br 1 (;@4;)
            end
            local.get 2
            local.get 3
            i32.add
          end
          local.tee 8
          i32.const 65535
          i32.and
          i32.eq
          br_if 1 (;@2;)
          local.get 2
          call $fn_4927
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          block  ;; label = @4
            block  ;; label = @5
              local.get 8
              i32.const 65535
              i32.and
              local.tee 3
              i32.const 9002
              i32.ne
              if  ;; label = @6
                local.get 3
                i32.const 12297
                i32.eq
                br_if 1 (;@5;)
                local.get 0
                i32.load offset=488
                local.set 3
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 0
                i32.load offset=488
                local.tee 3
                local.get 10
                local.get 0
                i32.load offset=492
                i32.const 4
                i32.shl
                i32.add
                local.tee 7
                i32.load16_u offset=6
                local.tee 4
                i32.gt_s
                if  ;; label = @7
                  local.get 0
                  i32.load offset=484
                  local.set 5
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 48
                i32.mul
                local.set 3
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 0
                    i32.load
                    local.tee 2
                    i32.load offset=52
                    local.tee 5
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      local.get 3
                      call $fn_228
                      local.tee 5
                      i32.store offset=52
                      local.get 5
                      br_if 1 (;@8;)
                      br 8 (;@1;)
                    end
                    local.get 2
                    i32.load offset=28
                    local.tee 4
                    local.get 3
                    i32.ge_s
                    if  ;; label = @9
                      local.get 4
                      local.set 3
                      br 2 (;@7;)
                    end
                    local.get 5
                    local.get 3
                    call $fn_491
                    local.tee 5
                    i32.eqz
                    br_if 7 (;@1;)
                    local.get 2
                    local.get 5
                    i32.store offset=52
                  end
                  local.get 2
                  local.get 3
                  i32.store offset=28
                end
                local.get 0
                i32.const 4
                i32.add
                local.tee 4
                local.get 0
                i32.load offset=484
                i32.eq
                if  ;; label = @7
                  local.get 5
                  local.get 4
                  i32.const 480
                  memory.copy
                  local.get 2
                  i32.load offset=52
                  local.set 5
                  local.get 2
                  i32.load offset=28
                  local.set 3
                end
                local.get 0
                local.get 5
                i32.store offset=484
                local.get 0
                local.get 3
                i32.const 24
                i32.div_u
                local.tee 3
                i32.store offset=488
                local.get 7
                i32.load16_u offset=6
                local.set 4
              end
              local.get 5
              local.get 4
              i32.const 24
              i32.mul
              i32.add
              local.tee 5
              i32.const 12297
              i32.store offset=4
              local.get 5
              local.get 1
              i32.store
              local.get 5
              local.get 7
              i32.load offset=12
              i32.store offset=16
              local.get 7
              i32.load
              local.set 2
              local.get 5
              i32.const 0
              i32.store16 offset=12
              local.get 5
              local.get 2
              i32.store offset=8
              local.get 7
              local.get 4
              i32.const 1
              i32.add
              i32.store16 offset=6
              br 1 (;@4;)
            end
            block  ;; label = @5
              local.get 0
              i32.load offset=488
              local.tee 3
              local.get 10
              local.get 0
              i32.load offset=492
              i32.const 4
              i32.shl
              i32.add
              local.tee 7
              i32.load16_u offset=6
              local.tee 4
              i32.gt_s
              if  ;; label = @6
                local.get 0
                i32.load offset=484
                local.set 5
                br 1 (;@5;)
              end
              local.get 4
              i32.const 48
              i32.mul
              local.set 3
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load
                  local.tee 2
                  i32.load offset=52
                  local.tee 5
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    local.get 3
                    call $fn_228
                    local.tee 5
                    i32.store offset=52
                    local.get 5
                    br_if 1 (;@7;)
                    br 7 (;@1;)
                  end
                  local.get 2
                  i32.load offset=28
                  local.tee 4
                  local.get 3
                  i32.ge_s
                  if  ;; label = @8
                    local.get 4
                    local.set 3
                    br 2 (;@6;)
                  end
                  local.get 5
                  local.get 3
                  call $fn_491
                  local.tee 5
                  i32.eqz
                  br_if 6 (;@1;)
                  local.get 2
                  local.get 5
                  i32.store offset=52
                end
                local.get 2
                local.get 3
                i32.store offset=28
              end
              local.get 0
              i32.const 4
              i32.add
              local.tee 4
              local.get 0
              i32.load offset=484
              i32.eq
              if  ;; label = @6
                local.get 5
                local.get 4
                i32.const 480
                memory.copy
                local.get 2
                i32.load offset=52
                local.set 5
                local.get 2
                i32.load offset=28
                local.set 3
              end
              local.get 0
              local.get 5
              i32.store offset=484
              local.get 0
              local.get 3
              i32.const 24
              i32.div_u
              local.tee 3
              i32.store offset=488
              local.get 7
              i32.load16_u offset=6
              local.set 4
            end
            local.get 5
            local.get 4
            i32.const 24
            i32.mul
            i32.add
            local.tee 5
            i32.const 9002
            i32.store offset=4
            local.get 5
            local.get 1
            i32.store
            local.get 5
            local.get 7
            i32.load offset=12
            i32.store offset=16
            local.get 7
            i32.load
            local.set 2
            local.get 5
            i32.const 0
            i32.store16 offset=12
            local.get 5
            local.get 2
            i32.store offset=8
            local.get 7
            local.get 4
            i32.const 1
            i32.add
            i32.store16 offset=6
          end
          block  ;; label = @4
            local.get 10
            local.get 0
            i32.load offset=492
            i32.const 4
            i32.shl
            i32.add
            local.tee 5
            i32.load16_u offset=6
            local.tee 2
            local.get 3
            i32.lt_s
            if  ;; label = @5
              local.get 0
              i32.load offset=484
              local.set 3
              br 1 (;@4;)
            end
            local.get 2
            i32.const 48
            i32.mul
            local.set 2
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load
                local.tee 7
                i32.load offset=52
                local.tee 3
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  local.get 2
                  call $fn_228
                  local.tee 3
                  i32.store offset=52
                  local.get 3
                  br_if 1 (;@6;)
                  br 6 (;@1;)
                end
                local.get 7
                i32.load offset=28
                local.tee 4
                local.get 2
                i32.ge_s
                if  ;; label = @7
                  local.get 4
                  local.set 2
                  br 2 (;@5;)
                end
                local.get 3
                local.get 2
                call $fn_491
                local.tee 3
                i32.eqz
                br_if 5 (;@1;)
                local.get 7
                local.get 3
                i32.store offset=52
              end
              local.get 7
              local.get 2
              i32.store offset=28
            end
            local.get 0
            i32.const 4
            i32.add
            local.tee 4
            local.get 0
            i32.load offset=484
            i32.eq
            if  ;; label = @5
              local.get 3
              local.get 4
              i32.const 480
              memory.copy
              local.get 7
              i32.load offset=28
              local.set 2
              local.get 7
              i32.load offset=52
              local.set 3
            end
            local.get 0
            local.get 3
            i32.store offset=484
            local.get 0
            local.get 2
            i32.const 24
            i32.div_u
            i32.store offset=488
            local.get 5
            i32.load16_u offset=6
            local.set 2
          end
          local.get 3
          local.get 2
          i32.const 24
          i32.mul
          i32.add
          local.tee 4
          local.get 8
          i32.const 65535
          i32.and
          i32.store offset=4
          local.get 4
          local.get 1
          i32.store
          local.get 4
          local.get 5
          i32.load offset=12
          i32.store offset=16
          local.get 5
          i32.load
          local.set 3
          local.get 4
          i32.const 0
          i32.store16 offset=12
          local.get 4
          local.get 3
          i32.store offset=8
          local.get 5
          local.get 2
          i32.const 1
          i32.add
          i32.store16 offset=6
          br 1 (;@2;)
        end
        local.get 6
        local.get 3
        i32.store16 offset=6
      end
      block  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 0
                  i32.load
                  i32.load offset=76
                  local.get 1
                  i32.add
                  i32.load8_s
                  local.tee 3
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.and
                    local.set 4
                    local.get 9
                    i32.const 11
                    i32.sub
                    i32.const 255
                    i32.and
                    i32.const 252
                    i32.le_u
                    if  ;; label = @9
                      local.get 13
                      local.get 4
                      i32.store8
                    end
                    local.get 6
                    local.get 4
                    i32.store offset=12
                    local.get 6
                    local.get 4
                    i32.store8 offset=9
                    local.get 6
                    local.get 4
                    i32.store8 offset=10
                    local.get 6
                    local.get 1
                    i32.store
                    br 1 (;@7;)
                  end
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 9
                          br_table 0 (;@11;) 0 (;@11;) 1 (;@10;) 3 (;@8;) 3 (;@8;) 5 (;@6;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 0 (;@11;) 3 (;@8;) 3 (;@8;) 3 (;@8;) 2 (;@9;) 3 (;@8;)
                        end
                        local.get 6
                        local.get 9
                        i32.store8 offset=9
                        local.get 6
                        local.get 9
                        i32.store8 offset=10
                        local.get 6
                        local.get 1
                        i32.store
                        local.get 6
                        local.get 9
                        i32.const 0
                        i32.ne
                        local.tee 4
                        i32.store offset=12
                        br 3 (;@7;)
                      end
                      local.get 6
                      i32.const 2
                      i32.store8 offset=10
                      i32.const 5
                      local.set 4
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 6
                            i32.load8_u offset=9
                            br_table 0 (;@12;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 1 (;@11;) 2 (;@10;) 1 (;@11;)
                          end
                          i32.const 0
                          local.get 0
                          i32.load8_u offset=2528
                          br_if 7 (;@4;)
                          drop
                          local.get 13
                          i32.const 23
                          i32.store8
                          i32.const 0
                          br 7 (;@4;)
                        end
                        i32.const 24
                        local.set 4
                      end
                      local.get 13
                      local.get 4
                      i32.store8
                      br 4 (;@5;)
                    end
                    local.get 6
                    i32.load8_u offset=10
                    local.tee 4
                    i32.const 10
                    i32.ne
                    br_if 1 (;@7;)
                    local.get 13
                    i32.const 10
                    i32.store8
                    i32.const 1
                    return
                  end
                  local.get 6
                  local.get 9
                  i32.store8 offset=10
                  local.get 9
                  local.set 4
                end
                local.get 4
                i32.const 13
                i32.gt_u
                br_if 4 (;@2;)
                i32.const 1
                local.get 4
                i32.shl
                i32.const 8195
                i32.and
                br_if 3 (;@3;)
                br 4 (;@2;)
              end
              local.get 6
              i32.const 5
              i32.store8 offset=10
            end
            i32.const 1
          end
          local.set 4
          local.get 6
          local.get 1
          i32.store
          local.get 6
          local.get 4
          i32.store offset=12
        end
        local.get 6
        i32.load16_u offset=4
        local.tee 2
        local.get 6
        i32.load16_u offset=6
        local.tee 9
        i32.ge_u
        br_if 0 (;@2;)
        i32.const 1
        local.get 4
        i32.const 0
        i32.ne
        i32.shl
        local.set 5
        local.get 0
        i32.load offset=484
        local.set 4
        local.get 9
        local.get 2
        local.tee 3
        i32.sub
        i32.const 1
        i32.and
        if  ;; label = @3
          local.get 4
          local.get 2
          i32.const 24
          i32.mul
          i32.add
          local.tee 0
          i32.load
          local.get 1
          i32.lt_s
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load16_u offset=12
            local.get 5
            i32.or
            i32.store16 offset=12
          end
          local.get 2
          i32.const 1
          i32.add
          local.set 3
        end
        local.get 9
        i32.const 1
        i32.sub
        local.get 2
        i32.eq
        br_if 0 (;@2;)
        loop  ;; label = @3
          local.get 4
          local.get 3
          i32.const 24
          i32.mul
          i32.add
          local.tee 0
          i32.load
          local.get 1
          i32.lt_s
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load16_u offset=12
            local.get 5
            i32.or
            i32.store16 offset=12
          end
          local.get 0
          i32.load offset=24
          local.get 1
          i32.lt_s
          if  ;; label = @4
            local.get 0
            local.get 0
            i32.load16_u offset=36
            local.get 5
            i32.or
            i32.store16 offset=36
          end
          local.get 3
          i32.const 2
          i32.add
          local.tee 3
          local.get 9
          i32.ne
          br_if 0 (;@3;)
        end
      end
      i32.const 1
      return
    end
    i32.const 0)
  ;; Function 4884
  (func $fn_4884 (type 9) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 8
    global.set 0
    block  ;; label = @1
      local.get 1
      local.get 0
      i32.load offset=124
      i32.ge_s
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 0
          i32.load8_u offset=94
          if  ;; label = @4
            local.get 1
            local.get 0
            i32.load offset=136
            local.tee 6
            i32.load
            i32.ge_s
            br_if 1 (;@3;)
          end
          local.get 0
          i32.load8_u offset=93
          br 1 (;@2;)
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=132
          local.tee 7
          i32.const 0
          i32.gt_s
          if  ;; label = @4
            loop  ;; label = @5
              local.get 1
              local.get 6
              local.get 5
              i32.const 3
              i32.shl
              i32.add
              i32.load
              i32.lt_s
              br_if 2 (;@3;)
              local.get 5
              i32.const 1
              i32.add
              local.tee 5
              local.get 7
              i32.ne
              br_if 0 (;@5;)
            end
          end
          local.get 7
          i32.const 1
          i32.sub
          local.set 5
        end
        local.get 6
        local.get 5
        i32.const 3
        i32.shl
        i32.add
        i32.load offset=4
      end
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=84
      i32.const 5
      i32.sub
      i32.const 2
      i32.lt_u
      local.set 14
    end
    local.get 0
    i32.load offset=72
    local.set 12
    local.get 8
    local.get 1
    i32.store offset=24
    local.get 8
    i64.const -1
    i64.store offset=12 align=4
    local.get 8
    local.get 0
    i32.load offset=76
    local.get 1
    i32.add
    i32.load8_u
    local.tee 5
    i32.store8 offset=28
    local.get 8
    local.get 0
    i32.load offset=112
    local.get 5
    i32.const 1
    i32.and
    i32.const 2
    i32.shl
    i32.add
    local.tee 5
    i32.load
    i32.store
    local.get 8
    local.get 5
    i32.load offset=8
    i32.store offset=4
    block  ;; label = @1
      local.get 1
      if  ;; label = @2
        local.get 3
        local.set 6
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=100
      local.tee 5
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 3
        local.set 6
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=96
      local.tee 9
      i32.const 4
      i32.sub
      local.set 10
      block  ;; label = @2
        loop  ;; label = @3
          local.get 5
          i32.const 0
          i32.le_s
          if  ;; label = @4
            local.get 3
            local.set 6
            br 3 (;@1;)
          end
          block (result i32)  ;; label = @4
            local.get 9
            local.get 5
            i32.const 1
            i32.sub
            local.tee 7
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.tee 6
            i32.const 64512
            i32.and
            i32.const 56320
            i32.ne
            if  ;; label = @5
              local.get 7
              br 1 (;@4;)
            end
            i32.const 0
            local.get 5
            i32.const 1
            i32.eq
            br_if 0 (;@4;)
            drop
            local.get 7
            local.get 10
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.tee 11
            i32.const 64512
            i32.and
            i32.const 55296
            i32.ne
            br_if 0 (;@4;)
            drop
            local.get 6
            local.get 11
            i32.const 10
            i32.shl
            i32.add
            i32.const 56613888
            i32.sub
            local.set 6
            local.get 5
            i32.const 2
            i32.sub
          end
          local.set 5
          block  ;; label = @4
            local.get 0
            i32.load offset=352
            local.tee 7
            if  ;; label = @5
              local.get 0
              i32.load offset=356
              local.get 6
              local.get 7
              call_indirect (type 3)
              local.tee 7
              i32.const 23
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 6
            call $fn_1980
            local.set 7
          end
          i32.const 0
          local.set 6
          block  ;; label = @4
            i32.const 10
            local.get 7
            local.get 7
            i32.const 22
            i32.gt_s
            select
            i32.const 255
            i32.and
            br_table 3 (;@1;) 2 (;@2;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 0 (;@4;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 2 (;@2;) 1 (;@3;)
          end
        end
        local.get 3
        local.set 6
        br 1 (;@1;)
      end
      i32.const 1
      local.set 6
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 12
        i32.add
        i32.load8_u
        local.tee 3
        i32.const 22
        i32.ne
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=240
        local.tee 5
        i32.const 0
        i32.lt_s
        br_if 0 (;@2;)
        local.get 8
        local.get 0
        i32.load offset=244
        local.get 5
        i32.const 4
        i32.shl
        i32.add
        local.tee 3
        i32.load
        i32.store offset=8
        local.get 3
        i32.load16_u offset=12
        local.set 13
        local.get 3
        i32.load offset=4
        local.set 9
        local.get 8
        local.get 3
        i32.load offset=8
        i32.store offset=20
        local.get 0
        local.get 5
        i32.const 1
        i32.sub
        i32.store offset=240
        br 1 (;@1;)
      end
      local.get 8
      i32.const -1
      i32.store offset=8
      local.get 8
      i32.const 0
      i32.store offset=20
      local.get 0
      local.get 8
      local.get 6
      local.get 1
      local.get 1
      call $fn_1699
      local.get 6
      i32.const 1
      i32.add
      i32.const 0
      local.get 3
      i32.const 17
      i32.eq
      select
      i32.const 255
      i32.and
      local.set 13
      local.get 1
      local.set 9
    end
    block  ;; label = @1
      local.get 1
      local.get 2
      i32.gt_s
      br_if 0 (;@1;)
      local.get 12
      local.get 1
      local.get 2
      i32.const 1
      i32.sub
      local.tee 3
      local.get 1
      local.get 3
      i32.lt_s
      select
      i32.add
      local.set 16
      i32.const -1
      local.set 11
      i32.const 1
      local.set 10
      local.get 1
      local.tee 6
      local.set 5
      loop  ;; label = @2
        local.get 5
        local.set 7
        block (result i32)  ;; label = @3
          local.get 6
          local.tee 3
          local.get 2
          local.tee 5
          i32.ge_s
          if  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                local.get 1
                local.get 5
                i32.const 1
                i32.sub
                local.tee 5
                i32.ge_s
                if  ;; label = @7
                  local.get 16
                  i32.load8_u
                  local.set 6
                  br 1 (;@6;)
                end
                i32.const 1
                local.get 5
                local.get 12
                i32.add
                i32.load8_u
                local.tee 6
                i32.shl
                i32.const 382976
                i32.and
                br_if 1 (;@5;)
              end
            end
            local.get 4
            local.get 6
            i32.const 254
            i32.and
            i32.const 20
            i32.ne
            br_if 1 (;@3;)
            drop
            br 3 (;@1;)
          end
          local.get 3
          local.get 12
          i32.add
          i32.load8_u
          local.tee 6
          i32.const 7
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.const -1
            i32.store offset=240
          end
          block  ;; label = @4
            block  ;; label = @5
              local.get 14
              i32.eqz
              br_if 0 (;@5;)
              i32.const 1
              local.set 5
              block  ;; label = @6
                local.get 6
                i32.const 2
                i32.sub
                br_table 0 (;@6;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 1 (;@5;) 2 (;@4;) 1 (;@5;)
              end
              local.get 3
              local.tee 5
              local.get 11
              i32.ge_s
              if  ;; label = @6
                loop  ;; label = @7
                  i32.const 1
                  local.set 10
                  local.get 2
                  local.get 5
                  i32.const 1
                  i32.add
                  local.tee 5
                  i32.le_s
                  if  ;; label = @8
                    i32.const 2
                    local.set 5
                    local.get 2
                    local.set 11
                    br 4 (;@4;)
                  end
                  local.get 5
                  local.get 12
                  i32.add
                  i32.load8_u
                  local.tee 10
                  i32.const 13
                  i32.gt_u
                  br_if 0 (;@7;)
                  local.get 5
                  local.set 11
                  i32.const 1
                  local.get 10
                  i32.shl
                  i32.const 8195
                  i32.and
                  i32.eqz
                  br_if 0 (;@7;)
                end
              end
              i32.const 5
              i32.const 2
              local.get 10
              i32.const 255
              i32.and
              i32.const 13
              i32.eq
              select
              local.set 5
              br 1 (;@4;)
            end
            local.get 6
            local.set 5
          end
          local.get 5
          i32.const 703552
          i32.add
          i32.load8_u
        end
        local.set 5
        block  ;; label = @3
          i32.const 1
          local.get 13
          i32.const 4
          i32.shl
          local.tee 6
          i32.const 703584
          i32.add
          local.get 5
          i32.const 255
          i32.and
          i32.add
          i32.load8_u
          local.tee 13
          local.tee 5
          i32.const 5
          i32.shr_u
          local.tee 15
          local.get 5
          i32.const 32
          i32.lt_u
          select
          local.get 15
          local.get 2
          local.get 3
          i32.eq
          select
          local.tee 15
          i32.eqz
          if  ;; label = @4
            local.get 7
            local.set 5
            br 1 (;@3;)
          end
          local.get 6
          i32.const 703584
          i32.add
          i32.load8_u offset=15
          local.set 6
          local.get 3
          local.set 5
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    local.get 15
                    i32.const 1
                    i32.sub
                    br_table 0 (;@8;) 5 (;@3;) 1 (;@7;) 3 (;@5;) 2 (;@6;)
                  end
                  local.get 0
                  local.get 8
                  local.get 6
                  local.get 9
                  local.get 3
                  call $fn_1699
                  br 3 (;@4;)
                end
                local.get 0
                local.get 8
                local.get 6
                local.get 9
                local.get 7
                call $fn_1699
                local.get 0
                local.get 8
                i32.const 4
                local.get 7
                local.get 3
                call $fn_1699
                br 2 (;@4;)
              end
              call $fn_225
              unreachable
            end
            local.get 0
            local.get 8
            local.get 6
            local.get 9
            local.get 7
            call $fn_1699
            local.get 7
            local.set 9
            br 1 (;@3;)
          end
          local.get 7
          local.set 5
          local.get 3
          local.set 9
        end
        local.get 13
        i32.const 31
        i32.and
        local.set 13
        local.get 3
        i32.const 1
        i32.add
        local.set 6
        local.get 2
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=12
      local.get 2
      i32.ne
      if  ;; label = @2
        local.get 4
        local.set 7
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=108
      local.tee 11
      i32.const 0
      i32.le_s
      if  ;; label = @2
        local.get 4
        local.set 7
        br 1 (;@1;)
      end
      local.get 0
      i32.load offset=104
      local.set 14
      i32.const 0
      local.set 5
      block  ;; label = @2
        loop  ;; label = @3
          local.get 5
          local.get 11
          i32.ge_s
          if  ;; label = @4
            local.get 4
            local.set 10
            br 2 (;@2;)
          end
          local.get 5
          i32.const 1
          i32.add
          local.set 3
          block (result i32)  ;; label = @4
            local.get 3
            local.get 14
            local.get 5
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.tee 7
            i32.const 64512
            i32.and
            i32.const 55296
            i32.ne
            br_if 0 (;@4;)
            drop
            local.get 3
            local.get 3
            local.get 11
            i32.eq
            br_if 0 (;@4;)
            drop
            local.get 3
            local.get 14
            local.get 3
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.tee 6
            i32.const 64512
            i32.and
            i32.const 56320
            i32.ne
            br_if 0 (;@4;)
            drop
            local.get 7
            i32.const 10
            i32.shl
            local.get 6
            i32.add
            i32.const 56613888
            i32.sub
            local.set 7
            local.get 5
            i32.const 2
            i32.add
          end
          local.set 5
          block  ;; label = @4
            local.get 0
            i32.load offset=352
            local.tee 3
            if  ;; label = @5
              local.get 0
              i32.load offset=356
              local.get 7
              local.get 3
              call_indirect (type 3)
              local.tee 6
              i32.const 23
              i32.ne
              br_if 1 (;@4;)
            end
            local.get 7
            call $fn_1980
            local.set 6
          end
          i32.const 3
          local.set 10
          block  ;; label = @4
            i32.const 10
            local.get 6
            local.get 6
            i32.const 22
            i32.gt_s
            select
            local.tee 7
            i32.const 255
            i32.and
            br_table 3 (;@1;) 0 (;@4;) 3 (;@1;) 1 (;@3;) 1 (;@3;) 2 (;@2;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 1 (;@3;) 0 (;@4;) 1 (;@3;)
          end
        end
        i32.const 1
        local.set 7
        br 1 (;@1;)
      end
      local.get 10
      local.set 7
    end
    local.get 1
    local.get 2
    i32.const 1
    i32.sub
    local.tee 3
    local.get 1
    local.get 3
    i32.lt_s
    select
    local.set 3
    local.get 2
    local.set 5
    loop  ;; label = @1
      block  ;; label = @2
        local.get 1
        local.get 5
        i32.const 1
        i32.sub
        local.tee 5
        i32.ge_s
        if  ;; label = @3
          local.get 3
          local.get 12
          i32.add
          i32.load8_u
          local.set 6
          br 1 (;@2;)
        end
        i32.const 1
        local.get 5
        local.get 12
        i32.add
        i32.load8_u
        local.tee 6
        i32.shl
        i32.const 382976
        i32.and
        br_if 1 (;@1;)
      end
    end
    block  ;; label = @1
      block  ;; label = @2
        local.get 6
        i32.const 254
        i32.and
        i32.const 20
        i32.ne
        br_if 0 (;@2;)
        local.get 2
        local.get 0
        i32.load offset=12
        i32.ge_s
        br_if 0 (;@2;)
        local.get 0
        local.get 0
        i32.load offset=240
        i32.const 1
        i32.add
        local.tee 1
        i32.store offset=240
        local.get 0
        i32.load offset=244
        local.get 1
        i32.const 4
        i32.shl
        i32.add
        local.tee 0
        local.get 13
        i32.store16 offset=12
        local.get 8
        i32.load offset=20
        local.set 1
        local.get 0
        local.get 9
        i32.store offset=4
        local.get 0
        local.get 1
        i32.store offset=8
        local.get 0
        local.get 8
        i32.load offset=8
        i32.store
        br 1 (;@1;)
      end
      local.get 0
      local.get 8
      local.get 7
      i32.const 255
      i32.and
      local.get 2
      local.get 2
      call $fn_1699
    end
    local.get 8
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 4885
  ;; Public source: ubidi_close | third_party/externals/icu/source/common/ubidi.cpp | match: exact
  ;; Initial table slot: 4391
  (func $fn_4885 (type 0) (param i32)
    (local i32)
    local.get 0
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store
      local.get 0
      i32.load offset=44
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_214
      end
      local.get 0
      i32.load offset=48
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_214
      end
      local.get 0
      i32.load offset=52
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_214
      end
      local.get 0
      i32.load offset=56
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_214
      end
      local.get 0
      i32.load offset=60
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_214
      end
      local.get 0
      i32.load offset=64
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_214
      end
      local.get 0
      i32.load offset=344
      local.tee 1
      if  ;; label = @2
        local.get 1
        call $fn_214
      end
      local.get 0
      call $fn_214
    end)

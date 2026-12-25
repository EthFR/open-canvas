  ;; Function 1100
  ;; Public source: AAT::Lookup<OT::HBGlyphID16>::sanitize(hb_sanitize_context_t*) const | third_party/externals/harfbuzz/src/hb-aat-layout.cc | match: exact
  (func $fn_1100 (type 3) (param i32 i32) (result i32)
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
                    i32.const 0
                    local.set 3
                    local.get 1
                    i32.load offset=36
                    local.tee 4
                    i32.const 0
                    i32.lt_s
                    br_if 5 (;@3;)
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
                    br_if 5 (;@3;)
                    local.get 4
                    i32.const 1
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
                  i32.const 6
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
                      i32.const 1
                      i32.shl
                      i32.const 2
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
              i32.const 4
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
            i32.const 1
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
  ;; Function 1101
  ;; Public source: icu::Normalizer2Impl::getFCD16FromNormData(int) const | third_party/externals/icu/source/common/normalizer2impl.cpp | match: close
  (func $fn_1101 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const -1024
          i32.and
          i32.const 55296
          i32.ne
          if  ;; label = @4
            local.get 0
            i32.load offset=32
            local.tee 2
            i32.load offset=4
            block (result i32)  ;; label = @5
              local.get 1
              i32.const 65535
              i32.le_u
              if  ;; label = @6
                local.get 2
                i32.load
                local.get 1
                i32.const 5
                i32.shr_u
                i32.const 134217726
                i32.and
                i32.add
                i32.load16_u
                local.get 1
                i32.const 63
                i32.and
                i32.add
                br 1 (;@5;)
              end
              local.get 1
              i32.const 1114111
              i32.le_u
              if  ;; label = @6
                local.get 2
                i32.load offset=16
                local.get 1
                i32.le_s
                if  ;; label = @7
                  local.get 2
                  i32.load offset=12
                  i32.const 2
                  i32.sub
                  br 2 (;@5;)
                end
                local.get 2
                local.get 1
                call $fn_359
                br 1 (;@5;)
              end
              local.get 2
              i32.load offset=12
              i32.const 1
              i32.sub
            end
            i32.const 1
            i32.shl
            i32.add
            i32.load16_u
            local.tee 2
            local.get 0
            i32.load16_u offset=22
            i32.lt_u
            br_if 2 (;@2;)
            local.get 2
            i32.const 64512
            i32.lt_u
            br_if 1 (;@3;)
            local.get 2
            i32.const 1
            i32.shr_u
            local.tee 0
            i32.const 8
            i32.shl
            local.get 0
            i32.const 255
            i32.and
            i32.or
            local.set 3
            br 3 (;@1;)
          end
          i32.const 1
          local.set 2
          local.get 0
          i32.load16_u offset=22
          i32.const 1
          i32.gt_u
          br_if 1 (;@2;)
        end
        i32.const 0
        local.set 3
        local.get 2
        local.get 0
        i32.load16_u offset=30
        i32.ge_u
        br_if 1 (;@1;)
        local.get 2
        local.get 0
        i32.load16_u offset=26
        i32.ge_u
        br_if 0 (;@2;)
        local.get 2
        i32.const 6
        i32.and
        local.tee 3
        i32.const 3
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.load offset=32
          local.tee 3
          i32.load offset=4
          block (result i32)  ;; label = @4
            local.get 1
            local.get 2
            i32.const 3
            i32.shr_u
            i32.add
            local.get 0
            i32.load16_u offset=24
            i32.sub
            local.tee 1
            i32.const 65535
            i32.le_u
            if  ;; label = @5
              local.get 3
              i32.load
              local.get 1
              i32.const 5
              i32.shr_u
              i32.const 134217726
              i32.and
              i32.add
              i32.load16_u
              local.get 1
              i32.const 63
              i32.and
              i32.add
              br 1 (;@4;)
            end
            local.get 1
            i32.const 1114111
            i32.le_u
            if  ;; label = @5
              local.get 3
              i32.load offset=16
              local.get 1
              i32.le_s
              if  ;; label = @6
                local.get 3
                i32.load offset=12
                i32.const 2
                i32.sub
                br 2 (;@4;)
              end
              local.get 3
              local.get 1
              call $fn_359
              br 1 (;@4;)
            end
            local.get 3
            i32.load offset=12
            i32.const 1
            i32.sub
          end
          i32.const 1
          i32.shl
          i32.add
          i32.load16_u
          local.set 2
          br 1 (;@2;)
        end
        local.get 3
        i32.const 1
        i32.shr_u
        local.set 3
        br 1 (;@1;)
      end
      i32.const 0
      local.set 3
      local.get 2
      i32.const 65535
      i32.and
      local.tee 1
      local.get 0
      i32.load16_u offset=10
      i32.le_u
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.load16_u offset=12
      i32.const 1
      i32.or
      i32.eq
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=36
      local.get 2
      local.get 0
      i32.load16_u offset=22
      local.get 2
      local.get 0
      i32.load16_u offset=26
      local.tee 0
      i32.sub
      i32.add
      local.get 0
      local.get 1
      i32.gt_u
      select
      i32.const 65534
      i32.and
      i32.add
      local.tee 0
      i32.load16_u
      local.tee 1
      i32.const 8
      i32.shr_u
      local.set 3
      local.get 1
      i32.const 128
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.sub
      i32.load8_u
      i32.const 8
      i32.shl
      local.get 3
      i32.or
      local.set 3
    end
    local.get 3
    i32.const 65535
    i32.and)
  ;; Function 1102
  ;; Public source: icu::ReorderingBuffer::appendBMP(char16_t, unsigned char, UErrorCode&) | third_party/externals/icu/source/common/normalizer2impl.cpp | match: close
  (func $fn_1102 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=20
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=12
      local.set 6
      local.get 0
      i32.load offset=4
      local.get 0
      i32.load offset=16
      local.get 0
      i32.load offset=8
      local.tee 7
      i32.sub
      local.tee 8
      i32.const 1
      i32.shr_s
      local.tee 5
      call $fn_820
      local.get 0
      local.get 0
      i32.load offset=4
      local.tee 4
      i32.const 256
      local.get 5
      i32.const 1
      i32.add
      local.tee 9
      i32.const 58
      local.get 4
      i32.load offset=12
      i32.const 1
      i32.shl
      local.get 4
      i32.load16_u offset=4
      i32.const 2
      i32.and
      select
      local.tee 4
      local.get 4
      local.get 9
      i32.lt_s
      select
      local.tee 4
      local.get 4
      i32.const 256
      i32.le_s
      select
      call $fn_958
      local.tee 4
      i32.store offset=8
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 3
        i32.const 7
        i32.store
        i32.const 0
        return
      end
      local.get 0
      local.get 4
      local.get 8
      i32.add
      i32.store offset=16
      local.get 0
      local.get 4
      local.get 6
      local.get 7
      i32.sub
      i32.add
      i32.store offset=12
      local.get 0
      i32.const 29
      local.get 0
      i32.load offset=4
      local.tee 3
      i32.load offset=12
      local.get 3
      i32.load16_u offset=4
      i32.const 2
      i32.and
      select
      local.get 5
      i32.sub
      i32.store offset=20
    end
    local.get 0
    i32.load offset=16
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 0
            i32.load8_u offset=24
            local.get 2
            i32.gt_u
            br_if 1 (;@3;)
          end
          local.get 0
          local.get 4
          i32.const 2
          i32.add
          local.tee 3
          i32.store offset=16
          local.get 4
          local.get 1
          i32.store16
          local.get 0
          local.get 2
          i32.store8 offset=24
          local.get 2
          i32.const 2
          i32.lt_u
          br_if 1 (;@2;)
          br 2 (;@1;)
        end
        local.get 0
        local.get 4
        i32.store offset=32
        local.get 0
        local.get 4
        i32.const 2
        i32.sub
        local.tee 3
        i32.store offset=28
        block  ;; label = @3
          local.get 3
          i32.load16_u
          i32.const 64512
          i32.and
          i32.const 56320
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          local.get 3
          i32.ge_u
          br_if 0 (;@3;)
          local.get 4
          i32.const 4
          i32.sub
          local.tee 3
          i32.load16_u
          i32.const 64512
          i32.and
          i32.const 55296
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          local.get 3
          i32.store offset=28
        end
        loop  ;; label = @3
          local.get 0
          call $fn_1984
          local.get 2
          i32.gt_u
          br_if 0 (;@3;)
        end
        local.get 0
        local.get 0
        i32.load offset=16
        local.tee 4
        i32.const 2
        i32.add
        local.tee 3
        i32.store offset=16
        block  ;; label = @3
          local.get 4
          local.get 0
          i32.load offset=32
          local.tee 7
          i32.sub
          i32.const 2
          i32.sub
          local.tee 5
          i32.const 14
          i32.ge_u
          if  ;; label = @4
            local.get 3
            i32.const 16
            i32.sub
            local.set 8
            local.get 4
            i32.const 16
            i32.sub
            local.set 9
            local.get 3
            local.get 5
            i32.const 1
            i32.shr_u
            i32.const 1
            i32.add
            local.tee 10
            i32.const -8
            i32.and
            local.tee 6
            i32.const 1
            i32.shl
            local.tee 5
            i32.sub
            local.set 3
            local.get 4
            local.get 5
            i32.sub
            local.set 4
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 8
              local.get 5
              i32.const 1
              i32.shl
              local.tee 11
              i32.sub
              local.get 9
              local.get 11
              i32.sub
              v128.load align=2
              v128.store align=2
              local.get 5
              i32.const 8
              i32.add
              local.tee 5
              local.get 6
              i32.ne
              br_if 0 (;@5;)
            end
            local.get 6
            local.get 10
            i32.eq
            br_if 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 3
            i32.const 2
            i32.sub
            local.tee 3
            local.get 4
            i32.const 2
            i32.sub
            local.tee 4
            i32.load16_u
            i32.store16
            local.get 4
            local.get 7
            i32.ne
            br_if 0 (;@4;)
          end
        end
        local.get 4
        local.get 1
        i32.store16
        local.get 2
        i32.const 1
        i32.gt_u
        br_if 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.store offset=12
    end
    local.get 0
    local.get 0
    i32.load offset=20
    i32.const 1
    i32.sub
    i32.store offset=20
    i32.const 1)
  ;; Function 1103
  ;; Public source: icu::UnicodeSetStringSpan::~UnicodeSetStringSpan() | third_party/externals/icu/source/common/unisetspan.cpp | match: exact
  (func $fn_1103 (type 1) (param i32) (result i32)
    (local i32 i32)
    local.get 0
    i32.const 4
    i32.add
    local.set 2
    block  ;; label = @1
      local.get 0
      i32.load offset=156
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 2
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      call $fn_336
      call $fn_222
    end
    block  ;; label = @1
      local.get 0
      i32.load offset=164
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      local.get 0
      i32.const 192
      i32.add
      i32.eq
      br_if 0 (;@1;)
      local.get 1
      call $fn_214
    end
    local.get 2
    call $fn_336
    drop
    local.get 0)
  ;; Function 1104
  ;; Public source: res_getStringNoTrace | third_party/externals/icu/source/common/uresdata.cpp | match: close
  (func $fn_1104 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const -268435456
      i32.and
      i32.const 1610612736
      i32.eq
      if  ;; label = @2
        block (result i32)  ;; label = @3
          local.get 1
          i32.const 268435455
          i32.and
          local.tee 1
          local.get 0
          i32.load offset=28
          local.tee 3
          i32.lt_s
          if  ;; label = @4
            local.get 0
            i32.load offset=24
            local.get 1
            i32.const 1
            i32.shl
            i32.add
            br 1 (;@3;)
          end
          local.get 0
          i32.load offset=8
          local.get 1
          local.get 3
          i32.sub
          i32.const 1
          i32.shl
          i32.add
        end
        local.tee 3
        i32.load16_u
        local.tee 0
        i32.const 64512
        i32.and
        i32.const 56320
        i32.ne
        if  ;; label = @3
          local.get 3
          call $fn_577
          local.set 4
          br 2 (;@1;)
        end
        local.get 0
        i32.const 57326
        i32.le_u
        if  ;; label = @3
          local.get 3
          i32.const 2
          i32.add
          local.set 3
          local.get 0
          i32.const 1023
          i32.and
          local.set 4
          br 2 (;@1;)
        end
        local.get 0
        i32.const 57342
        i32.le_u
        if  ;; label = @3
          local.get 3
          i32.load16_u offset=2
          local.get 0
          i32.const 16
          i32.shl
          i32.or
          i32.const 537985024
          i32.add
          local.set 4
          local.get 3
          i32.const 4
          i32.add
          local.set 3
          br 2 (;@1;)
        end
        local.get 3
        i32.load16_u offset=4
        local.get 3
        i32.load16_u offset=2
        i32.const 16
        i32.shl
        i32.or
        local.set 4
        local.get 3
        i32.const 6
        i32.add
        local.set 3
        br 1 (;@1;)
      end
      local.get 1
      i32.const 268435455
      i32.gt_u
      br_if 0 (;@1;)
      local.get 1
      if (result i32)  ;; label = @2
        local.get 0
        i32.load offset=4
        local.get 1
        i32.const 2
        i32.shl
        i32.add
      else
        i32.const 536400
      end
      local.tee 1
      i32.const 4
      i32.add
      local.set 3
      local.get 1
      i32.load
      local.set 4
    end
    local.get 2
    if  ;; label = @1
      local.get 2
      local.get 4
      i32.store
    end
    local.get 3)
  ;; Function 1105
  (func $fn_1105 (type 6) (param i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    i32.store offset=24
    local.get 4
    local.get 2
    i32.store offset=20
    local.get 4
    local.get 1
    i32.store offset=16
    local.get 4
    local.get 2
    i32.store offset=12
    local.get 4
    i32.const 28
    i32.add
    local.get 0
    local.get 4
    i32.const 16
    i32.add
    local.get 4
    i32.const 12
    i32.add
    i32.const 1
    local.get 3
    call $fn_3246
    local.get 4
    i32.load offset=28
    drop
    local.get 4
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1106
  ;; Public source: icu::Edits::addUnchanged(int) | third_party/externals/icu/source/common/edits.cpp | match: close
  (func $fn_1106 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      block  ;; label = @2
        local.get 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 0
        i32.load offset=20
        i32.const 0
        i32.gt_s
        br_if 0 (;@2;)
        local.get 1
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 0
          i32.const 1
          i32.store offset=20
          return
        end
        block  ;; label = @3
          local.get 0
          i32.load offset=8
          local.tee 4
          i32.const 0
          i32.le_s
          br_if 0 (;@3;)
          local.get 0
          i32.load
          local.get 4
          i32.const 1
          i32.shl
          i32.add
          i32.const 2
          i32.sub
          local.tee 4
          i32.load16_u
          local.tee 3
          i32.const 4094
          i32.gt_u
          br_if 0 (;@3;)
          local.get 1
          i32.const 4095
          local.get 3
          i32.sub
          i32.const 65535
          i32.and
          local.tee 5
          i32.le_u
          br_if 2 (;@1;)
          local.get 4
          i32.const 4095
          i32.store16
          local.get 1
          local.get 5
          i32.sub
          local.set 1
        end
        local.get 1
        i32.const 4096
        i32.ge_u
        if  ;; label = @3
          local.get 0
          i32.const 24
          i32.add
          local.set 6
          loop  ;; label = @4
            local.get 1
            local.set 4
            local.get 0
            i32.load
            local.set 1
            block  ;; label = @5
              local.get 0
              i32.load offset=8
              local.tee 3
              local.get 0
              i32.load offset=4
              local.tee 2
              i32.ge_s
              if  ;; label = @6
                local.get 1
                local.get 6
                i32.eq
                if (result i32)  ;; label = @7
                  i32.const 2000
                else
                  local.get 2
                  i32.const 2147483647
                  i32.eq
                  if  ;; label = @8
                    local.get 0
                    i32.const 8
                    i32.store offset=20
                    br 3 (;@5;)
                  end
                  i32.const 2147483647
                  local.get 2
                  i32.const 1
                  i32.shl
                  local.get 2
                  i32.const 1073741822
                  i32.gt_s
                  select
                end
                local.tee 5
                local.get 2
                i32.sub
                i32.const 4
                i32.le_s
                if  ;; label = @7
                  local.get 0
                  i32.const 8
                  i32.store offset=20
                  br 2 (;@5;)
                end
                local.get 5
                i32.const 1
                i32.shl
                call $fn_228
                local.tee 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.const 7
                  i32.store offset=20
                  br 2 (;@5;)
                end
                local.get 0
                i32.load
                local.set 2
                local.get 0
                i32.load offset=8
                local.tee 3
                i32.const 1
                i32.shl
                local.tee 7
                if  ;; label = @7
                  local.get 1
                  local.get 2
                  local.get 7
                  memory.copy
                end
                local.get 2
                local.get 6
                i32.ne
                if  ;; label = @7
                  local.get 2
                  call $fn_214
                  local.get 0
                  i32.load offset=8
                  local.set 3
                end
                local.get 0
                local.get 5
                i32.store offset=4
                local.get 0
                local.get 1
                i32.store
              end
              local.get 0
              local.get 3
              i32.const 1
              i32.add
              i32.store offset=8
              local.get 1
              local.get 3
              i32.const 1
              i32.shl
              i32.add
              i32.const 4095
              i32.store16
            end
            local.get 4
            i32.const 4096
            i32.sub
            local.set 1
            local.get 4
            i32.const 8191
            i32.gt_s
            br_if 0 (;@4;)
          end
        end
        local.get 1
        i32.const 0
        i32.le_s
        br_if 0 (;@2;)
        local.get 0
        i32.load
        local.set 4
        local.get 0
        i32.load offset=8
        local.tee 3
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.ge_s
        if  ;; label = @3
          local.get 0
          i32.const 24
          i32.add
          local.tee 6
          local.get 4
          i32.eq
          if (result i32)  ;; label = @4
            i32.const 2000
          else
            local.get 2
            i32.const 2147483647
            i32.eq
            if  ;; label = @5
              local.get 0
              i32.const 8
              i32.store offset=20
              return
            end
            i32.const 2147483647
            local.get 2
            i32.const 1
            i32.shl
            local.get 2
            i32.const 1073741822
            i32.gt_s
            select
          end
          local.tee 5
          local.get 2
          i32.sub
          i32.const 4
          i32.le_s
          if  ;; label = @4
            local.get 0
            i32.const 8
            i32.store offset=20
            return
          end
          local.get 5
          i32.const 1
          i32.shl
          call $fn_228
          local.tee 4
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const 7
            i32.store offset=20
            return
          end
          local.get 0
          i32.load
          local.set 2
          local.get 0
          i32.load offset=8
          local.tee 3
          i32.const 1
          i32.shl
          local.tee 7
          if  ;; label = @4
            local.get 4
            local.get 2
            local.get 7
            memory.copy
          end
          local.get 2
          local.get 6
          i32.ne
          if  ;; label = @4
            local.get 2
            call $fn_214
            local.get 0
            i32.load offset=8
            local.set 3
          end
          local.get 0
          local.get 5
          i32.store offset=4
          local.get 0
          local.get 4
          i32.store
        end
        local.get 0
        local.get 3
        i32.const 1
        i32.add
        i32.store offset=8
        local.get 4
        local.get 3
        i32.const 1
        i32.shl
        i32.add
        local.get 1
        i32.const 1
        i32.sub
        i32.store16
      end
      return
    end
    local.get 4
    local.get 1
    local.get 3
    i32.add
    i32.store16)
  ;; Function 1107
  ;; Public source: icu::UnicodeString::doIndexOf(char16_t, int, int) const | third_party/externals/icu/source/common/unistr.cpp | match: likely
  (func $fn_1107 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.const 6
    i32.add
    local.get 0
    i32.load offset=16
    local.get 0
    i32.load16_u offset=4
    local.tee 4
    i32.const 2
    i32.and
    select
    local.tee 6
    local.get 2
    local.get 0
    i32.load offset=8
    local.get 4
    i32.extend16_s
    local.tee 0
    i32.const 5
    i32.shr_s
    local.get 0
    i32.const 0
    i32.lt_s
    select
    local.tee 5
    local.get 2
    local.get 5
    i32.lt_s
    select
    i32.const 0
    local.get 2
    i32.const 0
    i32.ge_s
    select
    local.tee 7
    i32.const 1
    i32.shl
    i32.add
    local.set 0
    i32.const 0
    local.set 2
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    local.get 1
    i32.store16 offset=14
    block  ;; label = @1
      local.get 3
      local.get 5
      local.get 7
      i32.sub
      local.tee 5
      local.get 3
      local.get 5
      i32.lt_s
      select
      i32.const 0
      local.get 3
      i32.const 0
      i32.ge_s
      select
      local.tee 3
      i32.const 0
      i32.le_s
      br_if 0 (;@1;)
      local.get 1
      i32.const 63488
      i32.and
      i32.const 55296
      i32.eq
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 4
        i32.const 14
        i32.add
        i32.const 1
        call $fn_5068
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      local.get 3
      i32.const 1
      i32.shl
      i32.add
      local.set 3
      loop  ;; label = @2
        local.get 1
        local.get 0
        i32.load16_u
        i32.eq
        if  ;; label = @3
          local.get 0
          local.set 2
          br 2 (;@1;)
        end
        local.get 0
        i32.const 2
        i32.add
        local.tee 0
        local.get 3
        i32.ne
        br_if 0 (;@2;)
      end
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 2
    local.get 6
    i32.sub
    i32.const 1
    i32.shr_s
    i32.const -1
    local.get 2
    select)
  ;; Function 1108
  ;; Public source: u_strchr | third_party/externals/icu/source/common/ustring.cpp | match: likely
  (func $fn_1108 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32)
    block  ;; label = @1
      local.get 1
      i32.const 63488
      i32.and
      i32.const 55296
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load16_u
        local.tee 2
        local.get 1
        i32.eq
        br_if 1 (;@1;)
        loop  ;; label = @3
          local.get 2
          i32.eqz
          if  ;; label = @4
            i32.const 0
            return
          end
          local.get 0
          i32.load16_u offset=2
          local.set 2
          local.get 0
          i32.const 2
          i32.add
          local.set 0
          local.get 1
          local.get 2
          i32.ne
          br_if 0 (;@3;)
        end
        br 1 (;@1;)
      end
      local.get 0
      i32.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 0
      i32.load16_u
      local.tee 2
      i32.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 0
      i32.const 2
      i32.add
      local.set 3
      block  ;; label = @2
        local.get 1
        local.get 2
        i32.eq
        if  ;; label = @3
          local.get 1
          i32.const 56320
          i32.and
          i32.const 55296
          i32.ne
          br_if 2 (;@1;)
          local.get 3
          i32.load16_u
          local.tee 2
          i32.const 64512
          i32.and
          i32.const 56320
          i32.ne
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 3
        i32.load16_u
        local.tee 2
        br_if 0 (;@2;)
        i32.const 0
        return
      end
      local.get 1
      i32.const 56320
      i32.and
      local.tee 4
      i32.const 55296
      i32.eq
      local.set 5
      local.get 3
      local.set 0
      loop  ;; label = @2
        local.get 0
        i32.const 2
        i32.add
        local.set 3
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            local.get 2
            i32.eq
            if  ;; label = @5
              local.get 5
              br_if 1 (;@4;)
              local.get 4
              i32.const 56320
              i32.ne
              br_if 4 (;@1;)
              local.get 0
              i32.const 2
              i32.sub
              i32.load16_u
              i32.const 64512
              i32.and
              i32.const 55296
              i32.ne
              br_if 4 (;@1;)
            end
            local.get 3
            i32.load16_u
            local.set 2
            br 1 (;@3;)
          end
          local.get 3
          i32.load16_u
          local.tee 2
          i32.const 64512
          i32.and
          i32.const 56320
          i32.ne
          br_if 2 (;@1;)
        end
        local.get 3
        local.set 0
        local.get 2
        br_if 0 (;@2;)
      end
      i32.const 0
      return
    end
    local.get 0)
  ;; Function 1109
  ;; Public source: SkReadBuffer::readPoint(SkPoint*) | src/core/SkReadBuffer.cpp | match: exact
  (func $fn_1109 (type 2) (param i32 i32)
    (local i32 i32 i32 i32 i32 f32)
    local.get 0
    i32.load8_u offset=97
    local.set 4
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load
        local.tee 3
        i32.const 3
        i32.and
        i32.eqz
        local.get 0
        i32.load offset=4
        local.tee 2
        local.get 3
        i32.sub
        i32.const 3
        i32.gt_u
        i32.and
        local.tee 6
        br_if 0 (;@2;)
        i32.const 1
        local.set 5
        local.get 4
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 0
        i32.const 1
        i32.store8 offset=97
        local.get 0
        local.get 2
        i32.store
        br 1 (;@1;)
      end
      block  ;; label = @2
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        local.get 4
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 3
        f32.load
        local.set 7
        local.get 0
        local.get 3
        i32.const 4
        i32.add
        local.tee 2
        i32.store
        i32.const 0
        local.set 5
        br 1 (;@1;)
      end
      local.get 3
      local.set 2
      local.get 4
      local.set 5
    end
    local.get 1
    local.get 7
    f32.store
    block  ;; label = @1
      local.get 2
      i32.const 3
      i32.and
      i32.eqz
      local.get 0
      i32.load offset=4
      local.tee 3
      local.get 2
      i32.sub
      i32.const 3
      i32.gt_u
      i32.and
      local.tee 4
      br_if 0 (;@1;)
      local.get 5
      i32.const 1
      i32.and
      br_if 0 (;@1;)
      local.get 0
      i32.const 1
      i32.store8 offset=97
      local.get 0
      local.get 3
      i32.store
      local.get 1
      f32.const 0x0p+0 (;=0;)
      f32.store offset=4
      return
    end
    f32.const 0x0p+0 (;=0;)
    local.set 7
    local.get 4
    i32.const -1
    i32.xor
    local.get 5
    i32.or
    i32.const 1
    i32.and
    i32.eqz
    if  ;; label = @1
      local.get 2
      f32.load
      local.set 7
      local.get 0
      local.get 2
      i32.const 4
      i32.add
      i32.store
    end
    local.get 1
    local.get 7
    f32.store offset=4)
  ;; Function 1110
  ;; Public source: SkBitmap::getAddr(int, int) const | src/core/SkBitmap.cpp | match: exact
  (func $fn_1110 (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    local.tee 3
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 3
    local.get 0
    i32.load offset=8
    local.get 2
    i32.mul
    i32.add
    local.get 0
    i32.load offset=16
    local.tee 0
    i32.const 30
    i32.ge_u
    if  ;; label = @1
      unreachable
    end
    local.get 1
    local.get 0
    i32.const 2
    i32.shl
    i32.const 129760
    i32.add
    i32.load
    i32.shl
    i32.add)
  ;; Function 1111
  ;; Public source: SkBitmap::getGenerationID() const | src/core/SkBitmap.cpp | match: exact
  (func $fn_1111 (type 1) (param i32) (result i32)
    local.get 0
    i32.load
    local.tee 0
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    call $fn_5112)
  ;; Function 1112
  ;; Direct callers in the API: pencil_canvas_draw_picture
  (func $fn_1112 (type 6) (param i32 i32 i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      if  ;; label = @2
        local.get 2
        i32.load offset=36
        local.tee 4
        i32.const 128
        i32.and
        if  ;; label = @3
          local.get 2
          local.get 2
          call $fn_252
          local.tee 4
          i32.store offset=36
        end
        local.get 2
        i32.const 0
        local.get 4
        i32.const 15
        i32.and
        select
        local.set 4
      end
      global.get 0
      i32.const 16
      i32.sub
      local.tee 2
      global.set 0
      local.get 1
      i32.load offset=32
      local.tee 6
      if (result i32)  ;; label = @2
        local.get 6
        i32.load offset=8
      else
        i32.const 2
      end
      local.get 2
      i32.const 16
      i32.add
      global.set 0
      i32.const 1
      i32.le_s
      if  ;; label = @2
        local.get 5
        local.get 1
        v128.load offset=12 align=4
        v128.store offset=8 align=8
        local.get 5
        i32.const 24
        i32.add
        local.get 0
        local.get 4
        local.get 3
        local.get 5
        i32.const 8
        i32.add
        call $fn_5804
        local.get 1
        local.get 0
        call $fn_5783
        call $fn_5803
        br 1 (;@1;)
      end
      local.get 0
      local.get 1
      local.get 4
      local.get 3
      local.get 0
      i32.load
      i32.load offset=180
      call_indirect (type 6)
    end
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
  ;; Function 1113
  ;; Public source: SkImageFilter_Base::~SkImageFilter_Base() | src/core/SkImageFilter.cpp | match: likely
  ;; Initial table slot: 913
  (func $fn_1113 (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i32.const 939772
    i32.store
    local.get 3
    i32.const 12
    i32.add
    call $fn_5888
    local.get 3
    i32.load offset=12
    local.tee 1
    local.get 0
    local.get 1
    i32.load
    i32.load offset=24
    call_indirect (type 2)
    block  ;; label = @1
      local.get 3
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
    local.get 0
    i32.load offset=8
    local.set 2
    local.get 0
    i32.load offset=24
    local.tee 1
    i32.const 0
    i32.gt_s
    if (result i32)  ;; label = @1
      local.get 2
      local.get 1
      i32.const 2
      i32.shl
      i32.add
      local.set 1
      loop  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 4
          i32.sub
          local.tee 1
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
        local.get 2
        i32.gt_u
        br_if 0 (;@2;)
      end
      local.get 0
      i32.load offset=8
      local.set 2
      local.get 0
      i32.load offset=24
    else
      local.get 1
    end
    if  ;; label = @1
      local.get 0
      i32.const 12
      i32.add
      local.get 2
      i32.ne
      if  ;; label = @2
        local.get 2
        call $free_if_nonzero_208
      end
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 0
      i32.const 0
      i32.store offset=8
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 1114
  ;; Public source: SkRect skif::Mapping::map<SkRect>(SkRect const&, SkMatrix const&) | src/core/SkImageFilterTypes.cpp | match: exact
  (func $fn_1114 (type 4) (param i32 i32 i32)
    (local f32 f32 f32 f32)
    local.get 1
    f32.load offset=12
    local.set 3
    local.get 1
    f32.load offset=4
    local.set 4
    local.get 1
    f32.load offset=8
    local.set 5
    local.get 1
    f32.load
    local.set 6
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    block  ;; label = @1
      local.get 5
      local.get 6
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      local.get 4
      f32.gt
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      local.get 0
      local.get 1
      call $fn_259
      drop
    end)
  ;; Function 1115
  (func $fn_1115 (type 5) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=16
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      i32.const 132
      i32.add
      local.set 7
      block  ;; label = @2
        loop  ;; label = @3
          local.get 7
          local.get 3
          i32.const 12
          i32.mul
          i32.add
          local.tee 5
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
          local.get 1
          i32.eq
          br_if 1 (;@2;)
          local.get 3
          i32.const 1
          i32.add
          local.tee 3
          local.get 6
          i32.ne
          br_if 0 (;@3;)
        end
        i32.const 0
        return
      end
      local.get 2
      local.get 1
      i32.store
      local.get 2
      local.get 5
      i32.load offset=8 align=1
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
      i32.store offset=8
      local.get 2
      local.get 4
      local.get 5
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
      local.tee 0
      i32.store offset=12
      local.get 2
      local.get 0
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
      i32.store offset=4
      i32.const 1
      local.set 3
    end
    local.get 3)
  ;; Function 1116
  ;; Direct call path from pencil_surface_make_image_snapshot
  ;; Direct callers in the API: pencil_surface_make_image_snapshot
  (func $via_surface_make_image_snapshot_1116 (type 2) (param i32 i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 1
      i32.load offset=44
      local.tee 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.load
        i32.load offset=32
        call_indirect (type 1)
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.load offset=32
          call_indirect (type 1)
          local.tee 2
          local.get 1
          local.get 2
          i32.load
          i32.load offset=20
          call_indirect (type 2)
        end
        local.get 3
        i32.const 12
        i32.add
        local.get 1
        i32.const 0
        local.get 1
        i32.load
        i32.load offset=44
        call_indirect (type 4)
        local.get 3
        i32.load offset=12
        local.set 2
        local.get 3
        i32.const 0
        i32.store offset=12
        local.get 1
        i32.load offset=44
        local.set 4
        local.get 1
        local.get 2
        i32.store offset=44
        local.get 4
        if  ;; label = @3
          local.get 4
          i32.const -1
          i32.atomic.rmw.add offset=4
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 4
            local.get 4
            i32.load
            i32.load offset=8
            call_indirect (type 0)
          end
          block  ;; label = @4
            local.get 3
            i32.load offset=12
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
          i32.load offset=44
          local.set 2
        end
        local.get 2
        i32.eqz
        br_if 1 (;@1;)
      end
      local.get 2
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 2
      local.set 5
    end
    local.get 0
    local.get 5
    i32.store
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 1117
  ;; Direct call path from pencil_picture_recorder_dispose
  ;; Direct callers in the API: pencil_picture_recorder_dispose
  (func $via_picture_recorder_dispose_1117 (type 1) (param i32) (result i32)
    (local i32 i32)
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
    local.get 0
    i32.load offset=4
    local.set 1
    local.get 0
    i32.const 0
    i32.store offset=4
    local.get 1
    if  ;; label = @1
      local.get 1
      i32.load offset=2700
      local.set 2
      local.get 1
      i32.const 0
      i32.store offset=2700
      local.get 2
      if  ;; label = @2
        local.get 2
        call $fn_2523
        call $free
      end
      local.get 1
      call $fn_542
      call $free
    end
    block  ;; label = @1
      local.get 0
      i32.load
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

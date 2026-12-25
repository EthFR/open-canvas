  ;; Function 206
  ;; Public source: emscripten_builtin_free | match: close
  ;; Initial table slot: 9039
  ;; Exports: Wc = free
  ;; Direct callers in the API: pencil_canvas_draw_vertices, pencil_canvas_read_pixels, pencil_canvas_write_pixels, pencil_color_filter_make_blend, pencil_color_filter_make_lerp, pencil_color_filter_make_luma, pencil_contour_measure_iter_dispose, pencil_font_collection_clear_caches ...
  (func $free (type 0) (param $pointer i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get $pointer
      i32.eqz
      br_if 0 (;@1;)
      local.get $pointer
      i32.const 8
      i32.sub
      local.tee 3
      local.get $pointer
      i32.const 4
      i32.sub
      i32.load
      local.tee 2
      i32.const -8
      i32.and
      local.tee $pointer
      i32.add
      local.set 5
      block  ;; label = @2
        local.get 2
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 2
        i32.const 2
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 3
        local.get 3
        i32.load
        local.tee 4
        i32.sub
        local.tee 3
        i32.const 1870740
        i32.load
        i32.lt_u
        br_if 1 (;@1;)
        local.get $pointer
        local.get 4
        i32.add
        local.set $pointer
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              i32.const 1870744
              i32.load
              local.get 3
              i32.ne
              if  ;; label = @6
                local.get 3
                i32.load offset=12
                local.set 1
                local.get 4
                i32.const 255
                i32.le_u
                if  ;; label = @7
                  local.get 1
                  local.get 3
                  i32.load offset=8
                  local.tee 2
                  i32.ne
                  br_if 2 (;@5;)
                  i32.const 1870724
                  i32.const 1870724
                  i32.load
                  i32.const -2
                  local.get 4
                  i32.const 3
                  i32.shr_u
                  i32.rotl
                  i32.and
                  i32.store
                  br 5 (;@2;)
                end
                local.get 3
                i32.load offset=24
                local.set 7
                local.get 1
                local.get 3
                i32.ne
                if  ;; label = @7
                  local.get 3
                  i32.load offset=8
                  local.tee 2
                  local.get 1
                  i32.store offset=12
                  local.get 1
                  local.get 2
                  i32.store offset=8
                  br 4 (;@3;)
                end
                local.get 3
                i32.load offset=20
                local.tee 2
                if (result i32)  ;; label = @7
                  local.get 3
                  i32.const 20
                  i32.add
                else
                  local.get 3
                  i32.load offset=16
                  local.tee 2
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 3
                  i32.const 16
                  i32.add
                end
                local.set 4
                loop  ;; label = @7
                  local.get 4
                  local.set 6
                  local.get 2
                  local.tee 1
                  i32.const 20
                  i32.add
                  local.set 4
                  local.get 1
                  i32.load offset=20
                  local.tee 2
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 16
                  i32.add
                  local.set 4
                  local.get 1
                  i32.load offset=16
                  local.tee 2
                  br_if 0 (;@7;)
                end
                local.get 6
                i32.const 0
                i32.store
                br 3 (;@3;)
              end
              local.get 5
              i32.load offset=4
              local.tee 2
              i32.const 3
              i32.and
              i32.const 3
              i32.ne
              br_if 3 (;@2;)
              i32.const 1870732
              local.get $pointer
              i32.store
              local.get 5
              local.get 2
              i32.const -2
              i32.and
              i32.store offset=4
              local.get 3
              local.get $pointer
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 5
              local.get $pointer
              i32.store
              return
            end
            local.get 2
            local.get 1
            i32.store offset=12
            local.get 1
            local.get 2
            i32.store offset=8
            br 2 (;@2;)
          end
          i32.const 0
          local.set 1
        end
        local.get 7
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 3
          i32.load offset=28
          local.tee 4
          i32.const 2
          i32.shl
          local.tee 2
          i32.load offset=1871028
          local.get 3
          i32.eq
          if  ;; label = @4
            local.get 2
            i32.const 1871028
            i32.add
            local.get 1
            i32.store
            local.get 1
            br_if 1 (;@3;)
            i32.const 1870728
            i32.const 1870728
            i32.load
            i32.const -2
            local.get 4
            i32.rotl
            i32.and
            i32.store
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 3
            local.get 7
            i32.load offset=16
            i32.eq
            if  ;; label = @5
              local.get 7
              local.get 1
              i32.store offset=16
              br 1 (;@4;)
            end
            local.get 7
            local.get 1
            i32.store offset=20
          end
          local.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 1
        local.get 7
        i32.store offset=24
        local.get 3
        i32.load offset=16
        local.tee 2
        if  ;; label = @3
          local.get 1
          local.get 2
          i32.store offset=16
          local.get 2
          local.get 1
          i32.store offset=24
        end
        local.get 3
        i32.load offset=20
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        local.get 2
        i32.store offset=20
        local.get 2
        local.get 1
        i32.store offset=24
      end
      local.get 3
      local.get 5
      i32.ge_u
      br_if 0 (;@1;)
      local.get 5
      i32.load offset=4
      local.tee 4
      i32.const 1
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 4
              i32.const 2
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 1870748
                i32.load
                local.get 5
                i32.eq
                if  ;; label = @7
                  i32.const 1870748
                  local.get 3
                  i32.store
                  i32.const 1870736
                  i32.const 1870736
                  i32.load
                  local.get $pointer
                  i32.add
                  local.tee $pointer
                  i32.store
                  local.get 3
                  local.get $pointer
                  i32.const 1
                  i32.or
                  i32.store offset=4
                  local.get 3
                  i32.const 1870744
                  i32.load
                  i32.ne
                  br_if 6 (;@1;)
                  i32.const 1870732
                  i32.const 0
                  i32.store
                  i32.const 1870744
                  i32.const 0
                  i32.store
                  return
                end
                i32.const 1870744
                i32.load
                local.tee 7
                local.get 5
                i32.eq
                if  ;; label = @7
                  i32.const 1870744
                  local.get 3
                  i32.store
                  i32.const 1870732
                  i32.const 1870732
                  i32.load
                  local.get $pointer
                  i32.add
                  local.tee $pointer
                  i32.store
                  local.get 3
                  local.get $pointer
                  i32.const 1
                  i32.or
                  i32.store offset=4
                  local.get $pointer
                  local.get 3
                  i32.add
                  local.get $pointer
                  i32.store
                  return
                end
                local.get 4
                i32.const -8
                i32.and
                local.get $pointer
                i32.add
                local.set $pointer
                local.get 5
                i32.load offset=12
                local.set 1
                local.get 4
                i32.const 255
                i32.le_u
                if  ;; label = @7
                  local.get 5
                  i32.load offset=8
                  local.tee 2
                  local.get 1
                  i32.eq
                  if  ;; label = @8
                    i32.const 1870724
                    i32.const 1870724
                    i32.load
                    i32.const -2
                    local.get 4
                    i32.const 3
                    i32.shr_u
                    i32.rotl
                    i32.and
                    i32.store
                    br 5 (;@3;)
                  end
                  local.get 2
                  local.get 1
                  i32.store offset=12
                  local.get 1
                  local.get 2
                  i32.store offset=8
                  br 4 (;@3;)
                end
                local.get 5
                i32.load offset=24
                local.set 8
                local.get 1
                local.get 5
                i32.ne
                if  ;; label = @7
                  local.get 5
                  i32.load offset=8
                  local.tee 2
                  local.get 1
                  i32.store offset=12
                  local.get 1
                  local.get 2
                  i32.store offset=8
                  br 3 (;@4;)
                end
                local.get 5
                i32.load offset=20
                local.tee 2
                if (result i32)  ;; label = @7
                  local.get 5
                  i32.const 20
                  i32.add
                else
                  local.get 5
                  i32.load offset=16
                  local.tee 2
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 5
                  i32.const 16
                  i32.add
                end
                local.set 4
                loop  ;; label = @7
                  local.get 4
                  local.set 6
                  local.get 2
                  local.tee 1
                  i32.const 20
                  i32.add
                  local.set 4
                  local.get 1
                  i32.load offset=20
                  local.tee 2
                  br_if 0 (;@7;)
                  local.get 1
                  i32.const 16
                  i32.add
                  local.set 4
                  local.get 1
                  i32.load offset=16
                  local.tee 2
                  br_if 0 (;@7;)
                end
                local.get 6
                i32.const 0
                i32.store
                br 2 (;@4;)
              end
              local.get 5
              local.get 4
              i32.const -2
              i32.and
              i32.store offset=4
              local.get 3
              local.get $pointer
              i32.const 1
              i32.or
              i32.store offset=4
              local.get $pointer
              local.get 3
              i32.add
              local.get $pointer
              i32.store
              br 3 (;@2;)
            end
            i32.const 0
            local.set 1
          end
          local.get 8
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 5
            i32.load offset=28
            local.tee 4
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
              local.get 1
              i32.store
              local.get 1
              br_if 1 (;@4;)
              i32.const 1870728
              i32.const 1870728
              i32.load
              i32.const -2
              local.get 4
              i32.rotl
              i32.and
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
                local.get 1
                i32.store offset=16
                br 1 (;@5;)
              end
              local.get 8
              local.get 1
              i32.store offset=20
            end
            local.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 1
          local.get 8
          i32.store offset=24
          local.get 5
          i32.load offset=16
          local.tee 2
          if  ;; label = @4
            local.get 1
            local.get 2
            i32.store offset=16
            local.get 2
            local.get 1
            i32.store offset=24
          end
          local.get 5
          i32.load offset=20
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 2
          i32.store offset=20
          local.get 2
          local.get 1
          i32.store offset=24
        end
        local.get 3
        local.get $pointer
        i32.const 1
        i32.or
        i32.store offset=4
        local.get $pointer
        local.get 3
        i32.add
        local.get $pointer
        i32.store
        local.get 3
        local.get 7
        i32.ne
        br_if 0 (;@2;)
        i32.const 1870732
        local.get $pointer
        i32.store
        return
      end
      local.get $pointer
      i32.const 255
      i32.le_u
      if  ;; label = @2
        local.get $pointer
        i32.const 248
        i32.and
        i32.const 1870764
        i32.add
        local.set 2
        block (result i32)  ;; label = @3
          i32.const 1870724
          i32.load
          local.tee 4
          i32.const 1
          local.get $pointer
          i32.const 3
          i32.shr_u
          i32.shl
          local.tee $pointer
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 1870724
            local.get $pointer
            local.get 4
            i32.or
            i32.store
            local.get 2
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=8
        end
        local.set $pointer
        local.get 2
        local.get 3
        i32.store offset=8
        local.get $pointer
        local.get 3
        i32.store offset=12
        local.get 3
        local.get 2
        i32.store offset=12
        local.get 3
        local.get $pointer
        i32.store offset=8
        return
      end
      i32.const 31
      local.set 1
      local.get $pointer
      i32.const 16777215
      i32.le_u
      if  ;; label = @2
        local.get $pointer
        i32.const 38
        local.get $pointer
        i32.const 8
        i32.shr_u
        i32.clz
        local.tee 2
        i32.sub
        i32.shr_u
        i32.const 1
        i32.and
        local.get 2
        i32.const 1
        i32.shl
        i32.or
        i32.const 62
        i32.xor
        local.set 1
      end
      local.get 3
      local.get 1
      i32.store offset=28
      local.get 3
      i64.const 0
      i64.store offset=16 align=4
      local.get 1
      i32.const 2
      i32.shl
      i32.const 1871028
      i32.add
      local.set 4
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block (result i32)  ;; label = @4
            i32.const 1870728
            i32.load
            local.tee 6
            i32.const 1
            local.get 1
            i32.shl
            local.tee 2
            i32.and
            i32.eqz
            if  ;; label = @5
              i32.const 1870728
              local.get 2
              local.get 6
              i32.or
              i32.store
              local.get 4
              local.get 3
              i32.store
              i32.const 24
              local.set 1
              i32.const 8
              br 1 (;@4;)
            end
            local.get $pointer
            i32.const 25
            local.get 1
            i32.const 1
            i32.shr_u
            i32.sub
            i32.const 0
            local.get 1
            i32.const 31
            i32.ne
            select
            i32.shl
            local.set 1
            local.get 4
            i32.load
            local.set 4
            loop  ;; label = @5
              local.get 4
              local.tee 2
              i32.load offset=4
              i32.const -8
              i32.and
              local.get $pointer
              i32.eq
              br_if 2 (;@3;)
              local.get 1
              i32.const 29
              i32.shr_u
              local.set 4
              local.get 1
              i32.const 1
              i32.shl
              local.set 1
              local.get 2
              local.get 4
              i32.const 4
              i32.and
              i32.add
              local.tee 6
              i32.load offset=16
              local.tee 4
              br_if 0 (;@5;)
            end
            local.get 6
            local.get 3
            i32.store offset=16
            i32.const 24
            local.set 1
            local.get 2
            local.set 4
            i32.const 8
          end
          local.set $pointer
          local.get 3
          local.tee 2
          br 1 (;@2;)
        end
        local.get 2
        i32.load offset=8
        local.tee 4
        local.get 3
        i32.store offset=12
        local.get 2
        local.get 3
        i32.store offset=8
        i32.const 24
        local.set $pointer
        i32.const 8
        local.set 1
        i32.const 0
      end
      local.set 6
      local.get 1
      local.get 3
      i32.add
      local.get 4
      i32.store
      local.get 3
      local.get 2
      i32.store offset=12
      local.get $pointer
      local.get 3
      i32.add
      local.get 6
      i32.store
      i32.const 1870756
      i32.const 1870756
      i32.load
      i32.const 1
      i32.sub
      local.tee $pointer
      i32.const -1
      local.get $pointer
      select
      i32.store
    end)

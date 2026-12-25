  ;; Function 1118
  ;; Public source: FT_Stream_Pos | third_party/externals/freetype/src/base/ftbase.c | match: exact
  ;; Initial table slot: 38, 2741, 2752, 2764, 4122, 4126, 4863, 6889, 9130
  ;; Exports: ti = pencil_picture_unique_id
  (func $pencil_picture_unique_id (type 1) (param $picture i32) (result i32)
    local.get $picture
    i32.load offset=8)

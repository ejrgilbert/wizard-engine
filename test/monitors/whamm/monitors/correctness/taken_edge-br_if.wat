;; Increment counter each time the br_if is taken
(module
  (import "wizeng" "puti" (func $puti (param i32)))
  (import "wizeng" "putc" (func $putc (param i32)))
  (global $first (mut i32) (i32.const 1))

  ;; target the `br_if $l`
  (func $pred (export "$pred") (param $fid i32) (param $pc i32) (result i32)
    (i32.and
      (i32.eq (local.get $fid) (i32.const 4))
      (i32.eq (local.get $pc)  (i32.const 29))
    )
  )

  (func $fid_pred (export "$fid_pred") (param $fid i32) (result i32)
    (i32.eq (local.get $fid) (i32.const 4))
  )

  ;; Only run the probe IF this branch was taken
  (func $probe0 (export "wasm:opcode:br_if / $pred(fid, pc) / (fv:$cnt, arg0) -> (fv:$cnt)") (param $cnt i32) (param $arg0 i32) (result i32)
    (if (i32.eqz (local.get $arg0))
        (then 
            local.get $cnt
            return
        )
    )
    (i32.add
        (local.get $cnt)
        (i32.const 1)
    )
  )
  ;; The same thing as above, but more optimal since we instrument the edge!
  (func $probe1 (export "wasm:opcode:br_if:taken / $pred(fid, pc) / (fv:$other) -> (fv:$other)") (param $other i32) (result i32)
    (i32.add
        (local.get $other)
        (i32.const 1)
    )
  )

  (func $func_exit (export "wasm:func:exit / $fid_pred(fid) / (fv:$cnt, fv:$other)") (param $cnt i32) (param $other i32)
    (if (i32.eqz (i32.eq (local.get $cnt) (local.get $other)))
        (then
            ;; these values should be equivalent!
            unreachable
        )
    )
    (if (global.get $first)
        (then
            (call $putc (i32.const 99))   ;; 'c'
            (call $putc (i32.const 58))   ;; ':'
            (call $puti (local.get $cnt)) ;; $cnt
            (call $putc (i32.const 10))   ;; '\n'

            (call $putc (i32.const 111))    ;; 'o'
            (call $putc (i32.const 58))     ;; ':'
            (call $puti (local.get $other)) ;; $other
            (call $putc (i32.const 10))     ;; '\n'
            (global.set $first (i32.const 0))
        )
    )
  )
)

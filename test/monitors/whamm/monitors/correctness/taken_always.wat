(module
  (import "wizeng" "puti" (func $puti (param i32)))
  (import "wizeng" "putc" (func $putc (param i32)))

  (func $in_br (export "$in_br") (param $fid i32) (result i32)
    (i32.eq (local.get $fid) (i32.const 4)))       ;; $test_br
  (func $in_bt (export "$in_bt") (param $fid i32) (result i32)
    (i32.eq (local.get $fid) (i32.const 6)))       ;; $test_br_table

  (global $nb (mut i32) (i32.const 0))
  (global $tb (mut i32) (i32.const 0))
  (global $nt (mut i32) (i32.const 0))
  (global $tt (mut i32) (i32.const 0))

  (func (export "wasm:opcode:br / $in_br(fid) /")
    (global.set $nb (i32.add (global.get $nb) (i32.const 1))))
  (func (export "wasm:opcode:br:taken / $in_br(fid) /")
    (global.set $tb (i32.add (global.get $tb) (i32.const 1))))

  (func (export "wasm:opcode:br_table / $in_bt(fid) /")
    (global.set $nt (i32.add (global.get $nt) (i32.const 1))))
  (func (export "wasm:opcode:br_table:taken / $in_bt(fid) /")
    (global.set $tt (i32.add (global.get $tt) (i32.const 1))))

  (func (export "wasm:exit")
    (call $putc (i32.const 98)) (call $putc (i32.const 58))  ;; 'b:' (br)
    (call $puti (global.get $nb)) (call $putc (i32.const 47)) ;; '/'
    (call $puti (global.get $tb)) (call $putc (i32.const 10))
    (call $putc (i32.const 116)) (call $putc (i32.const 58)) ;; 't:' (table)
    (call $puti (global.get $nt)) (call $putc (i32.const 47)) ;; '/'
    (call $puti (global.get $tt)) (call $putc (i32.const 10)))
)

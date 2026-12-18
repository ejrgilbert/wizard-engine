(module
  (import "wizeng" "puti" (func $puti (param i32)))
  (import "wizeng" "putc" (func $putc (param i32)))

  ;; target the specific loop backedge br_if
  (func $pred (export "$pred") (param $fid i32) (param $pc i32) (result i32)
    (i32.and (i32.eq (local.get $fid) (i32.const 4))
             (i32.eq (local.get $pc) (i32.const 29))))

  (global $first (mut i32) (i32.const 1))
  (global $seen_fid (mut i32) (i32.const -1))
  (global $seen_pc (mut i32) (i32.const -1))
  (global $count (mut i32) (i32.const 0))

  (func (export "wasm:opcode:br_if:taken / $pred(fid, pc) / (fid, pc)")
        (param $fid i32) (param $pc i32)
    (if (global.get $first)
      (then
        (global.set $seen_fid (local.get $fid))
        (global.set $seen_pc (local.get $pc))
        (global.set $first (i32.const 0))))
    (global.set $count (i32.add (global.get $count) (i32.const 1))))

  (func (export "wasm:exit")
    (call $putc (i32.const 102)) (call $putc (i32.const 58)) ;; 'f:'
    (call $puti (global.get $seen_fid)) (call $putc (i32.const 10))
    (call $putc (i32.const 112)) (call $putc (i32.const 58)) ;; 'p:'
    (call $puti (global.get $seen_pc)) (call $putc (i32.const 10))
    (call $putc (i32.const 99)) (call $putc (i32.const 58)) ;; 'c:'
    (call $puti (global.get $count)) (call $putc (i32.const 10)))
)

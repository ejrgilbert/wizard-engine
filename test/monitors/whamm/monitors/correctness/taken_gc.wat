(module
  (import "wizeng" "puti" (func $puti (param i32)))
  (import "wizeng" "putc" (func $putc (param i32)))

  (global $n_null  (mut i32) (i32.const 0)) ;; normal: arg0 is null
  (global $t_null  (mut i32) (i32.const 0)) ;; taken:  br_on_null edge
  (global $n_nn    (mut i32) (i32.const 0)) ;; normal: arg0 is non-null
  (global $t_nn    (mut i32) (i32.const 0)) ;; taken:  br_on_non_null edge
  (global $t_cast  (mut i32) (i32.const 0)) ;; taken:  br_on_cast edge
  (global $t_castf (mut i32) (i32.const 0)) ;; taken:  br_on_cast_fail edge

  (func (export "wasm:opcode:br_on_null (arg0)") (param $r funcref)
    (if (ref.is_null (local.get $r))
      (then (global.set $n_null (i32.add (global.get $n_null) (i32.const 1))))))
  (func (export "wasm:opcode:br_on_null:taken")
    (global.set $t_null (i32.add (global.get $t_null) (i32.const 1))))

  (func (export "wasm:opcode:br_on_non_null (arg0)") (param $r funcref)
    (if (i32.eqz (ref.is_null (local.get $r)))
      (then (global.set $n_nn (i32.add (global.get $n_nn) (i32.const 1))))))
  (func (export "wasm:opcode:br_on_non_null:taken")
    (global.set $t_nn (i32.add (global.get $t_nn) (i32.const 1))))

  (func (export "wasm:opcode:br_on_cast:taken")
    (global.set $t_cast (i32.add (global.get $t_cast) (i32.const 1))))
  (func (export "wasm:opcode:br_on_cast_fail:taken")
    (global.set $t_castf (i32.add (global.get $t_castf) (i32.const 1))))

  (func (export "wasm:exit")
    (call $putc (i32.const 110)) (call $putc (i32.const 58)) ;; 'n:' br_on_null
    (call $puti (global.get $n_null)) (call $putc (i32.const 47)) ;; '/'
    (call $puti (global.get $t_null)) (call $putc (i32.const 10))
    (call $putc (i32.const 109)) (call $putc (i32.const 58)) ;; 'm:' br_on_non_null
    (call $puti (global.get $n_nn)) (call $putc (i32.const 47)) ;; '/'
    (call $puti (global.get $t_nn)) (call $putc (i32.const 10))
    (call $putc (i32.const 99)) (call $putc (i32.const 58))  ;; 'c:' cast
    (call $puti (global.get $t_cast)) (call $putc (i32.const 10))
    (call $putc (i32.const 102)) (call $putc (i32.const 58)) ;; 'f:' cast_fail
    (call $puti (global.get $t_castf)) (call $putc (i32.const 10)))
)

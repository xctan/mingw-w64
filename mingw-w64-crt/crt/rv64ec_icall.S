/**
 * This file has no copyright assigned and is placed in the Public Domain.
 * This file is part of the mingw-w64 runtime package.
 * No warranty is given; refer to the file DISCLAIMER.PD within this package.
 */

#ifdef __rv64ec__

/*
 * Calls to this are synthesized by the linker when calling into import libraries
 * via __impchk_* thunks on RV64EC.
 * Inputs: t0 (x5) = target address, t1 (x6) = exit thunk address.
 */
	.text
	.balign 16
	.globl __icall_helper_rv64ec
	.def __icall_helper_rv64ec; .scl 2; .type 32; .endef
	.seh_proc __icall_helper_rv64ec
__icall_helper_rv64ec:
	addi	sp, sp, -16
	.seh_stackalloc 16
	sd	ra, 8(sp)
	.seh_save_reg ra, 8
	sd	fp, 0(sp)
	.seh_save_reg fp, 0
	mv	fp, sp
	.seh_set_fp
	.seh_endprologue
	lla	t2, __os_rv64x_check_icall
	ld	t2, 0(t2)
	beqz	t2, 1f
	jalr	ra, t2, 0
1:
	ld	fp, 0(sp)
	ld	ra, 8(sp)
	addi	sp, sp, 16
	mv	t2, t0
	jr	t2
	.seh_endproc

#endif

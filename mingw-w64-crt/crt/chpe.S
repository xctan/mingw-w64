/**
 * This file has no copyright assigned and is placed in the Public Domain.
 * This file is part of the mingw-w64 runtime package.
 * No warranty is given; refer to the file DISCLAIMER.PD within this package.
 */

#if defined(__arm64ec__) || defined(__rv64ec__)

#define EXPORT_SYM(x) .globl x; x:

#ifdef __rv64ec__
#define EC_OS_SYM(s) __os_rv64x_##s
#define EC_META_SYM(s) __rv64x_##s
#else
#define EC_OS_SYM(s) __os_arm64x_##s
#define EC_META_SYM(s) __arm64x_##s
#endif

/*
 * These symbols are updated at runtime by the dynamic linker to point to emulator
 * helper routines.
 */
	.section .00cfg, "dr"
	.balign 16
EXPORT_SYM(EC_OS_SYM(dispatch_call_no_redirect))
	.quad 0
EXPORT_SYM(EC_OS_SYM(dispatch_ret))
	.quad 0
EXPORT_SYM(EC_OS_SYM(check_icall))
EXPORT_SYM(EC_OS_SYM(dispatch_icall))
	.quad 0
EXPORT_SYM(EC_OS_SYM(check_call))
EXPORT_SYM(EC_OS_SYM(dispatch_call))
	.quad 0
EXPORT_SYM(EC_OS_SYM(check_icall_cfg))
EXPORT_SYM(EC_OS_SYM(check_dispatch_cfg))
	.quad 0
EXPORT_SYM(EC_OS_SYM(rdtsc))
EXPORT_SYM(EC_OS_SYM(get_x64_information))
	.quad 0
EXPORT_SYM(EC_OS_SYM(set_x64_information))
EXPORT_SYM(EC_OS_SYM(cpuidex))
	.quad 0
EXPORT_SYM(EC_OS_SYM(x64_jump))
EXPORT_SYM(EC_OS_SYM(dispatch_fptr))
	.quad 0
EXPORT_SYM(EC_OS_SYM(helper3))
	.quad 0
EXPORT_SYM(EC_OS_SYM(helper4))
	.quad 0
EXPORT_SYM(EC_OS_SYM(helper5))
	.quad 0
EXPORT_SYM(EC_OS_SYM(helper6))
	.quad 0
EXPORT_SYM(EC_OS_SYM(helper7))
	.quad 0
EXPORT_SYM(EC_OS_SYM(helper8))
	.quad 0

/*
 * This structure is read at runtime by the dynamic linker on EC targets to configure
 * metadata necessary for EC code to interface with x86_64 code.
 */
	.section	.rdata,"dr"
	.balign 16
EXPORT_SYM(__chpe_metadata)
	.long 1 /* Version */
	.rva  __hybrid_code_map /* CodeMap */
	.long __hybrid_code_map_count /* CodeMapCount */
	.rva  __x64_code_ranges_to_entry_points /* CodeRangesToEntryPoints */
	.rva  EC_META_SYM(redirection_metadata) /* RedirectionMetadata */
	.rva  EC_OS_SYM(dispatch_call_no_redirect)
	.rva  EC_OS_SYM(dispatch_ret)
	.rva  EC_OS_SYM(check_call)
	.rva  EC_OS_SYM(check_icall)
	.rva  EC_OS_SYM(check_icall_cfg)
	.rva  EC_META_SYM(native_entrypoint) /* AlternateEntryPoint */
	.rva  __hybrid_auxiliary_iat /* AuxiliaryIAT */
	.long __x64_code_ranges_to_entry_points_count /* CodeRangesToEntryPointsCount */
	.long EC_META_SYM(redirection_metadata_count) /* RedirectionMetadataCount */
	.rva  EC_OS_SYM(get_x64_information) /* GetX64InformationFunctionPointer */
	.rva  EC_OS_SYM(set_x64_information) /* SetX64InformationFunctionPointer */
	.rva  EC_META_SYM(extra_rfe_table) /* ExtraRFETable */
	.long EC_META_SYM(extra_rfe_table_size) /* ExtraRFETableSize */
	.rva  EC_OS_SYM(x64_jump) /* dispatch_fptr */
	.rva  __hybrid_auxiliary_iat_copy /* AuxiliaryIATCopy */
	.rva  __hybrid_auxiliary_delayload_iat
	.rva  __hybrid_auxiliary_delayload_iat_copy
	.long __hybrid_image_info_bitfield
	.rva  EC_OS_SYM(helper3)
	.rva  EC_OS_SYM(helper4)
	.rva  EC_OS_SYM(helper5)
	.rva  EC_OS_SYM(helper6)
	.rva  EC_OS_SYM(helper7)
	.rva  EC_OS_SYM(helper8)

#endif

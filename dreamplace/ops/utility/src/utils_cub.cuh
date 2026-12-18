/**
 * File              : utils_cub.cuh
 * Author            : Yibo Lin <yibolin@pku.edu.cn>
 * Date              : 06.25.2021
 * Last Modified Date: 06.25.2021
 * Last Modified By  : Yibo Lin <yibolin@pku.edu.cn>
 */

#ifndef _DREAMPLACE_UTILITY_UTILS_CUB_CUH
#define _DREAMPLACE_UTILITY_UTILS_CUB_CUH

#include "utility/src/namespace.h"

// include cub in a safe manner: inside DREAMPLACE_NAMESPACE, so its kernels cannot collide with
// another copy of cub in the process (torch carries one).
#if __has_include("cub/version.cuh")  // CUB 1.8 (thirdparty/cub) predates it
#include "cub/version.cuh"
#endif
#if defined(CUB_VERSION) && CUB_VERSION >= 101300
// CUB 1.13+ wraps itself and keeps its internal references (cuda::, thrust::) qualified; the old
// prefix/postfix macros below break it (CUB 2.x resolves `cuda::` inside the wrapper).
#define CUB_WRAPPED_NAMESPACE DREAMPLACE_NAMESPACE
#include "cub/cub.cuh"
#undef CUB_WRAPPED_NAMESPACE
#else
#define CUB_NS_PREFIX namespace DREAMPLACE_NAMESPACE {
#define CUB_NS_POSTFIX }
#define CUB_NS_QUALIFIER DREAMPLACE_NAMESPACE::cub
#include "cub/cub.cuh"
#undef CUB_NS_QUALIFIER
#undef CUB_NS_POSTFIX
#undef CUB_NS_PREFIX
#endif

#endif

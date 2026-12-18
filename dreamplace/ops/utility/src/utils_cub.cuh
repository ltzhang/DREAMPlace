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

// include cub in a safe manner: inside DREAMPLACE_NAMESPACE where that works, so its kernels cannot
// collide with another copy of cub in the process.
#if __has_include("cub/version.cuh")  // CUB 1.8 (thirdparty/cub) predates it
#include "cub/version.cuh"
#endif
#if defined(CUB_VERSION) && CUB_VERSION >= 200000 && CUB_VERSION < 300000
// CUB 2.x (CUDA 12) declares cuda:: helpers inside any wrapper namespace and then resolves its own
// cuda:: references to them, so it cannot be wrapped. Include it as ::cub and alias it; torch keeps
// its copy in its own wrapper (at_cuda_detail), so the two do not meet.
#include "cub/cub.cuh"
namespace DREAMPLACE_NAMESPACE {
namespace cub = ::cub;
}
#elif defined(CUB_VERSION) && CUB_VERSION >= 101300
// CUB 1.13+ (and CCCL 3, CUDA 13) wraps itself and keeps its internal names qualified.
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

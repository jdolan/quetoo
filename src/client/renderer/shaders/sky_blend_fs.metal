#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _119
{
    float4 _m0;
    float4 _m1;
    int4 _m2;
};

struct main0_out
{
    float4 m_211 [[color(0)]];
};

fragment main0_out main0(constant _119& _121 [[buffer(0)]], texturecube<float> _156 [[texture(0)]], texturecube<float> _177 [[texture(1)]], texturecube<float> _197 [[texture(2)]], sampler _156Smplr [[sampler(0)]], sampler _177Smplr [[sampler(1)]], sampler _197Smplr [[sampler(2)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    float2 _132 = ((gl_FragCoord.xy / float2(float(_121._m2.y))) * 2.0) - float2(1.0);
    float3 _397;
    switch (_121._m2.x)
    {
        case 0:
        {
            _397 = float3(1.0, -_132.y, -_132.x);
            break;
        }
        case 1:
        {
            _397 = float3(-1.0, -_132.y, _132.x);
            break;
        }
        case 2:
        {
            _397 = float3(_132.x, 1.0, _132.y);
            break;
        }
        case 3:
        {
            _397 = float3(_132.x, -1.0, -_132.y);
            break;
        }
        case 4:
        {
            _397 = float3(_132.x, -_132.y, 1.0);
            break;
        }
        default:
        {
            _397 = float3(-_132.x, -_132.y, -1.0);
            break;
        }
    }
    float3 _398;
    if (_121._m0.x > 0.0)
    {
        float _286 = cos(_121._m1.x);
        float _288 = sin(_121._m1.x);
        _398 = _156.sample(_156Smplr, float3(fma(_286, _397.x, -(_288 * _397.y)), fma(_288, _397.x, _286 * _397.y), _397.z), level(0.0)).xyz * _121._m0.x;
    }
    else
    {
        _398 = float3(0.0);
    }
    float3 _399;
    if (_121._m0.y > 0.0)
    {
        float _315 = cos(_121._m1.y);
        float _317 = sin(_121._m1.y);
        _399 = _398 + (_177.sample(_177Smplr, float3(fma(_315, _397.x, -(_317 * _397.y)), fma(_317, _397.x, _315 * _397.y), _397.z), level(0.0)).xyz * _121._m0.y);
    }
    else
    {
        _399 = _398;
    }
    float3 _400;
    if (_121._m0.z > 0.0)
    {
        float _344 = cos(_121._m1.z);
        float _346 = sin(_121._m1.z);
        _400 = _399 + (_197.sample(_197Smplr, float3(fma(_344, _397.x, -(_346 * _397.y)), fma(_346, _397.x, _344 * _397.y), _397.z), level(0.0)).xyz * _121._m0.z);
    }
    else
    {
        _400 = _399;
    }
    out.m_211 = float4(_400, 1.0);
    return out;
}


#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _47
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _54
{
    float4 _m0;
    float4 _m1;
    float4 _m2[2];
    int _m3;
    int _m4;
    float _m5;
    float _m6;
    float4x4 _m7[8];
};

struct _56
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _47 _m5;
    float4 _m6;
    float4 _m7;
    float4 _m8;
    float2 _m9;
    int _m10;
    int _m11;
    packed_float3 _m12;
    float _m13;
    float _m14;
    float _m15;
    float _m16;
    float _m17;
    int _m18;
    int _m19;
    float _m20;
    float _m21;
    int _m22;
    int _m23;
    int _m24;
    int _m25;
    int _m26;
    int _m27;
    float2 _m28;
    _54 _m29[2];
    float4 _m30;
    float4 _m31;
    float4 _m32;
    float4 _m33;
    float _m34;
    float _m35;
    float _m36;
    float _m37;
    float4 _m38;
    float4 _m39;
    float4 _m40;
    float4 _m41;
    float4x4 _m42;
    float4 _m43;
};

struct _332
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
    float4 _m4;
    float4 _m5;
    uint4 _m6;
};

struct _334
{
    _332 _m0[1];
};

struct _386
{
    float4x4 _m0;
};

struct main0_out
{
    float3 m_385 [[user(locn0)]];
    float3 m_397 [[user(locn1)]];
    float2 m_439 [[user(locn2)]];
    float4 m_449 [[user(locn3)]];
    float m_479 [[user(locn4)]];
    float m_493 [[user(locn5)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_378 [[attribute(0)]];
    uint m_338 [[attribute(1)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _56& _58 [[buffer(0)]], constant _386& _388 [[buffer(1)]], const device _334& _336 [[buffer(2)]])
{
    main0_out out = {};
    uint _341 = in.m_338 & 16777215u;
    float4 _383 = float4(in.m_378, 1.0);
    out.m_385 = float3((_388._m0 * _383).xyz);
    out.m_397 = fast::normalize(float3((_388._m0 * float4(_336._m0[_341]._m1.xyz, 0.0)).xyz));
    float3 _418 = in.m_378 - _336._m0[_341]._m0.xyz;
    out.m_439 = mix(_336._m0[_341]._m4.xy, _336._m0[_341]._m4.zw, ((float2(dot(_418, _336._m0[_341]._m2.xyz), dot(_418, _336._m0[_341]._m3.xyz)) / float2(_336._m0[_341]._m0.w)) * 0.5) + float2(0.5));
    out.m_449 = _336._m0[_341]._m5;
    out.m_449.w *= (1.0 - fast::clamp(float(uint(_58._m11) - _336._m0[_341]._m6.x) / float(_336._m0[_341]._m6.y), 0.0, 1.0));
    float4x4 _472 = _58._m1 * _58._m2;
    float4x4 _475 = _472 * _388._m0;
    float4 _477 = _475 * _383;
    out.gl_Position = _477;
    float3 _608 = -(transpose(float3x3(_58._m2[0].xyz, _58._m2[1].xyz, _58._m2[2].xyz)) * _58._m2[3].xyz);
    float _560 = _608.z;
    float _564 = fast::min(_560, out.m_385.z);
    float _568 = fast::max(_560, out.m_385.z);
    float _571 = _568 - _564;
    float _839;
    if (_571 > 1.0)
    {
        _839 = ((fast::min(_568, _58._m35) - fast::min(_564, _58._m35)) + (_58._m37 * (exp((-fast::max(fast::max(_564, _58._m35) - _58._m35, 0.0)) / _58._m37) - exp((-fast::max(fast::max(_568, _58._m35) - _58._m35, 0.0)) / _58._m37)))) / _571;
    }
    else
    {
        _839 = exp((-fast::max((0.5 * (_564 + _568)) - _58._m35, 0.0)) / _58._m37);
    }
    out.m_479 = (_58._m6.w * _58._m34) * smoothstep(_58._m7.x, fast::max(_58._m7.y, _58._m7.x + 1.0), length(((_58._m2 * _388._m0) * _383).xyz) * mix(_839, 1.0, _58._m36));
    float _844;
    do
    {
        if (_58._m6.w <= 0.0)
        {
            _844 = 0.0;
            break;
        }
        float _840;
        do
        {
            if (_58._m28.y <= 0.0)
            {
                _840 = 0.0;
                break;
            }
            _840 = smoothstep(_58._m28.x, fast::max(_58._m28.y, _58._m28.x + 1.0), distance(_608, out.m_385));
            break;
        } while(false);
        float _843;
        do
        {
            if (_58._m7.w <= 0.0)
            {
                _843 = 0.0;
                break;
            }
            float _842;
            _842 = 0.0;
            for (int _841 = 0; _841 < 16; )
            {
                float2 _775 = mix(_608.xy, out.m_385.xy, float2((float(_841) + 0.5) * 0.0625));
                float2 _786 = fast::min(_775 - _58._m8.xy, _58._m8.zw - _775);
                _842 += (1.0 - smoothstep(0.0, _58._m7.w, fast::min(_786.x, _786.y)));
                _841++;
                continue;
            }
            _843 = 1.0 - exp(-(((_842 * 0.375) * distance(_608.xy, out.m_385.xy)) / _58._m7.w));
            break;
        } while(false);
        _844 = _58._m6.w * fast::max(_840, _843);
        break;
    } while(false);
    out.m_493 = _844;
    if ((in.m_338 >> uint(24)) != _336._m0[_341]._m6.z)
    {
        out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
    }
    return out;
}


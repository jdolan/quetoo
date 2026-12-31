#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _19
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _27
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

struct _29
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _19 _m5;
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
    _27 _m29[2];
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

struct main0_out
{
    float4 m_159 [[color(0)]];
};

struct main0_in
{
    float2 m_94 [[user(locn0)]];
    float2 m_100 [[user(locn1)]];
    float4 m_109 [[user(locn2)]];
    float m_104 [[user(locn3)]];
    float m_112 [[user(locn4)]];
    float3 m_121 [[user(locn5)]];
    float m_166 [[user(locn6)]];
    float m_137 [[user(locn7)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _29& _31 [[buffer(0)]], texture2d<float> _91 [[texture(0)]], texture2d<float> _98 [[texture(1)]], texture2d<float> _59 [[texture(2)]], sampler _91Smplr [[sampler(0)]], sampler _98Smplr [[sampler(1)]], sampler _59Smplr [[sampler(2)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    float4 _96 = _91.sample(_91Smplr, in.m_94);
    float4 _102 = _98.sample(_98Smplr, in.m_100);
    float3 _107 = mix(_96.xyz, _102.xyz, float3(in.m_104));
    float3 _241;
    if (in.m_112 > 0.0)
    {
        _241 = mix(in.m_109.xyz, in.m_109.xyz * in.m_121, float3(in.m_112));
    }
    else
    {
        _241 = in.m_109.xyz;
    }
    bool _133 = _31._m10 == 3;
    bool _141;
    if (!_133)
    {
        _141 = in.m_137 > 0.5;
    }
    else
    {
        _141 = _133;
    }
    float _238;
    if (_141)
    {
        _238 = 1.0;
    }
    else
    {
        float _204 = _31._m9.x * _31._m9.y;
        float _210 = _31._m9.y - _31._m9.x;
        _238 = smoothstep(0.0, 9.3999996185302734375, (_204 / ((_59.sample(_59Smplr, (gl_FragCoord.xy / float2(_31._m0.zw))).x * _210) + _31._m9.x)) - (_204 / ((gl_FragCoord.z * _210) + _31._m9.x)));
    }
    out.m_159 = float4(mix(float3(1.0), fast::min(_241, float3(1.0)), float3((fast::max(_107.x, fast::max(_107.y, _107.z)) * _238) * (1.0 - in.m_166))), 1.0);
    return out;
}


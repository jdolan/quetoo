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
    float2 m_93 [[user(locn0)]];
    float2 m_98 [[user(locn1)]];
    float4 m_106 [[user(locn2)]];
    float m_101 [[user(locn3)]];
    float m_144 [[user(locn4)]];
    float3 m_152 [[user(locn5)]];
    float m_111 [[user(locn6)]];
    float m_125 [[user(locn7)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _29& _31 [[buffer(0)]], texture2d<float> _90 [[texture(0)]], texture2d<float> _96 [[texture(1)]], texture2d<float> _59 [[texture(2)]], sampler _90Smplr [[sampler(0)]], sampler _96Smplr [[sampler(1)]], sampler _59Smplr [[sampler(2)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    float4 _95 = _90.sample(_90Smplr, in.m_93);
    float4 _100 = _96.sample(_96Smplr, in.m_98);
    float4 _104 = mix(_95, _100, float4(in.m_101));
    bool _121 = _31._m10 == 3;
    bool _129;
    if (!_121)
    {
        _129 = in.m_125 > 0.5;
    }
    else
    {
        _129 = _121;
    }
    float _231;
    if (_129)
    {
        _231 = 1.0;
    }
    else
    {
        float _199 = _31._m9.x * _31._m9.y;
        float _205 = _31._m9.y - _31._m9.x;
        _231 = smoothstep(0.0, 9.3999996185302734375, (_199 / ((_59.sample(_59Smplr, (gl_FragCoord.xy / float2(_31._m0.zw))).x * _205) + _31._m9.x)) - (_199 / ((gl_FragCoord.z * _205) + _31._m9.x)));
    }
    float _136 = (in.m_106.w * (1.0 - in.m_111)) * _231;
    float3 _143 = in.m_106.xyz * _104.xyz;
    float3 _232;
    if (in.m_144 > 0.0)
    {
        _232 = mix(_143, _143 * in.m_152, float3(in.m_144));
    }
    else
    {
        _232 = _143;
    }
    out.m_159 = float4(_232 * _136, _104.w * _136);
    return out;
}


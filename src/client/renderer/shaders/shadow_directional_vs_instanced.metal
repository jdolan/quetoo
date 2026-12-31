#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct _51
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _56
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

struct _58
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _51 _m5;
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
    _56 _m29[2];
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
};

struct _585
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _587
{
    float4x4 _m0;
    float4x4 _m1;
    float _m2;
    float _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
    _585 _m7[4];
};

struct main0_out
{
    float m_584 [[user(locn1)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_618 [[attribute(0)]];
    float3 m_620 [[attribute(1)]];
    float4 m_216 [[attribute(9)]];
    float4 m_215 [[attribute(10)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _58& _60 [[buffer(0)]], constant _587& _589 [[buffer(1)]])
{
    main0_out out = {};
    do
    {
        float _1297;
        do
        {
            if (_589._m4.x <= 0.0)
            {
                _1297 = 0.0;
                break;
            }
            _1297 = fast::clamp((distance(in.m_216.xyz, -(transpose(float3x3(_60._m2[0].xyz, _60._m2[1].xyz, _60._m2[2].xyz)) * _60._m2[3].xyz)) - (_589._m4.x - _589._m4.y)) / _589._m4.y, 0.0, 1.0);
            break;
        } while(false);
        out.m_584 = _1297;
        if (out.m_584 >= 1.0)
        {
            out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
            break;
        }
        float3 _787 = in.m_215.xyz * 0.01745329238474369049072265625;
        float _789 = _787.x;
        float _790 = sin(_789);
        float _793 = cos(_789);
        float _795 = _787.y;
        float _796 = sin(_795);
        float _799 = cos(_795);
        float _801 = _787.z;
        float _802 = sin(_801);
        float _805 = cos(_801);
        float _823 = _802 * _790;
        float _851 = _805 * _790;
        float4 _631 = (float4x4(float4((_793 * _799) * in.m_216.w, (_793 * _796) * in.m_216.w, (-_790) * in.m_216.w, 0.0), float4(fma(_823, _799, -(_805 * _796)) * in.m_216.w, fma(_823, _796, _805 * _799) * in.m_216.w, (_802 * _793) * in.m_216.w, 0.0), float4(fma(_851, _799, _802 * _796) * in.m_216.w, fma(_851, _796, -(_802 * _799)) * in.m_216.w, (_805 * _793) * in.m_216.w, 0.0), float4(in.m_216.xyz, 1.0)) * _589._m0) * float4(mix(in.m_618, in.m_620, float3(_589._m2)), 1.0);
        float3 _637 = _631.xyz;
        float3 _1302;
        do
        {
            float _927 = _631.z - in.m_216.z;
            if ((_589._m6.w <= 0.0) || (_927 <= 0.0))
            {
                _1302 = float3(0.0);
                break;
            }
            float _944 = dot(in.m_216.xy, _589._m5.xy) - _589._m6.y;
            float _947 = _944 * _589._m6.x;
            float _958 = dot(in.m_216.xy, float2(-_589._m5.y, _589._m5.x)) * _589._m6.x;
            float _993 = float(_60._m11);
            float2 _1299;
            _1299 = float2(0.0);
            float2 _1320;
            for (int _1298 = 0; _1298 < 4; _1299 = _1320, _1298++)
            {
                if (_589._m7[_1298]._m0.w <= 0.0)
                {
                    break;
                }
                float3 _1109 = _589._m7[_1298]._m1.xyz - _589._m7[_1298]._m0.xyz;
                float _1122 = fast::clamp(dot(_637 - _589._m7[_1298]._m0.xyz, _1109) / fast::max(dot(_1109, _1109), 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                float3 _1131 = _637 - (_589._m7[_1298]._m0.xyz + (_1109 * _1122));
                float _1137 = mix(_589._m7[_1298]._m0.w, _589._m7[_1298]._m1.w, _1122);
                float _1144 = dot(_1131, _1131) / (_1137 * _1137);
                float _1147 = exp(-_1144);
                float _1152 = fast::max(fma(-sqrt(_1144), 0.3333333432674407958984375, 1.0), 0.0);
                float2 _1188 = ((((_589._m7[_1298]._m2.xyz * mix(_589._m7[_1298]._m3.x, _589._m7[_1298]._m3.y, _1122)) * _1147) * _1152) - (cross(_589._m7[_1298]._m2.xyz, _1131) * ((((_589._m7[_1298]._m2.w * (1.0 - _1147)) / fast::max(_1144, 9.9999997473787516355514526367188e-05)) * _1152) * _1152))).xy;
                _1320 = select(_1299, _1188, bool2(dot(_1188, _1188) > dot(_1299, _1299)));
            }
            float2 _1032 = ((_589._m5.xy * fast::max(fma(_589._m5.w, ((sin(fma(_944, _589._m6.x, 0.300000011920928955078125 * _958) + _589._m6.z) + sin(fma(0.589999973773956298828125, _589._m6.z, fma(0.430000007152557373046875, _947, _958 * (-0.699999988079071044921875))) + 1.0)) + sin(fma(-1.60000002384185791015625, _589._m6.z, fma(1.89999997615814208984375, _947, 0.20000000298023223876953125 * _958)) + 2.0)) * 0.3333333432674407958984375, _589._m5.z), 0.0)) * fma(0.300000011920928955078125, sin(fma(_993 * 0.001000000047497451305389404296875, _589._m4.w, dot(in.m_216.xy, float2(0.709999978542327880859375, 1.12999999523162841796875)))), 1.0)) + (_1299 * fma(0.4000000059604644775390625, sin(fma(_993 * 0.0040000001899898052215576171875, _589._m4.w, dot(in.m_216.xy, float2(2.2999999523162841796875, 1.7000000476837158203125)))), 1.0));
            float _1034 = length(_1032);
            if (_1034 <= 0.0)
            {
                _1302 = float3(0.0);
                break;
            }
            float _1040 = 0.699999988079071044921875 * _927;
            float _1058 = _1040 * (1.0 - exp((((((-_589._m6.w) * _1034) * _927) * _927) / in.m_216.w) / _1040));
            float2 _1064 = (_1032 / float2(_1034)) * _1058;
            _1302 = float3(_1064, (((-0.5) * _1058) * _1058) / _927);
            break;
        } while(false);
        float3 _694 = _637 + _1302;
        float4 _1292 = _631;
        _1292.x = _694.x;
        _1292.y = _694.y;
        _1292.z = _694.z;
        float4 _704 = _589._m1 * _1292;
        out.gl_Position = _704;
        break;
    } while(false);
    return out;
}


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

struct _590
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _592
{
    float4x4 _m0;
    float4x4 _m1;
    float _m2;
    float _m3;
    float4 _m4;
    float4 _m5;
    float4 _m6;
    _590 _m7[4];
};

struct main0_out
{
    float2 m_584 [[user(locn0)]];
    float m_589 [[user(locn1)]];
    float4 gl_Position [[position, invariant]];
};

struct main0_in
{
    float3 m_623 [[attribute(0)]];
    float3 m_625 [[attribute(1)]];
    float2 m_586 [[attribute(2)]];
    float4 m_216 [[attribute(9)]];
    float4 m_215 [[attribute(10)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant _58& _60 [[buffer(0)]], constant _592& _594 [[buffer(1)]])
{
    main0_out out = {};
    do
    {
        out.m_584 = in.m_586;
        float _1302;
        do
        {
            if (_594._m4.x <= 0.0)
            {
                _1302 = 0.0;
                break;
            }
            _1302 = fast::clamp((distance(in.m_216.xyz, -(transpose(float3x3(_60._m2[0].xyz, _60._m2[1].xyz, _60._m2[2].xyz)) * _60._m2[3].xyz)) - (_594._m4.x - _594._m4.y)) / _594._m4.y, 0.0, 1.0);
            break;
        } while(false);
        out.m_589 = _1302;
        if (out.m_589 >= 1.0)
        {
            out.gl_Position = float4(2.0, 2.0, 2.0, 1.0);
            break;
        }
        float3 _792 = in.m_215.xyz * 0.01745329238474369049072265625;
        float _794 = _792.x;
        float _795 = sin(_794);
        float _798 = cos(_794);
        float _800 = _792.y;
        float _801 = sin(_800);
        float _804 = cos(_800);
        float _806 = _792.z;
        float _807 = sin(_806);
        float _810 = cos(_806);
        float _828 = _807 * _795;
        float _856 = _810 * _795;
        float4 _636 = (float4x4(float4((_798 * _804) * in.m_216.w, (_798 * _801) * in.m_216.w, (-_795) * in.m_216.w, 0.0), float4(fma(_828, _804, -(_810 * _801)) * in.m_216.w, fma(_828, _801, _810 * _804) * in.m_216.w, (_807 * _798) * in.m_216.w, 0.0), float4(fma(_856, _804, _807 * _801) * in.m_216.w, fma(_856, _801, -(_807 * _804)) * in.m_216.w, (_810 * _798) * in.m_216.w, 0.0), float4(in.m_216.xyz, 1.0)) * _594._m0) * float4(mix(in.m_623, in.m_625, float3(_594._m2)), 1.0);
        float3 _642 = _636.xyz;
        float3 _1307;
        do
        {
            float _932 = _636.z - in.m_216.z;
            if ((_594._m6.w <= 0.0) || (_932 <= 0.0))
            {
                _1307 = float3(0.0);
                break;
            }
            float _949 = dot(in.m_216.xy, _594._m5.xy) - _594._m6.y;
            float _952 = _949 * _594._m6.x;
            float _963 = dot(in.m_216.xy, float2(-_594._m5.y, _594._m5.x)) * _594._m6.x;
            float _998 = float(_60._m11);
            float2 _1304;
            _1304 = float2(0.0);
            float2 _1325;
            for (int _1303 = 0; _1303 < 4; _1304 = _1325, _1303++)
            {
                if (_594._m7[_1303]._m0.w <= 0.0)
                {
                    break;
                }
                float3 _1114 = _594._m7[_1303]._m1.xyz - _594._m7[_1303]._m0.xyz;
                float _1127 = fast::clamp(dot(_642 - _594._m7[_1303]._m0.xyz, _1114) / fast::max(dot(_1114, _1114), 9.9999997473787516355514526367188e-05), 0.0, 1.0);
                float3 _1136 = _642 - (_594._m7[_1303]._m0.xyz + (_1114 * _1127));
                float _1142 = mix(_594._m7[_1303]._m0.w, _594._m7[_1303]._m1.w, _1127);
                float _1149 = dot(_1136, _1136) / (_1142 * _1142);
                float _1152 = exp(-_1149);
                float _1157 = fast::max(fma(-sqrt(_1149), 0.3333333432674407958984375, 1.0), 0.0);
                float2 _1193 = ((((_594._m7[_1303]._m2.xyz * mix(_594._m7[_1303]._m3.x, _594._m7[_1303]._m3.y, _1127)) * _1152) * _1157) - (cross(_594._m7[_1303]._m2.xyz, _1136) * ((((_594._m7[_1303]._m2.w * (1.0 - _1152)) / fast::max(_1149, 9.9999997473787516355514526367188e-05)) * _1157) * _1157))).xy;
                _1325 = select(_1304, _1193, bool2(dot(_1193, _1193) > dot(_1304, _1304)));
            }
            float2 _1037 = ((_594._m5.xy * fast::max(fma(_594._m5.w, ((sin(fma(_949, _594._m6.x, 0.300000011920928955078125 * _963) + _594._m6.z) + sin(fma(0.589999973773956298828125, _594._m6.z, fma(0.430000007152557373046875, _952, _963 * (-0.699999988079071044921875))) + 1.0)) + sin(fma(-1.60000002384185791015625, _594._m6.z, fma(1.89999997615814208984375, _952, 0.20000000298023223876953125 * _963)) + 2.0)) * 0.3333333432674407958984375, _594._m5.z), 0.0)) * fma(0.300000011920928955078125, sin(fma(_998 * 0.001000000047497451305389404296875, _594._m4.w, dot(in.m_216.xy, float2(0.709999978542327880859375, 1.12999999523162841796875)))), 1.0)) + (_1304 * fma(0.4000000059604644775390625, sin(fma(_998 * 0.0040000001899898052215576171875, _594._m4.w, dot(in.m_216.xy, float2(2.2999999523162841796875, 1.7000000476837158203125)))), 1.0));
            float _1039 = length(_1037);
            if (_1039 <= 0.0)
            {
                _1307 = float3(0.0);
                break;
            }
            float _1045 = 0.699999988079071044921875 * _932;
            float _1063 = _1045 * (1.0 - exp((((((-_594._m6.w) * _1039) * _932) * _932) / in.m_216.w) / _1045));
            float2 _1069 = (_1037 / float2(_1039)) * _1063;
            _1307 = float3(_1069, (((-0.5) * _1063) * _1063) / _932);
            break;
        } while(false);
        float3 _699 = _642 + _1307;
        float4 _1297 = _636;
        _1297.x = _699.x;
        _1297.y = _699.y;
        _1297.z = _699.z;
        float4 _709 = _594._m1 * _1297;
        out.gl_Position = _709;
        break;
    } while(false);
    return out;
}


#pragma clang diagnostic ignored "-Wmissing-prototypes"
#pragma clang diagnostic ignored "-Wmissing-braces"

#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

template<typename T, size_t Num>
struct spvUnsafeArray
{
    T elements[Num ? Num : 1];
    
    thread T& operator [] (size_t pos) thread
    {
        return elements[pos];
    }
    constexpr const thread T& operator [] (size_t pos) const thread
    {
        return elements[pos];
    }
    
    device T& operator [] (size_t pos) device
    {
        return elements[pos];
    }
    constexpr const device T& operator [] (size_t pos) const device
    {
        return elements[pos];
    }
    
    constexpr const constant T& operator [] (size_t pos) const constant
    {
        return elements[pos];
    }
    
    threadgroup T& operator [] (size_t pos) threadgroup
    {
        return elements[pos];
    }
    constexpr const threadgroup T& operator [] (size_t pos) const threadgroup
    {
        return elements[pos];
    }
};

// Implementation of signed integer mod accurate to SPIR-V specification
template<typename Tx, typename Ty>
inline Tx spvSMod(Tx x, Ty y)
{
    Tx remainder = x - y * (x / y);
    return select(Tx(remainder + y), remainder, remainder == 0 || (x >= 0) == (y >= 0));
}

struct _273
{
    float3 _m0;
    float3 _m1;
    float3 _m2;
    float3 _m3;
    float3 _m4;
    float3 _m5;
    float2 _m6;
    float3 _m7;
    float4 _m8;
    float3 _m9;
    float3 _m10;
    float _m11;
};

struct _345
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _350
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

struct _352
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _345 _m5;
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
    _350 _m29[2];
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

struct _1053
{
    float4 _m0;
    float2 _m1;
    float2 _m2;
    float2 _m3;
    float2 _m4;
    float2 _m5;
    float2 _m6;
    int _m7;
    float _m8;
    float _m9;
    float _m10;
    float _m11;
    float _m12;
    float _m13;
    int _m14;
    float _m15;
    float _m16;
    float _m17;
    float _m18;
    float _m19;
    float _m20;
    float _m21;
    float _m22;
    float _m23;
    float _m24;
    float _m25;
    float _m26;
    float _m27;
    float _m28;
    float _m29;
    float _m30;
    int _m31;
    float4 _m32[2];
};

struct _1403
{
    int _m0[1];
};

struct _1420
{
    int _m0[1];
};

struct _3047
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3049
{
    int _m0;
    _3047 _m1[1];
};

struct _3079
{
    int _m0;
    _3047 _m1[1];
};

struct _3086
{
    float4x4 _m0;
    uint4 _m1[4];
    int _m2;
    int _m3;
};

constant float _18025 = {};
constant float3 _18029 = {};
constant float4 _18039 = {};
constant float4 _20504 = {};

constant spvUnsafeArray<float2, 16> _2496 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3903 [[color(0)]];
    float m_3891 [[color(1)]];
};

struct main0_in
{
    float3 m_3969_m0 [[user(locn0)]];
    float3 m_3969_m1 [[user(locn1)]];
    float3 m_3969_m2 [[user(locn2)]];
    float3 m_3969_m3 [[user(locn3)]];
    float3 m_3969_m4 [[user(locn4)]];
    float3 m_3969_m5 [[user(locn5)]];
    float2 m_3969_m6 [[user(locn6)]];
    float3 m_3969_m7 [[user(locn7)]];
    float4 m_3969_m8 [[user(locn8)]];
    float3 m_3969_m9 [[user(locn9)]];
    float3 m_3969_m10 [[user(locn10)]];
    float m_3969_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _352& _354 [[buffer(0)]], constant _3086& _3088 [[buffer(1)]], constant _1053& _1055 [[buffer(2)]], const device _3049& _3051 [[buffer(3)]], const device _3079& _3081 [[buffer(4)]], const device _1403& _1405 [[buffer(5)]], const device _1420& _1422 [[buffer(6)]], texture2d_array<float> _1031 [[texture(0)]], depth2d<float> _2229 [[texture(1)]], depth2d<float> _2240 [[texture(2)]], depth2d<float> _2251 [[texture(3)]], depth2d<float> _2262 [[texture(4)]], depth2d<float> _2273 [[texture(5)]], depth2d<float> _2280 [[texture(6)]], texture3d<float> _1479 [[texture(7)]], texture3d<float> _1494 [[texture(8)]], texturecube<float> _926 [[texture(9)]], texture2d<float> _1210 [[texture(10)]], texture2d<float> _1214 [[texture(11)]], texture2d<float> _4265 [[texture(12)]], texture2d_array<float> _3950 [[texture(13)]], depth2d_array<float> _1787 [[texture(14)]], texture2d<float> _1671 [[texture(15)]], sampler _1031Smplr [[sampler(0)]], sampler _2229Smplr [[sampler(1)]], sampler _2240Smplr [[sampler(2)]], sampler _2251Smplr [[sampler(3)]], sampler _2262Smplr [[sampler(4)]], sampler _2273Smplr [[sampler(5)]], sampler _2280Smplr [[sampler(6)]], sampler _1479Smplr [[sampler(7)]], sampler _1494Smplr [[sampler(8)]], sampler _926Smplr [[sampler(9)]], sampler _1210Smplr [[sampler(10)]], sampler _1214Smplr [[sampler(11)]], sampler _4265Smplr [[sampler(12)]], sampler _3950Smplr [[sampler(13)]], sampler _1787Smplr [[sampler(14)]], sampler _1671Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _273 _3969 = {};
    _3969._m0 = in.m_3969_m0;
    _3969._m1 = in.m_3969_m1;
    _3969._m2 = in.m_3969_m2;
    _3969._m3 = in.m_3969_m3;
    _3969._m4 = in.m_3969_m4;
    _3969._m5 = in.m_3969_m5;
    _3969._m6 = in.m_3969_m6;
    _3969._m7 = in.m_3969_m7;
    _3969._m8 = in.m_3969_m8;
    _3969._m9 = in.m_3969_m9;
    _3969._m10 = in.m_3969_m10;
    _3969._m11 = in.m_3969_m11;
    do
    {
        out.m_3891 = gl_FragCoord.z;
        if (_354._m25 != 0)
        {
            out.m_3903 = float4(1.0);
            break;
        }
        bool _3908 = _1055._m14 == 0;
        bool _3916;
        if (_3908)
        {
            _3916 = (_1055._m7 & 24576) != 0;
        }
        else
        {
            _3916 = _3908;
        }
        bool _3923;
        if (_3916)
        {
            _3923 = (_1055._m7 & 112) == 0;
        }
        else
        {
            _3923 = _3916;
        }
        bool _3929;
        if (_3923)
        {
            _3929 = _3088._m2 >= 0;
        }
        else
        {
            _3929 = _3923;
        }
        if (_3929)
        {
            float2 _3940 = gl_FragCoord.xy / float2(_354._m0.zw);
            float2 _20030;
            if (_3088._m3 != 0)
            {
                float2 _17390 = _3940;
                _17390.x = 1.0 - _3940.x;
                _20030 = _17390;
            }
            else
            {
                _20030 = _3940;
            }
            float3 _3958 = float3(_20030, float(_3088._m2));
            out.m_3903 = float4(_3950.sample(_3950Smplr, _3958.xy, uint(rint(_3958.z))).xyz, 1.0);
            break;
        }
        float _4640;
        float3 _3974 = fast::normalize(-_3969._m2);
        float _3979 = length(_3969._m2);
        float2 _3986;
        _3986.x = _1031.calculate_clamped_lod(_1031Smplr, _3969._m6);
        _3986.y = _1031.calculate_unclamped_lod(_1031Smplr, _3969._m6);
        float2 _18077;
        do
        {
            _4640 = _1055._m12;
            if (_4640 == 0.0)
            {
                _18077 = _3969._m6;
                break;
            }
            float _4839 = 1.0 - fast::clamp((_3979 - _354._m17) * 0.001953125, 0.0, 1.0);
            if (_4839 <= 0.0)
            {
                _18077 = _3969._m6;
                break;
            }
            float3 _4672 = fast::normalize(_3974 * float3x3(_3969._m4, _3969._m5, _3969._m3));
            float2 _4685 = ((_4672.xy / float2(fast::max(_4672.z, 0.100000001490116119384765625))) * _4640) * _4640;
            float _4691 = length(_4685) / exp2(_3986.y);
            float _4695 = fast::clamp((_4691 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4839;
            if (_4695 <= 0.0)
            {
                _18077 = _3969._m6;
                break;
            }
            float _4715 = fast::clamp(ceil(((_4691 * _4695) * 2.0) * _354._m20), 1.0, 64.0 * _354._m20);
            float2 _4725 = (_4685 * _4695) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy));
            float2 _4728 = _4725 / float2(_4715);
            float _4730 = 1.0 / _4715;
            float2 _4740 = _3969._m6 + (_4725 * (1.0 - _1055._m13));
            float3 _4864 = float3(_4740, 1.0);
            float _4857 = 1.0 - _1031.sample(_1031Smplr, _4864.xy, uint(rint(_4864.z)), level(_3986.y)).w;
            float _18063;
            float _18064;
            float _18067;
            float _18069;
            float2 _18073;
            float2 _18075;
            float2 _18075_copy;
            _18075 = _4740;
            _18073 = _4740;
            _18069 = 0.0;
            _18067 = _4857;
            _18064 = _4857;
            _18063 = 0.0;
            for (int _18062 = 0; (_18062 < int(_4715)) && (_18063 < _18064); )
            {
                float2 _4764 = _18075 - _4728;
                float3 _4882 = float3(_4764, 1.0);
                _18075_copy = _18075;
                _18075 = _4764;
                _18073 = _18075_copy;
                _18069 = _18063;
                _18067 = _18064;
                _18064 = 1.0 - _1031.sample(_1031Smplr, _4882.xy, uint(rint(_4882.z)), level(_3986.y)).w;
                _18063 += _4730;
                _18062++;
                continue;
            }
            float _18066;
            float _18068;
            float _18070;
            float _18071;
            float2 _18072;
            float2 _18074;
            _18074 = _18075;
            _18072 = _18073;
            _18071 = _18063;
            _18070 = _18064;
            _18068 = _18069;
            _18066 = _18067;
            for (int _18065 = 0; _18065 < _354._m22; )
            {
                float2 _4785 = _18072 + _18074;
                float2 _4786 = _4785 * 0.5;
                float _4789 = _18068 + _18071;
                float _4790 = _4789 * 0.5;
                float3 _4900 = float3(_4786, 1.0);
                float _4893 = 1.0 - _1031.sample(_1031Smplr, _4900.xy, uint(rint(_4900.z)), level(_3986.y)).w;
                bool _4797 = _4790 < _4893;
                bool2 _20506 = bool2(_4797);
                _18074 = select(_4786, _18074, _20506);
                _18072 = select(_18072, _4786, _20506);
                _18071 = _4797 ? _18071 : _4790;
                _18070 = _4797 ? _18070 : _4893;
                _18068 = _4797 ? _4790 : _18068;
                _18066 = _4797 ? _4893 : _18066;
                _18065++;
                continue;
            }
            float _4813 = _18066 - _18068;
            _18077 = mix(_18072, _18074, float2(fast::clamp(_4813 / fast::max(_4813 - (_18070 - _18071), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3908)
        {
            float3 _4910 = float3(_18077, 0.0);
            float4 _4911 = _1031.sample(_1031Smplr, _4910.xy, uint(rint(_4910.z)));
            if ((_1055._m7 & 1024) == 1024)
            {
                if (_4911.w < _1055._m8)
                {
                    discard_fragment();
                }
            }
            float4 _19206;
            if (_354._m26 == 2)
            {
                float3 _19204;
                do
                {
                    int3 _4971 = clamp(int3(floor(((_3969._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _4998 = (((((_4971.z * int(_354._m5._m3.y)) + _4971.y) * int(_354._m5._m3.x)) + _4971.x) * 2) + 1;
                    if (_1405._m0[_4998] < 3)
                    {
                        _19204 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1405._m0[_4998] < 6)
                        {
                            _19204 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1405._m0[_4998] < 9)
                            {
                                _19204 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19204 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4920 = _19204 * (0.5 + dot(_4911.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17397 = _4911;
                _17397.x = _4920.x;
                _17397.y = _4920.y;
                _17397.z = _4920.z;
                _19206 = _17397;
            }
            else
            {
                _19206 = _4911;
            }
            out.m_3903 = _19206;
            out.m_3903 *= _3969._m8;
            float _5017 = _3979 - _354._m17;
            float _5019 = fast::clamp(_5017 * 0.0078125, 0.0, 1.0);
            float3 _19334;
            float3 _19335;
            float3 _19340;
            float4 _19355;
            float3 _19359;
            if (_5019 < 1.0)
            {
                float4 _19262;
                float3 _19263;
                if ((_1055._m14 & 131072) == 131072)
                {
                    _19263 = fast::normalize(_3969._m3);
                    _19262 = float4(_19206.xyz, powr(1.0 + _1055._m11, 4.0));
                }
                else
                {
                    float3 _5151 = float3(_18077, 1.0);
                    float3 _5162 = float3(_1055._m9, _1055._m9, 1.0);
                    float3 _5187 = float3(_18077, 2.0);
                    float4 _5188 = _1031.sample(_1031Smplr, _5187.xy, uint(rint(_5187.z)));
                    float3 _5193 = _5188.xyz * _1055._m10;
                    float4 _17403;
                    _17403.x = _5193.x;
                    _17403.y = _5193.y;
                    _17403.z = _5193.z;
                    float2 _5220;
                    _5220.x = _1031.calculate_clamped_lod(_1031Smplr, _18077);
                    _5220.y = _1031.calculate_unclamped_lod(_1031Smplr, _18077);
                    float _5242 = powr(1.0 + (_1055._m11 * _5188.w), 4.0);
                    _19263 = fast::normalize(float3x3(_3969._m4, _3969._m5, _3969._m3) * (((_1031.sample(_1031Smplr, _5151.xy, uint(rint(_5151.z))).xyz * 2.0) - float3(1.0)) * _5162));
                    _19262 = float4(_17403.xyz * powr((_5242 + 8.0) / (powr(1.0 + _1055._m11, 4.0) + 8.0), 0.4545454680919647216796875), _5242 * fast::min(1.0 / (1.0 + (_5242 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _5151.xy, uint(rint(_5151.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5162), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5242 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _5151.xy, uint(rint(_5151.z)), level(fast::max(1.0, _5220.x))).xyz * 2.0) - float3(1.0)) * _5162), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5313 = powr(fast::max(_19262.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _17418 = _19262;
                _17418.x = _5313.x;
                _17418.y = _5313.y;
                _17418.z = _5313.z;
                float _5321 = fract(sin(dot(_3969._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5031 = sin(_5321);
                float _5033 = cos(_5321);
                float3 _5436 = fast::normalize(_3969._m1);
                float _5457 = 0.5 * _5436.z;
                float4 _5495 = _1494.sample(_1494Smplr, _3969._m7);
                float4 _5502 = _1494.sample(_1494Smplr, _3969._m7);
                float _5467 = fast::max(0.25, _5495.y) * (1.0 - (_5502.x * _354._m16));
                float3 _19265;
                _19265 = float3(0.0);
                for (int _19264 = 0; _19264 < _354._m27; )
                {
                    float3 _5555 = (_354._m29[_19264]._m1.xyz * _354._m29[_19264]._m1.w) * _354._m13;
                    _19265 += (powr(fast::max(mix(float3(dot(_5555, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5555, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_19264]._m0.z, 0.0));
                    _19264++;
                    continue;
                }
                float3 _5490 = (powr(fast::max((powr(float3(2.0) + _926.sample(_926Smplr, _5436, level(6.0)).xyz, float3(2.0)) * float3(_354._m12)) * _5467, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5457)) + (((_19265 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5467), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5457));
                float3 _19277;
                float3 _19280;
                if (_354._m23 == 0)
                {
                    int3 _5596 = clamp(int3(floor(((_3969._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _5617 = ((((_5596.z * int(_354._m5._m3.y)) + _5596.y) * int(_354._m5._m3.x)) + _5596.x) * 2;
                    int _5623 = _5617 + 1;
                    float3 _19278;
                    float3 _19281;
                    _19281 = float3(0.0);
                    _19278 = float3(0.0);
                    float3 _19998;
                    float3 _19999;
                    for (int _19266 = 0; _19266 < _1405._m0[_5623]; _19281 = _19999, _19278 = _19998, _19266++)
                    {
                        int _5366 = _1405._m0[_5617] + _19266;
                        do
                        {
                            float3 _5663 = _3051._m1[_1422._m0[_5366]]._m0.xyz - _3969._m0;
                            float _5672 = fast::clamp(1.0 - (length(_5663) / _3051._m1[_1422._m0[_5366]]._m0.w), 0.0, 1.0);
                            if (_5672 <= 0.0)
                            {
                                _19999 = _19281;
                                _19998 = _19278;
                                break;
                            }
                            float3 _5686 = fast::normalize(_354._m2 * float4(_5663, 0.0)).xyz;
                            bool _5697 = _1055._m14 != 0;
                            float _5701 = dot(_5686, _19263);
                            float _19814;
                            if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _5697)
                            {
                                _19814 = abs(_5701);
                            }
                            else
                            {
                                _19814 = fast::max(0.0, _5701);
                            }
                            if ((_5672 * _19814) <= 0.0)
                            {
                                _19999 = _19281;
                                _19998 = _19278;
                                break;
                            }
                            float3 _5793 = (_3051._m1[_1422._m0[_5366]]._m1.xyz * _3051._m1[_1422._m0[_5366]]._m1.w) * _354._m13;
                            float3 _5806 = powr(fast::max(mix(float3(dot(_5793, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5793, float3(_354._m14)) * _5672, float3(0.0)), float3(2.2000000476837158203125));
                            float _19872;
                            do
                            {
                                if (_3051._m1[_1422._m0[_5366]]._m2.x < 0.0)
                                {
                                    _19872 = 1.0;
                                    break;
                                }
                                float2 _5869 = float2(int2(_2229.get_width(), _2229.get_height()));
                                float2 _5876 = _3051._m1[_1422._m0[_5366]]._m2 / _5869;
                                float3 _5886 = _3969._m0 - _3051._m1[_1422._m0[_5366]]._m0.xyz;
                                float _5898 = ((_3051._m1[_1422._m0[_5366]]._m0.w * 3.0) * (length(_5886) / _3051._m1[_1422._m0[_5366]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5920 = (_3969._m0 + ((_3969._m1 * _5898) * (1.0 - fast::max(dot(_3969._m1, fast::normalize(-_5886)), 0.0)))) - _3051._m1[_1422._m0[_5366]]._m0.xyz;
                                float _5926 = length(_5920) / _3051._m1[_1422._m0[_5366]]._m0.w;
                                float3 _6057 = abs(_5920);
                                float _6059 = _6057.x;
                                float _6061 = _6057.y;
                                bool _6062 = _6059 >= _6061;
                                bool _6070;
                                if (_6062)
                                {
                                    _6070 = _6059 >= _6057.z;
                                }
                                else
                                {
                                    _6070 = _6062;
                                }
                                int _19817;
                                if (_6070)
                                {
                                    _19817 = (_5920.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6096 = _6061 >= _6059;
                                    bool _6104;
                                    if (_6096)
                                    {
                                        _6104 = _6061 >= _6057.z;
                                    }
                                    else
                                    {
                                        _6104 = _6096;
                                    }
                                    int _19819;
                                    if (_6104)
                                    {
                                        _19819 = (_5920.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19819 = (_5920.z > 0.0) ? 4 : 5;
                                    }
                                    _19817 = _19819;
                                }
                                float3 _19822;
                                float3 _19827;
                                if (_19817 == 0)
                                {
                                    _19827 = float3(0.0, -1.0, 0.0);
                                    _19822 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19823;
                                    float3 _19828;
                                    if (_19817 == 1)
                                    {
                                        _19828 = float3(0.0, -1.0, 0.0);
                                        _19823 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19824;
                                        float3 _19829;
                                        if (_19817 == 2)
                                        {
                                            _19829 = float3(0.0, 0.0, 1.0);
                                            _19824 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6168 = _19817 == 3;
                                            float3 _19825;
                                            if (_6168)
                                            {
                                                _19825 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19825 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19817 == 4));
                                            }
                                            _19829 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6168));
                                            _19824 = _19825;
                                        }
                                        _19828 = _19829;
                                        _19823 = _19824;
                                    }
                                    _19827 = _19828;
                                    _19822 = _19823;
                                }
                                float2 _5938 = float2(0.5) / _5869;
                                float2 _5941 = _5876 + _5938;
                                float2 _5947 = (_5876 + float2(0.03125)) - _5938;
                                float _5954 = _5672 * fast::clamp(1.0 - (_3979 * 0.00048828125), 0.0, 1.0);
                                int _19832;
                                if (_5954 > 0.300000011920928955078125)
                                {
                                    _19832 = 1;
                                }
                                else
                                {
                                    _19832 = (_5954 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5967 = max(1, (_354._m18 / _19832));
                                float _19834;
                                _19834 = 0.0;
                                float _6041;
                                for (int _19833 = 0; _19833 < _5967; _19834 = _6041, _19833++)
                                {
                                    float3 _6013 = _5920 + (((_19822 * ((_5033 * _2496[_19833].x) - (_5031 * _2496[_19833].y))) - (_19827 * ((_5031 * _2496[_19833].x) + (_5033 * _2496[_19833].y)))) * _5898);
                                    float3 _6185 = abs(_6013);
                                    float _6187 = _6185.x;
                                    float _6189 = _6185.y;
                                    bool _6190 = _6187 >= _6189;
                                    bool _6198;
                                    if (_6190)
                                    {
                                        _6198 = _6187 >= _6185.z;
                                    }
                                    else
                                    {
                                        _6198 = _6190;
                                    }
                                    float _19835;
                                    float _19840;
                                    float _19845;
                                    int _19850;
                                    if (_6198)
                                    {
                                        bool _6204 = _6013.x > 0.0;
                                        float _19836;
                                        if (_6204)
                                        {
                                            _19836 = -_6013.z;
                                        }
                                        else
                                        {
                                            _19836 = _6013.z;
                                        }
                                        _19850 = _6204 ? 0 : 1;
                                        _19845 = _6187;
                                        _19840 = -_6013.y;
                                        _19835 = _19836;
                                    }
                                    else
                                    {
                                        bool _6224 = _6189 >= _6187;
                                        bool _6232;
                                        if (_6224)
                                        {
                                            _6232 = _6189 >= _6185.z;
                                        }
                                        else
                                        {
                                            _6232 = _6224;
                                        }
                                        float _19837;
                                        float _19842;
                                        float _19847;
                                        int _19852;
                                        if (_6232)
                                        {
                                            bool _6238 = _6013.y > 0.0;
                                            float _19843;
                                            if (_6238)
                                            {
                                                _19843 = _6013.z;
                                            }
                                            else
                                            {
                                                _19843 = -_6013.z;
                                            }
                                            _19852 = _6238 ? 2 : 3;
                                            _19847 = _6189;
                                            _19842 = _19843;
                                            _19837 = _6013.x;
                                        }
                                        else
                                        {
                                            bool _6256 = _6013.z > 0.0;
                                            float _19839;
                                            if (_6256)
                                            {
                                                _19839 = _6013.x;
                                            }
                                            else
                                            {
                                                _19839 = -_6013.x;
                                            }
                                            _19852 = _6256 ? 4 : 5;
                                            _19847 = _6185.z;
                                            _19842 = -_6013.y;
                                            _19837 = _19839;
                                        }
                                        _19850 = _19852;
                                        _19845 = _19847;
                                        _19840 = _19842;
                                        _19835 = _19837;
                                    }
                                    float2 _6281 = (float2(_19835, _19840) / float2(2.0 * _19845)) + float2(0.5);
                                    _6281.y = 1.0 - _6281.y;
                                    float3 _6037 = float3(fast::clamp(_5876 + (_6281 * float2(0.03125)), _5941, _5947), _5926);
                                    float _19855;
                                    do
                                    {
                                        if (_19850 == 0)
                                        {
                                            _19855 = _2229.sample_compare(_2229Smplr, _6037.xy, _5926);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19850 == 1)
                                            {
                                                _19855 = _2240.sample_compare(_2240Smplr, _6037.xy, _5926);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19850 == 2)
                                                {
                                                    _19855 = _2251.sample_compare(_2251Smplr, _6037.xy, _5926);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19850 == 3)
                                                    {
                                                        _19855 = _2262.sample_compare(_2262Smplr, _6037.xy, _5926);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19850 == 4)
                                                        {
                                                            _19855 = _2273.sample_compare(_2273Smplr, _6037.xy, _5926);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19855 = _2280.sample_compare(_2280Smplr, _6037.xy, _5926);
                                                            break;
                                                        }
                                                        break; // unreachable workaround
                                                    }
                                                    break; // unreachable workaround
                                                }
                                                break; // unreachable workaround
                                            }
                                            break; // unreachable workaround
                                        }
                                        break; // unreachable workaround
                                    } while(false);
                                    _6041 = _19834 + _19855;
                                }
                                _19872 = _19834 / float(_5967);
                                break;
                            } while(false);
                            if (_19872 <= 0.0)
                            {
                                _19999 = _19281;
                                _19998 = _19278;
                                break;
                            }
                            bool _5734 = !_5697;
                            bool _5740;
                            if (_5734)
                            {
                                _5740 = _354._m19 != 0;
                            }
                            else
                            {
                                _5740 = _5734;
                            }
                            float _19985;
                            if (_5740)
                            {
                                float _19952;
                                do
                                {
                                    float3 _6375 = fast::normalize(float3(dot(_5686, _3969._m4), dot(_5686, _3969._m5), dot(_5686, _3969._m3)));
                                    float2 _6388 = ((_6375.xy / float2(fast::max(_6375.z, 0.100000001490116119384765625))) * _4640) * _4640;
                                    float _6394 = length(_6388) / exp2(_3986.y);
                                    float _6496 = fast::clamp((_6394 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6496 <= 0.0)
                                    {
                                        _19952 = 1.0;
                                        break;
                                    }
                                    float3 _6503 = float3(_18077, 1.0);
                                    float4 _6505 = _1031.sample(_1031Smplr, _6503.xy, uint(rint(_6503.z)), level(_3986.y));
                                    float _6506 = _6505.w;
                                    float _6407 = 1.0 - _6506;
                                    float _6410 = _6496 * _6407;
                                    float _6427 = fast::clamp(ceil(((_6394 * _6410) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                    float3 _6444 = float3((_6388 * _6410) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _6407) / float3(_6427);
                                    float _19947;
                                    float3 _19950;
                                    _19950 = float3(_18077, _6506);
                                    _19947 = 0.0;
                                    int _19946 = 0;
                                    for (;;)
                                    {
                                        bool _6456 = _19946 < int(_6427);
                                        bool _6462;
                                        if (_6456)
                                        {
                                            _6462 = (_19947 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6462 = _6456;
                                        }
                                        if (_6462)
                                        {
                                            float3 _6466 = _19950 + _6444;
                                            float3 _6513 = float3(_6466.xy, 1.0);
                                            _19950 = _6466;
                                            _19947 = fast::max(_19947, _1031.sample(_1031Smplr, _6513.xy, uint(rint(_6513.z)), level(_3986.y)).w - _6466.z);
                                            _19946++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19952 = fast::clamp(1.0 - (_19947 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5747 = _19872 * _19952;
                                if (_5747 <= 0.0)
                                {
                                    _19999 = _19281;
                                    _19998 = _19278;
                                    break;
                                }
                                _19985 = _5747;
                            }
                            else
                            {
                                _19985 = _19872;
                            }
                            _19999 = _19281 + ((_5806 * _19814) * _19985);
                            _19998 = _19278 + (((_5806 * _19985) * _17418.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5686 + _3974), _19263)), _19262.w));
                            break;
                        } while(false);
                    }
                    _19280 = _19281;
                    _19277 = _19278;
                }
                else
                {
                    _19280 = float3(0.0);
                    _19277 = float3(0.0);
                }
                float3 _19276;
                float3 _19279;
                _19279 = _19280;
                _19276 = _19277;
                spvUnsafeArray<uint4, 4> _5334;
                float3 _20219;
                float3 _20220;
                for (int _19267 = 0; _19267 < _3081._m0; _19279 = _20220, _19276 = _20219, _19267++)
                {
                    _5334[0] = _3088._m1[0u];
                    _5334[1] = _3088._m1[1u];
                    _5334[2] = _3088._m1[2u];
                    _5334[3] = _3088._m1[3u];
                    if ((_5334[_19267 >> 7][(_19267 >> 5) & 3] & (1u << uint(_19267 & 31))) != 0u)
                    {
                        float3 _19781;
                        float3 _19782;
                        do
                        {
                            float3 _6589 = _3081._m1[_19267]._m0.xyz - _3969._m0;
                            float _6598 = fast::clamp(1.0 - (length(_6589) / _3081._m1[_19267]._m0.w), 0.0, 1.0);
                            if (_6598 <= 0.0)
                            {
                                _19782 = _19279;
                                _19781 = _19276;
                                break;
                            }
                            float3 _6612 = fast::normalize(_354._m2 * float4(_6589, 0.0)).xyz;
                            bool _6623 = _1055._m14 != 0;
                            float _6627 = dot(_6612, _19263);
                            float _19597;
                            if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _6623)
                            {
                                _19597 = abs(_6627);
                            }
                            else
                            {
                                _19597 = fast::max(0.0, _6627);
                            }
                            if ((_6598 * _19597) <= 0.0)
                            {
                                _19782 = _19279;
                                _19781 = _19276;
                                break;
                            }
                            float3 _6719 = (_3081._m1[_19267]._m1.xyz * _3081._m1[_19267]._m1.w) * _354._m13;
                            float3 _6732 = powr(fast::max(mix(float3(dot(_6719, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6719, float3(_354._m14)) * _6598, float3(0.0)), float3(2.2000000476837158203125));
                            float _19655;
                            do
                            {
                                if (_3081._m1[_19267]._m2.x < 0.0)
                                {
                                    _19655 = 1.0;
                                    break;
                                }
                                float2 _6795 = float2(int2(_2229.get_width(), _2229.get_height()));
                                float2 _6802 = _3081._m1[_19267]._m2 / _6795;
                                float3 _6812 = _3969._m0 - _3081._m1[_19267]._m0.xyz;
                                float _6824 = ((_3081._m1[_19267]._m0.w * 3.0) * (length(_6812) / _3081._m1[_19267]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6846 = (_3969._m0 + ((_3969._m1 * _6824) * (1.0 - fast::max(dot(_3969._m1, fast::normalize(-_6812)), 0.0)))) - _3081._m1[_19267]._m0.xyz;
                                float _6852 = length(_6846) / _3081._m1[_19267]._m0.w;
                                float3 _6983 = abs(_6846);
                                float _6985 = _6983.x;
                                float _6987 = _6983.y;
                                bool _6988 = _6985 >= _6987;
                                bool _6996;
                                if (_6988)
                                {
                                    _6996 = _6985 >= _6983.z;
                                }
                                else
                                {
                                    _6996 = _6988;
                                }
                                int _19600;
                                if (_6996)
                                {
                                    _19600 = (_6846.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7022 = _6987 >= _6985;
                                    bool _7030;
                                    if (_7022)
                                    {
                                        _7030 = _6987 >= _6983.z;
                                    }
                                    else
                                    {
                                        _7030 = _7022;
                                    }
                                    int _19602;
                                    if (_7030)
                                    {
                                        _19602 = (_6846.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19602 = (_6846.z > 0.0) ? 4 : 5;
                                    }
                                    _19600 = _19602;
                                }
                                float3 _19605;
                                float3 _19610;
                                if (_19600 == 0)
                                {
                                    _19610 = float3(0.0, -1.0, 0.0);
                                    _19605 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19606;
                                    float3 _19611;
                                    if (_19600 == 1)
                                    {
                                        _19611 = float3(0.0, -1.0, 0.0);
                                        _19606 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19607;
                                        float3 _19612;
                                        if (_19600 == 2)
                                        {
                                            _19612 = float3(0.0, 0.0, 1.0);
                                            _19607 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7094 = _19600 == 3;
                                            float3 _19608;
                                            if (_7094)
                                            {
                                                _19608 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19608 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19600 == 4));
                                            }
                                            _19612 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7094));
                                            _19607 = _19608;
                                        }
                                        _19611 = _19612;
                                        _19606 = _19607;
                                    }
                                    _19610 = _19611;
                                    _19605 = _19606;
                                }
                                float2 _6864 = float2(0.5) / _6795;
                                float2 _6867 = _6802 + _6864;
                                float2 _6873 = (_6802 + float2(0.03125)) - _6864;
                                float _6880 = _6598 * fast::clamp(1.0 - (_3979 * 0.00048828125), 0.0, 1.0);
                                int _19615;
                                if (_6880 > 0.300000011920928955078125)
                                {
                                    _19615 = 1;
                                }
                                else
                                {
                                    _19615 = (_6880 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6893 = max(1, (_354._m18 / _19615));
                                float _19617;
                                _19617 = 0.0;
                                float _6967;
                                for (int _19616 = 0; _19616 < _6893; _19617 = _6967, _19616++)
                                {
                                    float3 _6939 = _6846 + (((_19605 * ((_5033 * _2496[_19616].x) - (_5031 * _2496[_19616].y))) - (_19610 * ((_5031 * _2496[_19616].x) + (_5033 * _2496[_19616].y)))) * _6824);
                                    float3 _7111 = abs(_6939);
                                    float _7113 = _7111.x;
                                    float _7115 = _7111.y;
                                    bool _7116 = _7113 >= _7115;
                                    bool _7124;
                                    if (_7116)
                                    {
                                        _7124 = _7113 >= _7111.z;
                                    }
                                    else
                                    {
                                        _7124 = _7116;
                                    }
                                    float _19618;
                                    float _19623;
                                    float _19628;
                                    int _19633;
                                    if (_7124)
                                    {
                                        bool _7130 = _6939.x > 0.0;
                                        float _19619;
                                        if (_7130)
                                        {
                                            _19619 = -_6939.z;
                                        }
                                        else
                                        {
                                            _19619 = _6939.z;
                                        }
                                        _19633 = _7130 ? 0 : 1;
                                        _19628 = _7113;
                                        _19623 = -_6939.y;
                                        _19618 = _19619;
                                    }
                                    else
                                    {
                                        bool _7150 = _7115 >= _7113;
                                        bool _7158;
                                        if (_7150)
                                        {
                                            _7158 = _7115 >= _7111.z;
                                        }
                                        else
                                        {
                                            _7158 = _7150;
                                        }
                                        float _19620;
                                        float _19625;
                                        float _19630;
                                        int _19635;
                                        if (_7158)
                                        {
                                            bool _7164 = _6939.y > 0.0;
                                            float _19626;
                                            if (_7164)
                                            {
                                                _19626 = _6939.z;
                                            }
                                            else
                                            {
                                                _19626 = -_6939.z;
                                            }
                                            _19635 = _7164 ? 2 : 3;
                                            _19630 = _7115;
                                            _19625 = _19626;
                                            _19620 = _6939.x;
                                        }
                                        else
                                        {
                                            bool _7182 = _6939.z > 0.0;
                                            float _19622;
                                            if (_7182)
                                            {
                                                _19622 = _6939.x;
                                            }
                                            else
                                            {
                                                _19622 = -_6939.x;
                                            }
                                            _19635 = _7182 ? 4 : 5;
                                            _19630 = _7111.z;
                                            _19625 = -_6939.y;
                                            _19620 = _19622;
                                        }
                                        _19633 = _19635;
                                        _19628 = _19630;
                                        _19623 = _19625;
                                        _19618 = _19620;
                                    }
                                    float2 _7207 = (float2(_19618, _19623) / float2(2.0 * _19628)) + float2(0.5);
                                    _7207.y = 1.0 - _7207.y;
                                    float3 _6963 = float3(fast::clamp(_6802 + (_7207 * float2(0.03125)), _6867, _6873), _6852);
                                    float _19638;
                                    do
                                    {
                                        if (_19633 == 0)
                                        {
                                            _19638 = _2229.sample_compare(_2229Smplr, _6963.xy, _6852);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19633 == 1)
                                            {
                                                _19638 = _2240.sample_compare(_2240Smplr, _6963.xy, _6852);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19633 == 2)
                                                {
                                                    _19638 = _2251.sample_compare(_2251Smplr, _6963.xy, _6852);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19633 == 3)
                                                    {
                                                        _19638 = _2262.sample_compare(_2262Smplr, _6963.xy, _6852);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19633 == 4)
                                                        {
                                                            _19638 = _2273.sample_compare(_2273Smplr, _6963.xy, _6852);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19638 = _2280.sample_compare(_2280Smplr, _6963.xy, _6852);
                                                            break;
                                                        }
                                                        break; // unreachable workaround
                                                    }
                                                    break; // unreachable workaround
                                                }
                                                break; // unreachable workaround
                                            }
                                            break; // unreachable workaround
                                        }
                                        break; // unreachable workaround
                                    } while(false);
                                    _6967 = _19617 + _19638;
                                }
                                _19655 = _19617 / float(_6893);
                                break;
                            } while(false);
                            if (_19655 <= 0.0)
                            {
                                _19782 = _19279;
                                _19781 = _19276;
                                break;
                            }
                            bool _6660 = !_6623;
                            bool _6666;
                            if (_6660)
                            {
                                _6666 = _354._m19 != 0;
                            }
                            else
                            {
                                _6666 = _6660;
                            }
                            float _19768;
                            if (_6666)
                            {
                                float _19735;
                                do
                                {
                                    float3 _7301 = fast::normalize(float3(dot(_6612, _3969._m4), dot(_6612, _3969._m5), dot(_6612, _3969._m3)));
                                    float2 _7314 = ((_7301.xy / float2(fast::max(_7301.z, 0.100000001490116119384765625))) * _4640) * _4640;
                                    float _7320 = length(_7314) / exp2(_3986.y);
                                    float _7422 = fast::clamp((_7320 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7422 <= 0.0)
                                    {
                                        _19735 = 1.0;
                                        break;
                                    }
                                    float3 _7429 = float3(_18077, 1.0);
                                    float4 _7431 = _1031.sample(_1031Smplr, _7429.xy, uint(rint(_7429.z)), level(_3986.y));
                                    float _7432 = _7431.w;
                                    float _7333 = 1.0 - _7432;
                                    float _7336 = _7422 * _7333;
                                    float _7353 = fast::clamp(ceil(((_7320 * _7336) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                    float3 _7370 = float3((_7314 * _7336) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _7333) / float3(_7353);
                                    float _19730;
                                    float3 _19733;
                                    _19733 = float3(_18077, _7432);
                                    _19730 = 0.0;
                                    int _19729 = 0;
                                    for (;;)
                                    {
                                        bool _7382 = _19729 < int(_7353);
                                        bool _7388;
                                        if (_7382)
                                        {
                                            _7388 = (_19730 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7388 = _7382;
                                        }
                                        if (_7388)
                                        {
                                            float3 _7392 = _19733 + _7370;
                                            float3 _7439 = float3(_7392.xy, 1.0);
                                            _19733 = _7392;
                                            _19730 = fast::max(_19730, _1031.sample(_1031Smplr, _7439.xy, uint(rint(_7439.z)), level(_3986.y)).w - _7392.z);
                                            _19729++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19735 = fast::clamp(1.0 - (_19730 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6673 = _19655 * _19735;
                                if (_6673 <= 0.0)
                                {
                                    _19782 = _19279;
                                    _19781 = _19276;
                                    break;
                                }
                                _19768 = _6673;
                            }
                            else
                            {
                                _19768 = _19655;
                            }
                            _19782 = _19279 + ((_6732 * _19597) * _19768);
                            _19781 = _19276 + (((_6732 * _19768) * _17418.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6612 + _3974), _19263)), _19262.w));
                            break;
                        } while(false);
                        _20220 = _19782;
                        _20219 = _19781;
                    }
                    else
                    {
                        _20220 = _19279;
                        _20219 = _19276;
                    }
                }
                float3 _19330;
                do
                {
                    float4 _7562 = _1479.sample(_1479Smplr, _3969._m7);
                    float3 _7570 = ((_7562.xyz * 2.0) - float3(1.0)) * _354._m15;
                    float _7488 = length(_7570);
                    if (_7488 == 0.0)
                    {
                        _19330 = _19279;
                        break;
                    }
                    float _7514 = _7488 * ((dot(_3969._m3, fast::normalize(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz) * _7570)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7514 == 0.0)
                    {
                        _19330 = _19279;
                        break;
                    }
                    float3 _7530 = (_3969._m0 * 0.0500000007450580596923828125) + float3(float(_354._m11) * 0.0005000000237487256526947021484375);
                    float3 _7585 = floor(_7530);
                    float3 _7588 = _7530 - _7585;
                    float3 _7596 = (_7588 * _7588) * (float3(3.0) - (_7588 * 2.0));
                    float3 _7670 = fract(_7585 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7679 = _7670 + float3(dot(_7670, _7670.yxz + float3(19.1900005340576171875)));
                    float _7681 = _7679.x;
                    float _7683 = _7679.y;
                    float _7686 = _7679.z;
                    float3 _7713 = fract((_7585 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7722 = _7713 + float3(dot(_7713, _7713.yxz + float3(19.1900005340576171875)));
                    float _7724 = _7722.x;
                    float _7726 = _7722.y;
                    float _7729 = _7722.z;
                    float _7610 = _7596.x;
                    float3 _7756 = fract((_7585 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7765 = _7756 + float3(dot(_7756, _7756.yxz + float3(19.1900005340576171875)));
                    float _7767 = _7765.x;
                    float _7769 = _7765.y;
                    float _7772 = _7765.z;
                    float3 _7799 = fract((_7585 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7808 = _7799 + float3(dot(_7799, _7799.yxz + float3(19.1900005340576171875)));
                    float _7810 = _7808.x;
                    float _7812 = _7808.y;
                    float _7815 = _7808.z;
                    float _7628 = _7596.z;
                    float3 _7842 = fract((_7585 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7851 = _7842 + float3(dot(_7842, _7842.yxz + float3(19.1900005340576171875)));
                    float _7853 = _7851.x;
                    float _7855 = _7851.y;
                    float _7858 = _7851.z;
                    float3 _7885 = fract((_7585 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7894 = _7885 + float3(dot(_7885, _7885.yxz + float3(19.1900005340576171875)));
                    float _7896 = _7894.x;
                    float _7898 = _7894.y;
                    float _7901 = _7894.z;
                    float3 _7928 = fract((_7585 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7937 = _7928 + float3(dot(_7928, _7928.yxz + float3(19.1900005340576171875)));
                    float _7939 = _7937.x;
                    float _7941 = _7937.y;
                    float _7944 = _7937.z;
                    float3 _7971 = fract((_7585 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7980 = _7971 + float3(dot(_7971, _7971.yxz + float3(19.1900005340576171875)));
                    float _7982 = _7980.x;
                    float _7984 = _7980.y;
                    float _7987 = _7980.z;
                    float _7665 = mix(mix(mix(dot(_7588, float3(-1.0) + (fract(float3((_7681 + _7683) * _7686, (_7681 + _7686) * _7683, (_7683 + _7686) * _7681)) * 2.0)), dot(_7588 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7724 + _7726) * _7729, (_7724 + _7729) * _7726, (_7726 + _7729) * _7724)) * 2.0)), _7610), mix(dot(_7588 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7767 + _7769) * _7772, (_7767 + _7772) * _7769, (_7769 + _7772) * _7767)) * 2.0)), dot(_7588 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7810 + _7812) * _7815, (_7810 + _7815) * _7812, (_7812 + _7815) * _7810)) * 2.0)), _7610), _7628), mix(mix(dot(_7588 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7853 + _7855) * _7858, (_7853 + _7858) * _7855, (_7855 + _7858) * _7853)) * 2.0)), dot(_7588 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7896 + _7898) * _7901, (_7896 + _7901) * _7898, (_7898 + _7901) * _7896)) * 2.0)), _7610), mix(dot(_7588 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7939 + _7941) * _7944, (_7939 + _7944) * _7941, (_7941 + _7944) * _7939)) * 2.0)), dot(_7588 - float3(1.0), float3(-1.0) + (fract(float3((_7982 + _7984) * _7987, (_7982 + _7987) * _7984, (_7984 + _7987) * _7982)) * 2.0)), _7610), _7628), _7596.y);
                    _19330 = _19279 + fast::max(float3(0.0), ((_5490 + _19279) * _7514) * fast::clamp(powr(1.019999980926513671875 - abs(_7665), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8037 = (_1055._m7 & 112) != int(0u);
                bool _8041 = (_1055._m7 & 8) != int(0u);
                bool _8044 = _1055._m14 != 0;
                float _8182 = 1.0 - fast::clamp(_5017 * 0.001953125, 0.0, 1.0);
                float3 _19332;
                float3 _19333;
                _19333 = _19330;
                _19332 = _19276;
                float3 _20233;
                float3 _20234;
                float _20389;
                float _19471;
                for (int _19331 = 0; _19331 < _354._m27; _19471 = _20389, _19333 = _20234, _19332 = _20233, _19331++)
                {
                    float3 _8066 = fast::normalize(_354._m2 * float4(_354._m29[_19331]._m0.xyz, 0.0)).xyz;
                    float _8070 = dot(_8066, _19263);
                    float _19439;
                    if ((_8037 || _8041) || _8044)
                    {
                        _19439 = abs(_8070);
                    }
                    else
                    {
                        _19439 = fast::max(0.0, _8070);
                    }
                    if (_19439 <= 0.0)
                    {
                        _20389 = _19471;
                        _20234 = _19333;
                        _20233 = _19332;
                        continue;
                    }
                    float _19489;
                    if (_354._m29[_19331]._m5 > 0.0)
                    {
                        float _8226 = mix(1.0, _1671.sample(_1671Smplr, (((_3969._m0.xy + (_354._m41.xy * (_354._m41.z - _3969._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_19331]._m5 * fast::clamp(1.0 - ((_3969._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                        if (_8226 <= 0.0)
                        {
                            _20389 = _19471;
                            _20234 = _19333;
                            _20233 = _19332;
                            continue;
                        }
                        _19489 = _8226;
                    }
                    else
                    {
                        _19489 = 1.0;
                    }
                    float _19466;
                    do
                    {
                        if (_354._m29[_19331]._m3 == 0)
                        {
                            _19466 = 1.0;
                            break;
                        }
                        float2 _8278 = float2(1.0) / float2(int3(_1787.get_width(), _1787.get_height(), _1787.get_array_size()).xy);
                        bool _19458;
                        float _19467;
                        int _19442 = 0;
                        for (;;)
                        {
                            if (_19442 < _354._m29[_19331]._m3)
                            {
                                int _8361 = _19442 / 4;
                                int _8363 = spvSMod(_19442, 4);
                                float4 _8379 = _354._m29[_19331]._m7[_19442] * float4(_3969._m0 + (_5436 * _354._m29[_19331]._m2[_8361][_8363]), 1.0);
                                float _8382 = _8379.x * 0.5;
                                float _8383 = _8382 + 0.5;
                                float _8386 = _8379.y * 0.5;
                                float _8387 = 0.5 - _8386;
                                float _8389 = _8379.z;
                                float3 _8390 = float3(_8383, _8387, _8389);
                                float _8406 = _8278.x * 2.0;
                                float _8407 = fast::min(fast::min(_8383, _8387), fast::min(0.5 - _8382, _8386 + 0.5)) - _8406;
                                if ((isunordered(_8407, 0.0) || _8407 < 0.0))
                                {
                                    _19442++;
                                    continue;
                                }
                                float _8455 = float(_354._m29[_19331]._m4 + _19442);
                                int _19443;
                                float _19444;
                                _19444 = 0.0;
                                _19443 = -1;
                                float _19465;
                                for (; _19443 <= 1; _19444 = _19465, _19443++)
                                {
                                    _19465 = _19444;
                                    for (int _19463 = -1; _19463 <= 1; )
                                    {
                                        float4 _8482 = float4(_8390.xy + (float2(float(_19443), float(_19463)) * _8278), _8455, _8389);
                                        _19465 += _1787.sample_compare(_1787Smplr, _8482.xy, uint(rint(_8482.z)), _8389);
                                        _19463++;
                                        continue;
                                    }
                                }
                                float _8496 = _19444 * 0.111111111938953399658203125;
                                int _8427 = _19442 + 1;
                                bool _8433 = _354._m29[_19331]._m6 > 0.0;
                                float _19445;
                                if ((_8427 == _354._m29[_19331]._m3) && _8433)
                                {
                                    _19445 = mix(1.0, _8496, fast::clamp(_8407 / _354._m29[_19331]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19445 = _8496;
                                }
                                float _8303 = _8407 * 10.0;
                                bool _8305 = _8303 < 1.0;
                                bool _8312;
                                if (_8305)
                                {
                                    _8312 = _8427 < _354._m29[_19331]._m3;
                                }
                                else
                                {
                                    _8312 = _8305;
                                }
                                float _19455;
                                if (_8312)
                                {
                                    float4 _8521 = _354._m29[_19331]._m7[_8427] * float4(_3969._m0 + (_5436 * _354._m29[_19331]._m2[_8427 / 4][spvSMod(_8427, 4)]), 1.0);
                                    float _8524 = _8521.x * 0.5;
                                    float _8525 = _8524 + 0.5;
                                    float _8528 = _8521.y * 0.5;
                                    float _8529 = 0.5 - _8528;
                                    float _8531 = _8521.z;
                                    float3 _8532 = float3(_8525, _8529, _8531);
                                    float _8549 = fast::min(fast::min(_8525, _8529), fast::min(0.5 - _8524, _8528 + 0.5)) - _8406;
                                    float _19456;
                                    if (_8549 >= 0.0)
                                    {
                                        float _8597 = float(_354._m29[_19331]._m4 + _8427);
                                        int _19450;
                                        float _19451;
                                        _19451 = 0.0;
                                        _19450 = -1;
                                        float _19462;
                                        for (; _19450 <= 1; _19451 = _19462, _19450++)
                                        {
                                            _19462 = _19451;
                                            for (int _19460 = -1; _19460 <= 1; )
                                            {
                                                float4 _8624 = float4(_8532.xy + (float2(float(_19450), float(_19460)) * _8278), _8597, _8531);
                                                _19462 += _1787.sample_compare(_1787Smplr, _8624.xy, uint(rint(_8624.z)), _8531);
                                                _19460++;
                                                continue;
                                            }
                                        }
                                        float _8638 = _19451 * 0.111111111938953399658203125;
                                        float _19452;
                                        if (((_19442 + 2) == _354._m29[_19331]._m3) && _8433)
                                        {
                                            _19452 = mix(1.0, _8638, fast::clamp(_8549 / _354._m29[_19331]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _19452 = _8638;
                                        }
                                        _19456 = mix(_19452, _19445, _8303);
                                    }
                                    else
                                    {
                                        float _19457;
                                        if (_8433)
                                        {
                                            _19457 = mix(1.0, _19445, _8303);
                                        }
                                        else
                                        {
                                            _19457 = _19445;
                                        }
                                        _19456 = _19457;
                                    }
                                    _19455 = _19456;
                                }
                                else
                                {
                                    _19455 = _19445;
                                }
                                _19467 = _19455;
                                _19458 = true;
                                break;
                            }
                            else
                            {
                                _19467 = _19471;
                                _19458 = false;
                                break;
                            }
                        }
                        if (_19458)
                        {
                            _19466 = _19467;
                            break;
                        }
                        _19466 = 1.0;
                        break;
                    } while(false);
                    float _8112 = _19489 * _19466;
                    if (_8112 <= 0.0)
                    {
                        _20389 = _19466;
                        _20234 = _19333;
                        _20233 = _19332;
                        continue;
                    }
                    bool _8118 = !_8044;
                    bool _8124;
                    if (_8118)
                    {
                        _8124 = _354._m19 != 0;
                    }
                    else
                    {
                        _8124 = _8118;
                    }
                    bool _8130;
                    if (_8124)
                    {
                        _8130 = _4640 != 0.0;
                    }
                    else
                    {
                        _8130 = _8124;
                    }
                    float _19587;
                    if (_8130 && (_8182 > 0.0))
                    {
                        float _19542;
                        do
                        {
                            float3 _8676 = fast::normalize(float3(dot(_8066, _3969._m4), dot(_8066, _3969._m5), dot(_8066, _3969._m3)));
                            float2 _8689 = ((_8676.xy / float2(fast::max(_8676.z, 0.100000001490116119384765625))) * _4640) * _4640;
                            float _8695 = length(_8689) / exp2(_3986.y);
                            float _8797 = fast::clamp((_8695 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8797 <= 0.0)
                            {
                                _19542 = 1.0;
                                break;
                            }
                            float3 _8804 = float3(_18077, 1.0);
                            float4 _8806 = _1031.sample(_1031Smplr, _8804.xy, uint(rint(_8804.z)), level(_3986.y));
                            float _8807 = _8806.w;
                            float _8708 = 1.0 - _8807;
                            float _8711 = _8797 * _8708;
                            float _8728 = fast::clamp(ceil(((_8695 * _8711) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                            float3 _8745 = float3((_8689 * _8711) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _8708) / float3(_8728);
                            float _19537;
                            float3 _19540;
                            _19540 = float3(_18077, _8807);
                            _19537 = 0.0;
                            int _19536 = 0;
                            for (;;)
                            {
                                bool _8757 = _19536 < int(_8728);
                                bool _8763;
                                if (_8757)
                                {
                                    _8763 = (_19537 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8763 = _8757;
                                }
                                if (_8763)
                                {
                                    float3 _8767 = _19540 + _8745;
                                    float3 _8814 = float3(_8767.xy, 1.0);
                                    _19540 = _8767;
                                    _19537 = fast::max(_19537, _1031.sample(_1031Smplr, _8814.xy, uint(rint(_8814.z)), level(_3986.y)).w - _8767.z);
                                    _19536++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _19542 = fast::clamp(1.0 - (_19537 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8142 = _8112 * mix(1.0, _19542, _8182);
                        if (_8142 <= 0.0)
                        {
                            _20389 = _19466;
                            _20234 = _19333;
                            _20233 = _19332;
                            continue;
                        }
                        _19587 = _8142;
                    }
                    else
                    {
                        _19587 = _8112;
                    }
                    float3 _8837 = (_354._m29[_19331]._m1.xyz * _354._m29[_19331]._m1.w) * _354._m13;
                    float3 _8850 = powr(fast::max(mix(float3(dot(_8837, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8837, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _20389 = _19466;
                    _20234 = _19333 + ((_8850 * _19439) * _19587);
                    _20233 = _19332 + (((_8850 * _19587) * _17418.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8066 + _3974), _19263)), _19262.w));
                }
                _19359 = _19263;
                _19355 = _17418;
                _19340 = _19332;
                _19335 = _19333;
                _19334 = _5490;
            }
            else
            {
                _19359 = _18029;
                _19355 = _18039;
                _19340 = float3(0.0);
                _19335 = float3(0.0);
                _19334 = float3(0.0);
            }
            float3 _19349;
            float3 _19350;
            float3 _19351;
            if (_5019 > 0.0)
            {
                float3 _5057 = float3(_5019);
                bool _8902;
                if (_3908)
                {
                    _8902 = (_1055._m7 & 120) == 0;
                }
                else
                {
                    _8902 = _3908;
                }
                float3 _8905 = fast::normalize(_3969._m1);
                float3 _19337;
                _19337 = float3(0.0);
                float3 _20235;
                for (int _19336 = 0; _19336 < _354._m27; _19337 = _20235, _19336++)
                {
                    float _8918 = dot(_354._m29[_19336]._m0.xyz, _8905);
                    float _19417;
                    if (_8902)
                    {
                        _19417 = fast::max(0.0, _8918);
                    }
                    else
                    {
                        _19417 = abs(_8918);
                    }
                    if (_19417 <= 0.0)
                    {
                        _20235 = _19337;
                        continue;
                    }
                    float _19419;
                    if (_354._m29[_19336]._m5 > 0.0)
                    {
                        _19419 = mix(1.0, _1671.sample(_1671Smplr, (((_3969._m0.xy + (_354._m41.xy * (_354._m41.z - _3969._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_19336]._m5 * fast::clamp(1.0 - ((_3969._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _19419 = 1.0;
                    }
                    float _19432;
                    if (_19419 > 0.0)
                    {
                        float _19422;
                        do
                        {
                            int _9034 = _354._m29[_19336]._m3 - 1;
                            if (_9034 < 0)
                            {
                                _19422 = 1.0;
                                break;
                            }
                            float4 _9115 = _354._m29[_19336]._m7[_9034] * float4(_3969._m0 + (_8905 * _354._m29[_19336]._m2[_9034 / 4][spvSMod(_9034, 4)]), 1.0);
                            float _9118 = _9115.x * 0.5;
                            float _9119 = _9118 + 0.5;
                            float _9122 = _9115.y * 0.5;
                            float _9123 = 0.5 - _9122;
                            float _9125 = _9115.z;
                            float _9143 = fast::min(fast::min(_9119, _9123), fast::min(0.5 - _9118, _9122 + 0.5)) - ((float2(1.0) / float2(int3(_1787.get_width(), _1787.get_height(), _1787.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9143, 0.0) || _9143 < 0.0))
                            {
                                _19422 = 1.0;
                                break;
                            }
                            float4 _9070 = float4(_9119, _9123, float(_354._m29[_19336]._m4 + _9034), _9125);
                            float _9072 = _1787.sample_compare(_1787Smplr, _9070.xy, uint(rint(_9070.z)), _9125);
                            float _19421;
                            if (_354._m29[_19336]._m6 > 0.0)
                            {
                                _19421 = mix(1.0, _9072, fast::clamp(_9143 / _354._m29[_19336]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _19421 = _9072;
                            }
                            _19422 = _19421;
                            break;
                        } while(false);
                        _19432 = _19419 * _19422;
                    }
                    else
                    {
                        _19432 = _19419;
                    }
                    float3 _9165 = (_354._m29[_19336]._m1.xyz * _354._m29[_19336]._m1.w) * _354._m13;
                    _20235 = _19337 + ((powr(fast::max(mix(float3(dot(_9165, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9165, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19417) * _19432);
                }
                _19351 = mix(_19334, _3969._m9, _5057);
                _19350 = mix(_19335, _3969._m10 + _19337, _5057);
                _19349 = _19340 * (1.0 - _5019);
            }
            else
            {
                _19351 = _19334;
                _19350 = _19335;
                _19349 = _19340;
            }
            float4 _4059 = out.m_3903;
            float3 _9199 = powr(fast::max((powr(fast::max(_4059.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_19351 + _19350)) + _19349, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3903.x = _9199.x;
            out.m_3903.y = _9199.y;
            out.m_3903.z = _9199.z;
            if ((_1055._m7 & 65536) != int(0u))
            {
                float4 _9204 = _1494.sample(_1494Smplr, _3969._m7);
                float3 _19402;
                do
                {
                    float _9236 = 1.0 - _5019;
                    if (_9236 <= 0.0)
                    {
                        _19402 = out.m_3903.xyz;
                        break;
                    }
                    float3 _9247 = float3(_18077, 2.0);
                    float4 _9248 = _1031.sample(_1031Smplr, _9247.xy, uint(rint(_9247.z)));
                    float3x3 _9261 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz));
                    float3 _9268 = _9261 * reflect(-_3974, _19359);
                    float _9350 = _9268.z;
                    float _9376 = fast::max(dot(_9268, _354._m31.xyz), 0.0);
                    float _9380 = 1.0 - abs(_9350);
                    float _19399;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _19399 = 0.0;
                            break;
                        }
                        float3 _9435 = fast::normalize(_9268);
                        float _9437 = _9435.z;
                        float _19398;
                        if (_9437 > 0.0)
                        {
                            float3 _9501 = -(_9261 * _354._m2[3].xyz);
                            float _9441 = _9501.z;
                            _19398 = fast::clamp((fast::max(_354._m35 - _9441, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_9441, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_9437 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19398 = 1.0;
                        }
                        _19399 = ((_354._m6.w * _354._m34) * (1.0 - smoothstep(0.0, _354._m7.z, _9437))) * mix(_19398, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _19401;
                    _19401 = float3(0.0);
                    for (int _19400 = 0; _19400 < _354._m27; )
                    {
                        float3 _9565 = (_354._m29[_19400]._m1.xyz * _354._m29[_19400]._m1.w) * _354._m13;
                        _19401 += (powr(fast::max(mix(float3(dot(_9565, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9565, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_19400]._m0.z, 0.0));
                        _19400++;
                        continue;
                    }
                    float3 _9285 = mix(_19401 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_926.sample(_926Smplr, float3(-_9268.x, _9268.y, _9350), level(fast::clamp(7.0 - log2(_19355.w + 1.0), 0.0, 6.0))).xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_9376 * _9376) * _9376) * _9376) * _9380) * _9380) + (0.5 * powr(_9376, 64.0)))), _354._m6.xyz, float3(fast::max(_19399, _354._m6.w * _354._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9350)));
                    float _9298 = 1.0 - fast::clamp(dot(_19359, _3974), 0.0, 1.0);
                    float _9301 = _9298 * _9298;
                    float3 _9306 = fast::clamp(powr(fast::max(_9248.xyz, float3(0.0)), float3(2.2000000476837158203125)) * 2.0, float3(0.0), float3(1.0));
                    _19402 = powr(fast::max(powr(fast::max(out.m_3903.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_9306 + ((float3(1.0) - _9306) * ((_9301 * _9301) * _9298))) * mix(float3(dot(_9285, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9285, float3(0.1500000059604644775390625))) * powr(_9248.w, 4.0)) * (1.0 - (_9204.x * _354._m16))) * _9236), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3903.x = _19402.x;
                out.m_3903.y = _19402.y;
                out.m_3903.z = _19402.z;
            }
            float _9601 = _354._m6.w * _354._m34;
            float3 _9675 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
            float3 _9676 = -_9675;
            float _9628 = _9676.z;
            float _9632 = fast::min(_9628, _3969._m0.z);
            float _9636 = fast::max(_9628, _3969._m0.z);
            float _9639 = _9636 - _9632;
            float _19408;
            if (_9639 > 1.0)
            {
                _19408 = ((fast::min(_9636, _354._m35) - fast::min(_9632, _354._m35)) + (_354._m37 * (exp((-fast::max(fast::max(_9632, _354._m35) - _354._m35, 0.0)) / _354._m37) - exp((-fast::max(fast::max(_9636, _354._m35) - _354._m35, 0.0)) / _354._m37)))) / _9639;
            }
            else
            {
                _19408 = exp((-fast::max((0.5 * (_9632 + _9636)) - _354._m35, 0.0)) / _354._m37);
            }
            float4 _4104 = out.m_3903;
            float3 _4111 = mix(_4104.xyz, _354._m6.xyz, float3(_9601 * smoothstep(_354._m7.x, fast::max(_354._m7.y, _354._m7.x + 1.0), _3979 * mix(_19408, 1.0, _354._m36))));
            out.m_3903.x = _4111.x;
            out.m_3903.y = _4111.y;
            out.m_3903.z = _4111.z;
            float _19413;
            do
            {
                if (_354._m6.w <= 0.0)
                {
                    _19413 = 0.0;
                    break;
                }
                float _19409;
                do
                {
                    if (_354._m28.y <= 0.0)
                    {
                        _19409 = 0.0;
                        break;
                    }
                    _19409 = smoothstep(_354._m28.x, fast::max(_354._m28.y, _354._m28.x + 1.0), distance(_9676, _3969._m0));
                    break;
                } while(false);
                float _19412;
                do
                {
                    if (_354._m7.w <= 0.0)
                    {
                        _19412 = 0.0;
                        break;
                    }
                    float _19411;
                    _19411 = 0.0;
                    for (int _19410 = 0; _19410 < 16; )
                    {
                        float2 _9843 = mix(_9676.xy, _3969._m0.xy, float2((float(_19410) + 0.5) * 0.0625));
                        float2 _9854 = fast::min(_9843 - _354._m8.xy, _354._m8.zw - _9843);
                        _19411 += (1.0 - smoothstep(0.0, _354._m7.w, fast::min(_9854.x, _9854.y)));
                        _19410++;
                        continue;
                    }
                    _19412 = 1.0 - exp(-(((_19411 * 0.375) * distance(_9676.xy, _3969._m0.xy)) / _354._m7.w));
                    break;
                } while(false);
                _19413 = _354._m6.w * fast::max(_19409, _19412);
                break;
            } while(false);
            if (_19413 > 0.0)
            {
                float4 _4127 = out.m_3903;
                float3 _9894 = fast::normalize(_3969._m0 + _9675);
                float4 _9928 = _926.sample(_926Smplr, float3(-_9894.x, _9894.yz));
                float _9951 = fast::max(dot(_9894, _354._m31.xyz), 0.0);
                float _9955 = 1.0 - abs(_9894.z);
                float _19415;
                do
                {
                    if (_354._m7.z <= 0.0)
                    {
                        _19415 = 0.0;
                        break;
                    }
                    float3 _10010 = fast::normalize(_9894);
                    float _10012 = _10010.z;
                    float _19414;
                    if (_10012 > 0.0)
                    {
                        _19414 = fast::clamp((fast::max(_354._m35 - _9628, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_9628, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_10012 * _354._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _19414 = 1.0;
                    }
                    _19415 = (_9601 * (1.0 - smoothstep(0.0, _354._m7.z, _10012))) * mix(_19414, 1.0, _354._m36);
                    break;
                } while(false);
                float3 _4135 = mix(_4127.xyz, mix((_9928.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_9951 * _9951) * _9951) * _9951) * _9955) * _9955) + (0.5 * powr(_9951, 64.0)))), _354._m6.xyz, float3(fast::max(_19415, _354._m6.w * _354._m30.w))), float3(_19413));
                out.m_3903.x = _4135.x;
                out.m_3903.y = _4135.y;
                out.m_3903.z = _4135.z;
            }
        }
        else
        {
            bool _4148 = (_1055._m14 & 6291456) != 0;
            bool _4154;
            if (_4148)
            {
                _4154 = _3088._m2 >= 0;
            }
            else
            {
                _4154 = _4148;
            }
            bool _4162;
            if (_4154)
            {
                _4162 = _3088._m3 != 0;
            }
            else
            {
                _4162 = _4154;
            }
            float2 _18080;
            if (_4154)
            {
                _18080 = gl_FragCoord.xy / float2(_354._m0.zw);
            }
            else
            {
                _18080 = _18077;
            }
            float2 _18087;
            if (_4162)
            {
                float2 _17679 = _18080;
                _17679.x = 1.0 - _18080.x;
                _18087 = _17679;
            }
            else
            {
                _18087 = _18080;
            }
            bool _4194;
            if (_4154)
            {
                _4194 = (_1055._m14 & 16384) == 16384;
            }
            else
            {
                _4194 = _4154;
            }
            float2 _18088;
            if (_4194)
            {
                float3 _4200 = fast::normalize(_3969._m3);
                float3 _10097 = float3(_18077, 1.0);
                float4 _10098 = _1031.sample(_1031Smplr, _10097.xy, uint(rint(_10097.z)));
                float2 _4232 = (fast::normalize(float3x3(_3969._m4, _3969._m5, _4200) * (((_10098.xyz * 2.0) - float3(1.0)) * float3(_1055._m9, _1055._m9, 1.0))) - _4200).xy * _1055._m23;
                float _4235 = -_4232.y;
                float2 _17682 = _4232;
                _17682.y = _4235;
                float2 _18084;
                if (_4162)
                {
                    _18084 = float2(-_4232.x, _4235);
                }
                else
                {
                    _18084 = _17682;
                }
                _18088 = _18087 + _18084;
            }
            else
            {
                _18088 = _18087;
            }
            float2 _18093;
            if ((_1055._m14 & 32768) == 32768)
            {
                float4 _4278 = _4265.sample(_4265Smplr, (select(_18088, _3969._m6, bool2(_4154)) + float2((float(_354._m11) * _1055._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4284 = (_4278.xy - float2(0.5)) * _1055._m6.y;
                float2 _18094;
                if (_4154)
                {
                    float2 _4291 = dfdx(_3969._m6);
                    float2 _4295 = dfdy(_3969._m6);
                    float _4298 = _4291.x;
                    float _4300 = _4295.y;
                    float _4303 = _4295.x;
                    float _4305 = _4291.y;
                    float _4307 = (_4298 * _4300) - (_4303 * _4305);
                    float2 _18095;
                    if (abs(_4307) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4318 = _4284.x;
                        float _4323 = _4284.y;
                        float2 _4340 = float2((_4300 * _4318) - (_4303 * _4323), (_4298 * _4323) - (_4305 * _4318)) / float2(_4307);
                        float2 _18091;
                        if (_4162)
                        {
                            float2 _17700 = _4340;
                            _17700.x = -_4340.x;
                            _18091 = _17700;
                        }
                        else
                        {
                            _18091 = _4340;
                        }
                        _18095 = _18088 + (_18091 / float2(_354._m0.zw));
                    }
                    else
                    {
                        _18095 = _18088;
                    }
                    _18094 = _18095;
                }
                else
                {
                    _18094 = _18088 + _4284;
                }
                _18093 = _18094;
            }
            else
            {
                _18093 = _18088;
            }
            float4 _18099;
            if (_4154)
            {
                float3 _4370 = float3(_18093, float(_3088._m2));
                _18099 = float4(_3950.sample(_3950Smplr, _4370.xy, uint(rint(_4370.z))).xyz, 1.0);
            }
            else
            {
                float4 _18100;
                if ((_1055._m14 & 33554432) == 33554432)
                {
                    float3 _10168 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
                    float3 _10169 = -_10168;
                    float3 _10124 = fast::normalize(_3969._m0 + _10168);
                    float3 _10129 = faceforward(fast::normalize(_3969._m1), _10124, _3969._m1);
                    float _10134 = fast::clamp(1.0 + dot(_10129, _10124), 0.0, 1.0);
                    float3 _10137 = reflect(_10124, _10129);
                    float4 _10185 = _926.sample(_926Smplr, float3(-_10137.x, _10137.yz));
                    float _10208 = fast::max(dot(_10137, _354._m31.xyz), 0.0);
                    float _10212 = 1.0 - abs(_10137.z);
                    float _18098;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18098 = 0.0;
                            break;
                        }
                        float3 _10267 = fast::normalize(_10137);
                        float _10269 = _10267.z;
                        float _18097;
                        if (_10269 > 0.0)
                        {
                            float _10273 = _10169.z;
                            _18097 = fast::clamp((fast::max(_354._m35 - _10273, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_10273, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_10269 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18097 = 1.0;
                        }
                        _18098 = ((_354._m6.w * _354._m34) * (1.0 - smoothstep(0.0, _354._m7.z, _10269))) * mix(_18097, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _10196 = mix((_10185.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_10208 * _10208) * _10208) * _10208) * _10212) * _10212) + (0.5 * powr(_10208, 64.0)))), _354._m6.xyz, float3(fast::max(_18098, _354._m6.w * _354._m30.w)));
                    _18100 = float4(_10196, mix(0.07999999821186065673828125, 1.0, (((_10134 * _10134) * _10134) * _10134) * _10134));
                }
                else
                {
                    float4 _18096;
                    do
                    {
                        if ((_1055._m14 & 2048) == 2048)
                        {
                            _18096 = mix(_1210.sample(_1210Smplr, _18093), _1214.sample(_1214Smplr, _18093), float4(_1055._m21));
                            break;
                        }
                        _18096 = _1210.sample(_1210Smplr, _18093);
                        break;
                    } while(false);
                    _18100 = _18096;
                }
                _18099 = _18100;
            }
            float4 _4403 = _18099 * _3969._m8;
            float4 _18103;
            if (_354._m26 == 2)
            {
                float3 _18101;
                do
                {
                    int3 _10431 = clamp(int3(floor(((_3969._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _10458 = (((((_10431.z * int(_354._m5._m3.y)) + _10431.y) * int(_354._m5._m3.x)) + _10431.x) * 2) + 1;
                    if (_1405._m0[_10458] < 3)
                    {
                        _18101 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1405._m0[_10458] < 6)
                        {
                            _18101 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1405._m0[_10458] < 9)
                            {
                                _18101 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18101 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10380 = _18101 * (0.5 + dot(_4403.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17712 = _4403;
                _17712.x = _10380.x;
                _17712.y = _10380.y;
                _17712.z = _10380.z;
                _18103 = _17712;
            }
            else
            {
                _18103 = _4403;
            }
            out.m_3903 = _18103;
            if ((_1055._m14 & 65536) == 65536)
            {
                float _10477 = _3979 - _354._m17;
                float _10479 = fast::clamp(_10477 * 0.0078125, 0.0, 1.0);
                float3 _18482;
                float3 _18483;
                float3 _18488;
                if (_10479 < 1.0)
                {
                    float4 _18410;
                    float3 _18411;
                    if ((_1055._m14 & 131072) == 131072)
                    {
                        _18411 = fast::normalize(_3969._m3);
                        _18410 = float4(_18103.xyz, powr(1.0 + _1055._m11, 4.0));
                    }
                    else
                    {
                        float3 _10611 = float3(_18077, 1.0);
                        float3 _10622 = float3(_1055._m9, _1055._m9, 1.0);
                        float3 _10647 = float3(_18077, 2.0);
                        float4 _10648 = _1031.sample(_1031Smplr, _10647.xy, uint(rint(_10647.z)));
                        float3 _10653 = _10648.xyz * _1055._m10;
                        float4 _17718;
                        _17718.x = _10653.x;
                        _17718.y = _10653.y;
                        _17718.z = _10653.z;
                        float2 _10680;
                        _10680.x = _1031.calculate_clamped_lod(_1031Smplr, _18077);
                        _10680.y = _1031.calculate_unclamped_lod(_1031Smplr, _18077);
                        float _10702 = powr(1.0 + (_1055._m11 * _10648.w), 4.0);
                        _18411 = fast::normalize(float3x3(_3969._m4, _3969._m5, _3969._m3) * (((_1031.sample(_1031Smplr, _10611.xy, uint(rint(_10611.z))).xyz * 2.0) - float3(1.0)) * _10622));
                        _18410 = float4(_17718.xyz * powr((_10702 + 8.0) / (powr(1.0 + _1055._m11, 4.0) + 8.0), 0.4545454680919647216796875), _10702 * fast::min(1.0 / (1.0 + (_10702 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _10611.xy, uint(rint(_10611.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _10622), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10702 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _10611.xy, uint(rint(_10611.z)), level(fast::max(1.0, _10680.x))).xyz * 2.0) - float3(1.0)) * _10622), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10773 = powr(fast::max(_18410.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _17733;
                    _17733.x = _10773.x;
                    _17733.y = _10773.y;
                    _17733.z = _10773.z;
                    float _10781 = fract(sin(dot(_3969._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10491 = sin(_10781);
                    float _10493 = cos(_10781);
                    float3 _10896 = fast::normalize(_3969._m1);
                    float _10917 = 0.5 * _10896.z;
                    float4 _10955 = _1494.sample(_1494Smplr, _3969._m7);
                    float4 _10962 = _1494.sample(_1494Smplr, _3969._m7);
                    float _10927 = fast::max(0.25, _10955.y) * (1.0 - (_10962.x * _354._m16));
                    float3 _18413;
                    _18413 = float3(0.0);
                    for (int _18412 = 0; _18412 < _354._m27; )
                    {
                        float3 _11015 = (_354._m29[_18412]._m1.xyz * _354._m29[_18412]._m1.w) * _354._m13;
                        _18413 += (powr(fast::max(mix(float3(dot(_11015, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11015, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_18412]._m0.z, 0.0));
                        _18412++;
                        continue;
                    }
                    float3 _10950 = (powr(fast::max((powr(float3(2.0) + _926.sample(_926Smplr, _10896, level(6.0)).xyz, float3(2.0)) * float3(_354._m12)) * _10927, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10917)) + (((_18413 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_10927), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10917));
                    float3 _18425;
                    float3 _18428;
                    if (_354._m23 == 0)
                    {
                        int3 _11056 = clamp(int3(floor(((_3969._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                        int _11077 = ((((_11056.z * int(_354._m5._m3.y)) + _11056.y) * int(_354._m5._m3.x)) + _11056.x) * 2;
                        int _11083 = _11077 + 1;
                        float3 _18426;
                        float3 _18429;
                        _18429 = float3(0.0);
                        _18426 = float3(0.0);
                        float3 _19171;
                        float3 _19172;
                        for (int _18414 = 0; _18414 < _1405._m0[_11083]; _18429 = _19172, _18426 = _19171, _18414++)
                        {
                            int _10826 = _1405._m0[_11077] + _18414;
                            do
                            {
                                float3 _11123 = _3051._m1[_1422._m0[_10826]]._m0.xyz - _3969._m0;
                                float _11132 = fast::clamp(1.0 - (length(_11123) / _3051._m1[_1422._m0[_10826]]._m0.w), 0.0, 1.0);
                                if (_11132 <= 0.0)
                                {
                                    _19172 = _18429;
                                    _19171 = _18426;
                                    break;
                                }
                                float3 _11146 = fast::normalize(_354._m2 * float4(_11123, 0.0)).xyz;
                                bool _11157 = _1055._m14 != 0;
                                float _11161 = dot(_11146, _18411);
                                float _18987;
                                if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _11157)
                                {
                                    _18987 = abs(_11161);
                                }
                                else
                                {
                                    _18987 = fast::max(0.0, _11161);
                                }
                                if ((_11132 * _18987) <= 0.0)
                                {
                                    _19172 = _18429;
                                    _19171 = _18426;
                                    break;
                                }
                                float3 _11253 = (_3051._m1[_1422._m0[_10826]]._m1.xyz * _3051._m1[_1422._m0[_10826]]._m1.w) * _354._m13;
                                float3 _11266 = powr(fast::max(mix(float3(dot(_11253, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11253, float3(_354._m14)) * _11132, float3(0.0)), float3(2.2000000476837158203125));
                                float _19045;
                                do
                                {
                                    if (_3051._m1[_1422._m0[_10826]]._m2.x < 0.0)
                                    {
                                        _19045 = 1.0;
                                        break;
                                    }
                                    float2 _11329 = float2(int2(_2229.get_width(), _2229.get_height()));
                                    float2 _11336 = _3051._m1[_1422._m0[_10826]]._m2 / _11329;
                                    float3 _11346 = _3969._m0 - _3051._m1[_1422._m0[_10826]]._m0.xyz;
                                    float _11358 = ((_3051._m1[_1422._m0[_10826]]._m0.w * 3.0) * (length(_11346) / _3051._m1[_1422._m0[_10826]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11380 = (_3969._m0 + ((_3969._m1 * _11358) * (1.0 - fast::max(dot(_3969._m1, fast::normalize(-_11346)), 0.0)))) - _3051._m1[_1422._m0[_10826]]._m0.xyz;
                                    float _11386 = length(_11380) / _3051._m1[_1422._m0[_10826]]._m0.w;
                                    float3 _11517 = abs(_11380);
                                    float _11519 = _11517.x;
                                    float _11521 = _11517.y;
                                    bool _11522 = _11519 >= _11521;
                                    bool _11530;
                                    if (_11522)
                                    {
                                        _11530 = _11519 >= _11517.z;
                                    }
                                    else
                                    {
                                        _11530 = _11522;
                                    }
                                    int _18990;
                                    if (_11530)
                                    {
                                        _18990 = (_11380.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11556 = _11521 >= _11519;
                                        bool _11564;
                                        if (_11556)
                                        {
                                            _11564 = _11521 >= _11517.z;
                                        }
                                        else
                                        {
                                            _11564 = _11556;
                                        }
                                        int _18992;
                                        if (_11564)
                                        {
                                            _18992 = (_11380.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18992 = (_11380.z > 0.0) ? 4 : 5;
                                        }
                                        _18990 = _18992;
                                    }
                                    float3 _18995;
                                    float3 _19000;
                                    if (_18990 == 0)
                                    {
                                        _19000 = float3(0.0, -1.0, 0.0);
                                        _18995 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18996;
                                        float3 _19001;
                                        if (_18990 == 1)
                                        {
                                            _19001 = float3(0.0, -1.0, 0.0);
                                            _18996 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18997;
                                            float3 _19002;
                                            if (_18990 == 2)
                                            {
                                                _19002 = float3(0.0, 0.0, 1.0);
                                                _18997 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11628 = _18990 == 3;
                                                float3 _18998;
                                                if (_11628)
                                                {
                                                    _18998 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18998 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18990 == 4));
                                                }
                                                _19002 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11628));
                                                _18997 = _18998;
                                            }
                                            _19001 = _19002;
                                            _18996 = _18997;
                                        }
                                        _19000 = _19001;
                                        _18995 = _18996;
                                    }
                                    float2 _11398 = float2(0.5) / _11329;
                                    float2 _11401 = _11336 + _11398;
                                    float2 _11407 = (_11336 + float2(0.03125)) - _11398;
                                    float _11414 = _11132 * fast::clamp(1.0 - (_3979 * 0.00048828125), 0.0, 1.0);
                                    int _19005;
                                    if (_11414 > 0.300000011920928955078125)
                                    {
                                        _19005 = 1;
                                    }
                                    else
                                    {
                                        _19005 = (_11414 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11427 = max(1, (_354._m18 / _19005));
                                    float _19007;
                                    _19007 = 0.0;
                                    float _11501;
                                    for (int _19006 = 0; _19006 < _11427; _19007 = _11501, _19006++)
                                    {
                                        float3 _11473 = _11380 + (((_18995 * ((_10493 * _2496[_19006].x) - (_10491 * _2496[_19006].y))) - (_19000 * ((_10491 * _2496[_19006].x) + (_10493 * _2496[_19006].y)))) * _11358);
                                        float3 _11645 = abs(_11473);
                                        float _11647 = _11645.x;
                                        float _11649 = _11645.y;
                                        bool _11650 = _11647 >= _11649;
                                        bool _11658;
                                        if (_11650)
                                        {
                                            _11658 = _11647 >= _11645.z;
                                        }
                                        else
                                        {
                                            _11658 = _11650;
                                        }
                                        float _19008;
                                        float _19013;
                                        float _19018;
                                        int _19023;
                                        if (_11658)
                                        {
                                            bool _11664 = _11473.x > 0.0;
                                            float _19009;
                                            if (_11664)
                                            {
                                                _19009 = -_11473.z;
                                            }
                                            else
                                            {
                                                _19009 = _11473.z;
                                            }
                                            _19023 = _11664 ? 0 : 1;
                                            _19018 = _11647;
                                            _19013 = -_11473.y;
                                            _19008 = _19009;
                                        }
                                        else
                                        {
                                            bool _11684 = _11649 >= _11647;
                                            bool _11692;
                                            if (_11684)
                                            {
                                                _11692 = _11649 >= _11645.z;
                                            }
                                            else
                                            {
                                                _11692 = _11684;
                                            }
                                            float _19010;
                                            float _19015;
                                            float _19020;
                                            int _19025;
                                            if (_11692)
                                            {
                                                bool _11698 = _11473.y > 0.0;
                                                float _19016;
                                                if (_11698)
                                                {
                                                    _19016 = _11473.z;
                                                }
                                                else
                                                {
                                                    _19016 = -_11473.z;
                                                }
                                                _19025 = _11698 ? 2 : 3;
                                                _19020 = _11649;
                                                _19015 = _19016;
                                                _19010 = _11473.x;
                                            }
                                            else
                                            {
                                                bool _11716 = _11473.z > 0.0;
                                                float _19012;
                                                if (_11716)
                                                {
                                                    _19012 = _11473.x;
                                                }
                                                else
                                                {
                                                    _19012 = -_11473.x;
                                                }
                                                _19025 = _11716 ? 4 : 5;
                                                _19020 = _11645.z;
                                                _19015 = -_11473.y;
                                                _19010 = _19012;
                                            }
                                            _19023 = _19025;
                                            _19018 = _19020;
                                            _19013 = _19015;
                                            _19008 = _19010;
                                        }
                                        float2 _11741 = (float2(_19008, _19013) / float2(2.0 * _19018)) + float2(0.5);
                                        _11741.y = 1.0 - _11741.y;
                                        float3 _11497 = float3(fast::clamp(_11336 + (_11741 * float2(0.03125)), _11401, _11407), _11386);
                                        float _19028;
                                        do
                                        {
                                            if (_19023 == 0)
                                            {
                                                _19028 = _2229.sample_compare(_2229Smplr, _11497.xy, _11386);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19023 == 1)
                                                {
                                                    _19028 = _2240.sample_compare(_2240Smplr, _11497.xy, _11386);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19023 == 2)
                                                    {
                                                        _19028 = _2251.sample_compare(_2251Smplr, _11497.xy, _11386);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19023 == 3)
                                                        {
                                                            _19028 = _2262.sample_compare(_2262Smplr, _11497.xy, _11386);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19023 == 4)
                                                            {
                                                                _19028 = _2273.sample_compare(_2273Smplr, _11497.xy, _11386);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19028 = _2280.sample_compare(_2280Smplr, _11497.xy, _11386);
                                                                break;
                                                            }
                                                            break; // unreachable workaround
                                                        }
                                                        break; // unreachable workaround
                                                    }
                                                    break; // unreachable workaround
                                                }
                                                break; // unreachable workaround
                                            }
                                            break; // unreachable workaround
                                        } while(false);
                                        _11501 = _19007 + _19028;
                                    }
                                    _19045 = _19007 / float(_11427);
                                    break;
                                } while(false);
                                if (_19045 <= 0.0)
                                {
                                    _19172 = _18429;
                                    _19171 = _18426;
                                    break;
                                }
                                bool _11194 = !_11157;
                                bool _11200;
                                if (_11194)
                                {
                                    _11200 = _354._m19 != 0;
                                }
                                else
                                {
                                    _11200 = _11194;
                                }
                                float _19158;
                                if (_11200)
                                {
                                    float _19125;
                                    do
                                    {
                                        float3 _11835 = fast::normalize(float3(dot(_11146, _3969._m4), dot(_11146, _3969._m5), dot(_11146, _3969._m3)));
                                        float2 _11848 = ((_11835.xy / float2(fast::max(_11835.z, 0.100000001490116119384765625))) * _4640) * _4640;
                                        float _11854 = length(_11848) / exp2(_3986.y);
                                        float _11956 = fast::clamp((_11854 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11956 <= 0.0)
                                        {
                                            _19125 = 1.0;
                                            break;
                                        }
                                        float3 _11963 = float3(_18077, 1.0);
                                        float4 _11965 = _1031.sample(_1031Smplr, _11963.xy, uint(rint(_11963.z)), level(_3986.y));
                                        float _11966 = _11965.w;
                                        float _11867 = 1.0 - _11966;
                                        float _11870 = _11956 * _11867;
                                        float _11887 = fast::clamp(ceil(((_11854 * _11870) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                        float3 _11904 = float3((_11848 * _11870) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _11867) / float3(_11887);
                                        float _19120;
                                        float3 _19123;
                                        _19123 = float3(_18077, _11966);
                                        _19120 = 0.0;
                                        int _19119 = 0;
                                        for (;;)
                                        {
                                            bool _11916 = _19119 < int(_11887);
                                            bool _11922;
                                            if (_11916)
                                            {
                                                _11922 = (_19120 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11922 = _11916;
                                            }
                                            if (_11922)
                                            {
                                                float3 _11926 = _19123 + _11904;
                                                float3 _11973 = float3(_11926.xy, 1.0);
                                                _19123 = _11926;
                                                _19120 = fast::max(_19120, _1031.sample(_1031Smplr, _11973.xy, uint(rint(_11973.z)), level(_3986.y)).w - _11926.z);
                                                _19119++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19125 = fast::clamp(1.0 - (_19120 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11207 = _19045 * _19125;
                                    if (_11207 <= 0.0)
                                    {
                                        _19172 = _18429;
                                        _19171 = _18426;
                                        break;
                                    }
                                    _19158 = _11207;
                                }
                                else
                                {
                                    _19158 = _19045;
                                }
                                _19172 = _18429 + ((_11266 * _18987) * _19158);
                                _19171 = _18426 + (((_11266 * _19158) * _17733.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11146 + _3974), _18411)), _18410.w));
                                break;
                            } while(false);
                        }
                        _18428 = _18429;
                        _18425 = _18426;
                    }
                    else
                    {
                        _18428 = float3(0.0);
                        _18425 = float3(0.0);
                    }
                    float3 _18424;
                    float3 _18427;
                    _18427 = _18428;
                    _18424 = _18425;
                    spvUnsafeArray<uint4, 4> _10794;
                    float3 _20039;
                    float3 _20040;
                    for (int _18415 = 0; _18415 < _3081._m0; _18427 = _20040, _18424 = _20039, _18415++)
                    {
                        _10794[0] = _3088._m1[0u];
                        _10794[1] = _3088._m1[1u];
                        _10794[2] = _3088._m1[2u];
                        _10794[3] = _3088._m1[3u];
                        if ((_10794[_18415 >> 7][(_18415 >> 5) & 3] & (1u << uint(_18415 & 31))) != 0u)
                        {
                            float3 _18954;
                            float3 _18955;
                            do
                            {
                                float3 _12049 = _3081._m1[_18415]._m0.xyz - _3969._m0;
                                float _12058 = fast::clamp(1.0 - (length(_12049) / _3081._m1[_18415]._m0.w), 0.0, 1.0);
                                if (_12058 <= 0.0)
                                {
                                    _18955 = _18427;
                                    _18954 = _18424;
                                    break;
                                }
                                float3 _12072 = fast::normalize(_354._m2 * float4(_12049, 0.0)).xyz;
                                bool _12083 = _1055._m14 != 0;
                                float _12087 = dot(_12072, _18411);
                                float _18770;
                                if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _12083)
                                {
                                    _18770 = abs(_12087);
                                }
                                else
                                {
                                    _18770 = fast::max(0.0, _12087);
                                }
                                if ((_12058 * _18770) <= 0.0)
                                {
                                    _18955 = _18427;
                                    _18954 = _18424;
                                    break;
                                }
                                float3 _12179 = (_3081._m1[_18415]._m1.xyz * _3081._m1[_18415]._m1.w) * _354._m13;
                                float3 _12192 = powr(fast::max(mix(float3(dot(_12179, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12179, float3(_354._m14)) * _12058, float3(0.0)), float3(2.2000000476837158203125));
                                float _18828;
                                do
                                {
                                    if (_3081._m1[_18415]._m2.x < 0.0)
                                    {
                                        _18828 = 1.0;
                                        break;
                                    }
                                    float2 _12255 = float2(int2(_2229.get_width(), _2229.get_height()));
                                    float2 _12262 = _3081._m1[_18415]._m2 / _12255;
                                    float3 _12272 = _3969._m0 - _3081._m1[_18415]._m0.xyz;
                                    float _12284 = ((_3081._m1[_18415]._m0.w * 3.0) * (length(_12272) / _3081._m1[_18415]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12306 = (_3969._m0 + ((_3969._m1 * _12284) * (1.0 - fast::max(dot(_3969._m1, fast::normalize(-_12272)), 0.0)))) - _3081._m1[_18415]._m0.xyz;
                                    float _12312 = length(_12306) / _3081._m1[_18415]._m0.w;
                                    float3 _12443 = abs(_12306);
                                    float _12445 = _12443.x;
                                    float _12447 = _12443.y;
                                    bool _12448 = _12445 >= _12447;
                                    bool _12456;
                                    if (_12448)
                                    {
                                        _12456 = _12445 >= _12443.z;
                                    }
                                    else
                                    {
                                        _12456 = _12448;
                                    }
                                    int _18773;
                                    if (_12456)
                                    {
                                        _18773 = (_12306.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12482 = _12447 >= _12445;
                                        bool _12490;
                                        if (_12482)
                                        {
                                            _12490 = _12447 >= _12443.z;
                                        }
                                        else
                                        {
                                            _12490 = _12482;
                                        }
                                        int _18775;
                                        if (_12490)
                                        {
                                            _18775 = (_12306.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18775 = (_12306.z > 0.0) ? 4 : 5;
                                        }
                                        _18773 = _18775;
                                    }
                                    float3 _18778;
                                    float3 _18783;
                                    if (_18773 == 0)
                                    {
                                        _18783 = float3(0.0, -1.0, 0.0);
                                        _18778 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18779;
                                        float3 _18784;
                                        if (_18773 == 1)
                                        {
                                            _18784 = float3(0.0, -1.0, 0.0);
                                            _18779 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18780;
                                            float3 _18785;
                                            if (_18773 == 2)
                                            {
                                                _18785 = float3(0.0, 0.0, 1.0);
                                                _18780 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12554 = _18773 == 3;
                                                float3 _18781;
                                                if (_12554)
                                                {
                                                    _18781 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18781 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18773 == 4));
                                                }
                                                _18785 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12554));
                                                _18780 = _18781;
                                            }
                                            _18784 = _18785;
                                            _18779 = _18780;
                                        }
                                        _18783 = _18784;
                                        _18778 = _18779;
                                    }
                                    float2 _12324 = float2(0.5) / _12255;
                                    float2 _12327 = _12262 + _12324;
                                    float2 _12333 = (_12262 + float2(0.03125)) - _12324;
                                    float _12340 = _12058 * fast::clamp(1.0 - (_3979 * 0.00048828125), 0.0, 1.0);
                                    int _18788;
                                    if (_12340 > 0.300000011920928955078125)
                                    {
                                        _18788 = 1;
                                    }
                                    else
                                    {
                                        _18788 = (_12340 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12353 = max(1, (_354._m18 / _18788));
                                    float _18790;
                                    _18790 = 0.0;
                                    float _12427;
                                    for (int _18789 = 0; _18789 < _12353; _18790 = _12427, _18789++)
                                    {
                                        float3 _12399 = _12306 + (((_18778 * ((_10493 * _2496[_18789].x) - (_10491 * _2496[_18789].y))) - (_18783 * ((_10491 * _2496[_18789].x) + (_10493 * _2496[_18789].y)))) * _12284);
                                        float3 _12571 = abs(_12399);
                                        float _12573 = _12571.x;
                                        float _12575 = _12571.y;
                                        bool _12576 = _12573 >= _12575;
                                        bool _12584;
                                        if (_12576)
                                        {
                                            _12584 = _12573 >= _12571.z;
                                        }
                                        else
                                        {
                                            _12584 = _12576;
                                        }
                                        float _18791;
                                        float _18796;
                                        float _18801;
                                        int _18806;
                                        if (_12584)
                                        {
                                            bool _12590 = _12399.x > 0.0;
                                            float _18792;
                                            if (_12590)
                                            {
                                                _18792 = -_12399.z;
                                            }
                                            else
                                            {
                                                _18792 = _12399.z;
                                            }
                                            _18806 = _12590 ? 0 : 1;
                                            _18801 = _12573;
                                            _18796 = -_12399.y;
                                            _18791 = _18792;
                                        }
                                        else
                                        {
                                            bool _12610 = _12575 >= _12573;
                                            bool _12618;
                                            if (_12610)
                                            {
                                                _12618 = _12575 >= _12571.z;
                                            }
                                            else
                                            {
                                                _12618 = _12610;
                                            }
                                            float _18793;
                                            float _18798;
                                            float _18803;
                                            int _18808;
                                            if (_12618)
                                            {
                                                bool _12624 = _12399.y > 0.0;
                                                float _18799;
                                                if (_12624)
                                                {
                                                    _18799 = _12399.z;
                                                }
                                                else
                                                {
                                                    _18799 = -_12399.z;
                                                }
                                                _18808 = _12624 ? 2 : 3;
                                                _18803 = _12575;
                                                _18798 = _18799;
                                                _18793 = _12399.x;
                                            }
                                            else
                                            {
                                                bool _12642 = _12399.z > 0.0;
                                                float _18795;
                                                if (_12642)
                                                {
                                                    _18795 = _12399.x;
                                                }
                                                else
                                                {
                                                    _18795 = -_12399.x;
                                                }
                                                _18808 = _12642 ? 4 : 5;
                                                _18803 = _12571.z;
                                                _18798 = -_12399.y;
                                                _18793 = _18795;
                                            }
                                            _18806 = _18808;
                                            _18801 = _18803;
                                            _18796 = _18798;
                                            _18791 = _18793;
                                        }
                                        float2 _12667 = (float2(_18791, _18796) / float2(2.0 * _18801)) + float2(0.5);
                                        _12667.y = 1.0 - _12667.y;
                                        float3 _12423 = float3(fast::clamp(_12262 + (_12667 * float2(0.03125)), _12327, _12333), _12312);
                                        float _18811;
                                        do
                                        {
                                            if (_18806 == 0)
                                            {
                                                _18811 = _2229.sample_compare(_2229Smplr, _12423.xy, _12312);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18806 == 1)
                                                {
                                                    _18811 = _2240.sample_compare(_2240Smplr, _12423.xy, _12312);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18806 == 2)
                                                    {
                                                        _18811 = _2251.sample_compare(_2251Smplr, _12423.xy, _12312);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18806 == 3)
                                                        {
                                                            _18811 = _2262.sample_compare(_2262Smplr, _12423.xy, _12312);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18806 == 4)
                                                            {
                                                                _18811 = _2273.sample_compare(_2273Smplr, _12423.xy, _12312);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18811 = _2280.sample_compare(_2280Smplr, _12423.xy, _12312);
                                                                break;
                                                            }
                                                            break; // unreachable workaround
                                                        }
                                                        break; // unreachable workaround
                                                    }
                                                    break; // unreachable workaround
                                                }
                                                break; // unreachable workaround
                                            }
                                            break; // unreachable workaround
                                        } while(false);
                                        _12427 = _18790 + _18811;
                                    }
                                    _18828 = _18790 / float(_12353);
                                    break;
                                } while(false);
                                if (_18828 <= 0.0)
                                {
                                    _18955 = _18427;
                                    _18954 = _18424;
                                    break;
                                }
                                bool _12120 = !_12083;
                                bool _12126;
                                if (_12120)
                                {
                                    _12126 = _354._m19 != 0;
                                }
                                else
                                {
                                    _12126 = _12120;
                                }
                                float _18941;
                                if (_12126)
                                {
                                    float _18908;
                                    do
                                    {
                                        float3 _12761 = fast::normalize(float3(dot(_12072, _3969._m4), dot(_12072, _3969._m5), dot(_12072, _3969._m3)));
                                        float2 _12774 = ((_12761.xy / float2(fast::max(_12761.z, 0.100000001490116119384765625))) * _4640) * _4640;
                                        float _12780 = length(_12774) / exp2(_3986.y);
                                        float _12882 = fast::clamp((_12780 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12882 <= 0.0)
                                        {
                                            _18908 = 1.0;
                                            break;
                                        }
                                        float3 _12889 = float3(_18077, 1.0);
                                        float4 _12891 = _1031.sample(_1031Smplr, _12889.xy, uint(rint(_12889.z)), level(_3986.y));
                                        float _12892 = _12891.w;
                                        float _12793 = 1.0 - _12892;
                                        float _12796 = _12882 * _12793;
                                        float _12813 = fast::clamp(ceil(((_12780 * _12796) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                        float3 _12830 = float3((_12774 * _12796) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _12793) / float3(_12813);
                                        float _18903;
                                        float3 _18906;
                                        _18906 = float3(_18077, _12892);
                                        _18903 = 0.0;
                                        int _18902 = 0;
                                        for (;;)
                                        {
                                            bool _12842 = _18902 < int(_12813);
                                            bool _12848;
                                            if (_12842)
                                            {
                                                _12848 = (_18903 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12848 = _12842;
                                            }
                                            if (_12848)
                                            {
                                                float3 _12852 = _18906 + _12830;
                                                float3 _12899 = float3(_12852.xy, 1.0);
                                                _18906 = _12852;
                                                _18903 = fast::max(_18903, _1031.sample(_1031Smplr, _12899.xy, uint(rint(_12899.z)), level(_3986.y)).w - _12852.z);
                                                _18902++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18908 = fast::clamp(1.0 - (_18903 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12133 = _18828 * _18908;
                                    if (_12133 <= 0.0)
                                    {
                                        _18955 = _18427;
                                        _18954 = _18424;
                                        break;
                                    }
                                    _18941 = _12133;
                                }
                                else
                                {
                                    _18941 = _18828;
                                }
                                _18955 = _18427 + ((_12192 * _18770) * _18941);
                                _18954 = _18424 + (((_12192 * _18941) * _17733.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12072 + _3974), _18411)), _18410.w));
                                break;
                            } while(false);
                            _20040 = _18955;
                            _20039 = _18954;
                        }
                        else
                        {
                            _20040 = _18427;
                            _20039 = _18424;
                        }
                    }
                    float3 _18478;
                    do
                    {
                        float4 _13022 = _1479.sample(_1479Smplr, _3969._m7);
                        float3 _13030 = ((_13022.xyz * 2.0) - float3(1.0)) * _354._m15;
                        float _12948 = length(_13030);
                        if (_12948 == 0.0)
                        {
                            _18478 = _18427;
                            break;
                        }
                        float _12974 = _12948 * ((dot(_3969._m3, fast::normalize(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz) * _13030)) < (-0.25)) ? 0.25 : 1.0);
                        if (_12974 == 0.0)
                        {
                            _18478 = _18427;
                            break;
                        }
                        float3 _12990 = (_3969._m0 * 0.0500000007450580596923828125) + float3(float(_354._m11) * 0.0005000000237487256526947021484375);
                        float3 _13045 = floor(_12990);
                        float3 _13048 = _12990 - _13045;
                        float3 _13056 = (_13048 * _13048) * (float3(3.0) - (_13048 * 2.0));
                        float3 _13130 = fract(_13045 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13139 = _13130 + float3(dot(_13130, _13130.yxz + float3(19.1900005340576171875)));
                        float _13141 = _13139.x;
                        float _13143 = _13139.y;
                        float _13146 = _13139.z;
                        float3 _13173 = fract((_13045 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13182 = _13173 + float3(dot(_13173, _13173.yxz + float3(19.1900005340576171875)));
                        float _13184 = _13182.x;
                        float _13186 = _13182.y;
                        float _13189 = _13182.z;
                        float _13070 = _13056.x;
                        float3 _13216 = fract((_13045 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13225 = _13216 + float3(dot(_13216, _13216.yxz + float3(19.1900005340576171875)));
                        float _13227 = _13225.x;
                        float _13229 = _13225.y;
                        float _13232 = _13225.z;
                        float3 _13259 = fract((_13045 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13268 = _13259 + float3(dot(_13259, _13259.yxz + float3(19.1900005340576171875)));
                        float _13270 = _13268.x;
                        float _13272 = _13268.y;
                        float _13275 = _13268.z;
                        float _13088 = _13056.z;
                        float3 _13302 = fract((_13045 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13311 = _13302 + float3(dot(_13302, _13302.yxz + float3(19.1900005340576171875)));
                        float _13313 = _13311.x;
                        float _13315 = _13311.y;
                        float _13318 = _13311.z;
                        float3 _13345 = fract((_13045 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13354 = _13345 + float3(dot(_13345, _13345.yxz + float3(19.1900005340576171875)));
                        float _13356 = _13354.x;
                        float _13358 = _13354.y;
                        float _13361 = _13354.z;
                        float3 _13388 = fract((_13045 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13397 = _13388 + float3(dot(_13388, _13388.yxz + float3(19.1900005340576171875)));
                        float _13399 = _13397.x;
                        float _13401 = _13397.y;
                        float _13404 = _13397.z;
                        float3 _13431 = fract((_13045 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13440 = _13431 + float3(dot(_13431, _13431.yxz + float3(19.1900005340576171875)));
                        float _13442 = _13440.x;
                        float _13444 = _13440.y;
                        float _13447 = _13440.z;
                        float _13125 = mix(mix(mix(dot(_13048, float3(-1.0) + (fract(float3((_13141 + _13143) * _13146, (_13141 + _13146) * _13143, (_13143 + _13146) * _13141)) * 2.0)), dot(_13048 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13184 + _13186) * _13189, (_13184 + _13189) * _13186, (_13186 + _13189) * _13184)) * 2.0)), _13070), mix(dot(_13048 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13227 + _13229) * _13232, (_13227 + _13232) * _13229, (_13229 + _13232) * _13227)) * 2.0)), dot(_13048 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13270 + _13272) * _13275, (_13270 + _13275) * _13272, (_13272 + _13275) * _13270)) * 2.0)), _13070), _13088), mix(mix(dot(_13048 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13313 + _13315) * _13318, (_13313 + _13318) * _13315, (_13315 + _13318) * _13313)) * 2.0)), dot(_13048 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13356 + _13358) * _13361, (_13356 + _13361) * _13358, (_13358 + _13361) * _13356)) * 2.0)), _13070), mix(dot(_13048 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_13399 + _13401) * _13404, (_13399 + _13404) * _13401, (_13401 + _13404) * _13399)) * 2.0)), dot(_13048 - float3(1.0), float3(-1.0) + (fract(float3((_13442 + _13444) * _13447, (_13442 + _13447) * _13444, (_13444 + _13447) * _13442)) * 2.0)), _13070), _13088), _13056.y);
                        _18478 = _18427 + fast::max(float3(0.0), ((_10950 + _18427) * _12974) * fast::clamp(powr(1.019999980926513671875 - abs(_13125), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _13497 = (_1055._m7 & 112) != int(0u);
                    bool _13501 = (_1055._m7 & 8) != int(0u);
                    bool _13504 = _1055._m14 != 0;
                    float _13642 = 1.0 - fast::clamp(_10477 * 0.001953125, 0.0, 1.0);
                    float3 _18480;
                    float3 _18481;
                    _18481 = _18478;
                    _18480 = _18424;
                    float3 _20053;
                    float3 _20054;
                    float _20209;
                    float _18628;
                    for (int _18479 = 0; _18479 < _354._m27; _18628 = _20209, _18481 = _20054, _18480 = _20053, _18479++)
                    {
                        float3 _13526 = fast::normalize(_354._m2 * float4(_354._m29[_18479]._m0.xyz, 0.0)).xyz;
                        float _13530 = dot(_13526, _18411);
                        float _18596;
                        if ((_13497 || _13501) || _13504)
                        {
                            _18596 = abs(_13530);
                        }
                        else
                        {
                            _18596 = fast::max(0.0, _13530);
                        }
                        if (_18596 <= 0.0)
                        {
                            _20209 = _18628;
                            _20054 = _18481;
                            _20053 = _18480;
                            continue;
                        }
                        float _18662;
                        if (_354._m29[_18479]._m5 > 0.0)
                        {
                            float _13686 = mix(1.0, _1671.sample(_1671Smplr, (((_3969._m0.xy + (_354._m41.xy * (_354._m41.z - _3969._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_18479]._m5 * fast::clamp(1.0 - ((_3969._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                            if (_13686 <= 0.0)
                            {
                                _20209 = _18628;
                                _20054 = _18481;
                                _20053 = _18480;
                                continue;
                            }
                            _18662 = _13686;
                        }
                        else
                        {
                            _18662 = 1.0;
                        }
                        float _18623;
                        do
                        {
                            if (_354._m29[_18479]._m3 == 0)
                            {
                                _18623 = 1.0;
                                break;
                            }
                            float2 _13738 = float2(1.0) / float2(int3(_1787.get_width(), _1787.get_height(), _1787.get_array_size()).xy);
                            bool _18615;
                            float _18624;
                            int _18599 = 0;
                            for (;;)
                            {
                                if (_18599 < _354._m29[_18479]._m3)
                                {
                                    int _13821 = _18599 / 4;
                                    int _13823 = spvSMod(_18599, 4);
                                    float4 _13839 = _354._m29[_18479]._m7[_18599] * float4(_3969._m0 + (_10896 * _354._m29[_18479]._m2[_13821][_13823]), 1.0);
                                    float _13842 = _13839.x * 0.5;
                                    float _13843 = _13842 + 0.5;
                                    float _13846 = _13839.y * 0.5;
                                    float _13847 = 0.5 - _13846;
                                    float _13849 = _13839.z;
                                    float3 _13850 = float3(_13843, _13847, _13849);
                                    float _13866 = _13738.x * 2.0;
                                    float _13867 = fast::min(fast::min(_13843, _13847), fast::min(0.5 - _13842, _13846 + 0.5)) - _13866;
                                    if ((isunordered(_13867, 0.0) || _13867 < 0.0))
                                    {
                                        _18599++;
                                        continue;
                                    }
                                    float _13915 = float(_354._m29[_18479]._m4 + _18599);
                                    int _18600;
                                    float _18601;
                                    _18601 = 0.0;
                                    _18600 = -1;
                                    float _18622;
                                    for (; _18600 <= 1; _18601 = _18622, _18600++)
                                    {
                                        _18622 = _18601;
                                        for (int _18620 = -1; _18620 <= 1; )
                                        {
                                            float4 _13942 = float4(_13850.xy + (float2(float(_18600), float(_18620)) * _13738), _13915, _13849);
                                            _18622 += _1787.sample_compare(_1787Smplr, _13942.xy, uint(rint(_13942.z)), _13849);
                                            _18620++;
                                            continue;
                                        }
                                    }
                                    float _13956 = _18601 * 0.111111111938953399658203125;
                                    int _13887 = _18599 + 1;
                                    bool _13893 = _354._m29[_18479]._m6 > 0.0;
                                    float _18602;
                                    if ((_13887 == _354._m29[_18479]._m3) && _13893)
                                    {
                                        _18602 = mix(1.0, _13956, fast::clamp(_13867 / _354._m29[_18479]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _18602 = _13956;
                                    }
                                    float _13763 = _13867 * 10.0;
                                    bool _13765 = _13763 < 1.0;
                                    bool _13772;
                                    if (_13765)
                                    {
                                        _13772 = _13887 < _354._m29[_18479]._m3;
                                    }
                                    else
                                    {
                                        _13772 = _13765;
                                    }
                                    float _18612;
                                    if (_13772)
                                    {
                                        float4 _13981 = _354._m29[_18479]._m7[_13887] * float4(_3969._m0 + (_10896 * _354._m29[_18479]._m2[_13887 / 4][spvSMod(_13887, 4)]), 1.0);
                                        float _13984 = _13981.x * 0.5;
                                        float _13985 = _13984 + 0.5;
                                        float _13988 = _13981.y * 0.5;
                                        float _13989 = 0.5 - _13988;
                                        float _13991 = _13981.z;
                                        float3 _13992 = float3(_13985, _13989, _13991);
                                        float _14009 = fast::min(fast::min(_13985, _13989), fast::min(0.5 - _13984, _13988 + 0.5)) - _13866;
                                        float _18613;
                                        if (_14009 >= 0.0)
                                        {
                                            float _14057 = float(_354._m29[_18479]._m4 + _13887);
                                            int _18607;
                                            float _18608;
                                            _18608 = 0.0;
                                            _18607 = -1;
                                            float _18619;
                                            for (; _18607 <= 1; _18608 = _18619, _18607++)
                                            {
                                                _18619 = _18608;
                                                for (int _18617 = -1; _18617 <= 1; )
                                                {
                                                    float4 _14084 = float4(_13992.xy + (float2(float(_18607), float(_18617)) * _13738), _14057, _13991);
                                                    _18619 += _1787.sample_compare(_1787Smplr, _14084.xy, uint(rint(_14084.z)), _13991);
                                                    _18617++;
                                                    continue;
                                                }
                                            }
                                            float _14098 = _18608 * 0.111111111938953399658203125;
                                            float _18609;
                                            if (((_18599 + 2) == _354._m29[_18479]._m3) && _13893)
                                            {
                                                _18609 = mix(1.0, _14098, fast::clamp(_14009 / _354._m29[_18479]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _18609 = _14098;
                                            }
                                            _18613 = mix(_18609, _18602, _13763);
                                        }
                                        else
                                        {
                                            float _18614;
                                            if (_13893)
                                            {
                                                _18614 = mix(1.0, _18602, _13763);
                                            }
                                            else
                                            {
                                                _18614 = _18602;
                                            }
                                            _18613 = _18614;
                                        }
                                        _18612 = _18613;
                                    }
                                    else
                                    {
                                        _18612 = _18602;
                                    }
                                    _18624 = _18612;
                                    _18615 = true;
                                    break;
                                }
                                else
                                {
                                    _18624 = _18628;
                                    _18615 = false;
                                    break;
                                }
                            }
                            if (_18615)
                            {
                                _18623 = _18624;
                                break;
                            }
                            _18623 = 1.0;
                            break;
                        } while(false);
                        float _13572 = _18662 * _18623;
                        if (_13572 <= 0.0)
                        {
                            _20209 = _18623;
                            _20054 = _18481;
                            _20053 = _18480;
                            continue;
                        }
                        bool _13578 = !_13504;
                        bool _13584;
                        if (_13578)
                        {
                            _13584 = _354._m19 != 0;
                        }
                        else
                        {
                            _13584 = _13578;
                        }
                        bool _13590;
                        if (_13584)
                        {
                            _13590 = _4640 != 0.0;
                        }
                        else
                        {
                            _13590 = _13584;
                        }
                        float _18760;
                        if (_13590 && (_13642 > 0.0))
                        {
                            float _18715;
                            do
                            {
                                float3 _14136 = fast::normalize(float3(dot(_13526, _3969._m4), dot(_13526, _3969._m5), dot(_13526, _3969._m3)));
                                float2 _14149 = ((_14136.xy / float2(fast::max(_14136.z, 0.100000001490116119384765625))) * _4640) * _4640;
                                float _14155 = length(_14149) / exp2(_3986.y);
                                float _14257 = fast::clamp((_14155 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14257 <= 0.0)
                                {
                                    _18715 = 1.0;
                                    break;
                                }
                                float3 _14264 = float3(_18077, 1.0);
                                float4 _14266 = _1031.sample(_1031Smplr, _14264.xy, uint(rint(_14264.z)), level(_3986.y));
                                float _14267 = _14266.w;
                                float _14168 = 1.0 - _14267;
                                float _14171 = _14257 * _14168;
                                float _14188 = fast::clamp(ceil(((_14155 * _14171) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                float3 _14205 = float3((_14149 * _14171) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _14168) / float3(_14188);
                                float _18710;
                                float3 _18713;
                                _18713 = float3(_18077, _14267);
                                _18710 = 0.0;
                                int _18709 = 0;
                                for (;;)
                                {
                                    bool _14217 = _18709 < int(_14188);
                                    bool _14223;
                                    if (_14217)
                                    {
                                        _14223 = (_18710 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14223 = _14217;
                                    }
                                    if (_14223)
                                    {
                                        float3 _14227 = _18713 + _14205;
                                        float3 _14274 = float3(_14227.xy, 1.0);
                                        _18713 = _14227;
                                        _18710 = fast::max(_18710, _1031.sample(_1031Smplr, _14274.xy, uint(rint(_14274.z)), level(_3986.y)).w - _14227.z);
                                        _18709++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _18715 = fast::clamp(1.0 - (_18710 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _13602 = _13572 * mix(1.0, _18715, _13642);
                            if (_13602 <= 0.0)
                            {
                                _20209 = _18623;
                                _20054 = _18481;
                                _20053 = _18480;
                                continue;
                            }
                            _18760 = _13602;
                        }
                        else
                        {
                            _18760 = _13572;
                        }
                        float3 _14297 = (_354._m29[_18479]._m1.xyz * _354._m29[_18479]._m1.w) * _354._m13;
                        float3 _14310 = powr(fast::max(mix(float3(dot(_14297, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14297, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _20209 = _18623;
                        _20054 = _18481 + ((_14310 * _18596) * _18760);
                        _20053 = _18480 + (((_14310 * _18760) * _17733.xyz) * powr(fast::max(0.0, dot(fast::normalize(_13526 + _3974), _18411)), _18410.w));
                    }
                    _18488 = _18480;
                    _18483 = _18481;
                    _18482 = _10950;
                }
                else
                {
                    _18488 = float3(0.0);
                    _18483 = float3(0.0);
                    _18482 = float3(0.0);
                }
                float3 _18497;
                float3 _18498;
                float3 _18499;
                if (_10479 > 0.0)
                {
                    float3 _10517 = float3(_10479);
                    bool _14362;
                    if (_3908)
                    {
                        _14362 = (_1055._m7 & 120) == 0;
                    }
                    else
                    {
                        _14362 = _3908;
                    }
                    float3 _14365 = fast::normalize(_3969._m1);
                    float3 _18485;
                    _18485 = float3(0.0);
                    float3 _20055;
                    for (int _18484 = 0; _18484 < _354._m27; _18485 = _20055, _18484++)
                    {
                        float _14378 = dot(_354._m29[_18484]._m0.xyz, _14365);
                        float _18574;
                        if (_14362)
                        {
                            _18574 = fast::max(0.0, _14378);
                        }
                        else
                        {
                            _18574 = abs(_14378);
                        }
                        if (_18574 <= 0.0)
                        {
                            _20055 = _18485;
                            continue;
                        }
                        float _18576;
                        if (_354._m29[_18484]._m5 > 0.0)
                        {
                            _18576 = mix(1.0, _1671.sample(_1671Smplr, (((_3969._m0.xy + (_354._m41.xy * (_354._m41.z - _3969._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_18484]._m5 * fast::clamp(1.0 - ((_3969._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _18576 = 1.0;
                        }
                        float _18589;
                        if (_18576 > 0.0)
                        {
                            float _18579;
                            do
                            {
                                int _14494 = _354._m29[_18484]._m3 - 1;
                                if (_14494 < 0)
                                {
                                    _18579 = 1.0;
                                    break;
                                }
                                float4 _14575 = _354._m29[_18484]._m7[_14494] * float4(_3969._m0 + (_14365 * _354._m29[_18484]._m2[_14494 / 4][spvSMod(_14494, 4)]), 1.0);
                                float _14578 = _14575.x * 0.5;
                                float _14579 = _14578 + 0.5;
                                float _14582 = _14575.y * 0.5;
                                float _14583 = 0.5 - _14582;
                                float _14585 = _14575.z;
                                float _14603 = fast::min(fast::min(_14579, _14583), fast::min(0.5 - _14578, _14582 + 0.5)) - ((float2(1.0) / float2(int3(_1787.get_width(), _1787.get_height(), _1787.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_14603, 0.0) || _14603 < 0.0))
                                {
                                    _18579 = 1.0;
                                    break;
                                }
                                float4 _14530 = float4(_14579, _14583, float(_354._m29[_18484]._m4 + _14494), _14585);
                                float _14532 = _1787.sample_compare(_1787Smplr, _14530.xy, uint(rint(_14530.z)), _14585);
                                float _18578;
                                if (_354._m29[_18484]._m6 > 0.0)
                                {
                                    _18578 = mix(1.0, _14532, fast::clamp(_14603 / _354._m29[_18484]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18578 = _14532;
                                }
                                _18579 = _18578;
                                break;
                            } while(false);
                            _18589 = _18576 * _18579;
                        }
                        else
                        {
                            _18589 = _18576;
                        }
                        float3 _14625 = (_354._m29[_18484]._m1.xyz * _354._m29[_18484]._m1.w) * _354._m13;
                        _20055 = _18485 + ((powr(fast::max(mix(float3(dot(_14625, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14625, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18574) * _18589);
                    }
                    _18499 = mix(_18482, _3969._m9, _10517);
                    _18498 = mix(_18483, _3969._m10 + _18485, _10517);
                    _18497 = _18488 * (1.0 - _10479);
                }
                else
                {
                    _18499 = _18482;
                    _18498 = _18483;
                    _18497 = _18488;
                }
                float4 _4454 = out.m_3903;
                float3 _14659 = powr(fast::max((powr(fast::max(_4454.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _18499 + _18498, float3(_1055._m19))) + (_18497 * _1055._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3903.x = _14659.x;
                out.m_3903.y = _14659.y;
                out.m_3903.z = _14659.z;
            }
            if ((_1055._m14 & 262144) == 262144)
            {
                float4 _4479 = out.m_3903;
                float3 _4481 = _4479.xyz + (_18103.xyz * _1055._m20);
                out.m_3903.x = _4481.x;
                out.m_3903.y = _4481.y;
                out.m_3903.z = _4481.z;
            }
            float4 _4489 = out.m_3903;
            float4 _18572;
            do
            {
                float _14792 = _354._m6.w * _354._m34;
                float3 _14866 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
                float3 _14867 = -_14866;
                float _14819 = _14867.z;
                float _14823 = fast::min(_14819, _3969._m0.z);
                float _14827 = fast::max(_14819, _3969._m0.z);
                float _14830 = _14827 - _14823;
                float _18549;
                if (_14830 > 1.0)
                {
                    _18549 = ((fast::min(_14827, _354._m35) - fast::min(_14823, _354._m35)) + (_354._m37 * (exp((-fast::max(fast::max(_14823, _354._m35) - _354._m35, 0.0)) / _354._m37) - exp((-fast::max(fast::max(_14827, _354._m35) - _354._m35, 0.0)) / _354._m37)))) / _14830;
                }
                else
                {
                    _18549 = exp((-fast::max((0.5 * (_14823 + _14827)) - _354._m35, 0.0)) / _354._m37);
                }
                float _14806 = _14792 * smoothstep(_354._m7.x, fast::max(_354._m7.y, _354._m7.x + 1.0), _3979 * mix(_18549, 1.0, _354._m36));
                float _18554;
                do
                {
                    if (_354._m6.w <= 0.0)
                    {
                        _18554 = 0.0;
                        break;
                    }
                    float _18550;
                    do
                    {
                        if (_354._m28.y <= 0.0)
                        {
                            _18550 = 0.0;
                            break;
                        }
                        _18550 = smoothstep(_354._m28.x, fast::max(_354._m28.y, _354._m28.x + 1.0), distance(_14867, _3969._m0));
                        break;
                    } while(false);
                    float _18553;
                    do
                    {
                        if (_354._m7.w <= 0.0)
                        {
                            _18553 = 0.0;
                            break;
                        }
                        float _18552;
                        _18552 = 0.0;
                        for (int _18551 = 0; _18551 < 16; )
                        {
                            float2 _15034 = mix(_14867.xy, _3969._m0.xy, float2((float(_18551) + 0.5) * 0.0625));
                            float2 _15045 = fast::min(_15034 - _354._m8.xy, _354._m8.zw - _15034);
                            _18552 += (1.0 - smoothstep(0.0, _354._m7.w, fast::min(_15045.x, _15045.y)));
                            _18551++;
                            continue;
                        }
                        _18553 = 1.0 - exp(-(((_18552 * 0.375) * distance(_14867.xy, _3969._m0.xy)) / _354._m7.w));
                        break;
                    } while(false);
                    _18554 = _354._m6.w * fast::max(_18550, _18553);
                    break;
                } while(false);
                float _18561;
                if ((_1055._m14 & 16777216) == 16777216)
                {
                    _18561 = 1.0 - smoothstep(_1055._m24, _1055._m25, _3979);
                }
                else
                {
                    _18561 = 1.0;
                }
                if ((_1055._m14 & 67108864) == 67108864)
                {
                    float3 _14701 = mix(_4489.xyz, _354._m6.xyz, float3(_14806));
                    float4 _17975;
                    _17975.x = _14701.x;
                    _17975.y = _14701.y;
                    _17975.z = _14701.z;
                    float3 _15085 = fast::normalize(_3969._m0 + _14866);
                    float4 _15119 = _926.sample(_926Smplr, float3(-_15085.x, _15085.yz));
                    float _15142 = fast::max(dot(_15085, _354._m31.xyz), 0.0);
                    float _15146 = 1.0 - abs(_15085.z);
                    float _18567;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18567 = 0.0;
                            break;
                        }
                        float3 _15201 = fast::normalize(_15085);
                        float _15203 = _15201.z;
                        float _18566;
                        if (_15203 > 0.0)
                        {
                            _18566 = fast::clamp((fast::max(_354._m35 - _14819, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_14819, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_15203 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18566 = 1.0;
                        }
                        _18567 = (_14792 * (1.0 - smoothstep(0.0, _354._m7.z, _15203))) * mix(_18566, 1.0, _354._m36);
                        break;
                    } while(false);
                    _18572 = float4(mix(_17975.xyz, mix((_15119.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_15142 * _15142) * _15142) * _15142) * _15146) * _15146) + (0.5 * powr(_15142, 64.0)))), _354._m6.xyz, float3(fast::max(_18567, _354._m6.w * _354._m30.w))), float3(_18554)), _4489.w * _18561);
                    break;
                }
                float4 _18573;
                if (_1055._m26 < 0.0)
                {
                    if (_18561 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _14742 = mix(_4489.xyz, _354._m6.xyz, float3(_14806));
                    float4 _17997 = _4489;
                    _17997.x = _14742.x;
                    _17997.y = _14742.y;
                    _17997.z = _14742.z;
                    float3 _15286 = fast::normalize(_3969._m0 + _14866);
                    float4 _15320 = _926.sample(_926Smplr, float3(-_15286.x, _15286.yz));
                    float _15343 = fast::max(dot(_15286, _354._m31.xyz), 0.0);
                    float _15347 = 1.0 - abs(_15286.z);
                    float _18563;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18563 = 0.0;
                            break;
                        }
                        float3 _15402 = fast::normalize(_15286);
                        float _15404 = _15402.z;
                        float _18562;
                        if (_15404 > 0.0)
                        {
                            _18562 = fast::clamp((fast::max(_354._m35 - _14819, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_14819, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_15404 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18562 = 1.0;
                        }
                        _18563 = (_14792 * (1.0 - smoothstep(0.0, _354._m7.z, _15404))) * mix(_18562, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _14755 = mix(_17997.xyz, mix((_15320.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_15343 * _15343) * _15343) * _15343) * _15347) * _15347) + (0.5 * powr(_15343, 64.0)))), _354._m6.xyz, float3(fast::max(_18563, _354._m6.w * _354._m30.w))), float3(_18554));
                    float4 _18010 = _17997;
                    _18010.x = _14755.x;
                    _18010.y = _14755.y;
                    _18010.z = _14755.z;
                    _18573 = _18010;
                }
                else
                {
                    _18573 = mix(float4(_1055._m26, _1055._m26, _1055._m26, _1055._m27), _4489, float4(((1.0 - _14806) * (1.0 - _18554)) * _18561));
                }
                _18572 = _18573;
                break;
            } while(false);
            out.m_3903 = _18572;
        }
        if (_354._m26 == 1)
        {
            float3 _19416;
            do
            {
                int3 _15531 = clamp(int3(floor(((_3969._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                int _15558 = (((((_15531.z * int(_354._m5._m3.y)) + _15531.y) * int(_354._m5._m3.x)) + _15531.x) * 2) + 1;
                if (_1405._m0[_15558] < 3)
                {
                    _19416 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1405._m0[_15558] < 6)
                    {
                        _19416 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1405._m0[_15558] < 9)
                        {
                            _19416 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _19416 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3903.x = _19416.x;
            out.m_3903.y = _19416.y;
            out.m_3903.z = _19416.z;
        }
        break;
    } while(false);
    return out;
}


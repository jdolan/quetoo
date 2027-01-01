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
    float _m31;
    int _m32;
    float4 _m33[2];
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

constant float _18028 = {};
constant float3 _18032 = {};
constant float4 _18042 = {};
constant float4 _20507 = {};

constant spvUnsafeArray<float2, 16> _2496 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3905 [[color(0)]];
    float m_3893 [[color(1)]];
};

struct main0_in
{
    float3 m_3971_m0 [[user(locn0)]];
    float3 m_3971_m1 [[user(locn1)]];
    float3 m_3971_m2 [[user(locn2)]];
    float3 m_3971_m3 [[user(locn3)]];
    float3 m_3971_m4 [[user(locn4)]];
    float3 m_3971_m5 [[user(locn5)]];
    float2 m_3971_m6 [[user(locn6)]];
    float3 m_3971_m7 [[user(locn7)]];
    float4 m_3971_m8 [[user(locn8)]];
    float3 m_3971_m9 [[user(locn9)]];
    float3 m_3971_m10 [[user(locn10)]];
    float m_3971_m11 [[user(locn11)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _352& _354 [[buffer(0)]], constant _3086& _3088 [[buffer(1)]], constant _1053& _1055 [[buffer(2)]], const device _3049& _3051 [[buffer(3)]], const device _3079& _3081 [[buffer(4)]], const device _1403& _1405 [[buffer(5)]], const device _1420& _1422 [[buffer(6)]], texture2d_array<float> _1031 [[texture(0)]], depth2d<float> _2229 [[texture(1)]], depth2d<float> _2240 [[texture(2)]], depth2d<float> _2251 [[texture(3)]], depth2d<float> _2262 [[texture(4)]], depth2d<float> _2273 [[texture(5)]], depth2d<float> _2280 [[texture(6)]], texture3d<float> _1479 [[texture(7)]], texture3d<float> _1494 [[texture(8)]], texturecube<float> _926 [[texture(9)]], texture2d<float> _1210 [[texture(10)]], texture2d<float> _1214 [[texture(11)]], texture2d<float> _4265 [[texture(12)]], texture2d_array<float> _3952 [[texture(13)]], depth2d_array<float> _1787 [[texture(14)]], texture2d<float> _1671 [[texture(15)]], sampler _1031Smplr [[sampler(0)]], sampler _2229Smplr [[sampler(1)]], sampler _2240Smplr [[sampler(2)]], sampler _2251Smplr [[sampler(3)]], sampler _2262Smplr [[sampler(4)]], sampler _2273Smplr [[sampler(5)]], sampler _2280Smplr [[sampler(6)]], sampler _1479Smplr [[sampler(7)]], sampler _1494Smplr [[sampler(8)]], sampler _926Smplr [[sampler(9)]], sampler _1210Smplr [[sampler(10)]], sampler _1214Smplr [[sampler(11)]], sampler _4265Smplr [[sampler(12)]], sampler _3952Smplr [[sampler(13)]], sampler _1787Smplr [[sampler(14)]], sampler _1671Smplr [[sampler(15)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _273 _3971 = {};
    _3971._m0 = in.m_3971_m0;
    _3971._m1 = in.m_3971_m1;
    _3971._m2 = in.m_3971_m2;
    _3971._m3 = in.m_3971_m3;
    _3971._m4 = in.m_3971_m4;
    _3971._m5 = in.m_3971_m5;
    _3971._m6 = in.m_3971_m6;
    _3971._m7 = in.m_3971_m7;
    _3971._m8 = in.m_3971_m8;
    _3971._m9 = in.m_3971_m9;
    _3971._m10 = in.m_3971_m10;
    _3971._m11 = in.m_3971_m11;
    do
    {
        out.m_3893 = gl_FragCoord.z;
        if (_354._m25 != 0)
        {
            out.m_3905 = float4(1.0);
            break;
        }
        bool _3910 = _1055._m14 == 0;
        bool _3918;
        if (_3910)
        {
            _3918 = (_1055._m7 & 24576) != 0;
        }
        else
        {
            _3918 = _3910;
        }
        bool _3925;
        if (_3918)
        {
            _3925 = (_1055._m7 & 112) == 0;
        }
        else
        {
            _3925 = _3918;
        }
        bool _3931;
        if (_3925)
        {
            _3931 = _3088._m2 >= 0;
        }
        else
        {
            _3931 = _3925;
        }
        if (_3931)
        {
            float2 _3942 = gl_FragCoord.xy / float2(_354._m0.zw);
            float2 _20033;
            if (_3088._m3 != 0)
            {
                float2 _17393 = _3942;
                _17393.x = 1.0 - _3942.x;
                _20033 = _17393;
            }
            else
            {
                _20033 = _3942;
            }
            float3 _3960 = float3(_20033, float(_3088._m2));
            out.m_3905 = float4(_3952.sample(_3952Smplr, _3960.xy, uint(rint(_3960.z))).xyz, 1.0);
            break;
        }
        float _4641;
        float3 _3976 = fast::normalize(-_3971._m2);
        float _3981 = length(_3971._m2);
        float2 _3988;
        _3988.x = _1031.calculate_clamped_lod(_1031Smplr, _3971._m6);
        _3988.y = _1031.calculate_unclamped_lod(_1031Smplr, _3971._m6);
        float2 _18080;
        do
        {
            _4641 = _1055._m12;
            if (_4641 == 0.0)
            {
                _18080 = _3971._m6;
                break;
            }
            float _4840 = 1.0 - fast::clamp((_3981 - _354._m17) * 0.001953125, 0.0, 1.0);
            if (_4840 <= 0.0)
            {
                _18080 = _3971._m6;
                break;
            }
            float3 _4673 = fast::normalize(_3976 * float3x3(_3971._m4, _3971._m5, _3971._m3));
            float2 _4686 = ((_4673.xy / float2(fast::max(_4673.z, 0.100000001490116119384765625))) * _4641) * _4641;
            float _4692 = length(_4686) / exp2(_3988.y);
            float _4696 = fast::clamp((_4692 - 0.5) * 0.666666686534881591796875, 0.0, 1.0) * _4840;
            if (_4696 <= 0.0)
            {
                _18080 = _3971._m6;
                break;
            }
            float _4716 = fast::clamp(ceil(((_4692 * _4696) * 2.0) * _354._m20), 1.0, 64.0 * _354._m20);
            float2 _4726 = (_4686 * _4696) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy));
            float2 _4729 = _4726 / float2(_4716);
            float _4731 = 1.0 / _4716;
            float2 _4741 = _3971._m6 + (_4726 * (1.0 - _1055._m13));
            float3 _4865 = float3(_4741, 1.0);
            float _4858 = 1.0 - _1031.sample(_1031Smplr, _4865.xy, uint(rint(_4865.z)), level(_3988.y)).w;
            float _18066;
            float _18067;
            float _18070;
            float _18072;
            float2 _18076;
            float2 _18078;
            float2 _18078_copy;
            _18078 = _4741;
            _18076 = _4741;
            _18072 = 0.0;
            _18070 = _4858;
            _18067 = _4858;
            _18066 = 0.0;
            for (int _18065 = 0; (_18065 < int(_4716)) && (_18066 < _18067); )
            {
                float2 _4765 = _18078 - _4729;
                float3 _4883 = float3(_4765, 1.0);
                _18078_copy = _18078;
                _18078 = _4765;
                _18076 = _18078_copy;
                _18072 = _18066;
                _18070 = _18067;
                _18067 = 1.0 - _1031.sample(_1031Smplr, _4883.xy, uint(rint(_4883.z)), level(_3988.y)).w;
                _18066 += _4731;
                _18065++;
                continue;
            }
            float _18069;
            float _18071;
            float _18073;
            float _18074;
            float2 _18075;
            float2 _18077;
            _18077 = _18078;
            _18075 = _18076;
            _18074 = _18066;
            _18073 = _18067;
            _18071 = _18072;
            _18069 = _18070;
            for (int _18068 = 0; _18068 < _354._m22; )
            {
                float2 _4786 = _18075 + _18077;
                float2 _4787 = _4786 * 0.5;
                float _4790 = _18071 + _18074;
                float _4791 = _4790 * 0.5;
                float3 _4901 = float3(_4787, 1.0);
                float _4894 = 1.0 - _1031.sample(_1031Smplr, _4901.xy, uint(rint(_4901.z)), level(_3988.y)).w;
                bool _4798 = _4791 < _4894;
                bool2 _20509 = bool2(_4798);
                _18077 = select(_4787, _18077, _20509);
                _18075 = select(_18075, _4787, _20509);
                _18074 = _4798 ? _18074 : _4791;
                _18073 = _4798 ? _18073 : _4894;
                _18071 = _4798 ? _4791 : _18071;
                _18069 = _4798 ? _4894 : _18069;
                _18068++;
                continue;
            }
            float _4814 = _18069 - _18071;
            _18080 = mix(_18075, _18077, float2(fast::clamp(_4814 / fast::max(_4814 - (_18073 - _18074), 9.9999997473787516355514526367188e-06), 0.0, 1.0)));
            break;
        } while(false);
        if (_3910)
        {
            float3 _4911 = float3(_18080, 0.0);
            float4 _4912 = _1031.sample(_1031Smplr, _4911.xy, uint(rint(_4911.z)));
            if ((_1055._m7 & 1024) == 1024)
            {
                if (_4912.w < _1055._m8)
                {
                    discard_fragment();
                }
            }
            float4 _19209;
            if (_354._m26 == 2)
            {
                float3 _19207;
                do
                {
                    int3 _4972 = clamp(int3(floor(((_3971._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _4999 = (((((_4972.z * int(_354._m5._m3.y)) + _4972.y) * int(_354._m5._m3.x)) + _4972.x) * 2) + 1;
                    if (_1405._m0[_4999] < 3)
                    {
                        _19207 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1405._m0[_4999] < 6)
                        {
                            _19207 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1405._m0[_4999] < 9)
                            {
                                _19207 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _19207 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4921 = _19207 * (0.5 + dot(_4912.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17400 = _4912;
                _17400.x = _4921.x;
                _17400.y = _4921.y;
                _17400.z = _4921.z;
                _19209 = _17400;
            }
            else
            {
                _19209 = _4912;
            }
            out.m_3905 = _19209;
            out.m_3905 *= _3971._m8;
            float _5018 = _3981 - _354._m17;
            float _5020 = fast::clamp(_5018 * 0.0078125, 0.0, 1.0);
            float3 _19337;
            float3 _19338;
            float3 _19343;
            float4 _19358;
            float3 _19362;
            if (_5020 < 1.0)
            {
                float4 _19265;
                float3 _19266;
                if ((_1055._m14 & 131072) == 131072)
                {
                    _19266 = fast::normalize(_3971._m3);
                    _19265 = float4(_19209.xyz, powr(1.0 + _1055._m11, 4.0));
                }
                else
                {
                    float3 _5152 = float3(_18080, 1.0);
                    float3 _5163 = float3(_1055._m9, _1055._m9, 1.0);
                    float3 _5188 = float3(_18080, 2.0);
                    float4 _5189 = _1031.sample(_1031Smplr, _5188.xy, uint(rint(_5188.z)));
                    float3 _5194 = _5189.xyz * _1055._m10;
                    float4 _17406;
                    _17406.x = _5194.x;
                    _17406.y = _5194.y;
                    _17406.z = _5194.z;
                    float2 _5221;
                    _5221.x = _1031.calculate_clamped_lod(_1031Smplr, _18080);
                    _5221.y = _1031.calculate_unclamped_lod(_1031Smplr, _18080);
                    float _5243 = powr(1.0 + (_1055._m11 * _5189.w), 4.0);
                    _19266 = fast::normalize(float3x3(_3971._m4, _3971._m5, _3971._m3) * (((_1031.sample(_1031Smplr, _5152.xy, uint(rint(_5152.z))).xyz * 2.0) - float3(1.0)) * _5163));
                    _19265 = float4(_17406.xyz * powr((_5243 + 8.0) / (powr(1.0 + _1055._m11, 4.0) + 8.0), 0.4545454680919647216796875), _5243 * fast::min(1.0 / (1.0 + (_5243 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _5152.xy, uint(rint(_5152.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _5163), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_5243 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _5152.xy, uint(rint(_5152.z)), level(fast::max(1.0, _5221.x))).xyz * 2.0) - float3(1.0)) * _5163), 0.0, 1.0)) - 1.0)))));
                }
                float3 _5314 = powr(fast::max(_19265.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _17421 = _19265;
                _17421.x = _5314.x;
                _17421.y = _5314.y;
                _17421.z = _5314.z;
                float _5322 = fract(sin(dot(_3971._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _5032 = sin(_5322);
                float _5034 = cos(_5322);
                float3 _5437 = fast::normalize(_3971._m1);
                float _5458 = 0.5 * _5437.z;
                float4 _5496 = _1494.sample(_1494Smplr, _3971._m7);
                float4 _5503 = _1494.sample(_1494Smplr, _3971._m7);
                float _5468 = fast::max(0.25, _5496.y) * (1.0 - (_5503.x * _354._m16));
                float3 _19268;
                _19268 = float3(0.0);
                for (int _19267 = 0; _19267 < _354._m27; )
                {
                    float3 _5556 = (_354._m29[_19267]._m1.xyz * _354._m29[_19267]._m1.w) * _354._m13;
                    _19268 += (powr(fast::max(mix(float3(dot(_5556, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5556, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_19267]._m0.z, 0.0));
                    _19267++;
                    continue;
                }
                float3 _5491 = (powr(fast::max((powr(float3(2.0) + _926.sample(_926Smplr, _5437, level(6.0)).xyz, float3(2.0)) * float3(_354._m12)) * _5468, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _5458)) + (((_19268 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_5468), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _5458));
                float3 _19280;
                float3 _19283;
                if (_354._m23 == 0)
                {
                    int3 _5597 = clamp(int3(floor(((_3971._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _5618 = ((((_5597.z * int(_354._m5._m3.y)) + _5597.y) * int(_354._m5._m3.x)) + _5597.x) * 2;
                    int _5624 = _5618 + 1;
                    float3 _19281;
                    float3 _19284;
                    _19284 = float3(0.0);
                    _19281 = float3(0.0);
                    float3 _20001;
                    float3 _20002;
                    for (int _19269 = 0; _19269 < _1405._m0[_5624]; _19284 = _20002, _19281 = _20001, _19269++)
                    {
                        int _5367 = _1405._m0[_5618] + _19269;
                        do
                        {
                            float3 _5664 = _3051._m1[_1422._m0[_5367]]._m0.xyz - _3971._m0;
                            float _5673 = fast::clamp(1.0 - (length(_5664) / _3051._m1[_1422._m0[_5367]]._m0.w), 0.0, 1.0);
                            if (_5673 <= 0.0)
                            {
                                _20002 = _19284;
                                _20001 = _19281;
                                break;
                            }
                            float3 _5687 = fast::normalize(_354._m2 * float4(_5664, 0.0)).xyz;
                            bool _5698 = _1055._m14 != 0;
                            float _5702 = dot(_5687, _19266);
                            float _19817;
                            if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _5698)
                            {
                                _19817 = abs(_5702);
                            }
                            else
                            {
                                _19817 = fast::max(0.0, _5702);
                            }
                            if ((_5673 * _19817) <= 0.0)
                            {
                                _20002 = _19284;
                                _20001 = _19281;
                                break;
                            }
                            float3 _5794 = (_3051._m1[_1422._m0[_5367]]._m1.xyz * _3051._m1[_1422._m0[_5367]]._m1.w) * _354._m13;
                            float3 _5807 = powr(fast::max(mix(float3(dot(_5794, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5794, float3(_354._m14)) * _5673, float3(0.0)), float3(2.2000000476837158203125));
                            float _19875;
                            do
                            {
                                if (_3051._m1[_1422._m0[_5367]]._m2.x < 0.0)
                                {
                                    _19875 = 1.0;
                                    break;
                                }
                                float2 _5870 = float2(int2(_2229.get_width(), _2229.get_height()));
                                float2 _5877 = _3051._m1[_1422._m0[_5367]]._m2 / _5870;
                                float3 _5887 = _3971._m0 - _3051._m1[_1422._m0[_5367]]._m0.xyz;
                                float _5899 = ((_3051._m1[_1422._m0[_5367]]._m0.w * 3.0) * (length(_5887) / _3051._m1[_1422._m0[_5367]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5921 = (_3971._m0 + ((_3971._m1 * _5899) * (1.0 - fast::max(dot(_3971._m1, fast::normalize(-_5887)), 0.0)))) - _3051._m1[_1422._m0[_5367]]._m0.xyz;
                                float _5927 = length(_5921) / _3051._m1[_1422._m0[_5367]]._m0.w;
                                float3 _6058 = abs(_5921);
                                float _6060 = _6058.x;
                                float _6062 = _6058.y;
                                bool _6063 = _6060 >= _6062;
                                bool _6071;
                                if (_6063)
                                {
                                    _6071 = _6060 >= _6058.z;
                                }
                                else
                                {
                                    _6071 = _6063;
                                }
                                int _19820;
                                if (_6071)
                                {
                                    _19820 = (_5921.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6097 = _6062 >= _6060;
                                    bool _6105;
                                    if (_6097)
                                    {
                                        _6105 = _6062 >= _6058.z;
                                    }
                                    else
                                    {
                                        _6105 = _6097;
                                    }
                                    int _19822;
                                    if (_6105)
                                    {
                                        _19822 = (_5921.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19822 = (_5921.z > 0.0) ? 4 : 5;
                                    }
                                    _19820 = _19822;
                                }
                                float3 _19825;
                                float3 _19830;
                                if (_19820 == 0)
                                {
                                    _19830 = float3(0.0, -1.0, 0.0);
                                    _19825 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19826;
                                    float3 _19831;
                                    if (_19820 == 1)
                                    {
                                        _19831 = float3(0.0, -1.0, 0.0);
                                        _19826 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19827;
                                        float3 _19832;
                                        if (_19820 == 2)
                                        {
                                            _19832 = float3(0.0, 0.0, 1.0);
                                            _19827 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6169 = _19820 == 3;
                                            float3 _19828;
                                            if (_6169)
                                            {
                                                _19828 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19828 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19820 == 4));
                                            }
                                            _19832 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6169));
                                            _19827 = _19828;
                                        }
                                        _19831 = _19832;
                                        _19826 = _19827;
                                    }
                                    _19830 = _19831;
                                    _19825 = _19826;
                                }
                                float2 _5939 = float2(0.5) / _5870;
                                float2 _5942 = _5877 + _5939;
                                float2 _5948 = (_5877 + float2(0.03125)) - _5939;
                                float _5955 = _5673 * fast::clamp(1.0 - (_3981 * 0.00048828125), 0.0, 1.0);
                                int _19835;
                                if (_5955 > 0.300000011920928955078125)
                                {
                                    _19835 = 1;
                                }
                                else
                                {
                                    _19835 = (_5955 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5968 = max(1, (_354._m18 / _19835));
                                float _19837;
                                _19837 = 0.0;
                                float _6042;
                                for (int _19836 = 0; _19836 < _5968; _19837 = _6042, _19836++)
                                {
                                    float3 _6014 = _5921 + (((_19825 * ((_5034 * _2496[_19836].x) - (_5032 * _2496[_19836].y))) - (_19830 * ((_5032 * _2496[_19836].x) + (_5034 * _2496[_19836].y)))) * _5899);
                                    float3 _6186 = abs(_6014);
                                    float _6188 = _6186.x;
                                    float _6190 = _6186.y;
                                    bool _6191 = _6188 >= _6190;
                                    bool _6199;
                                    if (_6191)
                                    {
                                        _6199 = _6188 >= _6186.z;
                                    }
                                    else
                                    {
                                        _6199 = _6191;
                                    }
                                    float _19838;
                                    float _19843;
                                    float _19848;
                                    int _19853;
                                    if (_6199)
                                    {
                                        bool _6205 = _6014.x > 0.0;
                                        float _19839;
                                        if (_6205)
                                        {
                                            _19839 = -_6014.z;
                                        }
                                        else
                                        {
                                            _19839 = _6014.z;
                                        }
                                        _19853 = _6205 ? 0 : 1;
                                        _19848 = _6188;
                                        _19843 = -_6014.y;
                                        _19838 = _19839;
                                    }
                                    else
                                    {
                                        bool _6225 = _6190 >= _6188;
                                        bool _6233;
                                        if (_6225)
                                        {
                                            _6233 = _6190 >= _6186.z;
                                        }
                                        else
                                        {
                                            _6233 = _6225;
                                        }
                                        float _19840;
                                        float _19845;
                                        float _19850;
                                        int _19855;
                                        if (_6233)
                                        {
                                            bool _6239 = _6014.y > 0.0;
                                            float _19846;
                                            if (_6239)
                                            {
                                                _19846 = _6014.z;
                                            }
                                            else
                                            {
                                                _19846 = -_6014.z;
                                            }
                                            _19855 = _6239 ? 2 : 3;
                                            _19850 = _6190;
                                            _19845 = _19846;
                                            _19840 = _6014.x;
                                        }
                                        else
                                        {
                                            bool _6257 = _6014.z > 0.0;
                                            float _19842;
                                            if (_6257)
                                            {
                                                _19842 = _6014.x;
                                            }
                                            else
                                            {
                                                _19842 = -_6014.x;
                                            }
                                            _19855 = _6257 ? 4 : 5;
                                            _19850 = _6186.z;
                                            _19845 = -_6014.y;
                                            _19840 = _19842;
                                        }
                                        _19853 = _19855;
                                        _19848 = _19850;
                                        _19843 = _19845;
                                        _19838 = _19840;
                                    }
                                    float2 _6282 = (float2(_19838, _19843) / float2(2.0 * _19848)) + float2(0.5);
                                    _6282.y = 1.0 - _6282.y;
                                    float3 _6038 = float3(fast::clamp(_5877 + (_6282 * float2(0.03125)), _5942, _5948), _5927);
                                    float _19858;
                                    do
                                    {
                                        if (_19853 == 0)
                                        {
                                            _19858 = _2229.sample_compare(_2229Smplr, _6038.xy, _5927);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19853 == 1)
                                            {
                                                _19858 = _2240.sample_compare(_2240Smplr, _6038.xy, _5927);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19853 == 2)
                                                {
                                                    _19858 = _2251.sample_compare(_2251Smplr, _6038.xy, _5927);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19853 == 3)
                                                    {
                                                        _19858 = _2262.sample_compare(_2262Smplr, _6038.xy, _5927);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19853 == 4)
                                                        {
                                                            _19858 = _2273.sample_compare(_2273Smplr, _6038.xy, _5927);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19858 = _2280.sample_compare(_2280Smplr, _6038.xy, _5927);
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
                                    _6042 = _19837 + _19858;
                                }
                                _19875 = _19837 / float(_5968);
                                break;
                            } while(false);
                            if (_19875 <= 0.0)
                            {
                                _20002 = _19284;
                                _20001 = _19281;
                                break;
                            }
                            bool _5735 = !_5698;
                            bool _5741;
                            if (_5735)
                            {
                                _5741 = _354._m19 != 0;
                            }
                            else
                            {
                                _5741 = _5735;
                            }
                            float _19988;
                            if (_5741)
                            {
                                float _19955;
                                do
                                {
                                    float3 _6376 = fast::normalize(float3(dot(_5687, _3971._m4), dot(_5687, _3971._m5), dot(_5687, _3971._m3)));
                                    float2 _6389 = ((_6376.xy / float2(fast::max(_6376.z, 0.100000001490116119384765625))) * _4641) * _4641;
                                    float _6395 = length(_6389) / exp2(_3988.y);
                                    float _6497 = fast::clamp((_6395 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_6497 <= 0.0)
                                    {
                                        _19955 = 1.0;
                                        break;
                                    }
                                    float3 _6504 = float3(_18080, 1.0);
                                    float4 _6506 = _1031.sample(_1031Smplr, _6504.xy, uint(rint(_6504.z)), level(_3988.y));
                                    float _6507 = _6506.w;
                                    float _6408 = 1.0 - _6507;
                                    float _6411 = _6497 * _6408;
                                    float _6428 = fast::clamp(ceil(((_6395 * _6411) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                    float3 _6445 = float3((_6389 * _6411) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _6408) / float3(_6428);
                                    float _19950;
                                    float3 _19953;
                                    _19953 = float3(_18080, _6507);
                                    _19950 = 0.0;
                                    int _19949 = 0;
                                    for (;;)
                                    {
                                        bool _6457 = _19949 < int(_6428);
                                        bool _6463;
                                        if (_6457)
                                        {
                                            _6463 = (_19950 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _6463 = _6457;
                                        }
                                        if (_6463)
                                        {
                                            float3 _6467 = _19953 + _6445;
                                            float3 _6514 = float3(_6467.xy, 1.0);
                                            _19953 = _6467;
                                            _19950 = fast::max(_19950, _1031.sample(_1031Smplr, _6514.xy, uint(rint(_6514.z)), level(_3988.y)).w - _6467.z);
                                            _19949++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19955 = fast::clamp(1.0 - (_19950 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _5748 = _19875 * _19955;
                                if (_5748 <= 0.0)
                                {
                                    _20002 = _19284;
                                    _20001 = _19281;
                                    break;
                                }
                                _19988 = _5748;
                            }
                            else
                            {
                                _19988 = _19875;
                            }
                            _20002 = _19284 + ((_5807 * _19817) * _19988);
                            _20001 = _19281 + (((_5807 * _19988) * _17421.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5687 + _3976), _19266)), _19265.w));
                            break;
                        } while(false);
                    }
                    _19283 = _19284;
                    _19280 = _19281;
                }
                else
                {
                    _19283 = float3(0.0);
                    _19280 = float3(0.0);
                }
                float3 _19279;
                float3 _19282;
                _19282 = _19283;
                _19279 = _19280;
                spvUnsafeArray<uint4, 4> _5335;
                float3 _20222;
                float3 _20223;
                for (int _19270 = 0; _19270 < _3081._m0; _19282 = _20223, _19279 = _20222, _19270++)
                {
                    _5335[0] = _3088._m1[0u];
                    _5335[1] = _3088._m1[1u];
                    _5335[2] = _3088._m1[2u];
                    _5335[3] = _3088._m1[3u];
                    if ((_5335[_19270 >> 7][(_19270 >> 5) & 3] & (1u << uint(_19270 & 31))) != 0u)
                    {
                        float3 _19784;
                        float3 _19785;
                        do
                        {
                            float3 _6590 = _3081._m1[_19270]._m0.xyz - _3971._m0;
                            float _6599 = fast::clamp(1.0 - (length(_6590) / _3081._m1[_19270]._m0.w), 0.0, 1.0);
                            if (_6599 <= 0.0)
                            {
                                _19785 = _19282;
                                _19784 = _19279;
                                break;
                            }
                            float3 _6613 = fast::normalize(_354._m2 * float4(_6590, 0.0)).xyz;
                            bool _6624 = _1055._m14 != 0;
                            float _6628 = dot(_6613, _19266);
                            float _19600;
                            if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _6624)
                            {
                                _19600 = abs(_6628);
                            }
                            else
                            {
                                _19600 = fast::max(0.0, _6628);
                            }
                            if ((_6599 * _19600) <= 0.0)
                            {
                                _19785 = _19282;
                                _19784 = _19279;
                                break;
                            }
                            float3 _6720 = (_3081._m1[_19270]._m1.xyz * _3081._m1[_19270]._m1.w) * _354._m13;
                            float3 _6733 = powr(fast::max(mix(float3(dot(_6720, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _6720, float3(_354._m14)) * _6599, float3(0.0)), float3(2.2000000476837158203125));
                            float _19658;
                            do
                            {
                                if (_3081._m1[_19270]._m2.x < 0.0)
                                {
                                    _19658 = 1.0;
                                    break;
                                }
                                float2 _6796 = float2(int2(_2229.get_width(), _2229.get_height()));
                                float2 _6803 = _3081._m1[_19270]._m2 / _6796;
                                float3 _6813 = _3971._m0 - _3081._m1[_19270]._m0.xyz;
                                float _6825 = ((_3081._m1[_19270]._m0.w * 3.0) * (length(_6813) / _3081._m1[_19270]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _6847 = (_3971._m0 + ((_3971._m1 * _6825) * (1.0 - fast::max(dot(_3971._m1, fast::normalize(-_6813)), 0.0)))) - _3081._m1[_19270]._m0.xyz;
                                float _6853 = length(_6847) / _3081._m1[_19270]._m0.w;
                                float3 _6984 = abs(_6847);
                                float _6986 = _6984.x;
                                float _6988 = _6984.y;
                                bool _6989 = _6986 >= _6988;
                                bool _6997;
                                if (_6989)
                                {
                                    _6997 = _6986 >= _6984.z;
                                }
                                else
                                {
                                    _6997 = _6989;
                                }
                                int _19603;
                                if (_6997)
                                {
                                    _19603 = (_6847.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _7023 = _6988 >= _6986;
                                    bool _7031;
                                    if (_7023)
                                    {
                                        _7031 = _6988 >= _6984.z;
                                    }
                                    else
                                    {
                                        _7031 = _7023;
                                    }
                                    int _19605;
                                    if (_7031)
                                    {
                                        _19605 = (_6847.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _19605 = (_6847.z > 0.0) ? 4 : 5;
                                    }
                                    _19603 = _19605;
                                }
                                float3 _19608;
                                float3 _19613;
                                if (_19603 == 0)
                                {
                                    _19613 = float3(0.0, -1.0, 0.0);
                                    _19608 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _19609;
                                    float3 _19614;
                                    if (_19603 == 1)
                                    {
                                        _19614 = float3(0.0, -1.0, 0.0);
                                        _19609 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _19610;
                                        float3 _19615;
                                        if (_19603 == 2)
                                        {
                                            _19615 = float3(0.0, 0.0, 1.0);
                                            _19610 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _7095 = _19603 == 3;
                                            float3 _19611;
                                            if (_7095)
                                            {
                                                _19611 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _19611 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_19603 == 4));
                                            }
                                            _19615 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_7095));
                                            _19610 = _19611;
                                        }
                                        _19614 = _19615;
                                        _19609 = _19610;
                                    }
                                    _19613 = _19614;
                                    _19608 = _19609;
                                }
                                float2 _6865 = float2(0.5) / _6796;
                                float2 _6868 = _6803 + _6865;
                                float2 _6874 = (_6803 + float2(0.03125)) - _6865;
                                float _6881 = _6599 * fast::clamp(1.0 - (_3981 * 0.00048828125), 0.0, 1.0);
                                int _19618;
                                if (_6881 > 0.300000011920928955078125)
                                {
                                    _19618 = 1;
                                }
                                else
                                {
                                    _19618 = (_6881 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _6894 = max(1, (_354._m18 / _19618));
                                float _19620;
                                _19620 = 0.0;
                                float _6968;
                                for (int _19619 = 0; _19619 < _6894; _19620 = _6968, _19619++)
                                {
                                    float3 _6940 = _6847 + (((_19608 * ((_5034 * _2496[_19619].x) - (_5032 * _2496[_19619].y))) - (_19613 * ((_5032 * _2496[_19619].x) + (_5034 * _2496[_19619].y)))) * _6825);
                                    float3 _7112 = abs(_6940);
                                    float _7114 = _7112.x;
                                    float _7116 = _7112.y;
                                    bool _7117 = _7114 >= _7116;
                                    bool _7125;
                                    if (_7117)
                                    {
                                        _7125 = _7114 >= _7112.z;
                                    }
                                    else
                                    {
                                        _7125 = _7117;
                                    }
                                    float _19621;
                                    float _19626;
                                    float _19631;
                                    int _19636;
                                    if (_7125)
                                    {
                                        bool _7131 = _6940.x > 0.0;
                                        float _19622;
                                        if (_7131)
                                        {
                                            _19622 = -_6940.z;
                                        }
                                        else
                                        {
                                            _19622 = _6940.z;
                                        }
                                        _19636 = _7131 ? 0 : 1;
                                        _19631 = _7114;
                                        _19626 = -_6940.y;
                                        _19621 = _19622;
                                    }
                                    else
                                    {
                                        bool _7151 = _7116 >= _7114;
                                        bool _7159;
                                        if (_7151)
                                        {
                                            _7159 = _7116 >= _7112.z;
                                        }
                                        else
                                        {
                                            _7159 = _7151;
                                        }
                                        float _19623;
                                        float _19628;
                                        float _19633;
                                        int _19638;
                                        if (_7159)
                                        {
                                            bool _7165 = _6940.y > 0.0;
                                            float _19629;
                                            if (_7165)
                                            {
                                                _19629 = _6940.z;
                                            }
                                            else
                                            {
                                                _19629 = -_6940.z;
                                            }
                                            _19638 = _7165 ? 2 : 3;
                                            _19633 = _7116;
                                            _19628 = _19629;
                                            _19623 = _6940.x;
                                        }
                                        else
                                        {
                                            bool _7183 = _6940.z > 0.0;
                                            float _19625;
                                            if (_7183)
                                            {
                                                _19625 = _6940.x;
                                            }
                                            else
                                            {
                                                _19625 = -_6940.x;
                                            }
                                            _19638 = _7183 ? 4 : 5;
                                            _19633 = _7112.z;
                                            _19628 = -_6940.y;
                                            _19623 = _19625;
                                        }
                                        _19636 = _19638;
                                        _19631 = _19633;
                                        _19626 = _19628;
                                        _19621 = _19623;
                                    }
                                    float2 _7208 = (float2(_19621, _19626) / float2(2.0 * _19631)) + float2(0.5);
                                    _7208.y = 1.0 - _7208.y;
                                    float3 _6964 = float3(fast::clamp(_6803 + (_7208 * float2(0.03125)), _6868, _6874), _6853);
                                    float _19641;
                                    do
                                    {
                                        if (_19636 == 0)
                                        {
                                            _19641 = _2229.sample_compare(_2229Smplr, _6964.xy, _6853);
                                            break;
                                        }
                                        else
                                        {
                                            if (_19636 == 1)
                                            {
                                                _19641 = _2240.sample_compare(_2240Smplr, _6964.xy, _6853);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19636 == 2)
                                                {
                                                    _19641 = _2251.sample_compare(_2251Smplr, _6964.xy, _6853);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19636 == 3)
                                                    {
                                                        _19641 = _2262.sample_compare(_2262Smplr, _6964.xy, _6853);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19636 == 4)
                                                        {
                                                            _19641 = _2273.sample_compare(_2273Smplr, _6964.xy, _6853);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _19641 = _2280.sample_compare(_2280Smplr, _6964.xy, _6853);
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
                                    _6968 = _19620 + _19641;
                                }
                                _19658 = _19620 / float(_6894);
                                break;
                            } while(false);
                            if (_19658 <= 0.0)
                            {
                                _19785 = _19282;
                                _19784 = _19279;
                                break;
                            }
                            bool _6661 = !_6624;
                            bool _6667;
                            if (_6661)
                            {
                                _6667 = _354._m19 != 0;
                            }
                            else
                            {
                                _6667 = _6661;
                            }
                            float _19771;
                            if (_6667)
                            {
                                float _19738;
                                do
                                {
                                    float3 _7302 = fast::normalize(float3(dot(_6613, _3971._m4), dot(_6613, _3971._m5), dot(_6613, _3971._m3)));
                                    float2 _7315 = ((_7302.xy / float2(fast::max(_7302.z, 0.100000001490116119384765625))) * _4641) * _4641;
                                    float _7321 = length(_7315) / exp2(_3988.y);
                                    float _7423 = fast::clamp((_7321 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                    if (_7423 <= 0.0)
                                    {
                                        _19738 = 1.0;
                                        break;
                                    }
                                    float3 _7430 = float3(_18080, 1.0);
                                    float4 _7432 = _1031.sample(_1031Smplr, _7430.xy, uint(rint(_7430.z)), level(_3988.y));
                                    float _7433 = _7432.w;
                                    float _7334 = 1.0 - _7433;
                                    float _7337 = _7423 * _7334;
                                    float _7354 = fast::clamp(ceil(((_7321 * _7337) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                    float3 _7371 = float3((_7315 * _7337) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _7334) / float3(_7354);
                                    float _19733;
                                    float3 _19736;
                                    _19736 = float3(_18080, _7433);
                                    _19733 = 0.0;
                                    int _19732 = 0;
                                    for (;;)
                                    {
                                        bool _7383 = _19732 < int(_7354);
                                        bool _7389;
                                        if (_7383)
                                        {
                                            _7389 = (_19733 * 32.0) < 1.0;
                                        }
                                        else
                                        {
                                            _7389 = _7383;
                                        }
                                        if (_7389)
                                        {
                                            float3 _7393 = _19736 + _7371;
                                            float3 _7440 = float3(_7393.xy, 1.0);
                                            _19736 = _7393;
                                            _19733 = fast::max(_19733, _1031.sample(_1031Smplr, _7440.xy, uint(rint(_7440.z)), level(_3988.y)).w - _7393.z);
                                            _19732++;
                                            continue;
                                        }
                                        else
                                        {
                                            break;
                                        }
                                    }
                                    _19738 = fast::clamp(1.0 - (_19733 * 32.0), 0.0, 1.0);
                                    break;
                                } while(false);
                                float _6674 = _19658 * _19738;
                                if (_6674 <= 0.0)
                                {
                                    _19785 = _19282;
                                    _19784 = _19279;
                                    break;
                                }
                                _19771 = _6674;
                            }
                            else
                            {
                                _19771 = _19658;
                            }
                            _19785 = _19282 + ((_6733 * _19600) * _19771);
                            _19784 = _19279 + (((_6733 * _19771) * _17421.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6613 + _3976), _19266)), _19265.w));
                            break;
                        } while(false);
                        _20223 = _19785;
                        _20222 = _19784;
                    }
                    else
                    {
                        _20223 = _19282;
                        _20222 = _19279;
                    }
                }
                float3 _19333;
                do
                {
                    float4 _7563 = _1479.sample(_1479Smplr, _3971._m7);
                    float3 _7571 = ((_7563.xyz * 2.0) - float3(1.0)) * _354._m15;
                    float _7489 = length(_7571);
                    if (_7489 == 0.0)
                    {
                        _19333 = _19282;
                        break;
                    }
                    float _7515 = _7489 * ((dot(_3971._m3, fast::normalize(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz) * _7571)) < (-0.25)) ? 0.25 : 1.0);
                    if (_7515 == 0.0)
                    {
                        _19333 = _19282;
                        break;
                    }
                    float3 _7531 = (_3971._m0 * 0.0500000007450580596923828125) + float3(float(_354._m11) * 0.0005000000237487256526947021484375);
                    float3 _7586 = floor(_7531);
                    float3 _7589 = _7531 - _7586;
                    float3 _7597 = (_7589 * _7589) * (float3(3.0) - (_7589 * 2.0));
                    float3 _7671 = fract(_7586 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7680 = _7671 + float3(dot(_7671, _7671.yxz + float3(19.1900005340576171875)));
                    float _7682 = _7680.x;
                    float _7684 = _7680.y;
                    float _7687 = _7680.z;
                    float3 _7714 = fract((_7586 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7723 = _7714 + float3(dot(_7714, _7714.yxz + float3(19.1900005340576171875)));
                    float _7725 = _7723.x;
                    float _7727 = _7723.y;
                    float _7730 = _7723.z;
                    float _7611 = _7597.x;
                    float3 _7757 = fract((_7586 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7766 = _7757 + float3(dot(_7757, _7757.yxz + float3(19.1900005340576171875)));
                    float _7768 = _7766.x;
                    float _7770 = _7766.y;
                    float _7773 = _7766.z;
                    float3 _7800 = fract((_7586 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7809 = _7800 + float3(dot(_7800, _7800.yxz + float3(19.1900005340576171875)));
                    float _7811 = _7809.x;
                    float _7813 = _7809.y;
                    float _7816 = _7809.z;
                    float _7629 = _7597.z;
                    float3 _7843 = fract((_7586 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7852 = _7843 + float3(dot(_7843, _7843.yxz + float3(19.1900005340576171875)));
                    float _7854 = _7852.x;
                    float _7856 = _7852.y;
                    float _7859 = _7852.z;
                    float3 _7886 = fract((_7586 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7895 = _7886 + float3(dot(_7886, _7886.yxz + float3(19.1900005340576171875)));
                    float _7897 = _7895.x;
                    float _7899 = _7895.y;
                    float _7902 = _7895.z;
                    float3 _7929 = fract((_7586 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7938 = _7929 + float3(dot(_7929, _7929.yxz + float3(19.1900005340576171875)));
                    float _7940 = _7938.x;
                    float _7942 = _7938.y;
                    float _7945 = _7938.z;
                    float3 _7972 = fract((_7586 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _7981 = _7972 + float3(dot(_7972, _7972.yxz + float3(19.1900005340576171875)));
                    float _7983 = _7981.x;
                    float _7985 = _7981.y;
                    float _7988 = _7981.z;
                    float _7666 = mix(mix(mix(dot(_7589, float3(-1.0) + (fract(float3((_7682 + _7684) * _7687, (_7682 + _7687) * _7684, (_7684 + _7687) * _7682)) * 2.0)), dot(_7589 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_7725 + _7727) * _7730, (_7725 + _7730) * _7727, (_7727 + _7730) * _7725)) * 2.0)), _7611), mix(dot(_7589 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7768 + _7770) * _7773, (_7768 + _7773) * _7770, (_7770 + _7773) * _7768)) * 2.0)), dot(_7589 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_7811 + _7813) * _7816, (_7811 + _7816) * _7813, (_7813 + _7816) * _7811)) * 2.0)), _7611), _7629), mix(mix(dot(_7589 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7854 + _7856) * _7859, (_7854 + _7859) * _7856, (_7856 + _7859) * _7854)) * 2.0)), dot(_7589 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_7897 + _7899) * _7902, (_7897 + _7902) * _7899, (_7899 + _7902) * _7897)) * 2.0)), _7611), mix(dot(_7589 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_7940 + _7942) * _7945, (_7940 + _7945) * _7942, (_7942 + _7945) * _7940)) * 2.0)), dot(_7589 - float3(1.0), float3(-1.0) + (fract(float3((_7983 + _7985) * _7988, (_7983 + _7988) * _7985, (_7985 + _7988) * _7983)) * 2.0)), _7611), _7629), _7597.y);
                    _19333 = _19282 + fast::max(float3(0.0), ((_5491 + _19282) * _7515) * fast::clamp(powr(1.019999980926513671875 - abs(_7666), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _8038 = (_1055._m7 & 112) != int(0u);
                bool _8042 = (_1055._m7 & 8) != int(0u);
                bool _8045 = _1055._m14 != 0;
                float _8183 = 1.0 - fast::clamp(_5018 * 0.001953125, 0.0, 1.0);
                float3 _19335;
                float3 _19336;
                _19336 = _19333;
                _19335 = _19279;
                float3 _20236;
                float3 _20237;
                float _20392;
                float _19474;
                for (int _19334 = 0; _19334 < _354._m27; _19474 = _20392, _19336 = _20237, _19335 = _20236, _19334++)
                {
                    float3 _8067 = fast::normalize(_354._m2 * float4(_354._m29[_19334]._m0.xyz, 0.0)).xyz;
                    float _8071 = dot(_8067, _19266);
                    float _19442;
                    if ((_8038 || _8042) || _8045)
                    {
                        _19442 = abs(_8071);
                    }
                    else
                    {
                        _19442 = fast::max(0.0, _8071);
                    }
                    if (_19442 <= 0.0)
                    {
                        _20392 = _19474;
                        _20237 = _19336;
                        _20236 = _19335;
                        continue;
                    }
                    float _19492;
                    if (_354._m29[_19334]._m5 > 0.0)
                    {
                        float _8227 = mix(1.0, _1671.sample(_1671Smplr, (((_3971._m0.xy + (_354._m41.xy * (_354._m41.z - _3971._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_19334]._m5 * fast::clamp(1.0 - ((_3971._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                        if (_8227 <= 0.0)
                        {
                            _20392 = _19474;
                            _20237 = _19336;
                            _20236 = _19335;
                            continue;
                        }
                        _19492 = _8227;
                    }
                    else
                    {
                        _19492 = 1.0;
                    }
                    float _19469;
                    do
                    {
                        if (_354._m29[_19334]._m3 == 0)
                        {
                            _19469 = 1.0;
                            break;
                        }
                        float2 _8279 = float2(1.0) / float2(int3(_1787.get_width(), _1787.get_height(), _1787.get_array_size()).xy);
                        bool _19461;
                        float _19470;
                        int _19445 = 0;
                        for (;;)
                        {
                            if (_19445 < _354._m29[_19334]._m3)
                            {
                                int _8362 = _19445 / 4;
                                int _8364 = spvSMod(_19445, 4);
                                float4 _8380 = _354._m29[_19334]._m7[_19445] * float4(_3971._m0 + (_5437 * _354._m29[_19334]._m2[_8362][_8364]), 1.0);
                                float _8383 = _8380.x * 0.5;
                                float _8384 = _8383 + 0.5;
                                float _8387 = _8380.y * 0.5;
                                float _8388 = 0.5 - _8387;
                                float _8390 = _8380.z;
                                float3 _8391 = float3(_8384, _8388, _8390);
                                float _8407 = _8279.x * 2.0;
                                float _8408 = fast::min(fast::min(_8384, _8388), fast::min(0.5 - _8383, _8387 + 0.5)) - _8407;
                                if ((isunordered(_8408, 0.0) || _8408 < 0.0))
                                {
                                    _19445++;
                                    continue;
                                }
                                float _8456 = float(_354._m29[_19334]._m4 + _19445);
                                int _19446;
                                float _19447;
                                _19447 = 0.0;
                                _19446 = -1;
                                float _19468;
                                for (; _19446 <= 1; _19447 = _19468, _19446++)
                                {
                                    _19468 = _19447;
                                    for (int _19466 = -1; _19466 <= 1; )
                                    {
                                        float4 _8483 = float4(_8391.xy + (float2(float(_19446), float(_19466)) * _8279), _8456, _8390);
                                        _19468 += _1787.sample_compare(_1787Smplr, _8483.xy, uint(rint(_8483.z)), _8390);
                                        _19466++;
                                        continue;
                                    }
                                }
                                float _8497 = _19447 * 0.111111111938953399658203125;
                                int _8428 = _19445 + 1;
                                bool _8434 = _354._m29[_19334]._m6 > 0.0;
                                float _19448;
                                if ((_8428 == _354._m29[_19334]._m3) && _8434)
                                {
                                    _19448 = mix(1.0, _8497, fast::clamp(_8408 / _354._m29[_19334]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _19448 = _8497;
                                }
                                float _8304 = _8408 * 10.0;
                                bool _8306 = _8304 < 1.0;
                                bool _8313;
                                if (_8306)
                                {
                                    _8313 = _8428 < _354._m29[_19334]._m3;
                                }
                                else
                                {
                                    _8313 = _8306;
                                }
                                float _19458;
                                if (_8313)
                                {
                                    float4 _8522 = _354._m29[_19334]._m7[_8428] * float4(_3971._m0 + (_5437 * _354._m29[_19334]._m2[_8428 / 4][spvSMod(_8428, 4)]), 1.0);
                                    float _8525 = _8522.x * 0.5;
                                    float _8526 = _8525 + 0.5;
                                    float _8529 = _8522.y * 0.5;
                                    float _8530 = 0.5 - _8529;
                                    float _8532 = _8522.z;
                                    float3 _8533 = float3(_8526, _8530, _8532);
                                    float _8550 = fast::min(fast::min(_8526, _8530), fast::min(0.5 - _8525, _8529 + 0.5)) - _8407;
                                    float _19459;
                                    if (_8550 >= 0.0)
                                    {
                                        float _8598 = float(_354._m29[_19334]._m4 + _8428);
                                        int _19453;
                                        float _19454;
                                        _19454 = 0.0;
                                        _19453 = -1;
                                        float _19465;
                                        for (; _19453 <= 1; _19454 = _19465, _19453++)
                                        {
                                            _19465 = _19454;
                                            for (int _19463 = -1; _19463 <= 1; )
                                            {
                                                float4 _8625 = float4(_8533.xy + (float2(float(_19453), float(_19463)) * _8279), _8598, _8532);
                                                _19465 += _1787.sample_compare(_1787Smplr, _8625.xy, uint(rint(_8625.z)), _8532);
                                                _19463++;
                                                continue;
                                            }
                                        }
                                        float _8639 = _19454 * 0.111111111938953399658203125;
                                        float _19455;
                                        if (((_19445 + 2) == _354._m29[_19334]._m3) && _8434)
                                        {
                                            _19455 = mix(1.0, _8639, fast::clamp(_8550 / _354._m29[_19334]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _19455 = _8639;
                                        }
                                        _19459 = mix(_19455, _19448, _8304);
                                    }
                                    else
                                    {
                                        float _19460;
                                        if (_8434)
                                        {
                                            _19460 = mix(1.0, _19448, _8304);
                                        }
                                        else
                                        {
                                            _19460 = _19448;
                                        }
                                        _19459 = _19460;
                                    }
                                    _19458 = _19459;
                                }
                                else
                                {
                                    _19458 = _19448;
                                }
                                _19470 = _19458;
                                _19461 = true;
                                break;
                            }
                            else
                            {
                                _19470 = _19474;
                                _19461 = false;
                                break;
                            }
                        }
                        if (_19461)
                        {
                            _19469 = _19470;
                            break;
                        }
                        _19469 = 1.0;
                        break;
                    } while(false);
                    float _8113 = _19492 * _19469;
                    if (_8113 <= 0.0)
                    {
                        _20392 = _19469;
                        _20237 = _19336;
                        _20236 = _19335;
                        continue;
                    }
                    bool _8119 = !_8045;
                    bool _8125;
                    if (_8119)
                    {
                        _8125 = _354._m19 != 0;
                    }
                    else
                    {
                        _8125 = _8119;
                    }
                    bool _8131;
                    if (_8125)
                    {
                        _8131 = _4641 != 0.0;
                    }
                    else
                    {
                        _8131 = _8125;
                    }
                    float _19590;
                    if (_8131 && (_8183 > 0.0))
                    {
                        float _19545;
                        do
                        {
                            float3 _8677 = fast::normalize(float3(dot(_8067, _3971._m4), dot(_8067, _3971._m5), dot(_8067, _3971._m3)));
                            float2 _8690 = ((_8677.xy / float2(fast::max(_8677.z, 0.100000001490116119384765625))) * _4641) * _4641;
                            float _8696 = length(_8690) / exp2(_3988.y);
                            float _8798 = fast::clamp((_8696 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                            if (_8798 <= 0.0)
                            {
                                _19545 = 1.0;
                                break;
                            }
                            float3 _8805 = float3(_18080, 1.0);
                            float4 _8807 = _1031.sample(_1031Smplr, _8805.xy, uint(rint(_8805.z)), level(_3988.y));
                            float _8808 = _8807.w;
                            float _8709 = 1.0 - _8808;
                            float _8712 = _8798 * _8709;
                            float _8729 = fast::clamp(ceil(((_8696 * _8712) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                            float3 _8746 = float3((_8690 * _8712) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _8709) / float3(_8729);
                            float _19540;
                            float3 _19543;
                            _19543 = float3(_18080, _8808);
                            _19540 = 0.0;
                            int _19539 = 0;
                            for (;;)
                            {
                                bool _8758 = _19539 < int(_8729);
                                bool _8764;
                                if (_8758)
                                {
                                    _8764 = (_19540 * 32.0) < 1.0;
                                }
                                else
                                {
                                    _8764 = _8758;
                                }
                                if (_8764)
                                {
                                    float3 _8768 = _19543 + _8746;
                                    float3 _8815 = float3(_8768.xy, 1.0);
                                    _19543 = _8768;
                                    _19540 = fast::max(_19540, _1031.sample(_1031Smplr, _8815.xy, uint(rint(_8815.z)), level(_3988.y)).w - _8768.z);
                                    _19539++;
                                    continue;
                                }
                                else
                                {
                                    break;
                                }
                            }
                            _19545 = fast::clamp(1.0 - (_19540 * 32.0), 0.0, 1.0);
                            break;
                        } while(false);
                        float _8143 = _8113 * mix(1.0, _19545, _8183);
                        if (_8143 <= 0.0)
                        {
                            _20392 = _19469;
                            _20237 = _19336;
                            _20236 = _19335;
                            continue;
                        }
                        _19590 = _8143;
                    }
                    else
                    {
                        _19590 = _8113;
                    }
                    float3 _8838 = (_354._m29[_19334]._m1.xyz * _354._m29[_19334]._m1.w) * _354._m13;
                    float3 _8851 = powr(fast::max(mix(float3(dot(_8838, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8838, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _20392 = _19469;
                    _20237 = _19336 + ((_8851 * _19442) * _19590);
                    _20236 = _19335 + (((_8851 * _19590) * _17421.xyz) * powr(fast::max(0.0, dot(fast::normalize(_8067 + _3976), _19266)), _19265.w));
                }
                _19362 = _19266;
                _19358 = _17421;
                _19343 = _19335;
                _19338 = _19336;
                _19337 = _5491;
            }
            else
            {
                _19362 = _18032;
                _19358 = _18042;
                _19343 = float3(0.0);
                _19338 = float3(0.0);
                _19337 = float3(0.0);
            }
            float3 _19352;
            float3 _19353;
            float3 _19354;
            if (_5020 > 0.0)
            {
                float3 _5058 = float3(_5020);
                bool _8903;
                if (_3910)
                {
                    _8903 = (_1055._m7 & 120) == 0;
                }
                else
                {
                    _8903 = _3910;
                }
                float3 _8906 = fast::normalize(_3971._m1);
                float3 _19340;
                _19340 = float3(0.0);
                float3 _20238;
                for (int _19339 = 0; _19339 < _354._m27; _19340 = _20238, _19339++)
                {
                    float _8919 = dot(_354._m29[_19339]._m0.xyz, _8906);
                    float _19420;
                    if (_8903)
                    {
                        _19420 = fast::max(0.0, _8919);
                    }
                    else
                    {
                        _19420 = abs(_8919);
                    }
                    if (_19420 <= 0.0)
                    {
                        _20238 = _19340;
                        continue;
                    }
                    float _19422;
                    if (_354._m29[_19339]._m5 > 0.0)
                    {
                        _19422 = mix(1.0, _1671.sample(_1671Smplr, (((_3971._m0.xy + (_354._m41.xy * (_354._m41.z - _3971._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_19339]._m5 * fast::clamp(1.0 - ((_3971._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _19422 = 1.0;
                    }
                    float _19435;
                    if (_19422 > 0.0)
                    {
                        float _19425;
                        do
                        {
                            int _9035 = _354._m29[_19339]._m3 - 1;
                            if (_9035 < 0)
                            {
                                _19425 = 1.0;
                                break;
                            }
                            float4 _9116 = _354._m29[_19339]._m7[_9035] * float4(_3971._m0 + (_8906 * _354._m29[_19339]._m2[_9035 / 4][spvSMod(_9035, 4)]), 1.0);
                            float _9119 = _9116.x * 0.5;
                            float _9120 = _9119 + 0.5;
                            float _9123 = _9116.y * 0.5;
                            float _9124 = 0.5 - _9123;
                            float _9126 = _9116.z;
                            float _9144 = fast::min(fast::min(_9120, _9124), fast::min(0.5 - _9119, _9123 + 0.5)) - ((float2(1.0) / float2(int3(_1787.get_width(), _1787.get_height(), _1787.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_9144, 0.0) || _9144 < 0.0))
                            {
                                _19425 = 1.0;
                                break;
                            }
                            float4 _9071 = float4(_9120, _9124, float(_354._m29[_19339]._m4 + _9035), _9126);
                            float _9073 = _1787.sample_compare(_1787Smplr, _9071.xy, uint(rint(_9071.z)), _9126);
                            float _19424;
                            if (_354._m29[_19339]._m6 > 0.0)
                            {
                                _19424 = mix(1.0, _9073, fast::clamp(_9144 / _354._m29[_19339]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _19424 = _9073;
                            }
                            _19425 = _19424;
                            break;
                        } while(false);
                        _19435 = _19422 * _19425;
                    }
                    else
                    {
                        _19435 = _19422;
                    }
                    float3 _9166 = (_354._m29[_19339]._m1.xyz * _354._m29[_19339]._m1.w) * _354._m13;
                    _20238 = _19340 + ((powr(fast::max(mix(float3(dot(_9166, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9166, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _19420) * _19435);
                }
                _19354 = mix(_19337, _3971._m9, _5058);
                _19353 = mix(_19338, _3971._m10 + _19340, _5058);
                _19352 = _19343 * (1.0 - _5020);
            }
            else
            {
                _19354 = _19337;
                _19353 = _19338;
                _19352 = _19343;
            }
            float4 _4061 = out.m_3905;
            float3 _9200 = powr(fast::max((powr(fast::max(_4061.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (_19354 + _19353)) + _19352, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3905.x = _9200.x;
            out.m_3905.y = _9200.y;
            out.m_3905.z = _9200.z;
            if (_1055._m31 > 0.0)
            {
                float4 _9205 = _1494.sample(_1494Smplr, _3971._m7);
                float3 _19405;
                do
                {
                    float _9237 = 1.0 - _5020;
                    if (_9237 <= 0.0)
                    {
                        _19405 = out.m_3905.xyz;
                        break;
                    }
                    float3 _9248 = float3(_18080, 2.0);
                    float4 _9249 = _1031.sample(_1031Smplr, _9248.xy, uint(rint(_9248.z)));
                    float3x3 _9262 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz));
                    float3 _9269 = _9262 * reflect(-_3976, _19362);
                    float _9353 = _9269.z;
                    float _9379 = fast::max(dot(_9269, _354._m31.xyz), 0.0);
                    float _9383 = 1.0 - abs(_9353);
                    float _19402;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _19402 = 0.0;
                            break;
                        }
                        float3 _9438 = fast::normalize(_9269);
                        float _9440 = _9438.z;
                        float _19401;
                        if (_9440 > 0.0)
                        {
                            float3 _9504 = -(_9262 * _354._m2[3].xyz);
                            float _9444 = _9504.z;
                            _19401 = fast::clamp((fast::max(_354._m35 - _9444, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_9444, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_9440 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _19401 = 1.0;
                        }
                        _19402 = ((_354._m6.w * _354._m34) * (1.0 - smoothstep(0.0, _354._m7.z, _9440))) * mix(_19401, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _19404;
                    _19404 = float3(0.0);
                    for (int _19403 = 0; _19403 < _354._m27; )
                    {
                        float3 _9568 = (_354._m29[_19403]._m1.xyz * _354._m29[_19403]._m1.w) * _354._m13;
                        _19404 += (powr(fast::max(mix(float3(dot(_9568, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9568, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_19403]._m0.z, 0.0));
                        _19403++;
                        continue;
                    }
                    float3 _9286 = mix(_19404 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_926.sample(_926Smplr, float3(-_9269.x, _9269.y, _9353), level(fast::clamp(7.0 - log2(_19358.w + 1.0), 0.0, 6.0))).xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_9379 * _9379) * _9379) * _9379) * _9383) * _9383) + (0.5 * powr(_9379, 64.0)))), _354._m6.xyz, float3(fast::max(_19402, _354._m6.w * _354._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _9353)));
                    float _9299 = 1.0 - fast::clamp(dot(_19362, _3976), 0.0, 1.0);
                    float _9302 = _9299 * _9299;
                    float3 _9309 = fast::clamp(powr(fast::max(_9249.xyz, float3(0.0)), float3(2.2000000476837158203125)) * _1055._m31, float3(0.0), float3(1.0));
                    _19405 = powr(fast::max(powr(fast::max(out.m_3905.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_9309 + ((float3(1.0) - _9309) * ((_9302 * _9302) * _9299))) * mix(float3(dot(_9286, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9286, float3(0.1500000059604644775390625))) * powr(_9249.w, 4.0)) * (1.0 - (_9205.x * _354._m16))) * _9237), float3(0.0)), float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3905.x = _19405.x;
                out.m_3905.y = _19405.y;
                out.m_3905.z = _19405.z;
            }
            float _9604 = _354._m6.w * _354._m34;
            float3 _9678 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
            float3 _9679 = -_9678;
            float _9631 = _9679.z;
            float _9635 = fast::min(_9631, _3971._m0.z);
            float _9639 = fast::max(_9631, _3971._m0.z);
            float _9642 = _9639 - _9635;
            float _19411;
            if (_9642 > 1.0)
            {
                _19411 = ((fast::min(_9639, _354._m35) - fast::min(_9635, _354._m35)) + (_354._m37 * (exp((-fast::max(fast::max(_9635, _354._m35) - _354._m35, 0.0)) / _354._m37) - exp((-fast::max(fast::max(_9639, _354._m35) - _354._m35, 0.0)) / _354._m37)))) / _9642;
            }
            else
            {
                _19411 = exp((-fast::max((0.5 * (_9635 + _9639)) - _354._m35, 0.0)) / _354._m37);
            }
            float4 _4104 = out.m_3905;
            float3 _4111 = mix(_4104.xyz, _354._m6.xyz, float3(_9604 * smoothstep(_354._m7.x, fast::max(_354._m7.y, _354._m7.x + 1.0), _3981 * mix(_19411, 1.0, _354._m36))));
            out.m_3905.x = _4111.x;
            out.m_3905.y = _4111.y;
            out.m_3905.z = _4111.z;
            float _19416;
            do
            {
                if (_354._m6.w <= 0.0)
                {
                    _19416 = 0.0;
                    break;
                }
                float _19412;
                do
                {
                    if (_354._m28.y <= 0.0)
                    {
                        _19412 = 0.0;
                        break;
                    }
                    _19412 = smoothstep(_354._m28.x, fast::max(_354._m28.y, _354._m28.x + 1.0), distance(_9679, _3971._m0));
                    break;
                } while(false);
                float _19415;
                do
                {
                    if (_354._m7.w <= 0.0)
                    {
                        _19415 = 0.0;
                        break;
                    }
                    float _19414;
                    _19414 = 0.0;
                    for (int _19413 = 0; _19413 < 16; )
                    {
                        float2 _9846 = mix(_9679.xy, _3971._m0.xy, float2((float(_19413) + 0.5) * 0.0625));
                        float2 _9857 = fast::min(_9846 - _354._m8.xy, _354._m8.zw - _9846);
                        _19414 += (1.0 - smoothstep(0.0, _354._m7.w, fast::min(_9857.x, _9857.y)));
                        _19413++;
                        continue;
                    }
                    _19415 = 1.0 - exp(-(((_19414 * 0.375) * distance(_9679.xy, _3971._m0.xy)) / _354._m7.w));
                    break;
                } while(false);
                _19416 = _354._m6.w * fast::max(_19412, _19415);
                break;
            } while(false);
            if (_19416 > 0.0)
            {
                float4 _4127 = out.m_3905;
                float3 _9897 = fast::normalize(_3971._m0 + _9678);
                float4 _9931 = _926.sample(_926Smplr, float3(-_9897.x, _9897.yz));
                float _9954 = fast::max(dot(_9897, _354._m31.xyz), 0.0);
                float _9958 = 1.0 - abs(_9897.z);
                float _19418;
                do
                {
                    if (_354._m7.z <= 0.0)
                    {
                        _19418 = 0.0;
                        break;
                    }
                    float3 _10013 = fast::normalize(_9897);
                    float _10015 = _10013.z;
                    float _19417;
                    if (_10015 > 0.0)
                    {
                        _19417 = fast::clamp((fast::max(_354._m35 - _9631, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_9631, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_10015 * _354._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _19417 = 1.0;
                    }
                    _19418 = (_9604 * (1.0 - smoothstep(0.0, _354._m7.z, _10015))) * mix(_19417, 1.0, _354._m36);
                    break;
                } while(false);
                float3 _4135 = mix(_4127.xyz, mix((_9931.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_9954 * _9954) * _9954) * _9954) * _9958) * _9958) + (0.5 * powr(_9954, 64.0)))), _354._m6.xyz, float3(fast::max(_19418, _354._m6.w * _354._m30.w))), float3(_19416));
                out.m_3905.x = _4135.x;
                out.m_3905.y = _4135.y;
                out.m_3905.z = _4135.z;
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
            float2 _18083;
            if (_4154)
            {
                _18083 = gl_FragCoord.xy / float2(_354._m0.zw);
            }
            else
            {
                _18083 = _18080;
            }
            float2 _18090;
            if (_4162)
            {
                float2 _17682 = _18083;
                _17682.x = 1.0 - _18083.x;
                _18090 = _17682;
            }
            else
            {
                _18090 = _18083;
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
            float2 _18091;
            if (_4194)
            {
                float3 _4200 = fast::normalize(_3971._m3);
                float3 _10100 = float3(_18080, 1.0);
                float4 _10101 = _1031.sample(_1031Smplr, _10100.xy, uint(rint(_10100.z)));
                float2 _4232 = (fast::normalize(float3x3(_3971._m4, _3971._m5, _4200) * (((_10101.xyz * 2.0) - float3(1.0)) * float3(_1055._m9, _1055._m9, 1.0))) - _4200).xy * _1055._m23;
                float _4235 = -_4232.y;
                float2 _17685 = _4232;
                _17685.y = _4235;
                float2 _18087;
                if (_4162)
                {
                    _18087 = float2(-_4232.x, _4235);
                }
                else
                {
                    _18087 = _17685;
                }
                _18091 = _18090 + _18087;
            }
            else
            {
                _18091 = _18090;
            }
            float2 _18096;
            if ((_1055._m14 & 32768) == 32768)
            {
                float4 _4278 = _4265.sample(_4265Smplr, (select(_18091, _3971._m6, bool2(_4154)) + float2((float(_354._m11) * _1055._m6.x) * 0.00012500000593718141317367553710938)));
                float2 _4284 = (_4278.xy - float2(0.5)) * _1055._m6.y;
                float2 _18097;
                if (_4154)
                {
                    float2 _4291 = dfdx(_3971._m6);
                    float2 _4295 = dfdy(_3971._m6);
                    float _4298 = _4291.x;
                    float _4300 = _4295.y;
                    float _4303 = _4295.x;
                    float _4305 = _4291.y;
                    float _4307 = (_4298 * _4300) - (_4303 * _4305);
                    float2 _18098;
                    if (abs(_4307) > 9.9999999600419720025001879548654e-13)
                    {
                        float _4318 = _4284.x;
                        float _4323 = _4284.y;
                        float2 _4340 = float2((_4300 * _4318) - (_4303 * _4323), (_4298 * _4323) - (_4305 * _4318)) / float2(_4307);
                        float2 _18094;
                        if (_4162)
                        {
                            float2 _17703 = _4340;
                            _17703.x = -_4340.x;
                            _18094 = _17703;
                        }
                        else
                        {
                            _18094 = _4340;
                        }
                        _18098 = _18091 + (_18094 / float2(_354._m0.zw));
                    }
                    else
                    {
                        _18098 = _18091;
                    }
                    _18097 = _18098;
                }
                else
                {
                    _18097 = _18091 + _4284;
                }
                _18096 = _18097;
            }
            else
            {
                _18096 = _18091;
            }
            float4 _18102;
            if (_4154)
            {
                float3 _4370 = float3(_18096, float(_3088._m2));
                _18102 = float4(_3952.sample(_3952Smplr, _4370.xy, uint(rint(_4370.z))).xyz, 1.0);
            }
            else
            {
                float4 _18103;
                if ((_1055._m14 & 33554432) == 33554432)
                {
                    float3 _10171 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
                    float3 _10172 = -_10171;
                    float3 _10127 = fast::normalize(_3971._m0 + _10171);
                    float3 _10132 = faceforward(fast::normalize(_3971._m1), _10127, _3971._m1);
                    float _10137 = fast::clamp(1.0 + dot(_10132, _10127), 0.0, 1.0);
                    float3 _10140 = reflect(_10127, _10132);
                    float4 _10188 = _926.sample(_926Smplr, float3(-_10140.x, _10140.yz));
                    float _10211 = fast::max(dot(_10140, _354._m31.xyz), 0.0);
                    float _10215 = 1.0 - abs(_10140.z);
                    float _18101;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18101 = 0.0;
                            break;
                        }
                        float3 _10270 = fast::normalize(_10140);
                        float _10272 = _10270.z;
                        float _18100;
                        if (_10272 > 0.0)
                        {
                            float _10276 = _10172.z;
                            _18100 = fast::clamp((fast::max(_354._m35 - _10276, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_10276, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_10272 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18100 = 1.0;
                        }
                        _18101 = ((_354._m6.w * _354._m34) * (1.0 - smoothstep(0.0, _354._m7.z, _10272))) * mix(_18100, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _10199 = mix((_10188.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_10211 * _10211) * _10211) * _10211) * _10215) * _10215) + (0.5 * powr(_10211, 64.0)))), _354._m6.xyz, float3(fast::max(_18101, _354._m6.w * _354._m30.w)));
                    _18103 = float4(_10199, mix(0.07999999821186065673828125, 1.0, (((_10137 * _10137) * _10137) * _10137) * _10137));
                }
                else
                {
                    float4 _18099;
                    do
                    {
                        if ((_1055._m14 & 2048) == 2048)
                        {
                            _18099 = mix(_1210.sample(_1210Smplr, _18096), _1214.sample(_1214Smplr, _18096), float4(_1055._m21));
                            break;
                        }
                        _18099 = _1210.sample(_1210Smplr, _18096);
                        break;
                    } while(false);
                    _18103 = _18099;
                }
                _18102 = _18103;
            }
            float4 _4403 = _18102 * _3971._m8;
            float4 _18106;
            if (_354._m26 == 2)
            {
                float3 _18104;
                do
                {
                    int3 _10434 = clamp(int3(floor(((_3971._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                    int _10461 = (((((_10434.z * int(_354._m5._m3.y)) + _10434.y) * int(_354._m5._m3.x)) + _10434.x) * 2) + 1;
                    if (_1405._m0[_10461] < 3)
                    {
                        _18104 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1405._m0[_10461] < 6)
                        {
                            _18104 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1405._m0[_10461] < 9)
                            {
                                _18104 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _18104 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _10383 = _18104 * (0.5 + dot(_4403.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _17715 = _4403;
                _17715.x = _10383.x;
                _17715.y = _10383.y;
                _17715.z = _10383.z;
                _18106 = _17715;
            }
            else
            {
                _18106 = _4403;
            }
            out.m_3905 = _18106;
            if ((_1055._m14 & 65536) == 65536)
            {
                float _10480 = _3981 - _354._m17;
                float _10482 = fast::clamp(_10480 * 0.0078125, 0.0, 1.0);
                float3 _18485;
                float3 _18486;
                float3 _18491;
                if (_10482 < 1.0)
                {
                    float4 _18413;
                    float3 _18414;
                    if ((_1055._m14 & 131072) == 131072)
                    {
                        _18414 = fast::normalize(_3971._m3);
                        _18413 = float4(_18106.xyz, powr(1.0 + _1055._m11, 4.0));
                    }
                    else
                    {
                        float3 _10614 = float3(_18080, 1.0);
                        float3 _10625 = float3(_1055._m9, _1055._m9, 1.0);
                        float3 _10650 = float3(_18080, 2.0);
                        float4 _10651 = _1031.sample(_1031Smplr, _10650.xy, uint(rint(_10650.z)));
                        float3 _10656 = _10651.xyz * _1055._m10;
                        float4 _17721;
                        _17721.x = _10656.x;
                        _17721.y = _10656.y;
                        _17721.z = _10656.z;
                        float2 _10683;
                        _10683.x = _1031.calculate_clamped_lod(_1031Smplr, _18080);
                        _10683.y = _1031.calculate_unclamped_lod(_1031Smplr, _18080);
                        float _10705 = powr(1.0 + (_1055._m11 * _10651.w), 4.0);
                        _18414 = fast::normalize(float3x3(_3971._m4, _3971._m5, _3971._m3) * (((_1031.sample(_1031Smplr, _10614.xy, uint(rint(_10614.z))).xyz * 2.0) - float3(1.0)) * _10625));
                        _18413 = float4(_17721.xyz * powr((_10705 + 8.0) / (powr(1.0 + _1055._m11, 4.0) + 8.0), 0.4545454680919647216796875), _10705 * fast::min(1.0 / (1.0 + (_10705 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _10614.xy, uint(rint(_10614.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _10625), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_10705 * ((1.0 / fast::clamp(length(((_1031.sample(_1031Smplr, _10614.xy, uint(rint(_10614.z)), level(fast::max(1.0, _10683.x))).xyz * 2.0) - float3(1.0)) * _10625), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _10776 = powr(fast::max(_18413.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _17736;
                    _17736.x = _10776.x;
                    _17736.y = _10776.y;
                    _17736.z = _10776.z;
                    float _10784 = fract(sin(dot(_3971._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _10494 = sin(_10784);
                    float _10496 = cos(_10784);
                    float3 _10899 = fast::normalize(_3971._m1);
                    float _10920 = 0.5 * _10899.z;
                    float4 _10958 = _1494.sample(_1494Smplr, _3971._m7);
                    float4 _10965 = _1494.sample(_1494Smplr, _3971._m7);
                    float _10930 = fast::max(0.25, _10958.y) * (1.0 - (_10965.x * _354._m16));
                    float3 _18416;
                    _18416 = float3(0.0);
                    for (int _18415 = 0; _18415 < _354._m27; )
                    {
                        float3 _11018 = (_354._m29[_18415]._m1.xyz * _354._m29[_18415]._m1.w) * _354._m13;
                        _18416 += (powr(fast::max(mix(float3(dot(_11018, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11018, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_354._m29[_18415]._m0.z, 0.0));
                        _18415++;
                        continue;
                    }
                    float3 _10953 = (powr(fast::max((powr(float3(2.0) + _926.sample(_926Smplr, _10899, level(6.0)).xyz, float3(2.0)) * float3(_354._m12)) * _10930, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _10920)) + (((_18416 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_10930), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _10920));
                    float3 _18428;
                    float3 _18431;
                    if (_354._m23 == 0)
                    {
                        int3 _11059 = clamp(int3(floor(((_3971._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                        int _11080 = ((((_11059.z * int(_354._m5._m3.y)) + _11059.y) * int(_354._m5._m3.x)) + _11059.x) * 2;
                        int _11086 = _11080 + 1;
                        float3 _18429;
                        float3 _18432;
                        _18432 = float3(0.0);
                        _18429 = float3(0.0);
                        float3 _19174;
                        float3 _19175;
                        for (int _18417 = 0; _18417 < _1405._m0[_11086]; _18432 = _19175, _18429 = _19174, _18417++)
                        {
                            int _10829 = _1405._m0[_11080] + _18417;
                            do
                            {
                                float3 _11126 = _3051._m1[_1422._m0[_10829]]._m0.xyz - _3971._m0;
                                float _11135 = fast::clamp(1.0 - (length(_11126) / _3051._m1[_1422._m0[_10829]]._m0.w), 0.0, 1.0);
                                if (_11135 <= 0.0)
                                {
                                    _19175 = _18432;
                                    _19174 = _18429;
                                    break;
                                }
                                float3 _11149 = fast::normalize(_354._m2 * float4(_11126, 0.0)).xyz;
                                bool _11160 = _1055._m14 != 0;
                                float _11164 = dot(_11149, _18414);
                                float _18990;
                                if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _11160)
                                {
                                    _18990 = abs(_11164);
                                }
                                else
                                {
                                    _18990 = fast::max(0.0, _11164);
                                }
                                if ((_11135 * _18990) <= 0.0)
                                {
                                    _19175 = _18432;
                                    _19174 = _18429;
                                    break;
                                }
                                float3 _11256 = (_3051._m1[_1422._m0[_10829]]._m1.xyz * _3051._m1[_1422._m0[_10829]]._m1.w) * _354._m13;
                                float3 _11269 = powr(fast::max(mix(float3(dot(_11256, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11256, float3(_354._m14)) * _11135, float3(0.0)), float3(2.2000000476837158203125));
                                float _19048;
                                do
                                {
                                    if (_3051._m1[_1422._m0[_10829]]._m2.x < 0.0)
                                    {
                                        _19048 = 1.0;
                                        break;
                                    }
                                    float2 _11332 = float2(int2(_2229.get_width(), _2229.get_height()));
                                    float2 _11339 = _3051._m1[_1422._m0[_10829]]._m2 / _11332;
                                    float3 _11349 = _3971._m0 - _3051._m1[_1422._m0[_10829]]._m0.xyz;
                                    float _11361 = ((_3051._m1[_1422._m0[_10829]]._m0.w * 3.0) * (length(_11349) / _3051._m1[_1422._m0[_10829]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11383 = (_3971._m0 + ((_3971._m1 * _11361) * (1.0 - fast::max(dot(_3971._m1, fast::normalize(-_11349)), 0.0)))) - _3051._m1[_1422._m0[_10829]]._m0.xyz;
                                    float _11389 = length(_11383) / _3051._m1[_1422._m0[_10829]]._m0.w;
                                    float3 _11520 = abs(_11383);
                                    float _11522 = _11520.x;
                                    float _11524 = _11520.y;
                                    bool _11525 = _11522 >= _11524;
                                    bool _11533;
                                    if (_11525)
                                    {
                                        _11533 = _11522 >= _11520.z;
                                    }
                                    else
                                    {
                                        _11533 = _11525;
                                    }
                                    int _18993;
                                    if (_11533)
                                    {
                                        _18993 = (_11383.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11559 = _11524 >= _11522;
                                        bool _11567;
                                        if (_11559)
                                        {
                                            _11567 = _11524 >= _11520.z;
                                        }
                                        else
                                        {
                                            _11567 = _11559;
                                        }
                                        int _18995;
                                        if (_11567)
                                        {
                                            _18995 = (_11383.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18995 = (_11383.z > 0.0) ? 4 : 5;
                                        }
                                        _18993 = _18995;
                                    }
                                    float3 _18998;
                                    float3 _19003;
                                    if (_18993 == 0)
                                    {
                                        _19003 = float3(0.0, -1.0, 0.0);
                                        _18998 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18999;
                                        float3 _19004;
                                        if (_18993 == 1)
                                        {
                                            _19004 = float3(0.0, -1.0, 0.0);
                                            _18999 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _19000;
                                            float3 _19005;
                                            if (_18993 == 2)
                                            {
                                                _19005 = float3(0.0, 0.0, 1.0);
                                                _19000 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11631 = _18993 == 3;
                                                float3 _19001;
                                                if (_11631)
                                                {
                                                    _19001 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _19001 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18993 == 4));
                                                }
                                                _19005 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11631));
                                                _19000 = _19001;
                                            }
                                            _19004 = _19005;
                                            _18999 = _19000;
                                        }
                                        _19003 = _19004;
                                        _18998 = _18999;
                                    }
                                    float2 _11401 = float2(0.5) / _11332;
                                    float2 _11404 = _11339 + _11401;
                                    float2 _11410 = (_11339 + float2(0.03125)) - _11401;
                                    float _11417 = _11135 * fast::clamp(1.0 - (_3981 * 0.00048828125), 0.0, 1.0);
                                    int _19008;
                                    if (_11417 > 0.300000011920928955078125)
                                    {
                                        _19008 = 1;
                                    }
                                    else
                                    {
                                        _19008 = (_11417 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11430 = max(1, (_354._m18 / _19008));
                                    float _19010;
                                    _19010 = 0.0;
                                    float _11504;
                                    for (int _19009 = 0; _19009 < _11430; _19010 = _11504, _19009++)
                                    {
                                        float3 _11476 = _11383 + (((_18998 * ((_10496 * _2496[_19009].x) - (_10494 * _2496[_19009].y))) - (_19003 * ((_10494 * _2496[_19009].x) + (_10496 * _2496[_19009].y)))) * _11361);
                                        float3 _11648 = abs(_11476);
                                        float _11650 = _11648.x;
                                        float _11652 = _11648.y;
                                        bool _11653 = _11650 >= _11652;
                                        bool _11661;
                                        if (_11653)
                                        {
                                            _11661 = _11650 >= _11648.z;
                                        }
                                        else
                                        {
                                            _11661 = _11653;
                                        }
                                        float _19011;
                                        float _19016;
                                        float _19021;
                                        int _19026;
                                        if (_11661)
                                        {
                                            bool _11667 = _11476.x > 0.0;
                                            float _19012;
                                            if (_11667)
                                            {
                                                _19012 = -_11476.z;
                                            }
                                            else
                                            {
                                                _19012 = _11476.z;
                                            }
                                            _19026 = _11667 ? 0 : 1;
                                            _19021 = _11650;
                                            _19016 = -_11476.y;
                                            _19011 = _19012;
                                        }
                                        else
                                        {
                                            bool _11687 = _11652 >= _11650;
                                            bool _11695;
                                            if (_11687)
                                            {
                                                _11695 = _11652 >= _11648.z;
                                            }
                                            else
                                            {
                                                _11695 = _11687;
                                            }
                                            float _19013;
                                            float _19018;
                                            float _19023;
                                            int _19028;
                                            if (_11695)
                                            {
                                                bool _11701 = _11476.y > 0.0;
                                                float _19019;
                                                if (_11701)
                                                {
                                                    _19019 = _11476.z;
                                                }
                                                else
                                                {
                                                    _19019 = -_11476.z;
                                                }
                                                _19028 = _11701 ? 2 : 3;
                                                _19023 = _11652;
                                                _19018 = _19019;
                                                _19013 = _11476.x;
                                            }
                                            else
                                            {
                                                bool _11719 = _11476.z > 0.0;
                                                float _19015;
                                                if (_11719)
                                                {
                                                    _19015 = _11476.x;
                                                }
                                                else
                                                {
                                                    _19015 = -_11476.x;
                                                }
                                                _19028 = _11719 ? 4 : 5;
                                                _19023 = _11648.z;
                                                _19018 = -_11476.y;
                                                _19013 = _19015;
                                            }
                                            _19026 = _19028;
                                            _19021 = _19023;
                                            _19016 = _19018;
                                            _19011 = _19013;
                                        }
                                        float2 _11744 = (float2(_19011, _19016) / float2(2.0 * _19021)) + float2(0.5);
                                        _11744.y = 1.0 - _11744.y;
                                        float3 _11500 = float3(fast::clamp(_11339 + (_11744 * float2(0.03125)), _11404, _11410), _11389);
                                        float _19031;
                                        do
                                        {
                                            if (_19026 == 0)
                                            {
                                                _19031 = _2229.sample_compare(_2229Smplr, _11500.xy, _11389);
                                                break;
                                            }
                                            else
                                            {
                                                if (_19026 == 1)
                                                {
                                                    _19031 = _2240.sample_compare(_2240Smplr, _11500.xy, _11389);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_19026 == 2)
                                                    {
                                                        _19031 = _2251.sample_compare(_2251Smplr, _11500.xy, _11389);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_19026 == 3)
                                                        {
                                                            _19031 = _2262.sample_compare(_2262Smplr, _11500.xy, _11389);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_19026 == 4)
                                                            {
                                                                _19031 = _2273.sample_compare(_2273Smplr, _11500.xy, _11389);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _19031 = _2280.sample_compare(_2280Smplr, _11500.xy, _11389);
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
                                        _11504 = _19010 + _19031;
                                    }
                                    _19048 = _19010 / float(_11430);
                                    break;
                                } while(false);
                                if (_19048 <= 0.0)
                                {
                                    _19175 = _18432;
                                    _19174 = _18429;
                                    break;
                                }
                                bool _11197 = !_11160;
                                bool _11203;
                                if (_11197)
                                {
                                    _11203 = _354._m19 != 0;
                                }
                                else
                                {
                                    _11203 = _11197;
                                }
                                float _19161;
                                if (_11203)
                                {
                                    float _19128;
                                    do
                                    {
                                        float3 _11838 = fast::normalize(float3(dot(_11149, _3971._m4), dot(_11149, _3971._m5), dot(_11149, _3971._m3)));
                                        float2 _11851 = ((_11838.xy / float2(fast::max(_11838.z, 0.100000001490116119384765625))) * _4641) * _4641;
                                        float _11857 = length(_11851) / exp2(_3988.y);
                                        float _11959 = fast::clamp((_11857 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_11959 <= 0.0)
                                        {
                                            _19128 = 1.0;
                                            break;
                                        }
                                        float3 _11966 = float3(_18080, 1.0);
                                        float4 _11968 = _1031.sample(_1031Smplr, _11966.xy, uint(rint(_11966.z)), level(_3988.y));
                                        float _11969 = _11968.w;
                                        float _11870 = 1.0 - _11969;
                                        float _11873 = _11959 * _11870;
                                        float _11890 = fast::clamp(ceil(((_11857 * _11873) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                        float3 _11907 = float3((_11851 * _11873) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _11870) / float3(_11890);
                                        float _19123;
                                        float3 _19126;
                                        _19126 = float3(_18080, _11969);
                                        _19123 = 0.0;
                                        int _19122 = 0;
                                        for (;;)
                                        {
                                            bool _11919 = _19122 < int(_11890);
                                            bool _11925;
                                            if (_11919)
                                            {
                                                _11925 = (_19123 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _11925 = _11919;
                                            }
                                            if (_11925)
                                            {
                                                float3 _11929 = _19126 + _11907;
                                                float3 _11976 = float3(_11929.xy, 1.0);
                                                _19126 = _11929;
                                                _19123 = fast::max(_19123, _1031.sample(_1031Smplr, _11976.xy, uint(rint(_11976.z)), level(_3988.y)).w - _11929.z);
                                                _19122++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _19128 = fast::clamp(1.0 - (_19123 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _11210 = _19048 * _19128;
                                    if (_11210 <= 0.0)
                                    {
                                        _19175 = _18432;
                                        _19174 = _18429;
                                        break;
                                    }
                                    _19161 = _11210;
                                }
                                else
                                {
                                    _19161 = _19048;
                                }
                                _19175 = _18432 + ((_11269 * _18990) * _19161);
                                _19174 = _18429 + (((_11269 * _19161) * _17736.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11149 + _3976), _18414)), _18413.w));
                                break;
                            } while(false);
                        }
                        _18431 = _18432;
                        _18428 = _18429;
                    }
                    else
                    {
                        _18431 = float3(0.0);
                        _18428 = float3(0.0);
                    }
                    float3 _18427;
                    float3 _18430;
                    _18430 = _18431;
                    _18427 = _18428;
                    spvUnsafeArray<uint4, 4> _10797;
                    float3 _20042;
                    float3 _20043;
                    for (int _18418 = 0; _18418 < _3081._m0; _18430 = _20043, _18427 = _20042, _18418++)
                    {
                        _10797[0] = _3088._m1[0u];
                        _10797[1] = _3088._m1[1u];
                        _10797[2] = _3088._m1[2u];
                        _10797[3] = _3088._m1[3u];
                        if ((_10797[_18418 >> 7][(_18418 >> 5) & 3] & (1u << uint(_18418 & 31))) != 0u)
                        {
                            float3 _18957;
                            float3 _18958;
                            do
                            {
                                float3 _12052 = _3081._m1[_18418]._m0.xyz - _3971._m0;
                                float _12061 = fast::clamp(1.0 - (length(_12052) / _3081._m1[_18418]._m0.w), 0.0, 1.0);
                                if (_12061 <= 0.0)
                                {
                                    _18958 = _18430;
                                    _18957 = _18427;
                                    break;
                                }
                                float3 _12075 = fast::normalize(_354._m2 * float4(_12052, 0.0)).xyz;
                                bool _12086 = _1055._m14 != 0;
                                float _12090 = dot(_12075, _18414);
                                float _18773;
                                if ((((_1055._m7 & 112) != int(0u)) || ((_1055._m7 & 8) != int(0u))) || _12086)
                                {
                                    _18773 = abs(_12090);
                                }
                                else
                                {
                                    _18773 = fast::max(0.0, _12090);
                                }
                                if ((_12061 * _18773) <= 0.0)
                                {
                                    _18958 = _18430;
                                    _18957 = _18427;
                                    break;
                                }
                                float3 _12182 = (_3081._m1[_18418]._m1.xyz * _3081._m1[_18418]._m1.w) * _354._m13;
                                float3 _12195 = powr(fast::max(mix(float3(dot(_12182, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12182, float3(_354._m14)) * _12061, float3(0.0)), float3(2.2000000476837158203125));
                                float _18831;
                                do
                                {
                                    if (_3081._m1[_18418]._m2.x < 0.0)
                                    {
                                        _18831 = 1.0;
                                        break;
                                    }
                                    float2 _12258 = float2(int2(_2229.get_width(), _2229.get_height()));
                                    float2 _12265 = _3081._m1[_18418]._m2 / _12258;
                                    float3 _12275 = _3971._m0 - _3081._m1[_18418]._m0.xyz;
                                    float _12287 = ((_3081._m1[_18418]._m0.w * 3.0) * (length(_12275) / _3081._m1[_18418]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _12309 = (_3971._m0 + ((_3971._m1 * _12287) * (1.0 - fast::max(dot(_3971._m1, fast::normalize(-_12275)), 0.0)))) - _3081._m1[_18418]._m0.xyz;
                                    float _12315 = length(_12309) / _3081._m1[_18418]._m0.w;
                                    float3 _12446 = abs(_12309);
                                    float _12448 = _12446.x;
                                    float _12450 = _12446.y;
                                    bool _12451 = _12448 >= _12450;
                                    bool _12459;
                                    if (_12451)
                                    {
                                        _12459 = _12448 >= _12446.z;
                                    }
                                    else
                                    {
                                        _12459 = _12451;
                                    }
                                    int _18776;
                                    if (_12459)
                                    {
                                        _18776 = (_12309.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _12485 = _12450 >= _12448;
                                        bool _12493;
                                        if (_12485)
                                        {
                                            _12493 = _12450 >= _12446.z;
                                        }
                                        else
                                        {
                                            _12493 = _12485;
                                        }
                                        int _18778;
                                        if (_12493)
                                        {
                                            _18778 = (_12309.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _18778 = (_12309.z > 0.0) ? 4 : 5;
                                        }
                                        _18776 = _18778;
                                    }
                                    float3 _18781;
                                    float3 _18786;
                                    if (_18776 == 0)
                                    {
                                        _18786 = float3(0.0, -1.0, 0.0);
                                        _18781 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _18782;
                                        float3 _18787;
                                        if (_18776 == 1)
                                        {
                                            _18787 = float3(0.0, -1.0, 0.0);
                                            _18782 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _18783;
                                            float3 _18788;
                                            if (_18776 == 2)
                                            {
                                                _18788 = float3(0.0, 0.0, 1.0);
                                                _18783 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _12557 = _18776 == 3;
                                                float3 _18784;
                                                if (_12557)
                                                {
                                                    _18784 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _18784 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_18776 == 4));
                                                }
                                                _18788 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_12557));
                                                _18783 = _18784;
                                            }
                                            _18787 = _18788;
                                            _18782 = _18783;
                                        }
                                        _18786 = _18787;
                                        _18781 = _18782;
                                    }
                                    float2 _12327 = float2(0.5) / _12258;
                                    float2 _12330 = _12265 + _12327;
                                    float2 _12336 = (_12265 + float2(0.03125)) - _12327;
                                    float _12343 = _12061 * fast::clamp(1.0 - (_3981 * 0.00048828125), 0.0, 1.0);
                                    int _18791;
                                    if (_12343 > 0.300000011920928955078125)
                                    {
                                        _18791 = 1;
                                    }
                                    else
                                    {
                                        _18791 = (_12343 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _12356 = max(1, (_354._m18 / _18791));
                                    float _18793;
                                    _18793 = 0.0;
                                    float _12430;
                                    for (int _18792 = 0; _18792 < _12356; _18793 = _12430, _18792++)
                                    {
                                        float3 _12402 = _12309 + (((_18781 * ((_10496 * _2496[_18792].x) - (_10494 * _2496[_18792].y))) - (_18786 * ((_10494 * _2496[_18792].x) + (_10496 * _2496[_18792].y)))) * _12287);
                                        float3 _12574 = abs(_12402);
                                        float _12576 = _12574.x;
                                        float _12578 = _12574.y;
                                        bool _12579 = _12576 >= _12578;
                                        bool _12587;
                                        if (_12579)
                                        {
                                            _12587 = _12576 >= _12574.z;
                                        }
                                        else
                                        {
                                            _12587 = _12579;
                                        }
                                        float _18794;
                                        float _18799;
                                        float _18804;
                                        int _18809;
                                        if (_12587)
                                        {
                                            bool _12593 = _12402.x > 0.0;
                                            float _18795;
                                            if (_12593)
                                            {
                                                _18795 = -_12402.z;
                                            }
                                            else
                                            {
                                                _18795 = _12402.z;
                                            }
                                            _18809 = _12593 ? 0 : 1;
                                            _18804 = _12576;
                                            _18799 = -_12402.y;
                                            _18794 = _18795;
                                        }
                                        else
                                        {
                                            bool _12613 = _12578 >= _12576;
                                            bool _12621;
                                            if (_12613)
                                            {
                                                _12621 = _12578 >= _12574.z;
                                            }
                                            else
                                            {
                                                _12621 = _12613;
                                            }
                                            float _18796;
                                            float _18801;
                                            float _18806;
                                            int _18811;
                                            if (_12621)
                                            {
                                                bool _12627 = _12402.y > 0.0;
                                                float _18802;
                                                if (_12627)
                                                {
                                                    _18802 = _12402.z;
                                                }
                                                else
                                                {
                                                    _18802 = -_12402.z;
                                                }
                                                _18811 = _12627 ? 2 : 3;
                                                _18806 = _12578;
                                                _18801 = _18802;
                                                _18796 = _12402.x;
                                            }
                                            else
                                            {
                                                bool _12645 = _12402.z > 0.0;
                                                float _18798;
                                                if (_12645)
                                                {
                                                    _18798 = _12402.x;
                                                }
                                                else
                                                {
                                                    _18798 = -_12402.x;
                                                }
                                                _18811 = _12645 ? 4 : 5;
                                                _18806 = _12574.z;
                                                _18801 = -_12402.y;
                                                _18796 = _18798;
                                            }
                                            _18809 = _18811;
                                            _18804 = _18806;
                                            _18799 = _18801;
                                            _18794 = _18796;
                                        }
                                        float2 _12670 = (float2(_18794, _18799) / float2(2.0 * _18804)) + float2(0.5);
                                        _12670.y = 1.0 - _12670.y;
                                        float3 _12426 = float3(fast::clamp(_12265 + (_12670 * float2(0.03125)), _12330, _12336), _12315);
                                        float _18814;
                                        do
                                        {
                                            if (_18809 == 0)
                                            {
                                                _18814 = _2229.sample_compare(_2229Smplr, _12426.xy, _12315);
                                                break;
                                            }
                                            else
                                            {
                                                if (_18809 == 1)
                                                {
                                                    _18814 = _2240.sample_compare(_2240Smplr, _12426.xy, _12315);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_18809 == 2)
                                                    {
                                                        _18814 = _2251.sample_compare(_2251Smplr, _12426.xy, _12315);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_18809 == 3)
                                                        {
                                                            _18814 = _2262.sample_compare(_2262Smplr, _12426.xy, _12315);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_18809 == 4)
                                                            {
                                                                _18814 = _2273.sample_compare(_2273Smplr, _12426.xy, _12315);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _18814 = _2280.sample_compare(_2280Smplr, _12426.xy, _12315);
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
                                        _12430 = _18793 + _18814;
                                    }
                                    _18831 = _18793 / float(_12356);
                                    break;
                                } while(false);
                                if (_18831 <= 0.0)
                                {
                                    _18958 = _18430;
                                    _18957 = _18427;
                                    break;
                                }
                                bool _12123 = !_12086;
                                bool _12129;
                                if (_12123)
                                {
                                    _12129 = _354._m19 != 0;
                                }
                                else
                                {
                                    _12129 = _12123;
                                }
                                float _18944;
                                if (_12129)
                                {
                                    float _18911;
                                    do
                                    {
                                        float3 _12764 = fast::normalize(float3(dot(_12075, _3971._m4), dot(_12075, _3971._m5), dot(_12075, _3971._m3)));
                                        float2 _12777 = ((_12764.xy / float2(fast::max(_12764.z, 0.100000001490116119384765625))) * _4641) * _4641;
                                        float _12783 = length(_12777) / exp2(_3988.y);
                                        float _12885 = fast::clamp((_12783 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                        if (_12885 <= 0.0)
                                        {
                                            _18911 = 1.0;
                                            break;
                                        }
                                        float3 _12892 = float3(_18080, 1.0);
                                        float4 _12894 = _1031.sample(_1031Smplr, _12892.xy, uint(rint(_12892.z)), level(_3988.y));
                                        float _12895 = _12894.w;
                                        float _12796 = 1.0 - _12895;
                                        float _12799 = _12885 * _12796;
                                        float _12816 = fast::clamp(ceil(((_12783 * _12799) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                        float3 _12833 = float3((_12777 * _12799) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _12796) / float3(_12816);
                                        float _18906;
                                        float3 _18909;
                                        _18909 = float3(_18080, _12895);
                                        _18906 = 0.0;
                                        int _18905 = 0;
                                        for (;;)
                                        {
                                            bool _12845 = _18905 < int(_12816);
                                            bool _12851;
                                            if (_12845)
                                            {
                                                _12851 = (_18906 * 32.0) < 1.0;
                                            }
                                            else
                                            {
                                                _12851 = _12845;
                                            }
                                            if (_12851)
                                            {
                                                float3 _12855 = _18909 + _12833;
                                                float3 _12902 = float3(_12855.xy, 1.0);
                                                _18909 = _12855;
                                                _18906 = fast::max(_18906, _1031.sample(_1031Smplr, _12902.xy, uint(rint(_12902.z)), level(_3988.y)).w - _12855.z);
                                                _18905++;
                                                continue;
                                            }
                                            else
                                            {
                                                break;
                                            }
                                        }
                                        _18911 = fast::clamp(1.0 - (_18906 * 32.0), 0.0, 1.0);
                                        break;
                                    } while(false);
                                    float _12136 = _18831 * _18911;
                                    if (_12136 <= 0.0)
                                    {
                                        _18958 = _18430;
                                        _18957 = _18427;
                                        break;
                                    }
                                    _18944 = _12136;
                                }
                                else
                                {
                                    _18944 = _18831;
                                }
                                _18958 = _18430 + ((_12195 * _18773) * _18944);
                                _18957 = _18427 + (((_12195 * _18944) * _17736.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12075 + _3976), _18414)), _18413.w));
                                break;
                            } while(false);
                            _20043 = _18958;
                            _20042 = _18957;
                        }
                        else
                        {
                            _20043 = _18430;
                            _20042 = _18427;
                        }
                    }
                    float3 _18481;
                    do
                    {
                        float4 _13025 = _1479.sample(_1479Smplr, _3971._m7);
                        float3 _13033 = ((_13025.xyz * 2.0) - float3(1.0)) * _354._m15;
                        float _12951 = length(_13033);
                        if (_12951 == 0.0)
                        {
                            _18481 = _18430;
                            break;
                        }
                        float _12977 = _12951 * ((dot(_3971._m3, fast::normalize(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz) * _13033)) < (-0.25)) ? 0.25 : 1.0);
                        if (_12977 == 0.0)
                        {
                            _18481 = _18430;
                            break;
                        }
                        float3 _12993 = (_3971._m0 * 0.0500000007450580596923828125) + float3(float(_354._m11) * 0.0005000000237487256526947021484375);
                        float3 _13048 = floor(_12993);
                        float3 _13051 = _12993 - _13048;
                        float3 _13059 = (_13051 * _13051) * (float3(3.0) - (_13051 * 2.0));
                        float3 _13133 = fract(_13048 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13142 = _13133 + float3(dot(_13133, _13133.yxz + float3(19.1900005340576171875)));
                        float _13144 = _13142.x;
                        float _13146 = _13142.y;
                        float _13149 = _13142.z;
                        float3 _13176 = fract((_13048 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13185 = _13176 + float3(dot(_13176, _13176.yxz + float3(19.1900005340576171875)));
                        float _13187 = _13185.x;
                        float _13189 = _13185.y;
                        float _13192 = _13185.z;
                        float _13073 = _13059.x;
                        float3 _13219 = fract((_13048 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13228 = _13219 + float3(dot(_13219, _13219.yxz + float3(19.1900005340576171875)));
                        float _13230 = _13228.x;
                        float _13232 = _13228.y;
                        float _13235 = _13228.z;
                        float3 _13262 = fract((_13048 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13271 = _13262 + float3(dot(_13262, _13262.yxz + float3(19.1900005340576171875)));
                        float _13273 = _13271.x;
                        float _13275 = _13271.y;
                        float _13278 = _13271.z;
                        float _13091 = _13059.z;
                        float3 _13305 = fract((_13048 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13314 = _13305 + float3(dot(_13305, _13305.yxz + float3(19.1900005340576171875)));
                        float _13316 = _13314.x;
                        float _13318 = _13314.y;
                        float _13321 = _13314.z;
                        float3 _13348 = fract((_13048 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13357 = _13348 + float3(dot(_13348, _13348.yxz + float3(19.1900005340576171875)));
                        float _13359 = _13357.x;
                        float _13361 = _13357.y;
                        float _13364 = _13357.z;
                        float3 _13391 = fract((_13048 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13400 = _13391 + float3(dot(_13391, _13391.yxz + float3(19.1900005340576171875)));
                        float _13402 = _13400.x;
                        float _13404 = _13400.y;
                        float _13407 = _13400.z;
                        float3 _13434 = fract((_13048 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _13443 = _13434 + float3(dot(_13434, _13434.yxz + float3(19.1900005340576171875)));
                        float _13445 = _13443.x;
                        float _13447 = _13443.y;
                        float _13450 = _13443.z;
                        float _13128 = mix(mix(mix(dot(_13051, float3(-1.0) + (fract(float3((_13144 + _13146) * _13149, (_13144 + _13149) * _13146, (_13146 + _13149) * _13144)) * 2.0)), dot(_13051 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_13187 + _13189) * _13192, (_13187 + _13192) * _13189, (_13189 + _13192) * _13187)) * 2.0)), _13073), mix(dot(_13051 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13230 + _13232) * _13235, (_13230 + _13235) * _13232, (_13232 + _13235) * _13230)) * 2.0)), dot(_13051 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_13273 + _13275) * _13278, (_13273 + _13278) * _13275, (_13275 + _13278) * _13273)) * 2.0)), _13073), _13091), mix(mix(dot(_13051 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13316 + _13318) * _13321, (_13316 + _13321) * _13318, (_13318 + _13321) * _13316)) * 2.0)), dot(_13051 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_13359 + _13361) * _13364, (_13359 + _13364) * _13361, (_13361 + _13364) * _13359)) * 2.0)), _13073), mix(dot(_13051 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_13402 + _13404) * _13407, (_13402 + _13407) * _13404, (_13404 + _13407) * _13402)) * 2.0)), dot(_13051 - float3(1.0), float3(-1.0) + (fract(float3((_13445 + _13447) * _13450, (_13445 + _13450) * _13447, (_13447 + _13450) * _13445)) * 2.0)), _13073), _13091), _13059.y);
                        _18481 = _18430 + fast::max(float3(0.0), ((_10953 + _18430) * _12977) * fast::clamp(powr(1.019999980926513671875 - abs(_13128), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _13500 = (_1055._m7 & 112) != int(0u);
                    bool _13504 = (_1055._m7 & 8) != int(0u);
                    bool _13507 = _1055._m14 != 0;
                    float _13645 = 1.0 - fast::clamp(_10480 * 0.001953125, 0.0, 1.0);
                    float3 _18483;
                    float3 _18484;
                    _18484 = _18481;
                    _18483 = _18427;
                    float3 _20056;
                    float3 _20057;
                    float _20212;
                    float _18631;
                    for (int _18482 = 0; _18482 < _354._m27; _18631 = _20212, _18484 = _20057, _18483 = _20056, _18482++)
                    {
                        float3 _13529 = fast::normalize(_354._m2 * float4(_354._m29[_18482]._m0.xyz, 0.0)).xyz;
                        float _13533 = dot(_13529, _18414);
                        float _18599;
                        if ((_13500 || _13504) || _13507)
                        {
                            _18599 = abs(_13533);
                        }
                        else
                        {
                            _18599 = fast::max(0.0, _13533);
                        }
                        if (_18599 <= 0.0)
                        {
                            _20212 = _18631;
                            _20057 = _18484;
                            _20056 = _18483;
                            continue;
                        }
                        float _18665;
                        if (_354._m29[_18482]._m5 > 0.0)
                        {
                            float _13689 = mix(1.0, _1671.sample(_1671Smplr, (((_3971._m0.xy + (_354._m41.xy * (_354._m41.z - _3971._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_18482]._m5 * fast::clamp(1.0 - ((_3971._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                            if (_13689 <= 0.0)
                            {
                                _20212 = _18631;
                                _20057 = _18484;
                                _20056 = _18483;
                                continue;
                            }
                            _18665 = _13689;
                        }
                        else
                        {
                            _18665 = 1.0;
                        }
                        float _18626;
                        do
                        {
                            if (_354._m29[_18482]._m3 == 0)
                            {
                                _18626 = 1.0;
                                break;
                            }
                            float2 _13741 = float2(1.0) / float2(int3(_1787.get_width(), _1787.get_height(), _1787.get_array_size()).xy);
                            bool _18618;
                            float _18627;
                            int _18602 = 0;
                            for (;;)
                            {
                                if (_18602 < _354._m29[_18482]._m3)
                                {
                                    int _13824 = _18602 / 4;
                                    int _13826 = spvSMod(_18602, 4);
                                    float4 _13842 = _354._m29[_18482]._m7[_18602] * float4(_3971._m0 + (_10899 * _354._m29[_18482]._m2[_13824][_13826]), 1.0);
                                    float _13845 = _13842.x * 0.5;
                                    float _13846 = _13845 + 0.5;
                                    float _13849 = _13842.y * 0.5;
                                    float _13850 = 0.5 - _13849;
                                    float _13852 = _13842.z;
                                    float3 _13853 = float3(_13846, _13850, _13852);
                                    float _13869 = _13741.x * 2.0;
                                    float _13870 = fast::min(fast::min(_13846, _13850), fast::min(0.5 - _13845, _13849 + 0.5)) - _13869;
                                    if ((isunordered(_13870, 0.0) || _13870 < 0.0))
                                    {
                                        _18602++;
                                        continue;
                                    }
                                    float _13918 = float(_354._m29[_18482]._m4 + _18602);
                                    int _18603;
                                    float _18604;
                                    _18604 = 0.0;
                                    _18603 = -1;
                                    float _18625;
                                    for (; _18603 <= 1; _18604 = _18625, _18603++)
                                    {
                                        _18625 = _18604;
                                        for (int _18623 = -1; _18623 <= 1; )
                                        {
                                            float4 _13945 = float4(_13853.xy + (float2(float(_18603), float(_18623)) * _13741), _13918, _13852);
                                            _18625 += _1787.sample_compare(_1787Smplr, _13945.xy, uint(rint(_13945.z)), _13852);
                                            _18623++;
                                            continue;
                                        }
                                    }
                                    float _13959 = _18604 * 0.111111111938953399658203125;
                                    int _13890 = _18602 + 1;
                                    bool _13896 = _354._m29[_18482]._m6 > 0.0;
                                    float _18605;
                                    if ((_13890 == _354._m29[_18482]._m3) && _13896)
                                    {
                                        _18605 = mix(1.0, _13959, fast::clamp(_13870 / _354._m29[_18482]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _18605 = _13959;
                                    }
                                    float _13766 = _13870 * 10.0;
                                    bool _13768 = _13766 < 1.0;
                                    bool _13775;
                                    if (_13768)
                                    {
                                        _13775 = _13890 < _354._m29[_18482]._m3;
                                    }
                                    else
                                    {
                                        _13775 = _13768;
                                    }
                                    float _18615;
                                    if (_13775)
                                    {
                                        float4 _13984 = _354._m29[_18482]._m7[_13890] * float4(_3971._m0 + (_10899 * _354._m29[_18482]._m2[_13890 / 4][spvSMod(_13890, 4)]), 1.0);
                                        float _13987 = _13984.x * 0.5;
                                        float _13988 = _13987 + 0.5;
                                        float _13991 = _13984.y * 0.5;
                                        float _13992 = 0.5 - _13991;
                                        float _13994 = _13984.z;
                                        float3 _13995 = float3(_13988, _13992, _13994);
                                        float _14012 = fast::min(fast::min(_13988, _13992), fast::min(0.5 - _13987, _13991 + 0.5)) - _13869;
                                        float _18616;
                                        if (_14012 >= 0.0)
                                        {
                                            float _14060 = float(_354._m29[_18482]._m4 + _13890);
                                            int _18610;
                                            float _18611;
                                            _18611 = 0.0;
                                            _18610 = -1;
                                            float _18622;
                                            for (; _18610 <= 1; _18611 = _18622, _18610++)
                                            {
                                                _18622 = _18611;
                                                for (int _18620 = -1; _18620 <= 1; )
                                                {
                                                    float4 _14087 = float4(_13995.xy + (float2(float(_18610), float(_18620)) * _13741), _14060, _13994);
                                                    _18622 += _1787.sample_compare(_1787Smplr, _14087.xy, uint(rint(_14087.z)), _13994);
                                                    _18620++;
                                                    continue;
                                                }
                                            }
                                            float _14101 = _18611 * 0.111111111938953399658203125;
                                            float _18612;
                                            if (((_18602 + 2) == _354._m29[_18482]._m3) && _13896)
                                            {
                                                _18612 = mix(1.0, _14101, fast::clamp(_14012 / _354._m29[_18482]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _18612 = _14101;
                                            }
                                            _18616 = mix(_18612, _18605, _13766);
                                        }
                                        else
                                        {
                                            float _18617;
                                            if (_13896)
                                            {
                                                _18617 = mix(1.0, _18605, _13766);
                                            }
                                            else
                                            {
                                                _18617 = _18605;
                                            }
                                            _18616 = _18617;
                                        }
                                        _18615 = _18616;
                                    }
                                    else
                                    {
                                        _18615 = _18605;
                                    }
                                    _18627 = _18615;
                                    _18618 = true;
                                    break;
                                }
                                else
                                {
                                    _18627 = _18631;
                                    _18618 = false;
                                    break;
                                }
                            }
                            if (_18618)
                            {
                                _18626 = _18627;
                                break;
                            }
                            _18626 = 1.0;
                            break;
                        } while(false);
                        float _13575 = _18665 * _18626;
                        if (_13575 <= 0.0)
                        {
                            _20212 = _18626;
                            _20057 = _18484;
                            _20056 = _18483;
                            continue;
                        }
                        bool _13581 = !_13507;
                        bool _13587;
                        if (_13581)
                        {
                            _13587 = _354._m19 != 0;
                        }
                        else
                        {
                            _13587 = _13581;
                        }
                        bool _13593;
                        if (_13587)
                        {
                            _13593 = _4641 != 0.0;
                        }
                        else
                        {
                            _13593 = _13587;
                        }
                        float _18763;
                        if (_13593 && (_13645 > 0.0))
                        {
                            float _18718;
                            do
                            {
                                float3 _14139 = fast::normalize(float3(dot(_13529, _3971._m4), dot(_13529, _3971._m5), dot(_13529, _3971._m3)));
                                float2 _14152 = ((_14139.xy / float2(fast::max(_14139.z, 0.100000001490116119384765625))) * _4641) * _4641;
                                float _14158 = length(_14152) / exp2(_3988.y);
                                float _14260 = fast::clamp((_14158 - 0.5) * 0.666666686534881591796875, 0.0, 1.0);
                                if (_14260 <= 0.0)
                                {
                                    _18718 = 1.0;
                                    break;
                                }
                                float3 _14267 = float3(_18080, 1.0);
                                float4 _14269 = _1031.sample(_1031Smplr, _14267.xy, uint(rint(_14267.z)), level(_3988.y));
                                float _14270 = _14269.w;
                                float _14171 = 1.0 - _14270;
                                float _14174 = _14260 * _14171;
                                float _14191 = fast::clamp(ceil(((_14158 * _14174) * 2.0) * _354._m21), 1.0, 16.0 * _354._m21);
                                float3 _14208 = float3((_14152 * _14174) * (float2(1.0) / float2(int3(_1031.get_width(), _1031.get_height(), _1031.get_array_size()).xy)), _14171) / float3(_14191);
                                float _18713;
                                float3 _18716;
                                _18716 = float3(_18080, _14270);
                                _18713 = 0.0;
                                int _18712 = 0;
                                for (;;)
                                {
                                    bool _14220 = _18712 < int(_14191);
                                    bool _14226;
                                    if (_14220)
                                    {
                                        _14226 = (_18713 * 32.0) < 1.0;
                                    }
                                    else
                                    {
                                        _14226 = _14220;
                                    }
                                    if (_14226)
                                    {
                                        float3 _14230 = _18716 + _14208;
                                        float3 _14277 = float3(_14230.xy, 1.0);
                                        _18716 = _14230;
                                        _18713 = fast::max(_18713, _1031.sample(_1031Smplr, _14277.xy, uint(rint(_14277.z)), level(_3988.y)).w - _14230.z);
                                        _18712++;
                                        continue;
                                    }
                                    else
                                    {
                                        break;
                                    }
                                }
                                _18718 = fast::clamp(1.0 - (_18713 * 32.0), 0.0, 1.0);
                                break;
                            } while(false);
                            float _13605 = _13575 * mix(1.0, _18718, _13645);
                            if (_13605 <= 0.0)
                            {
                                _20212 = _18626;
                                _20057 = _18484;
                                _20056 = _18483;
                                continue;
                            }
                            _18763 = _13605;
                        }
                        else
                        {
                            _18763 = _13575;
                        }
                        float3 _14300 = (_354._m29[_18482]._m1.xyz * _354._m29[_18482]._m1.w) * _354._m13;
                        float3 _14313 = powr(fast::max(mix(float3(dot(_14300, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14300, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _20212 = _18626;
                        _20057 = _18484 + ((_14313 * _18599) * _18763);
                        _20056 = _18483 + (((_14313 * _18763) * _17736.xyz) * powr(fast::max(0.0, dot(fast::normalize(_13529 + _3976), _18414)), _18413.w));
                    }
                    _18491 = _18483;
                    _18486 = _18484;
                    _18485 = _10953;
                }
                else
                {
                    _18491 = float3(0.0);
                    _18486 = float3(0.0);
                    _18485 = float3(0.0);
                }
                float3 _18500;
                float3 _18501;
                float3 _18502;
                if (_10482 > 0.0)
                {
                    float3 _10520 = float3(_10482);
                    bool _14365;
                    if (_3910)
                    {
                        _14365 = (_1055._m7 & 120) == 0;
                    }
                    else
                    {
                        _14365 = _3910;
                    }
                    float3 _14368 = fast::normalize(_3971._m1);
                    float3 _18488;
                    _18488 = float3(0.0);
                    float3 _20058;
                    for (int _18487 = 0; _18487 < _354._m27; _18488 = _20058, _18487++)
                    {
                        float _14381 = dot(_354._m29[_18487]._m0.xyz, _14368);
                        float _18577;
                        if (_14365)
                        {
                            _18577 = fast::max(0.0, _14381);
                        }
                        else
                        {
                            _18577 = abs(_14381);
                        }
                        if (_18577 <= 0.0)
                        {
                            _20058 = _18488;
                            continue;
                        }
                        float _18579;
                        if (_354._m29[_18487]._m5 > 0.0)
                        {
                            _18579 = mix(1.0, _1671.sample(_1671Smplr, (((_3971._m0.xy + (_354._m41.xy * (_354._m41.z - _3971._m0.z))) - _354._m40.xy) * _354._m40.zw), level(0.0)).x, _354._m29[_18487]._m5 * fast::clamp(1.0 - ((_3971._m0.z - _354._m41.z) * _354._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _18579 = 1.0;
                        }
                        float _18592;
                        if (_18579 > 0.0)
                        {
                            float _18582;
                            do
                            {
                                int _14497 = _354._m29[_18487]._m3 - 1;
                                if (_14497 < 0)
                                {
                                    _18582 = 1.0;
                                    break;
                                }
                                float4 _14578 = _354._m29[_18487]._m7[_14497] * float4(_3971._m0 + (_14368 * _354._m29[_18487]._m2[_14497 / 4][spvSMod(_14497, 4)]), 1.0);
                                float _14581 = _14578.x * 0.5;
                                float _14582 = _14581 + 0.5;
                                float _14585 = _14578.y * 0.5;
                                float _14586 = 0.5 - _14585;
                                float _14588 = _14578.z;
                                float _14606 = fast::min(fast::min(_14582, _14586), fast::min(0.5 - _14581, _14585 + 0.5)) - ((float2(1.0) / float2(int3(_1787.get_width(), _1787.get_height(), _1787.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_14606, 0.0) || _14606 < 0.0))
                                {
                                    _18582 = 1.0;
                                    break;
                                }
                                float4 _14533 = float4(_14582, _14586, float(_354._m29[_18487]._m4 + _14497), _14588);
                                float _14535 = _1787.sample_compare(_1787Smplr, _14533.xy, uint(rint(_14533.z)), _14588);
                                float _18581;
                                if (_354._m29[_18487]._m6 > 0.0)
                                {
                                    _18581 = mix(1.0, _14535, fast::clamp(_14606 / _354._m29[_18487]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _18581 = _14535;
                                }
                                _18582 = _18581;
                                break;
                            } while(false);
                            _18592 = _18579 * _18582;
                        }
                        else
                        {
                            _18592 = _18579;
                        }
                        float3 _14628 = (_354._m29[_18487]._m1.xyz * _354._m29[_18487]._m1.w) * _354._m13;
                        _20058 = _18488 + ((powr(fast::max(mix(float3(dot(_14628, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _14628, float3(_354._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _18577) * _18592);
                    }
                    _18502 = mix(_18485, _3971._m9, _10520);
                    _18501 = mix(_18486, _3971._m10 + _18488, _10520);
                    _18500 = _18491 * (1.0 - _10482);
                }
                else
                {
                    _18502 = _18485;
                    _18501 = _18486;
                    _18500 = _18491;
                }
                float4 _4455 = out.m_3905;
                float3 _14662 = powr(fast::max((powr(fast::max(_4455.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), _18502 + _18501, float3(_1055._m19))) + (_18500 * _1055._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3905.x = _14662.x;
                out.m_3905.y = _14662.y;
                out.m_3905.z = _14662.z;
            }
            if ((_1055._m14 & 262144) == 262144)
            {
                float4 _4480 = out.m_3905;
                float3 _4482 = _4480.xyz + (_18106.xyz * _1055._m20);
                out.m_3905.x = _4482.x;
                out.m_3905.y = _4482.y;
                out.m_3905.z = _4482.z;
            }
            float4 _4490 = out.m_3905;
            float4 _18575;
            do
            {
                float _14795 = _354._m6.w * _354._m34;
                float3 _14869 = transpose(float3x3(_354._m2[0].xyz, _354._m2[1].xyz, _354._m2[2].xyz)) * _354._m2[3].xyz;
                float3 _14870 = -_14869;
                float _14822 = _14870.z;
                float _14826 = fast::min(_14822, _3971._m0.z);
                float _14830 = fast::max(_14822, _3971._m0.z);
                float _14833 = _14830 - _14826;
                float _18552;
                if (_14833 > 1.0)
                {
                    _18552 = ((fast::min(_14830, _354._m35) - fast::min(_14826, _354._m35)) + (_354._m37 * (exp((-fast::max(fast::max(_14826, _354._m35) - _354._m35, 0.0)) / _354._m37) - exp((-fast::max(fast::max(_14830, _354._m35) - _354._m35, 0.0)) / _354._m37)))) / _14833;
                }
                else
                {
                    _18552 = exp((-fast::max((0.5 * (_14826 + _14830)) - _354._m35, 0.0)) / _354._m37);
                }
                float _14809 = _14795 * smoothstep(_354._m7.x, fast::max(_354._m7.y, _354._m7.x + 1.0), _3981 * mix(_18552, 1.0, _354._m36));
                float _18557;
                do
                {
                    if (_354._m6.w <= 0.0)
                    {
                        _18557 = 0.0;
                        break;
                    }
                    float _18553;
                    do
                    {
                        if (_354._m28.y <= 0.0)
                        {
                            _18553 = 0.0;
                            break;
                        }
                        _18553 = smoothstep(_354._m28.x, fast::max(_354._m28.y, _354._m28.x + 1.0), distance(_14870, _3971._m0));
                        break;
                    } while(false);
                    float _18556;
                    do
                    {
                        if (_354._m7.w <= 0.0)
                        {
                            _18556 = 0.0;
                            break;
                        }
                        float _18555;
                        _18555 = 0.0;
                        for (int _18554 = 0; _18554 < 16; )
                        {
                            float2 _15037 = mix(_14870.xy, _3971._m0.xy, float2((float(_18554) + 0.5) * 0.0625));
                            float2 _15048 = fast::min(_15037 - _354._m8.xy, _354._m8.zw - _15037);
                            _18555 += (1.0 - smoothstep(0.0, _354._m7.w, fast::min(_15048.x, _15048.y)));
                            _18554++;
                            continue;
                        }
                        _18556 = 1.0 - exp(-(((_18555 * 0.375) * distance(_14870.xy, _3971._m0.xy)) / _354._m7.w));
                        break;
                    } while(false);
                    _18557 = _354._m6.w * fast::max(_18553, _18556);
                    break;
                } while(false);
                float _18564;
                if ((_1055._m14 & 16777216) == 16777216)
                {
                    _18564 = 1.0 - smoothstep(_1055._m24, _1055._m25, _3981);
                }
                else
                {
                    _18564 = 1.0;
                }
                if ((_1055._m14 & 67108864) == 67108864)
                {
                    float3 _14704 = mix(_4490.xyz, _354._m6.xyz, float3(_14809));
                    float4 _17978;
                    _17978.x = _14704.x;
                    _17978.y = _14704.y;
                    _17978.z = _14704.z;
                    float3 _15088 = fast::normalize(_3971._m0 + _14869);
                    float4 _15122 = _926.sample(_926Smplr, float3(-_15088.x, _15088.yz));
                    float _15145 = fast::max(dot(_15088, _354._m31.xyz), 0.0);
                    float _15149 = 1.0 - abs(_15088.z);
                    float _18570;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18570 = 0.0;
                            break;
                        }
                        float3 _15204 = fast::normalize(_15088);
                        float _15206 = _15204.z;
                        float _18569;
                        if (_15206 > 0.0)
                        {
                            _18569 = fast::clamp((fast::max(_354._m35 - _14822, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_14822, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_15206 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18569 = 1.0;
                        }
                        _18570 = (_14795 * (1.0 - smoothstep(0.0, _354._m7.z, _15206))) * mix(_18569, 1.0, _354._m36);
                        break;
                    } while(false);
                    _18575 = float4(mix(_17978.xyz, mix((_15122.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_15145 * _15145) * _15145) * _15145) * _15149) * _15149) + (0.5 * powr(_15145, 64.0)))), _354._m6.xyz, float3(fast::max(_18570, _354._m6.w * _354._m30.w))), float3(_18557)), _4490.w * _18564);
                    break;
                }
                float4 _18576;
                if (_1055._m26 < 0.0)
                {
                    if (_18564 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _14745 = mix(_4490.xyz, _354._m6.xyz, float3(_14809));
                    float4 _18000 = _4490;
                    _18000.x = _14745.x;
                    _18000.y = _14745.y;
                    _18000.z = _14745.z;
                    float3 _15289 = fast::normalize(_3971._m0 + _14869);
                    float4 _15323 = _926.sample(_926Smplr, float3(-_15289.x, _15289.yz));
                    float _15346 = fast::max(dot(_15289, _354._m31.xyz), 0.0);
                    float _15350 = 1.0 - abs(_15289.z);
                    float _18566;
                    do
                    {
                        if (_354._m7.z <= 0.0)
                        {
                            _18566 = 0.0;
                            break;
                        }
                        float3 _15405 = fast::normalize(_15289);
                        float _15407 = _15405.z;
                        float _18565;
                        if (_15407 > 0.0)
                        {
                            _18565 = fast::clamp((fast::max(_354._m35 - _14822, 0.0) + (_354._m37 * exp((-fast::max(fast::max(_14822, _354._m35) - _354._m35, 0.0)) / _354._m37))) / (_15407 * _354._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _18565 = 1.0;
                        }
                        _18566 = (_14795 * (1.0 - smoothstep(0.0, _354._m7.z, _15407))) * mix(_18565, 1.0, _354._m36);
                        break;
                    } while(false);
                    float3 _14758 = mix(_18000.xyz, mix((_15323.xyz * _354._m30.xyz) + (_354._m33.xyz * ((((((_15346 * _15346) * _15346) * _15346) * _15350) * _15350) + (0.5 * powr(_15346, 64.0)))), _354._m6.xyz, float3(fast::max(_18566, _354._m6.w * _354._m30.w))), float3(_18557));
                    float4 _18013 = _18000;
                    _18013.x = _14758.x;
                    _18013.y = _14758.y;
                    _18013.z = _14758.z;
                    _18576 = _18013;
                }
                else
                {
                    _18576 = mix(float4(_1055._m26, _1055._m26, _1055._m26, _1055._m27), _4490, float4(((1.0 - _14809) * (1.0 - _18557)) * _18564));
                }
                _18575 = _18576;
                break;
            } while(false);
            out.m_3905 = _18575;
        }
        if (_354._m26 == 1)
        {
            float3 _19419;
            do
            {
                int3 _15534 = clamp(int3(floor(((_3971._m0 - _354._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_354._m5._m3.xyz) - int3(1));
                int _15561 = (((((_15534.z * int(_354._m5._m3.y)) + _15534.y) * int(_354._m5._m3.x)) + _15534.x) * 2) + 1;
                if (_1405._m0[_15561] < 3)
                {
                    _19419 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1405._m0[_15561] < 6)
                    {
                        _19419 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1405._m0[_15561] < 9)
                        {
                            _19419 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _19419 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3905.x = _19419.x;
            out.m_3905.y = _19419.y;
            out.m_3905.z = _19419.z;
        }
        break;
    } while(false);
    return out;
}


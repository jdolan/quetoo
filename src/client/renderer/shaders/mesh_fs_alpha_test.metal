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

struct _262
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

struct _329
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _334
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

struct _336
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _329 _m5;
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
    _334 _m29[2];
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
    float4 _m42;
};

struct _1039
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
    float4 _m34[3];
};

struct _1389
{
    int _m0[1];
};

struct _1406
{
    int _m0[1];
};

struct _3005
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _3007
{
    int _m0;
    _3005 _m1[1];
};

struct _3037
{
    int _m0;
    _3005 _m1[1];
};

struct _3044
{
    uint4 _m0[4];
    float _m1;
};

constant float _16293 = {};
constant float3 _16302 = {};
constant float4 _16327 = {};
constant float4 _18339 = {};

constant spvUnsafeArray<float2, 16> _2626 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3618 [[color(0)]];
    float m_3576 [[color(1)]];
};

struct main0_in
{
    float3 m_3624_m0 [[user(locn0)]];
    float3 m_3624_m1 [[user(locn1)]];
    float3 m_3624_m2 [[user(locn2)]];
    float3 m_3624_m3 [[user(locn3)]];
    float3 m_3624_m4 [[user(locn4)]];
    float3 m_3624_m5 [[user(locn5)]];
    float2 m_3624_m6 [[user(locn6)]];
    float3 m_3624_m7 [[user(locn7)]];
    float4 m_3624_m8 [[user(locn8)]];
    float3 m_3624_m9 [[user(locn9)]];
    float3 m_3624_m10 [[user(locn10)]];
    float m_3624_m11 [[user(locn11)]];
    float m_3456 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _336& _338 [[buffer(0)]], constant _3044& _3046 [[buffer(1)]], constant _1039& _1041 [[buffer(2)]], const device _3007& _3009 [[buffer(3)]], const device _3037& _3039 [[buffer(4)]], const device _1389& _1391 [[buffer(5)]], const device _1406& _1408 [[buffer(6)]], texture2d_array<float> _1016 [[texture(0)]], depth2d<float> _2359 [[texture(1)]], depth2d<float> _2370 [[texture(2)]], depth2d<float> _2381 [[texture(3)]], depth2d<float> _2392 [[texture(4)]], depth2d<float> _2403 [[texture(5)]], depth2d<float> _2410 [[texture(6)]], texture3d<float> _1465 [[texture(7)]], texture3d<float> _1480 [[texture(8)]], texturecube<float> _911 [[texture(9)]], texture2d<float> _1178 [[texture(10)]], texture2d<float> _1182 [[texture(11)]], depth2d_array<float> _1929 [[texture(12)]], texture2d<float> _1814 [[texture(13)]], texture2d<float> _1542 [[texture(14)]], sampler _1016Smplr [[sampler(0)]], sampler _2359Smplr [[sampler(1)]], sampler _2370Smplr [[sampler(2)]], sampler _2381Smplr [[sampler(3)]], sampler _2392Smplr [[sampler(4)]], sampler _2403Smplr [[sampler(5)]], sampler _2410Smplr [[sampler(6)]], sampler _1465Smplr [[sampler(7)]], sampler _1480Smplr [[sampler(8)]], sampler _911Smplr [[sampler(9)]], sampler _1178Smplr [[sampler(10)]], sampler _1182Smplr [[sampler(11)]], sampler _1929Smplr [[sampler(12)]], sampler _1814Smplr [[sampler(13)]], sampler _1542Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _262 _3624 = {};
    _3624._m0 = in.m_3624_m0;
    _3624._m1 = in.m_3624_m1;
    _3624._m2 = in.m_3624_m2;
    _3624._m3 = in.m_3624_m3;
    _3624._m4 = in.m_3624_m4;
    _3624._m5 = in.m_3624_m5;
    _3624._m6 = in.m_3624_m6;
    _3624._m7 = in.m_3624_m7;
    _3624._m8 = in.m_3624_m8;
    _3624._m9 = in.m_3624_m9;
    _3624._m10 = in.m_3624_m10;
    _3624._m11 = in.m_3624_m11;
    do
    {
        out.m_3576 = gl_FragCoord.z;
        bool _3581 = _3046._m1 > 0.0;
        bool _3591;
        if (_3581)
        {
            _3591 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _3046._m1;
        }
        else
        {
            _3591 = _3581;
        }
        if (_3591)
        {
            discard_fragment();
        }
        bool _3597 = _3046._m1 < 0.0;
        bool _3608;
        if (_3597)
        {
            _3608 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _3046._m1);
        }
        else
        {
            _3608 = _3597;
        }
        if (_3608)
        {
            discard_fragment();
        }
        if (_338._m25 != 0)
        {
            out.m_3618 = float4(1.0);
            break;
        }
        float3 _3629 = fast::normalize(-_3624._m2);
        float _3634 = length(_3624._m2);
        bool _3644 = _1041._m14 == 0;
        if (_3644)
        {
            float3 _4115 = float3(_3624._m6, 0.0);
            float4 _4116 = _1016.sample(_1016Smplr, _4115.xy, uint(rint(_4115.z)));
            if ((_1041._m7 & 1024) == 1024)
            {
                if (_4116.w < _1041._m8)
                {
                    discard_fragment();
                }
            }
            float4 _17124;
            do
            {
                if (int3(_1016.get_width(), _1016.get_height(), _1016.get_array_size()).z < 4)
                {
                    _17124 = float4(0.0);
                    break;
                }
                float3 _4133 = float3(_3624._m6, 3.0);
                _17124 = _1016.sample(_1016Smplr, _4133.xy, uint(rint(_4133.z)));
                break;
            } while(false);
            float3 _3679 = _4116.xyz * (1.0 - _17124.w);
            _4116.x = _3679.x;
            _4116.y = _3679.y;
            _4116.z = _3679.z;
            float3 _3698 = _4116.xyz + ((_1041._m34[0] * _17124.x).xyz * _17124.w);
            float4 _15651 = _4116;
            _15651.x = _3698.x;
            _15651.y = _3698.y;
            _15651.z = _3698.z;
            float3 _3717 = _15651.xyz + ((_1041._m34[1] * _17124.y).xyz * _17124.w);
            float4 _15659 = _15651;
            _15659.x = _3717.x;
            _15659.y = _3717.y;
            _15659.z = _3717.z;
            float3 _3736 = _15659.xyz + ((_1041._m34[2] * _17124.z).xyz * _17124.w);
            float4 _15667 = _15659;
            _15667.x = _3736.x;
            _15667.y = _3736.y;
            _15667.z = _3736.z;
            float4 _17129;
            if (_338._m26 == 2)
            {
                float3 _17127;
                do
                {
                    int3 _4196 = clamp(int3(floor(((_3624._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _4223 = (((((_4196.z * int(_338._m5._m3.y)) + _4196.y) * int(_338._m5._m3.x)) + _4196.x) * 2) + 1;
                    if (_1391._m0[_4223] < 3)
                    {
                        _17127 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_4223] < 6)
                        {
                            _17127 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1391._m0[_4223] < 9)
                            {
                                _17127 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17127 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4145 = _17127 * (0.5 + dot(_15667.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15676 = _15667;
                _15676.x = _4145.x;
                _15676.y = _4145.y;
                _15676.z = _4145.z;
                _17129 = _15676;
            }
            else
            {
                _17129 = _15667;
            }
            out.m_3618 = _17129 * _3624._m8;
            float _4265 = fast::clamp((_3634 - _338._m17) * 0.0078125, 0.0, 1.0);
            float3 _17267;
            float3 _17268;
            float3 _17273;
            float4 _17288;
            float3 _17292;
            if (_4265 < 1.0)
            {
                float4 _17195;
                float3 _17196;
                if ((_1041._m14 & 131072) == 131072)
                {
                    _17196 = fast::normalize(_3624._m3);
                    _17195 = float4(_17129.xyz, powr(1.0 + _1041._m11, 4.0));
                }
                else
                {
                    float3 _4397 = float3(_3624._m6, 1.0);
                    float3 _4408 = float3(_1041._m9, _1041._m9, 1.0);
                    float3 _4433 = float3(_3624._m6, 2.0);
                    float4 _4434 = _1016.sample(_1016Smplr, _4433.xy, uint(rint(_4433.z)));
                    float3 _4439 = _4434.xyz * _1041._m10;
                    float4 _15682;
                    _15682.x = _4439.x;
                    _15682.y = _4439.y;
                    _15682.z = _4439.z;
                    float2 _4466;
                    _4466.x = _1016.calculate_clamped_lod(_1016Smplr, _3624._m6);
                    _4466.y = _1016.calculate_unclamped_lod(_1016Smplr, _3624._m6);
                    float _4488 = powr(1.0 + (_1041._m11 * _4434.w), 4.0);
                    _17196 = fast::normalize(float3x3(_3624._m4, _3624._m5, _3624._m3) * (((_1016.sample(_1016Smplr, _4397.xy, uint(rint(_4397.z))).xyz * 2.0) - float3(1.0)) * _4408));
                    _17195 = float4(_15682.xyz * powr((_4488 + 8.0) / (powr(1.0 + _1041._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4488 * fast::min(1.0 / (1.0 + (_4488 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _4397.xy, uint(rint(_4397.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4408), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4488 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _4397.xy, uint(rint(_4397.z)), level(fast::max(1.0, _4466.x))).xyz * 2.0) - float3(1.0)) * _4408), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4559 = powr(fast::max(_17195.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15697 = _17195;
                _15697.x = _4559.x;
                _15697.y = _4559.y;
                _15697.z = _4559.z;
                float _4567 = fract(sin(dot(_3624._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4277 = sin(_4567);
                float _4279 = cos(_4567);
                float3 _4682 = fast::normalize(_3624._m1);
                float _4703 = 0.5 * _4682.z;
                float4 _4741 = _1480.sample(_1480Smplr, _3624._m7);
                float4 _4748 = _1480.sample(_1480Smplr, _3624._m7);
                float _4713 = fast::max(0.25, _4741.y) * (1.0 - (_4748.x * _338._m16));
                float3 _17198;
                _17198 = float3(0.0);
                for (int _17197 = 0; _17197 < _338._m27; )
                {
                    float3 _4801 = (_338._m29[_17197]._m1.xyz * _338._m29[_17197]._m1.w) * _338._m13;
                    _17198 += (powr(fast::max(mix(float3(dot(_4801, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4801, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_17197]._m0.z, 0.0));
                    _17197++;
                    continue;
                }
                float3 _4736 = (powr(fast::max((powr(float3(2.0) + _911.sample(_911Smplr, _4682, level(6.0)).xyz, float3(2.0)) * float3(_338._m12)) * _4713, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4703)) + (((_17198 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4713), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4703));
                float3 _17210;
                float3 _17213;
                if (_338._m23 == 0)
                {
                    int3 _4842 = clamp(int3(floor(((_3624._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _4863 = ((((_4842.z * int(_338._m5._m3.y)) + _4842.y) * int(_338._m5._m3.x)) + _4842.x) * 2;
                    int _4869 = _4863 + 1;
                    float3 _17211;
                    float3 _17214;
                    _17214 = float3(0.0);
                    _17211 = float3(0.0);
                    float3 _17879;
                    float3 _17880;
                    for (int _17199 = 0; _17199 < _1391._m0[_4869]; _17214 = _17880, _17211 = _17879, _17199++)
                    {
                        int _4612 = _1391._m0[_4863] + _17199;
                        do
                        {
                            float3 _4906 = _3009._m1[_1408._m0[_4612]]._m0.xyz - _3624._m0;
                            float _4915 = fast::clamp(1.0 - (length(_4906) / _3009._m1[_1408._m0[_4612]]._m0.w), 0.0, 1.0);
                            if (_4915 <= 0.0)
                            {
                                _17880 = _17214;
                                _17879 = _17211;
                                break;
                            }
                            float3 _4929 = fast::normalize(_338._m2 * float4(_4906, 0.0)).xyz;
                            float _4944 = dot(_4929, _17196);
                            float _17727;
                            if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                            {
                                _17727 = abs(_4944);
                            }
                            else
                            {
                                _17727 = fast::max(0.0, _4944);
                            }
                            if ((_4915 * _17727) <= 0.0)
                            {
                                _17880 = _17214;
                                _17879 = _17211;
                                break;
                            }
                            float3 _5016 = (_3009._m1[_1408._m0[_4612]]._m1.xyz * _3009._m1[_1408._m0[_4612]]._m1.w) * _338._m13;
                            float3 _5029 = powr(fast::max(mix(float3(dot(_5016, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5016, float3(_338._m14)) * _4915, float3(0.0)), float3(2.2000000476837158203125));
                            float _17785;
                            do
                            {
                                if (_3009._m1[_1408._m0[_4612]]._m2.x < 0.0)
                                {
                                    _17785 = 1.0;
                                    break;
                                }
                                float2 _5092 = float2(int2(_2359.get_width(), _2359.get_height()));
                                float2 _5099 = _3009._m1[_1408._m0[_4612]]._m2 / _5092;
                                float3 _5109 = _3624._m0 - _3009._m1[_1408._m0[_4612]]._m0.xyz;
                                float _5121 = ((_3009._m1[_1408._m0[_4612]]._m0.w * 3.0) * (length(_5109) / _3009._m1[_1408._m0[_4612]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5143 = (_3624._m0 + ((_3624._m1 * _5121) * (1.0 - fast::max(dot(_3624._m1, fast::normalize(-_5109)), 0.0)))) - _3009._m1[_1408._m0[_4612]]._m0.xyz;
                                float _5149 = length(_5143) / _3009._m1[_1408._m0[_4612]]._m0.w;
                                float3 _5280 = abs(_5143);
                                float _5282 = _5280.x;
                                float _5284 = _5280.y;
                                bool _5285 = _5282 >= _5284;
                                bool _5293;
                                if (_5285)
                                {
                                    _5293 = _5282 >= _5280.z;
                                }
                                else
                                {
                                    _5293 = _5285;
                                }
                                int _17730;
                                if (_5293)
                                {
                                    _17730 = (_5143.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5319 = _5284 >= _5282;
                                    bool _5327;
                                    if (_5319)
                                    {
                                        _5327 = _5284 >= _5280.z;
                                    }
                                    else
                                    {
                                        _5327 = _5319;
                                    }
                                    int _17732;
                                    if (_5327)
                                    {
                                        _17732 = (_5143.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17732 = (_5143.z > 0.0) ? 4 : 5;
                                    }
                                    _17730 = _17732;
                                }
                                float3 _17735;
                                float3 _17740;
                                if (_17730 == 0)
                                {
                                    _17740 = float3(0.0, -1.0, 0.0);
                                    _17735 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17736;
                                    float3 _17741;
                                    if (_17730 == 1)
                                    {
                                        _17741 = float3(0.0, -1.0, 0.0);
                                        _17736 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17737;
                                        float3 _17742;
                                        if (_17730 == 2)
                                        {
                                            _17742 = float3(0.0, 0.0, 1.0);
                                            _17737 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5391 = _17730 == 3;
                                            float3 _17738;
                                            if (_5391)
                                            {
                                                _17738 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17738 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17730 == 4));
                                            }
                                            _17742 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5391));
                                            _17737 = _17738;
                                        }
                                        _17741 = _17742;
                                        _17736 = _17737;
                                    }
                                    _17740 = _17741;
                                    _17735 = _17736;
                                }
                                float2 _5161 = float2(0.5) / _5092;
                                float2 _5164 = _5099 + _5161;
                                float2 _5170 = (_5099 + float2(0.03125)) - _5161;
                                float _5177 = _4915 * fast::clamp(1.0 - (_3634 * 0.00048828125), 0.0, 1.0);
                                int _17745;
                                if (_5177 > 0.300000011920928955078125)
                                {
                                    _17745 = 1;
                                }
                                else
                                {
                                    _17745 = (_5177 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5190 = max(1, (_338._m18 / _17745));
                                float _17747;
                                _17747 = 0.0;
                                float _5264;
                                for (int _17746 = 0; _17746 < _5190; _17747 = _5264, _17746++)
                                {
                                    float3 _5236 = _5143 + (((_17735 * ((_4279 * _2626[_17746].x) - (_4277 * _2626[_17746].y))) - (_17740 * ((_4277 * _2626[_17746].x) + (_4279 * _2626[_17746].y)))) * _5121);
                                    float3 _5408 = abs(_5236);
                                    float _5410 = _5408.x;
                                    float _5412 = _5408.y;
                                    bool _5413 = _5410 >= _5412;
                                    bool _5421;
                                    if (_5413)
                                    {
                                        _5421 = _5410 >= _5408.z;
                                    }
                                    else
                                    {
                                        _5421 = _5413;
                                    }
                                    float _17748;
                                    float _17753;
                                    float _17758;
                                    int _17763;
                                    if (_5421)
                                    {
                                        bool _5427 = _5236.x > 0.0;
                                        float _17749;
                                        if (_5427)
                                        {
                                            _17749 = -_5236.z;
                                        }
                                        else
                                        {
                                            _17749 = _5236.z;
                                        }
                                        _17763 = _5427 ? 0 : 1;
                                        _17758 = _5410;
                                        _17753 = -_5236.y;
                                        _17748 = _17749;
                                    }
                                    else
                                    {
                                        bool _5447 = _5412 >= _5410;
                                        bool _5455;
                                        if (_5447)
                                        {
                                            _5455 = _5412 >= _5408.z;
                                        }
                                        else
                                        {
                                            _5455 = _5447;
                                        }
                                        float _17750;
                                        float _17755;
                                        float _17760;
                                        int _17765;
                                        if (_5455)
                                        {
                                            bool _5461 = _5236.y > 0.0;
                                            float _17756;
                                            if (_5461)
                                            {
                                                _17756 = _5236.z;
                                            }
                                            else
                                            {
                                                _17756 = -_5236.z;
                                            }
                                            _17765 = _5461 ? 2 : 3;
                                            _17760 = _5412;
                                            _17755 = _17756;
                                            _17750 = _5236.x;
                                        }
                                        else
                                        {
                                            bool _5479 = _5236.z > 0.0;
                                            float _17752;
                                            if (_5479)
                                            {
                                                _17752 = _5236.x;
                                            }
                                            else
                                            {
                                                _17752 = -_5236.x;
                                            }
                                            _17765 = _5479 ? 4 : 5;
                                            _17760 = _5408.z;
                                            _17755 = -_5236.y;
                                            _17750 = _17752;
                                        }
                                        _17763 = _17765;
                                        _17758 = _17760;
                                        _17753 = _17755;
                                        _17748 = _17750;
                                    }
                                    float2 _5504 = (float2(_17748, _17753) / float2(2.0 * _17758)) + float2(0.5);
                                    _5504.y = 1.0 - _5504.y;
                                    float3 _5260 = float3(fast::clamp(_5099 + (_5504 * float2(0.03125)), _5164, _5170), _5149);
                                    float _17768;
                                    do
                                    {
                                        if (_17763 == 0)
                                        {
                                            _17768 = _2359.sample_compare(_2359Smplr, _5260.xy, _5149);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17763 == 1)
                                            {
                                                _17768 = _2370.sample_compare(_2370Smplr, _5260.xy, _5149);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17763 == 2)
                                                {
                                                    _17768 = _2381.sample_compare(_2381Smplr, _5260.xy, _5149);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17763 == 3)
                                                    {
                                                        _17768 = _2392.sample_compare(_2392Smplr, _5260.xy, _5149);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17763 == 4)
                                                        {
                                                            _17768 = _2403.sample_compare(_2403Smplr, _5260.xy, _5149);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17768 = _2410.sample_compare(_2410Smplr, _5260.xy, _5149);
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
                                    _5264 = _17747 + _17768;
                                }
                                _17785 = _17747 / float(_5190);
                                break;
                            } while(false);
                            if (_17785 <= 0.0)
                            {
                                _17880 = _17214;
                                _17879 = _17211;
                                break;
                            }
                            _17880 = _17214 + ((_5029 * _17727) * _17785);
                            _17879 = _17211 + (((_5029 * _17785) * _15697.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4929 + _3629), _17196)), _17195.w));
                            break;
                        } while(false);
                    }
                    _17213 = _17214;
                    _17210 = _17211;
                }
                else
                {
                    _17213 = float3(0.0);
                    _17210 = float3(0.0);
                }
                float3 _17209;
                float3 _17212;
                _17212 = _17213;
                _17209 = _17210;
                spvUnsafeArray<uint4, 4> _4580;
                float3 _18072;
                float3 _18073;
                for (int _17200 = 0; _17200 < _3039._m0; _17212 = _18073, _17209 = _18072, _17200++)
                {
                    _4580[0] = _3046._m0[0u];
                    _4580[1] = _3046._m0[1u];
                    _4580[2] = _3046._m0[2u];
                    _4580[3] = _3046._m0[3u];
                    if ((_4580[_17200 >> 7][(_17200 >> 5) & 3] & (1u << uint(_17200 & 31))) != 0u)
                    {
                        float3 _17699;
                        float3 _17700;
                        do
                        {
                            float3 _5630 = _3039._m1[_17200]._m0.xyz - _3624._m0;
                            float _5639 = fast::clamp(1.0 - (length(_5630) / _3039._m1[_17200]._m0.w), 0.0, 1.0);
                            if (_5639 <= 0.0)
                            {
                                _17700 = _17212;
                                _17699 = _17209;
                                break;
                            }
                            float3 _5653 = fast::normalize(_338._m2 * float4(_5630, 0.0)).xyz;
                            float _5668 = dot(_5653, _17196);
                            float _17547;
                            if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                            {
                                _17547 = abs(_5668);
                            }
                            else
                            {
                                _17547 = fast::max(0.0, _5668);
                            }
                            if ((_5639 * _17547) <= 0.0)
                            {
                                _17700 = _17212;
                                _17699 = _17209;
                                break;
                            }
                            float3 _5740 = (_3039._m1[_17200]._m1.xyz * _3039._m1[_17200]._m1.w) * _338._m13;
                            float3 _5753 = powr(fast::max(mix(float3(dot(_5740, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5740, float3(_338._m14)) * _5639, float3(0.0)), float3(2.2000000476837158203125));
                            float _17605;
                            do
                            {
                                if (_3039._m1[_17200]._m2.x < 0.0)
                                {
                                    _17605 = 1.0;
                                    break;
                                }
                                float2 _5816 = float2(int2(_2359.get_width(), _2359.get_height()));
                                float2 _5823 = _3039._m1[_17200]._m2 / _5816;
                                float3 _5833 = _3624._m0 - _3039._m1[_17200]._m0.xyz;
                                float _5845 = ((_3039._m1[_17200]._m0.w * 3.0) * (length(_5833) / _3039._m1[_17200]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5867 = (_3624._m0 + ((_3624._m1 * _5845) * (1.0 - fast::max(dot(_3624._m1, fast::normalize(-_5833)), 0.0)))) - _3039._m1[_17200]._m0.xyz;
                                float _5873 = length(_5867) / _3039._m1[_17200]._m0.w;
                                float3 _6004 = abs(_5867);
                                float _6006 = _6004.x;
                                float _6008 = _6004.y;
                                bool _6009 = _6006 >= _6008;
                                bool _6017;
                                if (_6009)
                                {
                                    _6017 = _6006 >= _6004.z;
                                }
                                else
                                {
                                    _6017 = _6009;
                                }
                                int _17550;
                                if (_6017)
                                {
                                    _17550 = (_5867.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6043 = _6008 >= _6006;
                                    bool _6051;
                                    if (_6043)
                                    {
                                        _6051 = _6008 >= _6004.z;
                                    }
                                    else
                                    {
                                        _6051 = _6043;
                                    }
                                    int _17552;
                                    if (_6051)
                                    {
                                        _17552 = (_5867.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17552 = (_5867.z > 0.0) ? 4 : 5;
                                    }
                                    _17550 = _17552;
                                }
                                float3 _17555;
                                float3 _17560;
                                if (_17550 == 0)
                                {
                                    _17560 = float3(0.0, -1.0, 0.0);
                                    _17555 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17556;
                                    float3 _17561;
                                    if (_17550 == 1)
                                    {
                                        _17561 = float3(0.0, -1.0, 0.0);
                                        _17556 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17557;
                                        float3 _17562;
                                        if (_17550 == 2)
                                        {
                                            _17562 = float3(0.0, 0.0, 1.0);
                                            _17557 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6115 = _17550 == 3;
                                            float3 _17558;
                                            if (_6115)
                                            {
                                                _17558 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17558 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17550 == 4));
                                            }
                                            _17562 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6115));
                                            _17557 = _17558;
                                        }
                                        _17561 = _17562;
                                        _17556 = _17557;
                                    }
                                    _17560 = _17561;
                                    _17555 = _17556;
                                }
                                float2 _5885 = float2(0.5) / _5816;
                                float2 _5888 = _5823 + _5885;
                                float2 _5894 = (_5823 + float2(0.03125)) - _5885;
                                float _5901 = _5639 * fast::clamp(1.0 - (_3634 * 0.00048828125), 0.0, 1.0);
                                int _17565;
                                if (_5901 > 0.300000011920928955078125)
                                {
                                    _17565 = 1;
                                }
                                else
                                {
                                    _17565 = (_5901 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5914 = max(1, (_338._m18 / _17565));
                                float _17567;
                                _17567 = 0.0;
                                float _5988;
                                for (int _17566 = 0; _17566 < _5914; _17567 = _5988, _17566++)
                                {
                                    float3 _5960 = _5867 + (((_17555 * ((_4279 * _2626[_17566].x) - (_4277 * _2626[_17566].y))) - (_17560 * ((_4277 * _2626[_17566].x) + (_4279 * _2626[_17566].y)))) * _5845);
                                    float3 _6132 = abs(_5960);
                                    float _6134 = _6132.x;
                                    float _6136 = _6132.y;
                                    bool _6137 = _6134 >= _6136;
                                    bool _6145;
                                    if (_6137)
                                    {
                                        _6145 = _6134 >= _6132.z;
                                    }
                                    else
                                    {
                                        _6145 = _6137;
                                    }
                                    float _17568;
                                    float _17573;
                                    float _17578;
                                    int _17583;
                                    if (_6145)
                                    {
                                        bool _6151 = _5960.x > 0.0;
                                        float _17569;
                                        if (_6151)
                                        {
                                            _17569 = -_5960.z;
                                        }
                                        else
                                        {
                                            _17569 = _5960.z;
                                        }
                                        _17583 = _6151 ? 0 : 1;
                                        _17578 = _6134;
                                        _17573 = -_5960.y;
                                        _17568 = _17569;
                                    }
                                    else
                                    {
                                        bool _6171 = _6136 >= _6134;
                                        bool _6179;
                                        if (_6171)
                                        {
                                            _6179 = _6136 >= _6132.z;
                                        }
                                        else
                                        {
                                            _6179 = _6171;
                                        }
                                        float _17570;
                                        float _17575;
                                        float _17580;
                                        int _17585;
                                        if (_6179)
                                        {
                                            bool _6185 = _5960.y > 0.0;
                                            float _17576;
                                            if (_6185)
                                            {
                                                _17576 = _5960.z;
                                            }
                                            else
                                            {
                                                _17576 = -_5960.z;
                                            }
                                            _17585 = _6185 ? 2 : 3;
                                            _17580 = _6136;
                                            _17575 = _17576;
                                            _17570 = _5960.x;
                                        }
                                        else
                                        {
                                            bool _6203 = _5960.z > 0.0;
                                            float _17572;
                                            if (_6203)
                                            {
                                                _17572 = _5960.x;
                                            }
                                            else
                                            {
                                                _17572 = -_5960.x;
                                            }
                                            _17585 = _6203 ? 4 : 5;
                                            _17580 = _6132.z;
                                            _17575 = -_5960.y;
                                            _17570 = _17572;
                                        }
                                        _17583 = _17585;
                                        _17578 = _17580;
                                        _17573 = _17575;
                                        _17568 = _17570;
                                    }
                                    float2 _6228 = (float2(_17568, _17573) / float2(2.0 * _17578)) + float2(0.5);
                                    _6228.y = 1.0 - _6228.y;
                                    float3 _5984 = float3(fast::clamp(_5823 + (_6228 * float2(0.03125)), _5888, _5894), _5873);
                                    float _17588;
                                    do
                                    {
                                        if (_17583 == 0)
                                        {
                                            _17588 = _2359.sample_compare(_2359Smplr, _5984.xy, _5873);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17583 == 1)
                                            {
                                                _17588 = _2370.sample_compare(_2370Smplr, _5984.xy, _5873);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17583 == 2)
                                                {
                                                    _17588 = _2381.sample_compare(_2381Smplr, _5984.xy, _5873);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17583 == 3)
                                                    {
                                                        _17588 = _2392.sample_compare(_2392Smplr, _5984.xy, _5873);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17583 == 4)
                                                        {
                                                            _17588 = _2403.sample_compare(_2403Smplr, _5984.xy, _5873);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17588 = _2410.sample_compare(_2410Smplr, _5984.xy, _5873);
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
                                    _5988 = _17567 + _17588;
                                }
                                _17605 = _17567 / float(_5914);
                                break;
                            } while(false);
                            if (_17605 <= 0.0)
                            {
                                _17700 = _17212;
                                _17699 = _17209;
                                break;
                            }
                            _17700 = _17212 + ((_5753 * _17547) * _17605);
                            _17699 = _17209 + (((_5753 * _17605) * _15697.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5653 + _3629), _17196)), _17195.w));
                            break;
                        } while(false);
                        _18073 = _17700;
                        _18072 = _17699;
                    }
                    else
                    {
                        _18073 = _17212;
                        _18072 = _17209;
                    }
                }
                float3 _17263;
                do
                {
                    float4 _6404 = _1465.sample(_1465Smplr, _3624._m7);
                    float3 _6412 = ((_6404.xyz * 2.0) - float3(1.0)) * _338._m15;
                    float _6330 = length(_6412);
                    if (_6330 == 0.0)
                    {
                        _17263 = _17212;
                        break;
                    }
                    float _6356 = _6330 * ((dot(_3624._m3, fast::normalize(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz) * _6412)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6356 == 0.0)
                    {
                        _17263 = _17212;
                        break;
                    }
                    float3 _6372 = (_3624._m0 * 0.0500000007450580596923828125) + float3(float(_338._m11) * 0.0005000000237487256526947021484375);
                    float3 _6427 = floor(_6372);
                    float3 _6430 = _6372 - _6427;
                    float3 _6438 = (_6430 * _6430) * (float3(3.0) - (_6430 * 2.0));
                    float3 _6512 = fract(_6427 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6521 = _6512 + float3(dot(_6512, _6512.yxz + float3(19.1900005340576171875)));
                    float _6523 = _6521.x;
                    float _6525 = _6521.y;
                    float _6528 = _6521.z;
                    float3 _6555 = fract((_6427 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6564 = _6555 + float3(dot(_6555, _6555.yxz + float3(19.1900005340576171875)));
                    float _6566 = _6564.x;
                    float _6568 = _6564.y;
                    float _6571 = _6564.z;
                    float _6452 = _6438.x;
                    float3 _6598 = fract((_6427 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6607 = _6598 + float3(dot(_6598, _6598.yxz + float3(19.1900005340576171875)));
                    float _6609 = _6607.x;
                    float _6611 = _6607.y;
                    float _6614 = _6607.z;
                    float3 _6641 = fract((_6427 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6650 = _6641 + float3(dot(_6641, _6641.yxz + float3(19.1900005340576171875)));
                    float _6652 = _6650.x;
                    float _6654 = _6650.y;
                    float _6657 = _6650.z;
                    float _6470 = _6438.z;
                    float3 _6684 = fract((_6427 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6693 = _6684 + float3(dot(_6684, _6684.yxz + float3(19.1900005340576171875)));
                    float _6695 = _6693.x;
                    float _6697 = _6693.y;
                    float _6700 = _6693.z;
                    float3 _6727 = fract((_6427 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6736 = _6727 + float3(dot(_6727, _6727.yxz + float3(19.1900005340576171875)));
                    float _6738 = _6736.x;
                    float _6740 = _6736.y;
                    float _6743 = _6736.z;
                    float3 _6770 = fract((_6427 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6779 = _6770 + float3(dot(_6770, _6770.yxz + float3(19.1900005340576171875)));
                    float _6781 = _6779.x;
                    float _6783 = _6779.y;
                    float _6786 = _6779.z;
                    float3 _6813 = fract((_6427 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6822 = _6813 + float3(dot(_6813, _6813.yxz + float3(19.1900005340576171875)));
                    float _6824 = _6822.x;
                    float _6826 = _6822.y;
                    float _6829 = _6822.z;
                    float _6507 = mix(mix(mix(dot(_6430, float3(-1.0) + (fract(float3((_6523 + _6525) * _6528, (_6523 + _6528) * _6525, (_6525 + _6528) * _6523)) * 2.0)), dot(_6430 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6566 + _6568) * _6571, (_6566 + _6571) * _6568, (_6568 + _6571) * _6566)) * 2.0)), _6452), mix(dot(_6430 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6609 + _6611) * _6614, (_6609 + _6614) * _6611, (_6611 + _6614) * _6609)) * 2.0)), dot(_6430 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6652 + _6654) * _6657, (_6652 + _6657) * _6654, (_6654 + _6657) * _6652)) * 2.0)), _6452), _6470), mix(mix(dot(_6430 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6695 + _6697) * _6700, (_6695 + _6700) * _6697, (_6697 + _6700) * _6695)) * 2.0)), dot(_6430 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6738 + _6740) * _6743, (_6738 + _6743) * _6740, (_6740 + _6743) * _6738)) * 2.0)), _6452), mix(dot(_6430 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6781 + _6783) * _6786, (_6781 + _6786) * _6783, (_6783 + _6786) * _6781)) * 2.0)), dot(_6430 - float3(1.0), float3(-1.0) + (fract(float3((_6824 + _6826) * _6829, (_6824 + _6829) * _6826, (_6826 + _6829) * _6824)) * 2.0)), _6452), _6470), _6438.y);
                    _17263 = _17212 + fast::max(float3(0.0), ((_4736 + _17212) * _6356) * fast::clamp(powr(1.019999980926513671875 - abs(_6507), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6874 = (_1041._m7 & 112) != int(0u);
                bool _6878 = (_1041._m7 & 8) != int(0u);
                bool _6881 = _1041._m14 != 0;
                float3 _17265;
                float3 _17266;
                _17266 = _17263;
                _17265 = _17209;
                float3 _18086;
                float3 _18087;
                float _18232;
                float _17462;
                for (int _17264 = 0; _17264 < _338._m27; _17462 = _18232, _17266 = _18087, _17265 = _18086, _17264++)
                {
                    float3 _6901 = fast::normalize(_338._m2 * float4(_338._m29[_17264]._m0.xyz, 0.0)).xyz;
                    float _6905 = dot(_6901, _17196);
                    float _17430;
                    if ((_6874 || _6878) || _6881)
                    {
                        _17430 = abs(_6905);
                    }
                    else
                    {
                        _17430 = fast::max(0.0, _6905);
                    }
                    if (_17430 <= 0.0)
                    {
                        _18232 = _17462;
                        _18087 = _17266;
                        _18086 = _17265;
                        continue;
                    }
                    float _17476;
                    if (_338._m29[_17264]._m5 > 0.0)
                    {
                        float _7020 = mix(1.0, _1814.sample(_1814Smplr, (((_3624._m0.xy + (_338._m41.xy * (_338._m41.z - _3624._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_17264]._m5 * fast::clamp(1.0 - ((_3624._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                        if (_7020 <= 0.0)
                        {
                            _18232 = _17462;
                            _18087 = _17266;
                            _18086 = _17265;
                            continue;
                        }
                        _17476 = _7020;
                    }
                    else
                    {
                        _17476 = 1.0;
                    }
                    float _17457;
                    do
                    {
                        if (_338._m29[_17264]._m3 == 0)
                        {
                            _17457 = 1.0;
                            break;
                        }
                        float2 _7072 = float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy);
                        bool _17449;
                        float _17458;
                        int _17433 = 0;
                        for (;;)
                        {
                            if (_17433 < _338._m29[_17264]._m3)
                            {
                                int _7155 = _17433 / 4;
                                int _7157 = spvSMod(_17433, 4);
                                float4 _7173 = _338._m29[_17264]._m7[_17433] * float4(_3624._m0 + (_4682 * _338._m29[_17264]._m2[_7155][_7157]), 1.0);
                                float _7176 = _7173.x * 0.5;
                                float _7177 = _7176 + 0.5;
                                float _7180 = _7173.y * 0.5;
                                float _7181 = 0.5 - _7180;
                                float _7183 = _7173.z;
                                float3 _7184 = float3(_7177, _7181, _7183);
                                float _7200 = _7072.x * 2.0;
                                float _7201 = fast::min(fast::min(_7177, _7181), fast::min(0.5 - _7176, _7180 + 0.5)) - _7200;
                                if ((isunordered(_7201, 0.0) || _7201 < 0.0))
                                {
                                    _17433++;
                                    continue;
                                }
                                float _7249 = float(_338._m29[_17264]._m4 + _17433);
                                int _17434;
                                float _17435;
                                _17435 = 0.0;
                                _17434 = -1;
                                float _17456;
                                for (; _17434 <= 1; _17435 = _17456, _17434++)
                                {
                                    _17456 = _17435;
                                    for (int _17454 = -1; _17454 <= 1; )
                                    {
                                        float4 _7276 = float4(_7184.xy + (float2(float(_17434), float(_17454)) * _7072), _7249, _7183);
                                        _17456 += _1929.sample_compare(_1929Smplr, _7276.xy, uint(rint(_7276.z)), _7183);
                                        _17454++;
                                        continue;
                                    }
                                }
                                float _7290 = _17435 * 0.111111111938953399658203125;
                                int _7221 = _17433 + 1;
                                bool _7227 = _338._m29[_17264]._m6 > 0.0;
                                float _17436;
                                if ((_7221 == _338._m29[_17264]._m3) && _7227)
                                {
                                    _17436 = mix(1.0, _7290, fast::clamp(_7201 / _338._m29[_17264]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17436 = _7290;
                                }
                                float _7097 = _7201 * 10.0;
                                bool _7099 = _7097 < 1.0;
                                bool _7106;
                                if (_7099)
                                {
                                    _7106 = _7221 < _338._m29[_17264]._m3;
                                }
                                else
                                {
                                    _7106 = _7099;
                                }
                                float _17446;
                                if (_7106)
                                {
                                    float4 _7315 = _338._m29[_17264]._m7[_7221] * float4(_3624._m0 + (_4682 * _338._m29[_17264]._m2[_7221 / 4][spvSMod(_7221, 4)]), 1.0);
                                    float _7318 = _7315.x * 0.5;
                                    float _7319 = _7318 + 0.5;
                                    float _7322 = _7315.y * 0.5;
                                    float _7323 = 0.5 - _7322;
                                    float _7325 = _7315.z;
                                    float3 _7326 = float3(_7319, _7323, _7325);
                                    float _7343 = fast::min(fast::min(_7319, _7323), fast::min(0.5 - _7318, _7322 + 0.5)) - _7200;
                                    float _17447;
                                    if (_7343 >= 0.0)
                                    {
                                        float _7391 = float(_338._m29[_17264]._m4 + _7221);
                                        int _17441;
                                        float _17442;
                                        _17442 = 0.0;
                                        _17441 = -1;
                                        float _17453;
                                        for (; _17441 <= 1; _17442 = _17453, _17441++)
                                        {
                                            _17453 = _17442;
                                            for (int _17451 = -1; _17451 <= 1; )
                                            {
                                                float4 _7418 = float4(_7326.xy + (float2(float(_17441), float(_17451)) * _7072), _7391, _7325);
                                                _17453 += _1929.sample_compare(_1929Smplr, _7418.xy, uint(rint(_7418.z)), _7325);
                                                _17451++;
                                                continue;
                                            }
                                        }
                                        float _7432 = _17442 * 0.111111111938953399658203125;
                                        float _17443;
                                        if (((_17433 + 2) == _338._m29[_17264]._m3) && _7227)
                                        {
                                            _17443 = mix(1.0, _7432, fast::clamp(_7343 / _338._m29[_17264]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17443 = _7432;
                                        }
                                        _17447 = mix(_17443, _17436, _7097);
                                    }
                                    else
                                    {
                                        float _17448;
                                        if (_7227)
                                        {
                                            _17448 = mix(1.0, _17436, _7097);
                                        }
                                        else
                                        {
                                            _17448 = _17436;
                                        }
                                        _17447 = _17448;
                                    }
                                    _17446 = _17447;
                                }
                                else
                                {
                                    _17446 = _17436;
                                }
                                _17458 = _17446;
                                _17449 = true;
                                break;
                            }
                            else
                            {
                                _17458 = _17462;
                                _17449 = false;
                                break;
                            }
                        }
                        if (_17449)
                        {
                            _17457 = _17458;
                            break;
                        }
                        _17457 = 1.0;
                        break;
                    } while(false);
                    float _6947 = _17476 * _17457;
                    if (_6947 <= 0.0)
                    {
                        _18232 = _17457;
                        _18087 = _17266;
                        _18086 = _17265;
                        continue;
                    }
                    float3 _7452 = (_338._m29[_17264]._m1.xyz * _338._m29[_17264]._m1.w) * _338._m13;
                    float3 _7465 = powr(fast::max(mix(float3(dot(_7452, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7452, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _18232 = _17457;
                    _18087 = _17266 + ((_7465 * _17430) * _6947);
                    _18086 = _17265 + (((_7465 * _6947) * _15697.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6901 + _3629), _17196)), _17195.w));
                }
                _17292 = _17196;
                _17288 = _15697;
                _17273 = _17265;
                _17268 = _17266;
                _17267 = _4736;
            }
            else
            {
                _17292 = _16302;
                _17288 = _16327;
                _17273 = float3(0.0);
                _17268 = float3(0.0);
                _17267 = float3(0.0);
            }
            float3 _17282;
            float3 _17283;
            float3 _17284;
            if (_4265 > 0.0)
            {
                float3 _4303 = float3(_4265);
                bool _7517;
                if (_3644)
                {
                    _7517 = (_1041._m7 & 120) == 0;
                }
                else
                {
                    _7517 = _3644;
                }
                float3 _7520 = fast::normalize(_3624._m1);
                float3 _17270;
                _17270 = float3(0.0);
                float3 _18088;
                for (int _17269 = 0; _17269 < _338._m27; _17270 = _18088, _17269++)
                {
                    float _7533 = dot(_338._m29[_17269]._m0.xyz, _7520);
                    float _17408;
                    if (_7517)
                    {
                        _17408 = fast::max(0.0, _7533);
                    }
                    else
                    {
                        _17408 = abs(_7533);
                    }
                    if (_17408 <= 0.0)
                    {
                        _18088 = _17270;
                        continue;
                    }
                    float _17410;
                    if (_338._m29[_17269]._m5 > 0.0)
                    {
                        _17410 = mix(1.0, _1814.sample(_1814Smplr, (((_3624._m0.xy + (_338._m41.xy * (_338._m41.z - _3624._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_17269]._m5 * fast::clamp(1.0 - ((_3624._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17410 = 1.0;
                    }
                    float _17423;
                    if (_17410 > 0.0)
                    {
                        float _17413;
                        do
                        {
                            int _7649 = _338._m29[_17269]._m3 - 1;
                            if (_7649 < 0)
                            {
                                _17413 = 1.0;
                                break;
                            }
                            float4 _7730 = _338._m29[_17269]._m7[_7649] * float4(_3624._m0 + (_7520 * _338._m29[_17269]._m2[_7649 / 4][spvSMod(_7649, 4)]), 1.0);
                            float _7733 = _7730.x * 0.5;
                            float _7734 = _7733 + 0.5;
                            float _7737 = _7730.y * 0.5;
                            float _7738 = 0.5 - _7737;
                            float _7740 = _7730.z;
                            float _7758 = fast::min(fast::min(_7734, _7738), fast::min(0.5 - _7733, _7737 + 0.5)) - ((float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7758, 0.0) || _7758 < 0.0))
                            {
                                _17413 = 1.0;
                                break;
                            }
                            float4 _7685 = float4(_7734, _7738, float(_338._m29[_17269]._m4 + _7649), _7740);
                            float _7687 = _1929.sample_compare(_1929Smplr, _7685.xy, uint(rint(_7685.z)), _7740);
                            float _17412;
                            if (_338._m29[_17269]._m6 > 0.0)
                            {
                                _17412 = mix(1.0, _7687, fast::clamp(_7758 / _338._m29[_17269]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17412 = _7687;
                            }
                            _17413 = _17412;
                            break;
                        } while(false);
                        _17423 = _17410 * _17413;
                    }
                    else
                    {
                        _17423 = _17410;
                    }
                    float3 _7780 = (_338._m29[_17269]._m1.xyz * _338._m29[_17269]._m1.w) * _338._m13;
                    _18088 = _17270 + ((powr(fast::max(mix(float3(dot(_7780, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7780, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17408) * _17423);
                }
                _17284 = mix(_17267, _3624._m9, _4303);
                _17283 = mix(_17268, _3624._m10 + _17270, _4303);
                _17282 = _17273 * (1.0 - _4265);
            }
            else
            {
                _17284 = _17267;
                _17283 = _17268;
                _17282 = _17273;
            }
            bool _7819;
            float _17335;
            do
            {
                _7819 = _338._m42.x <= 0.0;
                if (_7819)
                {
                    _17335 = 1.0;
                    break;
                }
                float _17331;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _17331 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _17331 = gl_FragCoord.z;
                }
                float _7849 = (_338._m9.x * _338._m9.y) / ((_17331 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                int2 _7852 = int2(_1542.get_width(), _1542.get_height());
                float2 _7864 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_7852)) - float2(0.5);
                int2 _7867 = int2(floor(_7864));
                float2 _7871 = _7864 - float2(_7867);
                float _7874 = (0.02999999932944774627685546875 * _7849) + 0.0500000007450580596923828125;
                float _17333;
                float _17334;
                _17334 = 0.0;
                _17333 = 0.0;
                for (int _17332 = 0; _17332 < 4; )
                {
                    int2 _7884 = int2(_17332 & 1, _17332 >> 1);
                    float4 _7894 = _1542.read(uint2(clamp(_7867 + _7884, int2(0), _7852 - int2(1))), 0);
                    float2 _7901 = mix(float2(1.0) - _7871, _7871, float2(_7884));
                    float _7907 = (_7894.y - _7849) / _7874;
                    float _7917 = 1.0 + (_7907 * _7907);
                    float _7923 = ((_7901.x * _7901.y) + 0.001000000047497451305389404296875) / (_7917 * _7917);
                    _17334 += _7923;
                    _17333 += (_7894.x * _7923);
                    _17332++;
                    continue;
                }
                _17335 = _17333 / _17334;
                break;
            } while(false);
            float4 _3779 = out.m_3618;
            float3 _7962 = powr(fast::max((powr(fast::max(_3779.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_17284 * (1.0 - (in.m_3456 * _338._m16))) * _17335) + _17283)) + _17282, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3618.x = _7962.x;
            out.m_3618.y = _7962.y;
            out.m_3618.z = _7962.z;
            if (_1041._m31 > 0.0)
            {
                float3 _17388;
                do
                {
                    float _7990 = 1.0 - _4265;
                    if (_7990 <= 0.0)
                    {
                        _17388 = out.m_3618.xyz;
                        break;
                    }
                    float3x3 _8005 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz));
                    float3 _8012 = _8005 * reflect(-_3629, _17292);
                    float _8082 = _8012.z;
                    float _8108 = fast::max(dot(_8012, _338._m31.xyz), 0.0);
                    float _8112 = 1.0 - abs(_8082);
                    float _17385;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _17385 = 0.0;
                            break;
                        }
                        float3 _8167 = fast::normalize(_8012);
                        float _8169 = _8167.z;
                        float _17384;
                        if (_8169 > 0.0)
                        {
                            float3 _8233 = -(_8005 * _338._m2[3].xyz);
                            float _8173 = _8233.z;
                            _17384 = fast::clamp((fast::max(_338._m35 - _8173, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_8173, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_8169 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17384 = 1.0;
                        }
                        _17385 = ((_338._m6.w * _338._m34) * (1.0 - smoothstep(0.0, _338._m7.z, _8169))) * mix(_17384, 1.0, _338._m36);
                        break;
                    } while(false);
                    float3 _17387;
                    _17387 = float3(0.0);
                    for (int _17386 = 0; _17386 < _338._m27; )
                    {
                        float3 _8297 = (_338._m29[_17386]._m1.xyz * _338._m29[_17386]._m1.w) * _338._m13;
                        _17387 += (powr(fast::max(mix(float3(dot(_8297, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8297, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_17386]._m0.z, 0.0));
                        _17386++;
                        continue;
                    }
                    float _8036 = 1.0 - fast::clamp(dot(_17292, _3629), 0.0, 1.0);
                    float _8039 = _8036 * _8036;
                    float3 _8043 = fast::min(_17288.xyz, float3(1.0));
                    float3 _8319 = fast::max(powr(fast::max(out.m_3618.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((_8043 + ((float3(1.0) - _8043) * ((_8039 * _8039) * _8036))) * mix(_17387 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_911.sample(_911Smplr, float3(-_8012.x, _8012.y, _8082), level(fast::clamp(7.0 - log2(_17288.w + 1.0), 0.0, 6.0))).xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_8108 * _8108) * _8108) * _8108) * _8112) * _8112) + (0.5 * powr(_8108, 64.0)))), _338._m6.xyz, float3(fast::max(_17385, _338._m6.w * _338._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8082)))) * _1041._m31) * _7990), float3(0.0));
                    _17388 = powr(_8319, float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3618.x = _17388.x;
                out.m_3618.y = _17388.y;
                out.m_3618.z = _17388.z;
            }
            float4 _3809 = out.m_3618;
            float _8328 = _338._m6.w * _338._m34;
            float3 _8402 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
            float3 _8403 = -_8402;
            float _8355 = _8403.z;
            float _8359 = fast::min(_8355, _3624._m0.z);
            float _8363 = fast::max(_8355, _3624._m0.z);
            float _8366 = _8363 - _8359;
            float _17394;
            if (_8366 > 1.0)
            {
                _17394 = ((fast::min(_8363, _338._m35) - fast::min(_8359, _338._m35)) + (_338._m37 * (exp((-fast::max(fast::max(_8359, _338._m35) - _338._m35, 0.0)) / _338._m37) - exp((-fast::max(fast::max(_8363, _338._m35) - _338._m35, 0.0)) / _338._m37)))) / _8366;
            }
            else
            {
                _17394 = exp((-fast::max((0.5 * (_8359 + _8363)) - _338._m35, 0.0)) / _338._m37);
            }
            float3 _3822 = mix(_3809.xyz, _338._m6.xyz, float3(_8328 * smoothstep(_338._m7.x, fast::max(_338._m7.y, _338._m7.x + 1.0), _3634 * mix(_17394, 1.0, _338._m36))));
            out.m_3618.x = _3822.x;
            out.m_3618.y = _3822.y;
            out.m_3618.z = _3822.z;
            if (_338._m42.z > 0.0)
            {
                float _17399;
                do
                {
                    if (_7819)
                    {
                        _17399 = 1.0;
                        break;
                    }
                    float _17395;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _17395 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _17395 = gl_FragCoord.z;
                    }
                    float _8527 = (_338._m9.x * _338._m9.y) / ((_17395 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                    int2 _8530 = int2(_1542.get_width(), _1542.get_height());
                    float2 _8542 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_8530)) - float2(0.5);
                    int2 _8545 = int2(floor(_8542));
                    float2 _8549 = _8542 - float2(_8545);
                    float _8552 = (0.02999999932944774627685546875 * _8527) + 0.0500000007450580596923828125;
                    float _17397;
                    float _17398;
                    _17398 = 0.0;
                    _17397 = 0.0;
                    for (int _17396 = 0; _17396 < 4; )
                    {
                        int2 _8562 = int2(_17396 & 1, _17396 >> 1);
                        float4 _8572 = _1542.read(uint2(clamp(_8545 + _8562, int2(0), _8530 - int2(1))), 0);
                        float2 _8579 = mix(float2(1.0) - _8549, _8549, float2(_8562));
                        float _8585 = (_8572.y - _8527) / _8552;
                        float _8595 = 1.0 + (_8585 * _8585);
                        float _8601 = ((_8579.x * _8579.y) + 0.001000000047497451305389404296875) / (_8595 * _8595);
                        _17398 += _8601;
                        _17397 += (_8572.x * _8601);
                        _17396++;
                        continue;
                    }
                    _17399 = _17397 / _17398;
                    break;
                } while(false);
                out.m_3618.x = _17399;
                out.m_3618.y = _17399;
                out.m_3618.z = _17399;
            }
            float _17404;
            do
            {
                if (_338._m6.w <= 0.0)
                {
                    _17404 = 0.0;
                    break;
                }
                float _17400;
                do
                {
                    if (_338._m28.y <= 0.0)
                    {
                        _17400 = 0.0;
                        break;
                    }
                    _17400 = smoothstep(_338._m28.x, fast::max(_338._m28.y, _338._m28.x + 1.0), distance(_8403, _3624._m0));
                    break;
                } while(false);
                float _17403;
                do
                {
                    if (_338._m7.w <= 0.0)
                    {
                        _17403 = 0.0;
                        break;
                    }
                    float _17402;
                    _17402 = 0.0;
                    for (int _17401 = 0; _17401 < 16; )
                    {
                        float2 _8718 = mix(_8403.xy, _3624._m0.xy, float2((float(_17401) + 0.5) * 0.0625));
                        float2 _8729 = fast::min(_8718 - _338._m8.xy, _338._m8.zw - _8718);
                        _17402 += (1.0 - smoothstep(0.0, _338._m7.w, fast::min(_8729.x, _8729.y)));
                        _17401++;
                        continue;
                    }
                    _17403 = 1.0 - exp(-(((_17402 * 0.375) * distance(_8403.xy, _3624._m0.xy)) / _338._m7.w));
                    break;
                } while(false);
                _17404 = _338._m6.w * fast::max(_17400, _17403);
                break;
            } while(false);
            if (_17404 > 0.0)
            {
                float4 _3851 = out.m_3618;
                float3 _8769 = fast::normalize(_3624._m0 + _8402);
                float4 _8803 = _911.sample(_911Smplr, float3(-_8769.x, _8769.yz));
                float _8826 = fast::max(dot(_8769, _338._m31.xyz), 0.0);
                float _8830 = 1.0 - abs(_8769.z);
                float _17406;
                do
                {
                    if (_338._m7.z <= 0.0)
                    {
                        _17406 = 0.0;
                        break;
                    }
                    float3 _8885 = fast::normalize(_8769);
                    float _8887 = _8885.z;
                    float _17405;
                    if (_8887 > 0.0)
                    {
                        _17405 = fast::clamp((fast::max(_338._m35 - _8355, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_8355, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_8887 * _338._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17405 = 1.0;
                    }
                    _17406 = (_8328 * (1.0 - smoothstep(0.0, _338._m7.z, _8887))) * mix(_17405, 1.0, _338._m36);
                    break;
                } while(false);
                float3 _3859 = mix(_3851.xyz, mix((_8803.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_8826 * _8826) * _8826) * _8826) * _8830) * _8830) + (0.5 * powr(_8826, 64.0)))), _338._m6.xyz, float3(fast::max(_17406, _338._m6.w * _338._m30.w))), float3(_17404));
                out.m_3618.x = _3859.x;
                out.m_3618.y = _3859.y;
                out.m_3618.z = _3859.z;
            }
        }
        else
        {
            float4 _16275;
            if ((_1041._m14 & 33554432) == 33554432)
            {
                float3 _9017 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
                float3 _9018 = -_9017;
                float3 _8973 = fast::normalize(_3624._m0 + _9017);
                float3 _8978 = faceforward(fast::normalize(_3624._m1), _8973, _3624._m1);
                float _8983 = fast::clamp(1.0 + dot(_8978, _8973), 0.0, 1.0);
                float3 _8986 = reflect(_8973, _8978);
                float4 _9034 = _911.sample(_911Smplr, float3(-_8986.x, _8986.yz));
                float _9057 = fast::max(dot(_8986, _338._m31.xyz), 0.0);
                float _9061 = 1.0 - abs(_8986.z);
                float _16274;
                do
                {
                    if (_338._m7.z <= 0.0)
                    {
                        _16274 = 0.0;
                        break;
                    }
                    float3 _9116 = fast::normalize(_8986);
                    float _9118 = _9116.z;
                    float _16273;
                    if (_9118 > 0.0)
                    {
                        float _9122 = _9018.z;
                        _16273 = fast::clamp((fast::max(_338._m35 - _9122, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_9122, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_9118 * _338._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16273 = 1.0;
                    }
                    _16274 = ((_338._m6.w * _338._m34) * (1.0 - smoothstep(0.0, _338._m7.z, _9118))) * mix(_16273, 1.0, _338._m36);
                    break;
                } while(false);
                float3 _9045 = mix((_9034.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_9057 * _9057) * _9057) * _9057) * _9061) * _9061) + (0.5 * powr(_9057, 64.0)))), _338._m6.xyz, float3(fast::max(_16274, _338._m6.w * _338._m30.w)));
                _16275 = float4(_9045, mix(0.07999999821186065673828125, 1.0, (((_8983 * _8983) * _8983) * _8983) * _8983)) * _3624._m8;
            }
            else
            {
                float4 _16272;
                do
                {
                    if ((_1041._m14 & 2048) == 2048)
                    {
                        _16272 = mix(_1178.sample(_1178Smplr, _3624._m6), _1182.sample(_1182Smplr, _3624._m6), float4(_1041._m21));
                        break;
                    }
                    _16272 = _1178.sample(_1178Smplr, _3624._m6);
                    break;
                } while(false);
                _16275 = _16272 * _3624._m8;
            }
            float4 _16278;
            if (_338._m26 == 2)
            {
                float3 _16276;
                do
                {
                    int3 _9280 = clamp(int3(floor(((_3624._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _9307 = (((((_9280.z * int(_338._m5._m3.y)) + _9280.y) * int(_338._m5._m3.x)) + _9280.x) * 2) + 1;
                    if (_1391._m0[_9307] < 3)
                    {
                        _16276 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_9307] < 6)
                        {
                            _16276 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1391._m0[_9307] < 9)
                            {
                                _16276 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16276 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9229 = _16276 * (0.5 + dot(_16275.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15968 = _16275;
                _15968.x = _9229.x;
                _15968.y = _9229.y;
                _15968.z = _9229.z;
                _16278 = _15968;
            }
            else
            {
                _16278 = _16275;
            }
            out.m_3618 = _16278;
            if ((_1041._m14 & 65536) == 65536)
            {
                float _9349 = fast::clamp((_3634 - _338._m17) * 0.0078125, 0.0, 1.0);
                float3 _16478;
                float3 _16479;
                float3 _16484;
                if (_9349 < 1.0)
                {
                    float4 _16406;
                    float3 _16407;
                    if ((_1041._m14 & 131072) == 131072)
                    {
                        _16407 = fast::normalize(_3624._m3);
                        _16406 = float4(_16278.xyz, powr(1.0 + _1041._m11, 4.0));
                    }
                    else
                    {
                        float3 _9481 = float3(_3624._m6, 1.0);
                        float3 _9492 = float3(_1041._m9, _1041._m9, 1.0);
                        float3 _9517 = float3(_3624._m6, 2.0);
                        float4 _9518 = _1016.sample(_1016Smplr, _9517.xy, uint(rint(_9517.z)));
                        float3 _9523 = _9518.xyz * _1041._m10;
                        float4 _15974;
                        _15974.x = _9523.x;
                        _15974.y = _9523.y;
                        _15974.z = _9523.z;
                        float2 _9550;
                        _9550.x = _1016.calculate_clamped_lod(_1016Smplr, _3624._m6);
                        _9550.y = _1016.calculate_unclamped_lod(_1016Smplr, _3624._m6);
                        float _9572 = powr(1.0 + (_1041._m11 * _9518.w), 4.0);
                        _16407 = fast::normalize(float3x3(_3624._m4, _3624._m5, _3624._m3) * (((_1016.sample(_1016Smplr, _9481.xy, uint(rint(_9481.z))).xyz * 2.0) - float3(1.0)) * _9492));
                        _16406 = float4(_15974.xyz * powr((_9572 + 8.0) / (powr(1.0 + _1041._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9572 * fast::min(1.0 / (1.0 + (_9572 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _9481.xy, uint(rint(_9481.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9492), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9572 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _9481.xy, uint(rint(_9481.z)), level(fast::max(1.0, _9550.x))).xyz * 2.0) - float3(1.0)) * _9492), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9643 = powr(fast::max(_16406.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15989;
                    _15989.x = _9643.x;
                    _15989.y = _9643.y;
                    _15989.z = _9643.z;
                    float _9651 = fract(sin(dot(_3624._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9361 = sin(_9651);
                    float _9363 = cos(_9651);
                    float3 _9766 = fast::normalize(_3624._m1);
                    float _9787 = 0.5 * _9766.z;
                    float4 _9825 = _1480.sample(_1480Smplr, _3624._m7);
                    float4 _9832 = _1480.sample(_1480Smplr, _3624._m7);
                    float _9797 = fast::max(0.25, _9825.y) * (1.0 - (_9832.x * _338._m16));
                    float3 _16409;
                    _16409 = float3(0.0);
                    for (int _16408 = 0; _16408 < _338._m27; )
                    {
                        float3 _9885 = (_338._m29[_16408]._m1.xyz * _338._m29[_16408]._m1.w) * _338._m13;
                        _16409 += (powr(fast::max(mix(float3(dot(_9885, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9885, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_16408]._m0.z, 0.0));
                        _16408++;
                        continue;
                    }
                    float3 _9820 = (powr(fast::max((powr(float3(2.0) + _911.sample(_911Smplr, _9766, level(6.0)).xyz, float3(2.0)) * float3(_338._m12)) * _9797, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9787)) + (((_16409 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9797), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9787));
                    float3 _16421;
                    float3 _16424;
                    if (_338._m23 == 0)
                    {
                        int3 _9926 = clamp(int3(floor(((_3624._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                        int _9947 = ((((_9926.z * int(_338._m5._m3.y)) + _9926.y) * int(_338._m5._m3.x)) + _9926.x) * 2;
                        int _9953 = _9947 + 1;
                        float3 _16422;
                        float3 _16425;
                        _16425 = float3(0.0);
                        _16422 = float3(0.0);
                        float3 _17096;
                        float3 _17097;
                        for (int _16410 = 0; _16410 < _1391._m0[_9953]; _16425 = _17097, _16422 = _17096, _16410++)
                        {
                            int _9696 = _1391._m0[_9947] + _16410;
                            do
                            {
                                float3 _9990 = _3009._m1[_1408._m0[_9696]]._m0.xyz - _3624._m0;
                                float _9999 = fast::clamp(1.0 - (length(_9990) / _3009._m1[_1408._m0[_9696]]._m0.w), 0.0, 1.0);
                                if (_9999 <= 0.0)
                                {
                                    _17097 = _16425;
                                    _17096 = _16422;
                                    break;
                                }
                                float3 _10013 = fast::normalize(_338._m2 * float4(_9990, 0.0)).xyz;
                                float _10028 = dot(_10013, _16407);
                                float _16944;
                                if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                                {
                                    _16944 = abs(_10028);
                                }
                                else
                                {
                                    _16944 = fast::max(0.0, _10028);
                                }
                                if ((_9999 * _16944) <= 0.0)
                                {
                                    _17097 = _16425;
                                    _17096 = _16422;
                                    break;
                                }
                                float3 _10100 = (_3009._m1[_1408._m0[_9696]]._m1.xyz * _3009._m1[_1408._m0[_9696]]._m1.w) * _338._m13;
                                float3 _10113 = powr(fast::max(mix(float3(dot(_10100, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10100, float3(_338._m14)) * _9999, float3(0.0)), float3(2.2000000476837158203125));
                                float _17002;
                                do
                                {
                                    if (_3009._m1[_1408._m0[_9696]]._m2.x < 0.0)
                                    {
                                        _17002 = 1.0;
                                        break;
                                    }
                                    float2 _10176 = float2(int2(_2359.get_width(), _2359.get_height()));
                                    float2 _10183 = _3009._m1[_1408._m0[_9696]]._m2 / _10176;
                                    float3 _10193 = _3624._m0 - _3009._m1[_1408._m0[_9696]]._m0.xyz;
                                    float _10205 = ((_3009._m1[_1408._m0[_9696]]._m0.w * 3.0) * (length(_10193) / _3009._m1[_1408._m0[_9696]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10227 = (_3624._m0 + ((_3624._m1 * _10205) * (1.0 - fast::max(dot(_3624._m1, fast::normalize(-_10193)), 0.0)))) - _3009._m1[_1408._m0[_9696]]._m0.xyz;
                                    float _10233 = length(_10227) / _3009._m1[_1408._m0[_9696]]._m0.w;
                                    float3 _10364 = abs(_10227);
                                    float _10366 = _10364.x;
                                    float _10368 = _10364.y;
                                    bool _10369 = _10366 >= _10368;
                                    bool _10377;
                                    if (_10369)
                                    {
                                        _10377 = _10366 >= _10364.z;
                                    }
                                    else
                                    {
                                        _10377 = _10369;
                                    }
                                    int _16947;
                                    if (_10377)
                                    {
                                        _16947 = (_10227.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10403 = _10368 >= _10366;
                                        bool _10411;
                                        if (_10403)
                                        {
                                            _10411 = _10368 >= _10364.z;
                                        }
                                        else
                                        {
                                            _10411 = _10403;
                                        }
                                        int _16949;
                                        if (_10411)
                                        {
                                            _16949 = (_10227.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16949 = (_10227.z > 0.0) ? 4 : 5;
                                        }
                                        _16947 = _16949;
                                    }
                                    float3 _16952;
                                    float3 _16957;
                                    if (_16947 == 0)
                                    {
                                        _16957 = float3(0.0, -1.0, 0.0);
                                        _16952 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16953;
                                        float3 _16958;
                                        if (_16947 == 1)
                                        {
                                            _16958 = float3(0.0, -1.0, 0.0);
                                            _16953 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16954;
                                            float3 _16959;
                                            if (_16947 == 2)
                                            {
                                                _16959 = float3(0.0, 0.0, 1.0);
                                                _16954 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10475 = _16947 == 3;
                                                float3 _16955;
                                                if (_10475)
                                                {
                                                    _16955 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16955 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16947 == 4));
                                                }
                                                _16959 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10475));
                                                _16954 = _16955;
                                            }
                                            _16958 = _16959;
                                            _16953 = _16954;
                                        }
                                        _16957 = _16958;
                                        _16952 = _16953;
                                    }
                                    float2 _10245 = float2(0.5) / _10176;
                                    float2 _10248 = _10183 + _10245;
                                    float2 _10254 = (_10183 + float2(0.03125)) - _10245;
                                    float _10261 = _9999 * fast::clamp(1.0 - (_3634 * 0.00048828125), 0.0, 1.0);
                                    int _16962;
                                    if (_10261 > 0.300000011920928955078125)
                                    {
                                        _16962 = 1;
                                    }
                                    else
                                    {
                                        _16962 = (_10261 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10274 = max(1, (_338._m18 / _16962));
                                    float _16964;
                                    _16964 = 0.0;
                                    float _10348;
                                    for (int _16963 = 0; _16963 < _10274; _16964 = _10348, _16963++)
                                    {
                                        float3 _10320 = _10227 + (((_16952 * ((_9363 * _2626[_16963].x) - (_9361 * _2626[_16963].y))) - (_16957 * ((_9361 * _2626[_16963].x) + (_9363 * _2626[_16963].y)))) * _10205);
                                        float3 _10492 = abs(_10320);
                                        float _10494 = _10492.x;
                                        float _10496 = _10492.y;
                                        bool _10497 = _10494 >= _10496;
                                        bool _10505;
                                        if (_10497)
                                        {
                                            _10505 = _10494 >= _10492.z;
                                        }
                                        else
                                        {
                                            _10505 = _10497;
                                        }
                                        float _16965;
                                        float _16970;
                                        float _16975;
                                        int _16980;
                                        if (_10505)
                                        {
                                            bool _10511 = _10320.x > 0.0;
                                            float _16966;
                                            if (_10511)
                                            {
                                                _16966 = -_10320.z;
                                            }
                                            else
                                            {
                                                _16966 = _10320.z;
                                            }
                                            _16980 = _10511 ? 0 : 1;
                                            _16975 = _10494;
                                            _16970 = -_10320.y;
                                            _16965 = _16966;
                                        }
                                        else
                                        {
                                            bool _10531 = _10496 >= _10494;
                                            bool _10539;
                                            if (_10531)
                                            {
                                                _10539 = _10496 >= _10492.z;
                                            }
                                            else
                                            {
                                                _10539 = _10531;
                                            }
                                            float _16967;
                                            float _16972;
                                            float _16977;
                                            int _16982;
                                            if (_10539)
                                            {
                                                bool _10545 = _10320.y > 0.0;
                                                float _16973;
                                                if (_10545)
                                                {
                                                    _16973 = _10320.z;
                                                }
                                                else
                                                {
                                                    _16973 = -_10320.z;
                                                }
                                                _16982 = _10545 ? 2 : 3;
                                                _16977 = _10496;
                                                _16972 = _16973;
                                                _16967 = _10320.x;
                                            }
                                            else
                                            {
                                                bool _10563 = _10320.z > 0.0;
                                                float _16969;
                                                if (_10563)
                                                {
                                                    _16969 = _10320.x;
                                                }
                                                else
                                                {
                                                    _16969 = -_10320.x;
                                                }
                                                _16982 = _10563 ? 4 : 5;
                                                _16977 = _10492.z;
                                                _16972 = -_10320.y;
                                                _16967 = _16969;
                                            }
                                            _16980 = _16982;
                                            _16975 = _16977;
                                            _16970 = _16972;
                                            _16965 = _16967;
                                        }
                                        float2 _10588 = (float2(_16965, _16970) / float2(2.0 * _16975)) + float2(0.5);
                                        _10588.y = 1.0 - _10588.y;
                                        float3 _10344 = float3(fast::clamp(_10183 + (_10588 * float2(0.03125)), _10248, _10254), _10233);
                                        float _16985;
                                        do
                                        {
                                            if (_16980 == 0)
                                            {
                                                _16985 = _2359.sample_compare(_2359Smplr, _10344.xy, _10233);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16980 == 1)
                                                {
                                                    _16985 = _2370.sample_compare(_2370Smplr, _10344.xy, _10233);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16980 == 2)
                                                    {
                                                        _16985 = _2381.sample_compare(_2381Smplr, _10344.xy, _10233);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16980 == 3)
                                                        {
                                                            _16985 = _2392.sample_compare(_2392Smplr, _10344.xy, _10233);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16980 == 4)
                                                            {
                                                                _16985 = _2403.sample_compare(_2403Smplr, _10344.xy, _10233);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16985 = _2410.sample_compare(_2410Smplr, _10344.xy, _10233);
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
                                        _10348 = _16964 + _16985;
                                    }
                                    _17002 = _16964 / float(_10274);
                                    break;
                                } while(false);
                                if (_17002 <= 0.0)
                                {
                                    _17097 = _16425;
                                    _17096 = _16422;
                                    break;
                                }
                                _17097 = _16425 + ((_10113 * _16944) * _17002);
                                _17096 = _16422 + (((_10113 * _17002) * _15989.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10013 + _3629), _16407)), _16406.w));
                                break;
                            } while(false);
                        }
                        _16424 = _16425;
                        _16421 = _16422;
                    }
                    else
                    {
                        _16424 = float3(0.0);
                        _16421 = float3(0.0);
                    }
                    float3 _16420;
                    float3 _16423;
                    _16423 = _16424;
                    _16420 = _16421;
                    spvUnsafeArray<uint4, 4> _9664;
                    float3 _17908;
                    float3 _17909;
                    for (int _16411 = 0; _16411 < _3039._m0; _16423 = _17909, _16420 = _17908, _16411++)
                    {
                        _9664[0] = _3046._m0[0u];
                        _9664[1] = _3046._m0[1u];
                        _9664[2] = _3046._m0[2u];
                        _9664[3] = _3046._m0[3u];
                        if ((_9664[_16411 >> 7][(_16411 >> 5) & 3] & (1u << uint(_16411 & 31))) != 0u)
                        {
                            float3 _16916;
                            float3 _16917;
                            do
                            {
                                float3 _10714 = _3039._m1[_16411]._m0.xyz - _3624._m0;
                                float _10723 = fast::clamp(1.0 - (length(_10714) / _3039._m1[_16411]._m0.w), 0.0, 1.0);
                                if (_10723 <= 0.0)
                                {
                                    _16917 = _16423;
                                    _16916 = _16420;
                                    break;
                                }
                                float3 _10737 = fast::normalize(_338._m2 * float4(_10714, 0.0)).xyz;
                                float _10752 = dot(_10737, _16407);
                                float _16764;
                                if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                                {
                                    _16764 = abs(_10752);
                                }
                                else
                                {
                                    _16764 = fast::max(0.0, _10752);
                                }
                                if ((_10723 * _16764) <= 0.0)
                                {
                                    _16917 = _16423;
                                    _16916 = _16420;
                                    break;
                                }
                                float3 _10824 = (_3039._m1[_16411]._m1.xyz * _3039._m1[_16411]._m1.w) * _338._m13;
                                float3 _10837 = powr(fast::max(mix(float3(dot(_10824, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10824, float3(_338._m14)) * _10723, float3(0.0)), float3(2.2000000476837158203125));
                                float _16822;
                                do
                                {
                                    if (_3039._m1[_16411]._m2.x < 0.0)
                                    {
                                        _16822 = 1.0;
                                        break;
                                    }
                                    float2 _10900 = float2(int2(_2359.get_width(), _2359.get_height()));
                                    float2 _10907 = _3039._m1[_16411]._m2 / _10900;
                                    float3 _10917 = _3624._m0 - _3039._m1[_16411]._m0.xyz;
                                    float _10929 = ((_3039._m1[_16411]._m0.w * 3.0) * (length(_10917) / _3039._m1[_16411]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10951 = (_3624._m0 + ((_3624._m1 * _10929) * (1.0 - fast::max(dot(_3624._m1, fast::normalize(-_10917)), 0.0)))) - _3039._m1[_16411]._m0.xyz;
                                    float _10957 = length(_10951) / _3039._m1[_16411]._m0.w;
                                    float3 _11088 = abs(_10951);
                                    float _11090 = _11088.x;
                                    float _11092 = _11088.y;
                                    bool _11093 = _11090 >= _11092;
                                    bool _11101;
                                    if (_11093)
                                    {
                                        _11101 = _11090 >= _11088.z;
                                    }
                                    else
                                    {
                                        _11101 = _11093;
                                    }
                                    int _16767;
                                    if (_11101)
                                    {
                                        _16767 = (_10951.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11127 = _11092 >= _11090;
                                        bool _11135;
                                        if (_11127)
                                        {
                                            _11135 = _11092 >= _11088.z;
                                        }
                                        else
                                        {
                                            _11135 = _11127;
                                        }
                                        int _16769;
                                        if (_11135)
                                        {
                                            _16769 = (_10951.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16769 = (_10951.z > 0.0) ? 4 : 5;
                                        }
                                        _16767 = _16769;
                                    }
                                    float3 _16772;
                                    float3 _16777;
                                    if (_16767 == 0)
                                    {
                                        _16777 = float3(0.0, -1.0, 0.0);
                                        _16772 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16773;
                                        float3 _16778;
                                        if (_16767 == 1)
                                        {
                                            _16778 = float3(0.0, -1.0, 0.0);
                                            _16773 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16774;
                                            float3 _16779;
                                            if (_16767 == 2)
                                            {
                                                _16779 = float3(0.0, 0.0, 1.0);
                                                _16774 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11199 = _16767 == 3;
                                                float3 _16775;
                                                if (_11199)
                                                {
                                                    _16775 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16775 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16767 == 4));
                                                }
                                                _16779 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11199));
                                                _16774 = _16775;
                                            }
                                            _16778 = _16779;
                                            _16773 = _16774;
                                        }
                                        _16777 = _16778;
                                        _16772 = _16773;
                                    }
                                    float2 _10969 = float2(0.5) / _10900;
                                    float2 _10972 = _10907 + _10969;
                                    float2 _10978 = (_10907 + float2(0.03125)) - _10969;
                                    float _10985 = _10723 * fast::clamp(1.0 - (_3634 * 0.00048828125), 0.0, 1.0);
                                    int _16782;
                                    if (_10985 > 0.300000011920928955078125)
                                    {
                                        _16782 = 1;
                                    }
                                    else
                                    {
                                        _16782 = (_10985 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10998 = max(1, (_338._m18 / _16782));
                                    float _16784;
                                    _16784 = 0.0;
                                    float _11072;
                                    for (int _16783 = 0; _16783 < _10998; _16784 = _11072, _16783++)
                                    {
                                        float3 _11044 = _10951 + (((_16772 * ((_9363 * _2626[_16783].x) - (_9361 * _2626[_16783].y))) - (_16777 * ((_9361 * _2626[_16783].x) + (_9363 * _2626[_16783].y)))) * _10929);
                                        float3 _11216 = abs(_11044);
                                        float _11218 = _11216.x;
                                        float _11220 = _11216.y;
                                        bool _11221 = _11218 >= _11220;
                                        bool _11229;
                                        if (_11221)
                                        {
                                            _11229 = _11218 >= _11216.z;
                                        }
                                        else
                                        {
                                            _11229 = _11221;
                                        }
                                        float _16785;
                                        float _16790;
                                        float _16795;
                                        int _16800;
                                        if (_11229)
                                        {
                                            bool _11235 = _11044.x > 0.0;
                                            float _16786;
                                            if (_11235)
                                            {
                                                _16786 = -_11044.z;
                                            }
                                            else
                                            {
                                                _16786 = _11044.z;
                                            }
                                            _16800 = _11235 ? 0 : 1;
                                            _16795 = _11218;
                                            _16790 = -_11044.y;
                                            _16785 = _16786;
                                        }
                                        else
                                        {
                                            bool _11255 = _11220 >= _11218;
                                            bool _11263;
                                            if (_11255)
                                            {
                                                _11263 = _11220 >= _11216.z;
                                            }
                                            else
                                            {
                                                _11263 = _11255;
                                            }
                                            float _16787;
                                            float _16792;
                                            float _16797;
                                            int _16802;
                                            if (_11263)
                                            {
                                                bool _11269 = _11044.y > 0.0;
                                                float _16793;
                                                if (_11269)
                                                {
                                                    _16793 = _11044.z;
                                                }
                                                else
                                                {
                                                    _16793 = -_11044.z;
                                                }
                                                _16802 = _11269 ? 2 : 3;
                                                _16797 = _11220;
                                                _16792 = _16793;
                                                _16787 = _11044.x;
                                            }
                                            else
                                            {
                                                bool _11287 = _11044.z > 0.0;
                                                float _16789;
                                                if (_11287)
                                                {
                                                    _16789 = _11044.x;
                                                }
                                                else
                                                {
                                                    _16789 = -_11044.x;
                                                }
                                                _16802 = _11287 ? 4 : 5;
                                                _16797 = _11216.z;
                                                _16792 = -_11044.y;
                                                _16787 = _16789;
                                            }
                                            _16800 = _16802;
                                            _16795 = _16797;
                                            _16790 = _16792;
                                            _16785 = _16787;
                                        }
                                        float2 _11312 = (float2(_16785, _16790) / float2(2.0 * _16795)) + float2(0.5);
                                        _11312.y = 1.0 - _11312.y;
                                        float3 _11068 = float3(fast::clamp(_10907 + (_11312 * float2(0.03125)), _10972, _10978), _10957);
                                        float _16805;
                                        do
                                        {
                                            if (_16800 == 0)
                                            {
                                                _16805 = _2359.sample_compare(_2359Smplr, _11068.xy, _10957);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16800 == 1)
                                                {
                                                    _16805 = _2370.sample_compare(_2370Smplr, _11068.xy, _10957);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16800 == 2)
                                                    {
                                                        _16805 = _2381.sample_compare(_2381Smplr, _11068.xy, _10957);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16800 == 3)
                                                        {
                                                            _16805 = _2392.sample_compare(_2392Smplr, _11068.xy, _10957);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16800 == 4)
                                                            {
                                                                _16805 = _2403.sample_compare(_2403Smplr, _11068.xy, _10957);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16805 = _2410.sample_compare(_2410Smplr, _11068.xy, _10957);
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
                                        _11072 = _16784 + _16805;
                                    }
                                    _16822 = _16784 / float(_10998);
                                    break;
                                } while(false);
                                if (_16822 <= 0.0)
                                {
                                    _16917 = _16423;
                                    _16916 = _16420;
                                    break;
                                }
                                _16917 = _16423 + ((_10837 * _16764) * _16822);
                                _16916 = _16420 + (((_10837 * _16822) * _15989.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10737 + _3629), _16407)), _16406.w));
                                break;
                            } while(false);
                            _17909 = _16917;
                            _17908 = _16916;
                        }
                        else
                        {
                            _17909 = _16423;
                            _17908 = _16420;
                        }
                    }
                    float3 _16474;
                    do
                    {
                        float4 _11488 = _1465.sample(_1465Smplr, _3624._m7);
                        float3 _11496 = ((_11488.xyz * 2.0) - float3(1.0)) * _338._m15;
                        float _11414 = length(_11496);
                        if (_11414 == 0.0)
                        {
                            _16474 = _16423;
                            break;
                        }
                        float _11440 = _11414 * ((dot(_3624._m3, fast::normalize(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz) * _11496)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11440 == 0.0)
                        {
                            _16474 = _16423;
                            break;
                        }
                        float3 _11456 = (_3624._m0 * 0.0500000007450580596923828125) + float3(float(_338._m11) * 0.0005000000237487256526947021484375);
                        float3 _11511 = floor(_11456);
                        float3 _11514 = _11456 - _11511;
                        float3 _11522 = (_11514 * _11514) * (float3(3.0) - (_11514 * 2.0));
                        float3 _11596 = fract(_11511 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11605 = _11596 + float3(dot(_11596, _11596.yxz + float3(19.1900005340576171875)));
                        float _11607 = _11605.x;
                        float _11609 = _11605.y;
                        float _11612 = _11605.z;
                        float3 _11639 = fract((_11511 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11648 = _11639 + float3(dot(_11639, _11639.yxz + float3(19.1900005340576171875)));
                        float _11650 = _11648.x;
                        float _11652 = _11648.y;
                        float _11655 = _11648.z;
                        float _11536 = _11522.x;
                        float3 _11682 = fract((_11511 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11691 = _11682 + float3(dot(_11682, _11682.yxz + float3(19.1900005340576171875)));
                        float _11693 = _11691.x;
                        float _11695 = _11691.y;
                        float _11698 = _11691.z;
                        float3 _11725 = fract((_11511 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11734 = _11725 + float3(dot(_11725, _11725.yxz + float3(19.1900005340576171875)));
                        float _11736 = _11734.x;
                        float _11738 = _11734.y;
                        float _11741 = _11734.z;
                        float _11554 = _11522.z;
                        float3 _11768 = fract((_11511 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11777 = _11768 + float3(dot(_11768, _11768.yxz + float3(19.1900005340576171875)));
                        float _11779 = _11777.x;
                        float _11781 = _11777.y;
                        float _11784 = _11777.z;
                        float3 _11811 = fract((_11511 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11820 = _11811 + float3(dot(_11811, _11811.yxz + float3(19.1900005340576171875)));
                        float _11822 = _11820.x;
                        float _11824 = _11820.y;
                        float _11827 = _11820.z;
                        float3 _11854 = fract((_11511 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11863 = _11854 + float3(dot(_11854, _11854.yxz + float3(19.1900005340576171875)));
                        float _11865 = _11863.x;
                        float _11867 = _11863.y;
                        float _11870 = _11863.z;
                        float3 _11897 = fract((_11511 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11906 = _11897 + float3(dot(_11897, _11897.yxz + float3(19.1900005340576171875)));
                        float _11908 = _11906.x;
                        float _11910 = _11906.y;
                        float _11913 = _11906.z;
                        float _11591 = mix(mix(mix(dot(_11514, float3(-1.0) + (fract(float3((_11607 + _11609) * _11612, (_11607 + _11612) * _11609, (_11609 + _11612) * _11607)) * 2.0)), dot(_11514 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11650 + _11652) * _11655, (_11650 + _11655) * _11652, (_11652 + _11655) * _11650)) * 2.0)), _11536), mix(dot(_11514 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11693 + _11695) * _11698, (_11693 + _11698) * _11695, (_11695 + _11698) * _11693)) * 2.0)), dot(_11514 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11736 + _11738) * _11741, (_11736 + _11741) * _11738, (_11738 + _11741) * _11736)) * 2.0)), _11536), _11554), mix(mix(dot(_11514 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11779 + _11781) * _11784, (_11779 + _11784) * _11781, (_11781 + _11784) * _11779)) * 2.0)), dot(_11514 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11822 + _11824) * _11827, (_11822 + _11827) * _11824, (_11824 + _11827) * _11822)) * 2.0)), _11536), mix(dot(_11514 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11865 + _11867) * _11870, (_11865 + _11870) * _11867, (_11867 + _11870) * _11865)) * 2.0)), dot(_11514 - float3(1.0), float3(-1.0) + (fract(float3((_11908 + _11910) * _11913, (_11908 + _11913) * _11910, (_11910 + _11913) * _11908)) * 2.0)), _11536), _11554), _11522.y);
                        _16474 = _16423 + fast::max(float3(0.0), ((_9820 + _16423) * _11440) * fast::clamp(powr(1.019999980926513671875 - abs(_11591), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11958 = (_1041._m7 & 112) != int(0u);
                    bool _11962 = (_1041._m7 & 8) != int(0u);
                    bool _11965 = _1041._m14 != 0;
                    float3 _16476;
                    float3 _16477;
                    _16477 = _16474;
                    _16476 = _16420;
                    float3 _17922;
                    float3 _17923;
                    float _18068;
                    float _16677;
                    for (int _16475 = 0; _16475 < _338._m27; _16677 = _18068, _16477 = _17923, _16476 = _17922, _16475++)
                    {
                        float3 _11985 = fast::normalize(_338._m2 * float4(_338._m29[_16475]._m0.xyz, 0.0)).xyz;
                        float _11989 = dot(_11985, _16407);
                        float _16645;
                        if ((_11958 || _11962) || _11965)
                        {
                            _16645 = abs(_11989);
                        }
                        else
                        {
                            _16645 = fast::max(0.0, _11989);
                        }
                        if (_16645 <= 0.0)
                        {
                            _18068 = _16677;
                            _17923 = _16477;
                            _17922 = _16476;
                            continue;
                        }
                        float _16693;
                        if (_338._m29[_16475]._m5 > 0.0)
                        {
                            float _12104 = mix(1.0, _1814.sample(_1814Smplr, (((_3624._m0.xy + (_338._m41.xy * (_338._m41.z - _3624._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_16475]._m5 * fast::clamp(1.0 - ((_3624._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                            if (_12104 <= 0.0)
                            {
                                _18068 = _16677;
                                _17923 = _16477;
                                _17922 = _16476;
                                continue;
                            }
                            _16693 = _12104;
                        }
                        else
                        {
                            _16693 = 1.0;
                        }
                        float _16672;
                        do
                        {
                            if (_338._m29[_16475]._m3 == 0)
                            {
                                _16672 = 1.0;
                                break;
                            }
                            float2 _12156 = float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy);
                            bool _16664;
                            float _16673;
                            int _16648 = 0;
                            for (;;)
                            {
                                if (_16648 < _338._m29[_16475]._m3)
                                {
                                    int _12239 = _16648 / 4;
                                    int _12241 = spvSMod(_16648, 4);
                                    float4 _12257 = _338._m29[_16475]._m7[_16648] * float4(_3624._m0 + (_9766 * _338._m29[_16475]._m2[_12239][_12241]), 1.0);
                                    float _12260 = _12257.x * 0.5;
                                    float _12261 = _12260 + 0.5;
                                    float _12264 = _12257.y * 0.5;
                                    float _12265 = 0.5 - _12264;
                                    float _12267 = _12257.z;
                                    float3 _12268 = float3(_12261, _12265, _12267);
                                    float _12284 = _12156.x * 2.0;
                                    float _12285 = fast::min(fast::min(_12261, _12265), fast::min(0.5 - _12260, _12264 + 0.5)) - _12284;
                                    if ((isunordered(_12285, 0.0) || _12285 < 0.0))
                                    {
                                        _16648++;
                                        continue;
                                    }
                                    float _12333 = float(_338._m29[_16475]._m4 + _16648);
                                    int _16649;
                                    float _16650;
                                    _16650 = 0.0;
                                    _16649 = -1;
                                    float _16671;
                                    for (; _16649 <= 1; _16650 = _16671, _16649++)
                                    {
                                        _16671 = _16650;
                                        for (int _16669 = -1; _16669 <= 1; )
                                        {
                                            float4 _12360 = float4(_12268.xy + (float2(float(_16649), float(_16669)) * _12156), _12333, _12267);
                                            _16671 += _1929.sample_compare(_1929Smplr, _12360.xy, uint(rint(_12360.z)), _12267);
                                            _16669++;
                                            continue;
                                        }
                                    }
                                    float _12374 = _16650 * 0.111111111938953399658203125;
                                    int _12305 = _16648 + 1;
                                    bool _12311 = _338._m29[_16475]._m6 > 0.0;
                                    float _16651;
                                    if ((_12305 == _338._m29[_16475]._m3) && _12311)
                                    {
                                        _16651 = mix(1.0, _12374, fast::clamp(_12285 / _338._m29[_16475]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16651 = _12374;
                                    }
                                    float _12181 = _12285 * 10.0;
                                    bool _12183 = _12181 < 1.0;
                                    bool _12190;
                                    if (_12183)
                                    {
                                        _12190 = _12305 < _338._m29[_16475]._m3;
                                    }
                                    else
                                    {
                                        _12190 = _12183;
                                    }
                                    float _16661;
                                    if (_12190)
                                    {
                                        float4 _12399 = _338._m29[_16475]._m7[_12305] * float4(_3624._m0 + (_9766 * _338._m29[_16475]._m2[_12305 / 4][spvSMod(_12305, 4)]), 1.0);
                                        float _12402 = _12399.x * 0.5;
                                        float _12403 = _12402 + 0.5;
                                        float _12406 = _12399.y * 0.5;
                                        float _12407 = 0.5 - _12406;
                                        float _12409 = _12399.z;
                                        float3 _12410 = float3(_12403, _12407, _12409);
                                        float _12427 = fast::min(fast::min(_12403, _12407), fast::min(0.5 - _12402, _12406 + 0.5)) - _12284;
                                        float _16662;
                                        if (_12427 >= 0.0)
                                        {
                                            float _12475 = float(_338._m29[_16475]._m4 + _12305);
                                            int _16656;
                                            float _16657;
                                            _16657 = 0.0;
                                            _16656 = -1;
                                            float _16668;
                                            for (; _16656 <= 1; _16657 = _16668, _16656++)
                                            {
                                                _16668 = _16657;
                                                for (int _16666 = -1; _16666 <= 1; )
                                                {
                                                    float4 _12502 = float4(_12410.xy + (float2(float(_16656), float(_16666)) * _12156), _12475, _12409);
                                                    _16668 += _1929.sample_compare(_1929Smplr, _12502.xy, uint(rint(_12502.z)), _12409);
                                                    _16666++;
                                                    continue;
                                                }
                                            }
                                            float _12516 = _16657 * 0.111111111938953399658203125;
                                            float _16658;
                                            if (((_16648 + 2) == _338._m29[_16475]._m3) && _12311)
                                            {
                                                _16658 = mix(1.0, _12516, fast::clamp(_12427 / _338._m29[_16475]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16658 = _12516;
                                            }
                                            _16662 = mix(_16658, _16651, _12181);
                                        }
                                        else
                                        {
                                            float _16663;
                                            if (_12311)
                                            {
                                                _16663 = mix(1.0, _16651, _12181);
                                            }
                                            else
                                            {
                                                _16663 = _16651;
                                            }
                                            _16662 = _16663;
                                        }
                                        _16661 = _16662;
                                    }
                                    else
                                    {
                                        _16661 = _16651;
                                    }
                                    _16673 = _16661;
                                    _16664 = true;
                                    break;
                                }
                                else
                                {
                                    _16673 = _16677;
                                    _16664 = false;
                                    break;
                                }
                            }
                            if (_16664)
                            {
                                _16672 = _16673;
                                break;
                            }
                            _16672 = 1.0;
                            break;
                        } while(false);
                        float _12031 = _16693 * _16672;
                        if (_12031 <= 0.0)
                        {
                            _18068 = _16672;
                            _17923 = _16477;
                            _17922 = _16476;
                            continue;
                        }
                        float3 _12536 = (_338._m29[_16475]._m1.xyz * _338._m29[_16475]._m1.w) * _338._m13;
                        float3 _12549 = powr(fast::max(mix(float3(dot(_12536, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12536, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _18068 = _16672;
                        _17923 = _16477 + ((_12549 * _16645) * _12031);
                        _17922 = _16476 + (((_12549 * _12031) * _15989.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11985 + _3629), _16407)), _16406.w));
                    }
                    _16484 = _16476;
                    _16479 = _16477;
                    _16478 = _9820;
                }
                else
                {
                    _16484 = float3(0.0);
                    _16479 = float3(0.0);
                    _16478 = float3(0.0);
                }
                float3 _16493;
                float3 _16494;
                float3 _16495;
                if (_9349 > 0.0)
                {
                    float3 _9387 = float3(_9349);
                    bool _12601;
                    if (_3644)
                    {
                        _12601 = (_1041._m7 & 120) == 0;
                    }
                    else
                    {
                        _12601 = _3644;
                    }
                    float3 _12604 = fast::normalize(_3624._m1);
                    float3 _16481;
                    _16481 = float3(0.0);
                    float3 _17924;
                    for (int _16480 = 0; _16480 < _338._m27; _16481 = _17924, _16480++)
                    {
                        float _12617 = dot(_338._m29[_16480]._m0.xyz, _12604);
                        float _16623;
                        if (_12601)
                        {
                            _16623 = fast::max(0.0, _12617);
                        }
                        else
                        {
                            _16623 = abs(_12617);
                        }
                        if (_16623 <= 0.0)
                        {
                            _17924 = _16481;
                            continue;
                        }
                        float _16625;
                        if (_338._m29[_16480]._m5 > 0.0)
                        {
                            _16625 = mix(1.0, _1814.sample(_1814Smplr, (((_3624._m0.xy + (_338._m41.xy * (_338._m41.z - _3624._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_16480]._m5 * fast::clamp(1.0 - ((_3624._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16625 = 1.0;
                        }
                        float _16638;
                        if (_16625 > 0.0)
                        {
                            float _16628;
                            do
                            {
                                int _12733 = _338._m29[_16480]._m3 - 1;
                                if (_12733 < 0)
                                {
                                    _16628 = 1.0;
                                    break;
                                }
                                float4 _12814 = _338._m29[_16480]._m7[_12733] * float4(_3624._m0 + (_12604 * _338._m29[_16480]._m2[_12733 / 4][spvSMod(_12733, 4)]), 1.0);
                                float _12817 = _12814.x * 0.5;
                                float _12818 = _12817 + 0.5;
                                float _12821 = _12814.y * 0.5;
                                float _12822 = 0.5 - _12821;
                                float _12824 = _12814.z;
                                float _12842 = fast::min(fast::min(_12818, _12822), fast::min(0.5 - _12817, _12821 + 0.5)) - ((float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12842, 0.0) || _12842 < 0.0))
                                {
                                    _16628 = 1.0;
                                    break;
                                }
                                float4 _12769 = float4(_12818, _12822, float(_338._m29[_16480]._m4 + _12733), _12824);
                                float _12771 = _1929.sample_compare(_1929Smplr, _12769.xy, uint(rint(_12769.z)), _12824);
                                float _16627;
                                if (_338._m29[_16480]._m6 > 0.0)
                                {
                                    _16627 = mix(1.0, _12771, fast::clamp(_12842 / _338._m29[_16480]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16627 = _12771;
                                }
                                _16628 = _16627;
                                break;
                            } while(false);
                            _16638 = _16625 * _16628;
                        }
                        else
                        {
                            _16638 = _16625;
                        }
                        float3 _12864 = (_338._m29[_16480]._m1.xyz * _338._m29[_16480]._m1.w) * _338._m13;
                        _17924 = _16481 + ((powr(fast::max(mix(float3(dot(_12864, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12864, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16623) * _16638);
                    }
                    _16495 = mix(_16478, _3624._m9, _9387);
                    _16494 = mix(_16479, _3624._m10 + _16481, _9387);
                    _16493 = _16484 * (1.0 - _9349);
                }
                else
                {
                    _16495 = _16478;
                    _16494 = _16479;
                    _16493 = _16484;
                }
                float _16546;
                do
                {
                    if (_338._m42.x <= 0.0)
                    {
                        _16546 = 1.0;
                        break;
                    }
                    float _16542;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16542 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16542 = gl_FragCoord.z;
                    }
                    float _12933 = (_338._m9.x * _338._m9.y) / ((_16542 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                    int2 _12936 = int2(_1542.get_width(), _1542.get_height());
                    float2 _12948 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_12936)) - float2(0.5);
                    int2 _12951 = int2(floor(_12948));
                    float2 _12955 = _12948 - float2(_12951);
                    float _12958 = (0.02999999932944774627685546875 * _12933) + 0.0500000007450580596923828125;
                    float _16544;
                    float _16545;
                    _16545 = 0.0;
                    _16544 = 0.0;
                    for (int _16543 = 0; _16543 < 4; )
                    {
                        int2 _12968 = int2(_16543 & 1, _16543 >> 1);
                        float4 _12978 = _1542.read(uint2(clamp(_12951 + _12968, int2(0), _12936 - int2(1))), 0);
                        float2 _12985 = mix(float2(1.0) - _12955, _12955, float2(_12968));
                        float _12991 = (_12978.y - _12933) / _12958;
                        float _13001 = 1.0 + (_12991 * _12991);
                        float _13007 = ((_12985.x * _12985.y) + 0.001000000047497451305389404296875) / (_13001 * _13001);
                        _16545 += _13007;
                        _16544 += (_12978.x * _13007);
                        _16543++;
                        continue;
                    }
                    _16546 = _16544 / _16545;
                    break;
                } while(false);
                float4 _3945 = out.m_3618;
                float3 _13046 = powr(fast::max((powr(fast::max(_3945.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_16495 * (1.0 - (in.m_3456 * _338._m16))) * _16546) + _16494, float3(_1041._m19))) + (_16493 * _1041._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3618.x = _13046.x;
                out.m_3618.y = _13046.y;
                out.m_3618.z = _13046.z;
            }
            if ((_1041._m14 & 262144) == 262144)
            {
                float4 _3971 = out.m_3618;
                float3 _3973 = _3971.xyz + (_16278.xyz * _1041._m20);
                out.m_3618.x = _3973.x;
                out.m_3618.y = _3973.y;
                out.m_3618.z = _3973.z;
            }
            float4 _3981 = out.m_3618;
            float4 _16621;
            do
            {
                float _13179 = _338._m6.w * _338._m34;
                float3 _13253 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
                float3 _13254 = -_13253;
                float _13206 = _13254.z;
                float _13210 = fast::min(_13206, _3624._m0.z);
                float _13214 = fast::max(_13206, _3624._m0.z);
                float _13217 = _13214 - _13210;
                float _16598;
                if (_13217 > 1.0)
                {
                    _16598 = ((fast::min(_13214, _338._m35) - fast::min(_13210, _338._m35)) + (_338._m37 * (exp((-fast::max(fast::max(_13210, _338._m35) - _338._m35, 0.0)) / _338._m37) - exp((-fast::max(fast::max(_13214, _338._m35) - _338._m35, 0.0)) / _338._m37)))) / _13217;
                }
                else
                {
                    _16598 = exp((-fast::max((0.5 * (_13210 + _13214)) - _338._m35, 0.0)) / _338._m37);
                }
                float _13193 = _13179 * smoothstep(_338._m7.x, fast::max(_338._m7.y, _338._m7.x + 1.0), _3634 * mix(_16598, 1.0, _338._m36));
                float _16603;
                do
                {
                    if (_338._m6.w <= 0.0)
                    {
                        _16603 = 0.0;
                        break;
                    }
                    float _16599;
                    do
                    {
                        if (_338._m28.y <= 0.0)
                        {
                            _16599 = 0.0;
                            break;
                        }
                        _16599 = smoothstep(_338._m28.x, fast::max(_338._m28.y, _338._m28.x + 1.0), distance(_13254, _3624._m0));
                        break;
                    } while(false);
                    float _16602;
                    do
                    {
                        if (_338._m7.w <= 0.0)
                        {
                            _16602 = 0.0;
                            break;
                        }
                        float _16601;
                        _16601 = 0.0;
                        for (int _16600 = 0; _16600 < 16; )
                        {
                            float2 _13421 = mix(_13254.xy, _3624._m0.xy, float2((float(_16600) + 0.5) * 0.0625));
                            float2 _13432 = fast::min(_13421 - _338._m8.xy, _338._m8.zw - _13421);
                            _16601 += (1.0 - smoothstep(0.0, _338._m7.w, fast::min(_13432.x, _13432.y)));
                            _16600++;
                            continue;
                        }
                        _16602 = 1.0 - exp(-(((_16601 * 0.375) * distance(_13254.xy, _3624._m0.xy)) / _338._m7.w));
                        break;
                    } while(false);
                    _16603 = _338._m6.w * fast::max(_16599, _16602);
                    break;
                } while(false);
                float _16610;
                if ((_1041._m14 & 16777216) == 16777216)
                {
                    _16610 = 1.0 - smoothstep(_1041._m24, _1041._m25, _3634);
                }
                else
                {
                    _16610 = 1.0;
                }
                if ((_1041._m14 & 67108864) == 67108864)
                {
                    float3 _13088 = mix(_3981.xyz, _338._m6.xyz, float3(_13193));
                    float4 _16229;
                    _16229.x = _13088.x;
                    _16229.y = _13088.y;
                    _16229.z = _13088.z;
                    float3 _13472 = fast::normalize(_3624._m0 + _13253);
                    float4 _13506 = _911.sample(_911Smplr, float3(-_13472.x, _13472.yz));
                    float _13529 = fast::max(dot(_13472, _338._m31.xyz), 0.0);
                    float _13533 = 1.0 - abs(_13472.z);
                    float _16616;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _16616 = 0.0;
                            break;
                        }
                        float3 _13588 = fast::normalize(_13472);
                        float _13590 = _13588.z;
                        float _16615;
                        if (_13590 > 0.0)
                        {
                            _16615 = fast::clamp((fast::max(_338._m35 - _13206, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_13206, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_13590 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16615 = 1.0;
                        }
                        _16616 = (_13179 * (1.0 - smoothstep(0.0, _338._m7.z, _13590))) * mix(_16615, 1.0, _338._m36);
                        break;
                    } while(false);
                    _16621 = float4(mix(_16229.xyz, mix((_13506.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_13529 * _13529) * _13529) * _13529) * _13533) * _13533) + (0.5 * powr(_13529, 64.0)))), _338._m6.xyz, float3(fast::max(_16616, _338._m6.w * _338._m30.w))), float3(_16603)), _3981.w * _16610);
                    break;
                }
                float4 _16622;
                if (_1041._m26 < 0.0)
                {
                    if (_16610 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _13129 = mix(_3981.xyz, _338._m6.xyz, float3(_13193));
                    float4 _16251 = _3981;
                    _16251.x = _13129.x;
                    _16251.y = _13129.y;
                    _16251.z = _13129.z;
                    float3 _13673 = fast::normalize(_3624._m0 + _13253);
                    float4 _13707 = _911.sample(_911Smplr, float3(-_13673.x, _13673.yz));
                    float _13730 = fast::max(dot(_13673, _338._m31.xyz), 0.0);
                    float _13734 = 1.0 - abs(_13673.z);
                    float _16612;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _16612 = 0.0;
                            break;
                        }
                        float3 _13789 = fast::normalize(_13673);
                        float _13791 = _13789.z;
                        float _16611;
                        if (_13791 > 0.0)
                        {
                            _16611 = fast::clamp((fast::max(_338._m35 - _13206, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_13206, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_13791 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16611 = 1.0;
                        }
                        _16612 = (_13179 * (1.0 - smoothstep(0.0, _338._m7.z, _13791))) * mix(_16611, 1.0, _338._m36);
                        break;
                    } while(false);
                    float3 _13142 = mix(_16251.xyz, mix((_13707.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_13730 * _13730) * _13730) * _13730) * _13734) * _13734) + (0.5 * powr(_13730, 64.0)))), _338._m6.xyz, float3(fast::max(_16612, _338._m6.w * _338._m30.w))), float3(_16603));
                    float4 _16264 = _16251;
                    _16264.x = _13142.x;
                    _16264.y = _13142.y;
                    _16264.z = _13142.z;
                    _16622 = _16264;
                }
                else
                {
                    _16622 = mix(float4(_1041._m26, _1041._m26, _1041._m26, _1041._m27), _3981, float4(((1.0 - _13193) * (1.0 - _16603)) * _16610));
                }
                _16621 = _16622;
                break;
            } while(false);
            out.m_3618 = _16621;
        }
        if (_338._m26 == 1)
        {
            float3 _17407;
            do
            {
                int3 _13918 = clamp(int3(floor(((_3624._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                int _13945 = (((((_13918.z * int(_338._m5._m3.y)) + _13918.y) * int(_338._m5._m3.x)) + _13918.x) * 2) + 1;
                if (_1391._m0[_13945] < 3)
                {
                    _17407 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1391._m0[_13945] < 6)
                    {
                        _17407 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_13945] < 9)
                        {
                            _17407 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17407 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3618.x = _17407.x;
            out.m_3618.y = _17407.y;
            out.m_3618.z = _17407.z;
        }
        break;
    } while(false);
    return out;
}


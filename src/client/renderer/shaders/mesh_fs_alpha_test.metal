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

struct _257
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

struct _319
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _324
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

struct _326
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _319 _m5;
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
    _324 _m29[2];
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

struct _1000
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
    float4 _m31[3];
};

struct _1328
{
    int _m0[1];
};

struct _1345
{
    int _m0[1];
};

struct _2931
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2933
{
    int _m0;
    _2931 _m1[1];
};

struct _2963
{
    int _m0;
    _2931 _m1[1];
};

struct _2970
{
    uint4 _m0[4];
    float _m1;
};

constant float _15630 = {};
constant float4 _17719 = {};

constant spvUnsafeArray<float2, 16> _2551 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3443 [[color(0)]];
    float m_3401 [[color(1)]];
};

struct main0_in
{
    float3 m_3449_m0 [[user(locn0)]];
    float3 m_3449_m1 [[user(locn1)]];
    float3 m_3449_m2 [[user(locn2)]];
    float3 m_3449_m3 [[user(locn3)]];
    float3 m_3449_m4 [[user(locn4)]];
    float3 m_3449_m5 [[user(locn5)]];
    float2 m_3449_m6 [[user(locn6)]];
    float3 m_3449_m7 [[user(locn7)]];
    float4 m_3449_m8 [[user(locn8)]];
    float3 m_3449_m9 [[user(locn9)]];
    float3 m_3449_m10 [[user(locn10)]];
    float m_3449_m11 [[user(locn11)]];
    float m_3382 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _326& _328 [[buffer(0)]], constant _2970& _2972 [[buffer(1)]], constant _1000& _1002 [[buffer(2)]], const device _2933& _2935 [[buffer(3)]], const device _2963& _2965 [[buffer(4)]], const device _1328& _1330 [[buffer(5)]], const device _1345& _1347 [[buffer(6)]], texture2d_array<float> _978 [[texture(0)]], depth2d<float> _2284 [[texture(1)]], depth2d<float> _2295 [[texture(2)]], depth2d<float> _2306 [[texture(3)]], depth2d<float> _2317 [[texture(4)]], depth2d<float> _2328 [[texture(5)]], depth2d<float> _2335 [[texture(6)]], texture3d<float> _1404 [[texture(7)]], texture3d<float> _1419 [[texture(8)]], texturecube<float> _901 [[texture(9)]], texture2d<float> _1117 [[texture(10)]], texture2d<float> _1121 [[texture(11)]], depth2d_array<float> _1854 [[texture(12)]], texture2d<float> _1739 [[texture(13)]], texture2d<float> _1487 [[texture(14)]], sampler _978Smplr [[sampler(0)]], sampler _2284Smplr [[sampler(1)]], sampler _2295Smplr [[sampler(2)]], sampler _2306Smplr [[sampler(3)]], sampler _2317Smplr [[sampler(4)]], sampler _2328Smplr [[sampler(5)]], sampler _2335Smplr [[sampler(6)]], sampler _1404Smplr [[sampler(7)]], sampler _1419Smplr [[sampler(8)]], sampler _901Smplr [[sampler(9)]], sampler _1117Smplr [[sampler(10)]], sampler _1121Smplr [[sampler(11)]], sampler _1854Smplr [[sampler(12)]], sampler _1739Smplr [[sampler(13)]], sampler _1487Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _257 _3449 = {};
    _3449._m0 = in.m_3449_m0;
    _3449._m1 = in.m_3449_m1;
    _3449._m2 = in.m_3449_m2;
    _3449._m3 = in.m_3449_m3;
    _3449._m4 = in.m_3449_m4;
    _3449._m5 = in.m_3449_m5;
    _3449._m6 = in.m_3449_m6;
    _3449._m7 = in.m_3449_m7;
    _3449._m8 = in.m_3449_m8;
    _3449._m9 = in.m_3449_m9;
    _3449._m10 = in.m_3449_m10;
    _3449._m11 = in.m_3449_m11;
    do
    {
        out.m_3401 = gl_FragCoord.z;
        bool _3406 = _2972._m1 > 0.0;
        bool _3416;
        if (_3406)
        {
            _3416 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _2972._m1;
        }
        else
        {
            _3416 = _3406;
        }
        if (_3416)
        {
            discard_fragment();
        }
        bool _3422 = _2972._m1 < 0.0;
        bool _3433;
        if (_3422)
        {
            _3433 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _2972._m1);
        }
        else
        {
            _3433 = _3422;
        }
        if (_3433)
        {
            discard_fragment();
        }
        if (_328._m25 != 0)
        {
            out.m_3443 = float4(1.0);
            break;
        }
        float3 _3454 = fast::normalize(-_3449._m2);
        float _3459 = length(_3449._m2);
        bool _3469 = _1002._m14 == 0;
        if (_3469)
        {
            float3 _3921 = float3(_3449._m6, 0.0);
            float4 _3922 = _978.sample(_978Smplr, _3921.xy, uint(rint(_3921.z)));
            if ((_1002._m7 & 1024) == 1024)
            {
                if (_3922.w < _1002._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16490;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16490 = float4(0.0);
                    break;
                }
                float3 _3939 = float3(_3449._m6, 3.0);
                _16490 = _978.sample(_978Smplr, _3939.xy, uint(rint(_3939.z)));
                break;
            } while(false);
            float3 _3504 = _3922.xyz * (1.0 - _16490.w);
            _3922.x = _3504.x;
            _3922.y = _3504.y;
            _3922.z = _3504.z;
            float3 _3523 = _3922.xyz + ((_1002._m31[0] * _16490.x).xyz * _16490.w);
            float4 _14989 = _3922;
            _14989.x = _3523.x;
            _14989.y = _3523.y;
            _14989.z = _3523.z;
            float3 _3542 = _14989.xyz + ((_1002._m31[1] * _16490.y).xyz * _16490.w);
            float4 _14997 = _14989;
            _14997.x = _3542.x;
            _14997.y = _3542.y;
            _14997.z = _3542.z;
            float3 _3561 = _14997.xyz + ((_1002._m31[2] * _16490.z).xyz * _16490.w);
            float4 _15005 = _14997;
            _15005.x = _3561.x;
            _15005.y = _3561.y;
            _15005.z = _3561.z;
            float4 _16495;
            if (_328._m26 == 2)
            {
                float3 _16493;
                do
                {
                    int3 _4002 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4029 = (((((_4002.z * int(_328._m5._m3.y)) + _4002.y) * int(_328._m5._m3.x)) + _4002.x) * 2) + 1;
                    if (_1330._m0[_4029] < 3)
                    {
                        _16493 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_4029] < 6)
                        {
                            _16493 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_4029] < 9)
                            {
                                _16493 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16493 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3951 = _16493 * (0.5 + dot(_15005.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15014 = _15005;
                _15014.x = _3951.x;
                _15014.y = _3951.y;
                _15014.z = _3951.z;
                _16495 = _15014;
            }
            else
            {
                _16495 = _15005;
            }
            out.m_3443 = _16495 * _3449._m8;
            float _4074 = fast::clamp((_3459 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16633;
            float3 _16634;
            float3 _16639;
            if (_4074 < 1.0)
            {
                float4 _16561;
                float3 _16562;
                if ((_1002._m14 & 131072) == 131072)
                {
                    _16562 = fast::normalize(_3449._m3);
                    _16561 = float4(_16495.xyz, powr(1.0 + _1002._m11, 4.0));
                }
                else
                {
                    float3 _4206 = float3(_3449._m6, 1.0);
                    float3 _4217 = float3(_1002._m9, _1002._m9, 1.0);
                    float3 _4241 = float3(_3449._m6, 2.0);
                    float4 _4242 = _978.sample(_978Smplr, _4241.xy, uint(rint(_4241.z)));
                    float2 _4274;
                    _4274.x = _978.calculate_clamped_lod(_978Smplr, _3449._m6);
                    _4274.y = _978.calculate_unclamped_lod(_978Smplr, _3449._m6);
                    float _4296 = powr(1.0 + (_1002._m11 * _4242.w), 4.0);
                    _16562 = fast::normalize(float3x3(_3449._m4, _3449._m5, _3449._m3) * (((_978.sample(_978Smplr, _4206.xy, uint(rint(_4206.z))).xyz * 2.0) - float3(1.0)) * _4217));
                    _16561 = float4(_4242.xyz * _1002._m10, _4296 * fast::min(1.0 / (1.0 + (_4296 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4206.xy, uint(rint(_4206.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4217), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4296 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4206.xy, uint(rint(_4206.z)), level(fast::max(1.0, _4274.x))).xyz * 2.0) - float3(1.0)) * _4217), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4348 = powr(fast::max(_16561.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15029;
                _15029.x = _4348.x;
                _15029.y = _4348.y;
                _15029.z = _4348.z;
                float _4356 = fract(sin(dot(_3449._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4086 = sin(_4356);
                float _4088 = cos(_4356);
                float3 _4471 = fast::normalize(_3449._m1);
                float _4492 = 0.5 * _4471.z;
                float4 _4530 = _1419.sample(_1419Smplr, _3449._m7);
                float4 _4537 = _1419.sample(_1419Smplr, _3449._m7);
                float _4502 = fast::max(0.25, _4530.y) * (1.0 - (_4537.x * _328._m16));
                float3 _16564;
                _16564 = float3(0.0);
                for (int _16563 = 0; _16563 < _328._m27; )
                {
                    float3 _4590 = (_328._m29[_16563]._m1.xyz * _328._m29[_16563]._m1.w) * _328._m13;
                    _16564 += (powr(fast::max(mix(float3(dot(_4590, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4590, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16563]._m0.z, 0.0));
                    _16563++;
                    continue;
                }
                float3 _4525 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4471, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4502, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4492)) + (((_16564 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4502), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4492));
                float3 _16576;
                float3 _16579;
                if (_328._m23 == 0)
                {
                    int3 _4631 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4652 = ((((_4631.z * int(_328._m5._m3.y)) + _4631.y) * int(_328._m5._m3.x)) + _4631.x) * 2;
                    int _4658 = _4652 + 1;
                    float3 _16577;
                    float3 _16580;
                    _16580 = float3(0.0);
                    _16577 = float3(0.0);
                    float3 _17261;
                    float3 _17262;
                    for (int _16565 = 0; _16565 < _1330._m0[_4658]; _16580 = _17262, _16577 = _17261, _16565++)
                    {
                        int _4401 = _1330._m0[_4652] + _16565;
                        do
                        {
                            float3 _4695 = _2935._m1[_1347._m0[_4401]]._m0.xyz - _3449._m0;
                            float _4704 = fast::clamp(1.0 - (length(_4695) / _2935._m1[_1347._m0[_4401]]._m0.w), 0.0, 1.0);
                            if (_4704 <= 0.0)
                            {
                                _17262 = _16580;
                                _17261 = _16577;
                                break;
                            }
                            float3 _4718 = fast::normalize(_328._m2 * float4(_4695, 0.0)).xyz;
                            float _4733 = dot(_4718, _16562);
                            float _17109;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _17109 = abs(_4733);
                            }
                            else
                            {
                                _17109 = fast::max(0.0, _4733);
                            }
                            if ((_4704 * _17109) <= 0.0)
                            {
                                _17262 = _16580;
                                _17261 = _16577;
                                break;
                            }
                            float3 _4805 = (_2935._m1[_1347._m0[_4401]]._m1.xyz * _2935._m1[_1347._m0[_4401]]._m1.w) * _328._m13;
                            float3 _4818 = powr(fast::max(mix(float3(dot(_4805, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4805, float3(_328._m14)) * _4704, float3(0.0)), float3(2.2000000476837158203125));
                            float _17167;
                            do
                            {
                                if (_2935._m1[_1347._m0[_4401]]._m2.x < 0.0)
                                {
                                    _17167 = 1.0;
                                    break;
                                }
                                float2 _4881 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _4888 = _2935._m1[_1347._m0[_4401]]._m2 / _4881;
                                float3 _4898 = _3449._m0 - _2935._m1[_1347._m0[_4401]]._m0.xyz;
                                float _4910 = ((_2935._m1[_1347._m0[_4401]]._m0.w * 3.0) * (length(_4898) / _2935._m1[_1347._m0[_4401]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4932 = (_3449._m0 + ((_3449._m1 * _4910) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_4898)), 0.0)))) - _2935._m1[_1347._m0[_4401]]._m0.xyz;
                                float _4938 = length(_4932) / _2935._m1[_1347._m0[_4401]]._m0.w;
                                float3 _5069 = abs(_4932);
                                float _5071 = _5069.x;
                                float _5073 = _5069.y;
                                bool _5074 = _5071 >= _5073;
                                bool _5082;
                                if (_5074)
                                {
                                    _5082 = _5071 >= _5069.z;
                                }
                                else
                                {
                                    _5082 = _5074;
                                }
                                int _17112;
                                if (_5082)
                                {
                                    _17112 = (_4932.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5108 = _5073 >= _5071;
                                    bool _5116;
                                    if (_5108)
                                    {
                                        _5116 = _5073 >= _5069.z;
                                    }
                                    else
                                    {
                                        _5116 = _5108;
                                    }
                                    int _17114;
                                    if (_5116)
                                    {
                                        _17114 = (_4932.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17114 = (_4932.z > 0.0) ? 4 : 5;
                                    }
                                    _17112 = _17114;
                                }
                                float3 _17117;
                                float3 _17122;
                                if (_17112 == 0)
                                {
                                    _17122 = float3(0.0, -1.0, 0.0);
                                    _17117 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17118;
                                    float3 _17123;
                                    if (_17112 == 1)
                                    {
                                        _17123 = float3(0.0, -1.0, 0.0);
                                        _17118 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17119;
                                        float3 _17124;
                                        if (_17112 == 2)
                                        {
                                            _17124 = float3(0.0, 0.0, 1.0);
                                            _17119 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5180 = _17112 == 3;
                                            float3 _17120;
                                            if (_5180)
                                            {
                                                _17120 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17120 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17112 == 4));
                                            }
                                            _17124 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5180));
                                            _17119 = _17120;
                                        }
                                        _17123 = _17124;
                                        _17118 = _17119;
                                    }
                                    _17122 = _17123;
                                    _17117 = _17118;
                                }
                                float2 _4950 = float2(0.5) / _4881;
                                float2 _4953 = _4888 + _4950;
                                float2 _4959 = (_4888 + float2(0.03125)) - _4950;
                                float _4966 = _4704 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                int _17127;
                                if (_4966 > 0.300000011920928955078125)
                                {
                                    _17127 = 1;
                                }
                                else
                                {
                                    _17127 = (_4966 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4979 = max(1, (_328._m18 / _17127));
                                float _17129;
                                _17129 = 0.0;
                                float _5053;
                                for (int _17128 = 0; _17128 < _4979; _17129 = _5053, _17128++)
                                {
                                    float3 _5025 = _4932 + (((_17117 * ((_4088 * _2551[_17128].x) - (_4086 * _2551[_17128].y))) - (_17122 * ((_4086 * _2551[_17128].x) + (_4088 * _2551[_17128].y)))) * _4910);
                                    float3 _5197 = abs(_5025);
                                    float _5199 = _5197.x;
                                    float _5201 = _5197.y;
                                    bool _5202 = _5199 >= _5201;
                                    bool _5210;
                                    if (_5202)
                                    {
                                        _5210 = _5199 >= _5197.z;
                                    }
                                    else
                                    {
                                        _5210 = _5202;
                                    }
                                    float _17130;
                                    float _17135;
                                    float _17140;
                                    int _17145;
                                    if (_5210)
                                    {
                                        bool _5216 = _5025.x > 0.0;
                                        float _17131;
                                        if (_5216)
                                        {
                                            _17131 = -_5025.z;
                                        }
                                        else
                                        {
                                            _17131 = _5025.z;
                                        }
                                        _17145 = _5216 ? 0 : 1;
                                        _17140 = _5199;
                                        _17135 = -_5025.y;
                                        _17130 = _17131;
                                    }
                                    else
                                    {
                                        bool _5236 = _5201 >= _5199;
                                        bool _5244;
                                        if (_5236)
                                        {
                                            _5244 = _5201 >= _5197.z;
                                        }
                                        else
                                        {
                                            _5244 = _5236;
                                        }
                                        float _17132;
                                        float _17137;
                                        float _17142;
                                        int _17147;
                                        if (_5244)
                                        {
                                            bool _5250 = _5025.y > 0.0;
                                            float _17138;
                                            if (_5250)
                                            {
                                                _17138 = _5025.z;
                                            }
                                            else
                                            {
                                                _17138 = -_5025.z;
                                            }
                                            _17147 = _5250 ? 2 : 3;
                                            _17142 = _5201;
                                            _17137 = _17138;
                                            _17132 = _5025.x;
                                        }
                                        else
                                        {
                                            bool _5268 = _5025.z > 0.0;
                                            float _17134;
                                            if (_5268)
                                            {
                                                _17134 = _5025.x;
                                            }
                                            else
                                            {
                                                _17134 = -_5025.x;
                                            }
                                            _17147 = _5268 ? 4 : 5;
                                            _17142 = _5197.z;
                                            _17137 = -_5025.y;
                                            _17132 = _17134;
                                        }
                                        _17145 = _17147;
                                        _17140 = _17142;
                                        _17135 = _17137;
                                        _17130 = _17132;
                                    }
                                    float2 _5293 = (float2(_17130, _17135) / float2(2.0 * _17140)) + float2(0.5);
                                    _5293.y = 1.0 - _5293.y;
                                    float3 _5049 = float3(fast::clamp(_4888 + (_5293 * float2(0.03125)), _4953, _4959), _4938);
                                    float _17150;
                                    do
                                    {
                                        if (_17145 == 0)
                                        {
                                            _17150 = _2284.sample_compare(_2284Smplr, _5049.xy, _4938);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17145 == 1)
                                            {
                                                _17150 = _2295.sample_compare(_2295Smplr, _5049.xy, _4938);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17145 == 2)
                                                {
                                                    _17150 = _2306.sample_compare(_2306Smplr, _5049.xy, _4938);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17145 == 3)
                                                    {
                                                        _17150 = _2317.sample_compare(_2317Smplr, _5049.xy, _4938);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17145 == 4)
                                                        {
                                                            _17150 = _2328.sample_compare(_2328Smplr, _5049.xy, _4938);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17150 = _2335.sample_compare(_2335Smplr, _5049.xy, _4938);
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
                                    _5053 = _17129 + _17150;
                                }
                                _17167 = _17129 / float(_4979);
                                break;
                            } while(false);
                            if (_17167 <= 0.0)
                            {
                                _17262 = _16580;
                                _17261 = _16577;
                                break;
                            }
                            _17262 = _16580 + ((_4818 * _17109) * _17167);
                            _17261 = _16577 + (((_4818 * _17167) * _15029.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4718 + _3454), _16562)), _16561.w));
                            break;
                        } while(false);
                    }
                    _16579 = _16580;
                    _16576 = _16577;
                }
                else
                {
                    _16579 = float3(0.0);
                    _16576 = float3(0.0);
                }
                float3 _16575;
                float3 _16578;
                _16578 = _16579;
                _16575 = _16576;
                spvUnsafeArray<uint4, 4> _4369;
                float3 _17454;
                float3 _17455;
                for (int _16566 = 0; _16566 < _2965._m0; _16578 = _17455, _16575 = _17454, _16566++)
                {
                    _4369[0] = _2972._m0[0u];
                    _4369[1] = _2972._m0[1u];
                    _4369[2] = _2972._m0[2u];
                    _4369[3] = _2972._m0[3u];
                    if ((_4369[_16566 >> 7][(_16566 >> 5) & 3] & (1u << uint(_16566 & 31))) != 0u)
                    {
                        float3 _17081;
                        float3 _17082;
                        do
                        {
                            float3 _5419 = _2965._m1[_16566]._m0.xyz - _3449._m0;
                            float _5428 = fast::clamp(1.0 - (length(_5419) / _2965._m1[_16566]._m0.w), 0.0, 1.0);
                            if (_5428 <= 0.0)
                            {
                                _17082 = _16578;
                                _17081 = _16575;
                                break;
                            }
                            float3 _5442 = fast::normalize(_328._m2 * float4(_5419, 0.0)).xyz;
                            float _5457 = dot(_5442, _16562);
                            float _16929;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _16929 = abs(_5457);
                            }
                            else
                            {
                                _16929 = fast::max(0.0, _5457);
                            }
                            if ((_5428 * _16929) <= 0.0)
                            {
                                _17082 = _16578;
                                _17081 = _16575;
                                break;
                            }
                            float3 _5529 = (_2965._m1[_16566]._m1.xyz * _2965._m1[_16566]._m1.w) * _328._m13;
                            float3 _5542 = powr(fast::max(mix(float3(dot(_5529, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5529, float3(_328._m14)) * _5428, float3(0.0)), float3(2.2000000476837158203125));
                            float _16987;
                            do
                            {
                                if (_2965._m1[_16566]._m2.x < 0.0)
                                {
                                    _16987 = 1.0;
                                    break;
                                }
                                float2 _5605 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _5612 = _2965._m1[_16566]._m2 / _5605;
                                float3 _5622 = _3449._m0 - _2965._m1[_16566]._m0.xyz;
                                float _5634 = ((_2965._m1[_16566]._m0.w * 3.0) * (length(_5622) / _2965._m1[_16566]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5656 = (_3449._m0 + ((_3449._m1 * _5634) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_5622)), 0.0)))) - _2965._m1[_16566]._m0.xyz;
                                float _5662 = length(_5656) / _2965._m1[_16566]._m0.w;
                                float3 _5793 = abs(_5656);
                                float _5795 = _5793.x;
                                float _5797 = _5793.y;
                                bool _5798 = _5795 >= _5797;
                                bool _5806;
                                if (_5798)
                                {
                                    _5806 = _5795 >= _5793.z;
                                }
                                else
                                {
                                    _5806 = _5798;
                                }
                                int _16932;
                                if (_5806)
                                {
                                    _16932 = (_5656.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5832 = _5797 >= _5795;
                                    bool _5840;
                                    if (_5832)
                                    {
                                        _5840 = _5797 >= _5793.z;
                                    }
                                    else
                                    {
                                        _5840 = _5832;
                                    }
                                    int _16934;
                                    if (_5840)
                                    {
                                        _16934 = (_5656.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16934 = (_5656.z > 0.0) ? 4 : 5;
                                    }
                                    _16932 = _16934;
                                }
                                float3 _16937;
                                float3 _16942;
                                if (_16932 == 0)
                                {
                                    _16942 = float3(0.0, -1.0, 0.0);
                                    _16937 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16938;
                                    float3 _16943;
                                    if (_16932 == 1)
                                    {
                                        _16943 = float3(0.0, -1.0, 0.0);
                                        _16938 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16939;
                                        float3 _16944;
                                        if (_16932 == 2)
                                        {
                                            _16944 = float3(0.0, 0.0, 1.0);
                                            _16939 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5904 = _16932 == 3;
                                            float3 _16940;
                                            if (_5904)
                                            {
                                                _16940 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16940 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16932 == 4));
                                            }
                                            _16944 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5904));
                                            _16939 = _16940;
                                        }
                                        _16943 = _16944;
                                        _16938 = _16939;
                                    }
                                    _16942 = _16943;
                                    _16937 = _16938;
                                }
                                float2 _5674 = float2(0.5) / _5605;
                                float2 _5677 = _5612 + _5674;
                                float2 _5683 = (_5612 + float2(0.03125)) - _5674;
                                float _5690 = _5428 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                int _16947;
                                if (_5690 > 0.300000011920928955078125)
                                {
                                    _16947 = 1;
                                }
                                else
                                {
                                    _16947 = (_5690 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5703 = max(1, (_328._m18 / _16947));
                                float _16949;
                                _16949 = 0.0;
                                float _5777;
                                for (int _16948 = 0; _16948 < _5703; _16949 = _5777, _16948++)
                                {
                                    float3 _5749 = _5656 + (((_16937 * ((_4088 * _2551[_16948].x) - (_4086 * _2551[_16948].y))) - (_16942 * ((_4086 * _2551[_16948].x) + (_4088 * _2551[_16948].y)))) * _5634);
                                    float3 _5921 = abs(_5749);
                                    float _5923 = _5921.x;
                                    float _5925 = _5921.y;
                                    bool _5926 = _5923 >= _5925;
                                    bool _5934;
                                    if (_5926)
                                    {
                                        _5934 = _5923 >= _5921.z;
                                    }
                                    else
                                    {
                                        _5934 = _5926;
                                    }
                                    float _16950;
                                    float _16955;
                                    float _16960;
                                    int _16965;
                                    if (_5934)
                                    {
                                        bool _5940 = _5749.x > 0.0;
                                        float _16951;
                                        if (_5940)
                                        {
                                            _16951 = -_5749.z;
                                        }
                                        else
                                        {
                                            _16951 = _5749.z;
                                        }
                                        _16965 = _5940 ? 0 : 1;
                                        _16960 = _5923;
                                        _16955 = -_5749.y;
                                        _16950 = _16951;
                                    }
                                    else
                                    {
                                        bool _5960 = _5925 >= _5923;
                                        bool _5968;
                                        if (_5960)
                                        {
                                            _5968 = _5925 >= _5921.z;
                                        }
                                        else
                                        {
                                            _5968 = _5960;
                                        }
                                        float _16952;
                                        float _16957;
                                        float _16962;
                                        int _16967;
                                        if (_5968)
                                        {
                                            bool _5974 = _5749.y > 0.0;
                                            float _16958;
                                            if (_5974)
                                            {
                                                _16958 = _5749.z;
                                            }
                                            else
                                            {
                                                _16958 = -_5749.z;
                                            }
                                            _16967 = _5974 ? 2 : 3;
                                            _16962 = _5925;
                                            _16957 = _16958;
                                            _16952 = _5749.x;
                                        }
                                        else
                                        {
                                            bool _5992 = _5749.z > 0.0;
                                            float _16954;
                                            if (_5992)
                                            {
                                                _16954 = _5749.x;
                                            }
                                            else
                                            {
                                                _16954 = -_5749.x;
                                            }
                                            _16967 = _5992 ? 4 : 5;
                                            _16962 = _5921.z;
                                            _16957 = -_5749.y;
                                            _16952 = _16954;
                                        }
                                        _16965 = _16967;
                                        _16960 = _16962;
                                        _16955 = _16957;
                                        _16950 = _16952;
                                    }
                                    float2 _6017 = (float2(_16950, _16955) / float2(2.0 * _16960)) + float2(0.5);
                                    _6017.y = 1.0 - _6017.y;
                                    float3 _5773 = float3(fast::clamp(_5612 + (_6017 * float2(0.03125)), _5677, _5683), _5662);
                                    float _16970;
                                    do
                                    {
                                        if (_16965 == 0)
                                        {
                                            _16970 = _2284.sample_compare(_2284Smplr, _5773.xy, _5662);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16965 == 1)
                                            {
                                                _16970 = _2295.sample_compare(_2295Smplr, _5773.xy, _5662);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16965 == 2)
                                                {
                                                    _16970 = _2306.sample_compare(_2306Smplr, _5773.xy, _5662);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16965 == 3)
                                                    {
                                                        _16970 = _2317.sample_compare(_2317Smplr, _5773.xy, _5662);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16965 == 4)
                                                        {
                                                            _16970 = _2328.sample_compare(_2328Smplr, _5773.xy, _5662);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16970 = _2335.sample_compare(_2335Smplr, _5773.xy, _5662);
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
                                    _5777 = _16949 + _16970;
                                }
                                _16987 = _16949 / float(_5703);
                                break;
                            } while(false);
                            if (_16987 <= 0.0)
                            {
                                _17082 = _16578;
                                _17081 = _16575;
                                break;
                            }
                            _17082 = _16578 + ((_5542 * _16929) * _16987);
                            _17081 = _16575 + (((_5542 * _16987) * _15029.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5442 + _3454), _16562)), _16561.w));
                            break;
                        } while(false);
                        _17455 = _17082;
                        _17454 = _17081;
                    }
                    else
                    {
                        _17455 = _16578;
                        _17454 = _16575;
                    }
                }
                float3 _16629;
                do
                {
                    float4 _6193 = _1404.sample(_1404Smplr, _3449._m7);
                    float3 _6201 = ((_6193.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6119 = length(_6201);
                    if (_6119 == 0.0)
                    {
                        _16629 = _16578;
                        break;
                    }
                    float _6145 = _6119 * ((dot(_3449._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6201)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6145 == 0.0)
                    {
                        _16629 = _16578;
                        break;
                    }
                    float3 _6161 = (_3449._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6216 = floor(_6161);
                    float3 _6219 = _6161 - _6216;
                    float3 _6227 = (_6219 * _6219) * (float3(3.0) - (_6219 * 2.0));
                    float3 _6301 = fract(_6216 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6310 = _6301 + float3(dot(_6301, _6301.yxz + float3(19.1900005340576171875)));
                    float _6312 = _6310.x;
                    float _6314 = _6310.y;
                    float _6317 = _6310.z;
                    float3 _6344 = fract((_6216 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6353 = _6344 + float3(dot(_6344, _6344.yxz + float3(19.1900005340576171875)));
                    float _6355 = _6353.x;
                    float _6357 = _6353.y;
                    float _6360 = _6353.z;
                    float _6241 = _6227.x;
                    float3 _6387 = fract((_6216 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6396 = _6387 + float3(dot(_6387, _6387.yxz + float3(19.1900005340576171875)));
                    float _6398 = _6396.x;
                    float _6400 = _6396.y;
                    float _6403 = _6396.z;
                    float3 _6430 = fract((_6216 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6439 = _6430 + float3(dot(_6430, _6430.yxz + float3(19.1900005340576171875)));
                    float _6441 = _6439.x;
                    float _6443 = _6439.y;
                    float _6446 = _6439.z;
                    float _6259 = _6227.z;
                    float3 _6473 = fract((_6216 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6482 = _6473 + float3(dot(_6473, _6473.yxz + float3(19.1900005340576171875)));
                    float _6484 = _6482.x;
                    float _6486 = _6482.y;
                    float _6489 = _6482.z;
                    float3 _6516 = fract((_6216 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6525 = _6516 + float3(dot(_6516, _6516.yxz + float3(19.1900005340576171875)));
                    float _6527 = _6525.x;
                    float _6529 = _6525.y;
                    float _6532 = _6525.z;
                    float3 _6559 = fract((_6216 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6568 = _6559 + float3(dot(_6559, _6559.yxz + float3(19.1900005340576171875)));
                    float _6570 = _6568.x;
                    float _6572 = _6568.y;
                    float _6575 = _6568.z;
                    float3 _6602 = fract((_6216 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6611 = _6602 + float3(dot(_6602, _6602.yxz + float3(19.1900005340576171875)));
                    float _6613 = _6611.x;
                    float _6615 = _6611.y;
                    float _6618 = _6611.z;
                    float _6296 = mix(mix(mix(dot(_6219, float3(-1.0) + (fract(float3((_6312 + _6314) * _6317, (_6312 + _6317) * _6314, (_6314 + _6317) * _6312)) * 2.0)), dot(_6219 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6355 + _6357) * _6360, (_6355 + _6360) * _6357, (_6357 + _6360) * _6355)) * 2.0)), _6241), mix(dot(_6219 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6398 + _6400) * _6403, (_6398 + _6403) * _6400, (_6400 + _6403) * _6398)) * 2.0)), dot(_6219 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6441 + _6443) * _6446, (_6441 + _6446) * _6443, (_6443 + _6446) * _6441)) * 2.0)), _6241), _6259), mix(mix(dot(_6219 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6484 + _6486) * _6489, (_6484 + _6489) * _6486, (_6486 + _6489) * _6484)) * 2.0)), dot(_6219 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6527 + _6529) * _6532, (_6527 + _6532) * _6529, (_6529 + _6532) * _6527)) * 2.0)), _6241), mix(dot(_6219 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6570 + _6572) * _6575, (_6570 + _6575) * _6572, (_6572 + _6575) * _6570)) * 2.0)), dot(_6219 - float3(1.0), float3(-1.0) + (fract(float3((_6613 + _6615) * _6618, (_6613 + _6618) * _6615, (_6615 + _6618) * _6613)) * 2.0)), _6241), _6259), _6227.y);
                    _16629 = _16578 + fast::max(float3(0.0), ((_4525 + _16578) * _6145) * fast::clamp(powr(1.019999980926513671875 - abs(_6296), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6663 = (_1002._m7 & 112) != int(0u);
                bool _6667 = (_1002._m7 & 8) != int(0u);
                bool _6670 = _1002._m14 != 0;
                float3 _16631;
                float3 _16632;
                _16632 = _16629;
                _16631 = _16575;
                float3 _17468;
                float3 _17469;
                float _17614;
                float _16844;
                for (int _16630 = 0; _16630 < _328._m27; _16844 = _17614, _16632 = _17469, _16631 = _17468, _16630++)
                {
                    float3 _6690 = fast::normalize(_328._m2 * float4(_328._m29[_16630]._m0.xyz, 0.0)).xyz;
                    float _6694 = dot(_6690, _16562);
                    float _16812;
                    if ((_6663 || _6667) || _6670)
                    {
                        _16812 = abs(_6694);
                    }
                    else
                    {
                        _16812 = fast::max(0.0, _6694);
                    }
                    if (_16812 <= 0.0)
                    {
                        _17614 = _16844;
                        _17469 = _16632;
                        _17468 = _16631;
                        continue;
                    }
                    float _16858;
                    if (_328._m29[_16630]._m5 > 0.0)
                    {
                        float _6809 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16630]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6809 <= 0.0)
                        {
                            _17614 = _16844;
                            _17469 = _16632;
                            _17468 = _16631;
                            continue;
                        }
                        _16858 = _6809;
                    }
                    else
                    {
                        _16858 = 1.0;
                    }
                    float _16839;
                    do
                    {
                        if (_328._m29[_16630]._m3 == 0)
                        {
                            _16839 = 1.0;
                            break;
                        }
                        float2 _6861 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                        bool _16831;
                        float _16840;
                        int _16815 = 0;
                        for (;;)
                        {
                            if (_16815 < _328._m29[_16630]._m3)
                            {
                                int _6944 = _16815 / 4;
                                int _6946 = spvSMod(_16815, 4);
                                float4 _6962 = _328._m29[_16630]._m7[_16815] * float4(_3449._m0 + (_4471 * _328._m29[_16630]._m2[_6944][_6946]), 1.0);
                                float _6965 = _6962.x * 0.5;
                                float _6966 = _6965 + 0.5;
                                float _6969 = _6962.y * 0.5;
                                float _6970 = 0.5 - _6969;
                                float _6972 = _6962.z;
                                float3 _6973 = float3(_6966, _6970, _6972);
                                float _6989 = _6861.x * 2.0;
                                float _6990 = fast::min(fast::min(_6966, _6970), fast::min(0.5 - _6965, _6969 + 0.5)) - _6989;
                                if ((isunordered(_6990, 0.0) || _6990 < 0.0))
                                {
                                    _16815++;
                                    continue;
                                }
                                float _7038 = float(_328._m29[_16630]._m4 + _16815);
                                int _16816;
                                float _16817;
                                _16817 = 0.0;
                                _16816 = -1;
                                float _16838;
                                for (; _16816 <= 1; _16817 = _16838, _16816++)
                                {
                                    _16838 = _16817;
                                    for (int _16836 = -1; _16836 <= 1; )
                                    {
                                        float4 _7065 = float4(_6973.xy + (float2(float(_16816), float(_16836)) * _6861), _7038, _6972);
                                        _16838 += _1854.sample_compare(_1854Smplr, _7065.xy, uint(rint(_7065.z)), _6972);
                                        _16836++;
                                        continue;
                                    }
                                }
                                float _7079 = _16817 * 0.111111111938953399658203125;
                                int _7010 = _16815 + 1;
                                bool _7016 = _328._m29[_16630]._m6 > 0.0;
                                float _16818;
                                if ((_7010 == _328._m29[_16630]._m3) && _7016)
                                {
                                    _16818 = mix(1.0, _7079, fast::clamp(_6990 / _328._m29[_16630]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16818 = _7079;
                                }
                                float _6886 = _6990 * 10.0;
                                bool _6888 = _6886 < 1.0;
                                bool _6895;
                                if (_6888)
                                {
                                    _6895 = _7010 < _328._m29[_16630]._m3;
                                }
                                else
                                {
                                    _6895 = _6888;
                                }
                                float _16828;
                                if (_6895)
                                {
                                    float4 _7104 = _328._m29[_16630]._m7[_7010] * float4(_3449._m0 + (_4471 * _328._m29[_16630]._m2[_7010 / 4][spvSMod(_7010, 4)]), 1.0);
                                    float _7107 = _7104.x * 0.5;
                                    float _7108 = _7107 + 0.5;
                                    float _7111 = _7104.y * 0.5;
                                    float _7112 = 0.5 - _7111;
                                    float _7114 = _7104.z;
                                    float3 _7115 = float3(_7108, _7112, _7114);
                                    float _7132 = fast::min(fast::min(_7108, _7112), fast::min(0.5 - _7107, _7111 + 0.5)) - _6989;
                                    float _16829;
                                    if (_7132 >= 0.0)
                                    {
                                        float _7180 = float(_328._m29[_16630]._m4 + _7010);
                                        int _16823;
                                        float _16824;
                                        _16824 = 0.0;
                                        _16823 = -1;
                                        float _16835;
                                        for (; _16823 <= 1; _16824 = _16835, _16823++)
                                        {
                                            _16835 = _16824;
                                            for (int _16833 = -1; _16833 <= 1; )
                                            {
                                                float4 _7207 = float4(_7115.xy + (float2(float(_16823), float(_16833)) * _6861), _7180, _7114);
                                                _16835 += _1854.sample_compare(_1854Smplr, _7207.xy, uint(rint(_7207.z)), _7114);
                                                _16833++;
                                                continue;
                                            }
                                        }
                                        float _7221 = _16824 * 0.111111111938953399658203125;
                                        float _16825;
                                        if (((_16815 + 2) == _328._m29[_16630]._m3) && _7016)
                                        {
                                            _16825 = mix(1.0, _7221, fast::clamp(_7132 / _328._m29[_16630]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16825 = _7221;
                                        }
                                        _16829 = mix(_16825, _16818, _6886);
                                    }
                                    else
                                    {
                                        float _16830;
                                        if (_7016)
                                        {
                                            _16830 = mix(1.0, _16818, _6886);
                                        }
                                        else
                                        {
                                            _16830 = _16818;
                                        }
                                        _16829 = _16830;
                                    }
                                    _16828 = _16829;
                                }
                                else
                                {
                                    _16828 = _16818;
                                }
                                _16840 = _16828;
                                _16831 = true;
                                break;
                            }
                            else
                            {
                                _16840 = _16844;
                                _16831 = false;
                                break;
                            }
                        }
                        if (_16831)
                        {
                            _16839 = _16840;
                            break;
                        }
                        _16839 = 1.0;
                        break;
                    } while(false);
                    float _6736 = _16858 * _16839;
                    if (_6736 <= 0.0)
                    {
                        _17614 = _16839;
                        _17469 = _16632;
                        _17468 = _16631;
                        continue;
                    }
                    float3 _7241 = (_328._m29[_16630]._m1.xyz * _328._m29[_16630]._m1.w) * _328._m13;
                    float3 _7254 = powr(fast::max(mix(float3(dot(_7241, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7241, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17614 = _16839;
                    _17469 = _16632 + ((_7254 * _16812) * _6736);
                    _17468 = _16631 + (((_7254 * _6736) * _15029.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6690 + _3454), _16562)), _16561.w));
                }
                _16639 = _16631;
                _16634 = _16632;
                _16633 = _4525;
            }
            else
            {
                _16639 = float3(0.0);
                _16634 = float3(0.0);
                _16633 = float3(0.0);
            }
            float3 _16648;
            float3 _16649;
            float3 _16650;
            if (_4074 > 0.0)
            {
                float3 _4112 = float3(_4074);
                bool _7306;
                if (_3469)
                {
                    _7306 = (_1002._m7 & 120) == 0;
                }
                else
                {
                    _7306 = _3469;
                }
                float3 _7309 = fast::normalize(_3449._m1);
                float3 _16636;
                _16636 = float3(0.0);
                float3 _17470;
                for (int _16635 = 0; _16635 < _328._m27; _16636 = _17470, _16635++)
                {
                    float _7322 = dot(_328._m29[_16635]._m0.xyz, _7309);
                    float _16790;
                    if (_7306)
                    {
                        _16790 = fast::max(0.0, _7322);
                    }
                    else
                    {
                        _16790 = abs(_7322);
                    }
                    if (_16790 <= 0.0)
                    {
                        _17470 = _16636;
                        continue;
                    }
                    float _16792;
                    if (_328._m29[_16635]._m5 > 0.0)
                    {
                        _16792 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16635]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16792 = 1.0;
                    }
                    float _16805;
                    if (_16792 > 0.0)
                    {
                        float _16795;
                        do
                        {
                            int _7438 = _328._m29[_16635]._m3 - 1;
                            if (_7438 < 0)
                            {
                                _16795 = 1.0;
                                break;
                            }
                            float4 _7519 = _328._m29[_16635]._m7[_7438] * float4(_3449._m0 + (_7309 * _328._m29[_16635]._m2[_7438 / 4][spvSMod(_7438, 4)]), 1.0);
                            float _7522 = _7519.x * 0.5;
                            float _7523 = _7522 + 0.5;
                            float _7526 = _7519.y * 0.5;
                            float _7527 = 0.5 - _7526;
                            float _7529 = _7519.z;
                            float _7547 = fast::min(fast::min(_7523, _7527), fast::min(0.5 - _7522, _7526 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7547, 0.0) || _7547 < 0.0))
                            {
                                _16795 = 1.0;
                                break;
                            }
                            float4 _7474 = float4(_7523, _7527, float(_328._m29[_16635]._m4 + _7438), _7529);
                            float _7476 = _1854.sample_compare(_1854Smplr, _7474.xy, uint(rint(_7474.z)), _7529);
                            float _16794;
                            if (_328._m29[_16635]._m6 > 0.0)
                            {
                                _16794 = mix(1.0, _7476, fast::clamp(_7547 / _328._m29[_16635]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16794 = _7476;
                            }
                            _16795 = _16794;
                            break;
                        } while(false);
                        _16805 = _16792 * _16795;
                    }
                    else
                    {
                        _16805 = _16792;
                    }
                    float3 _7569 = (_328._m29[_16635]._m1.xyz * _328._m29[_16635]._m1.w) * _328._m13;
                    _17470 = _16636 + ((powr(fast::max(mix(float3(dot(_7569, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7569, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16790) * _16805);
                }
                _16650 = mix(_16633, _3449._m9, _4112);
                _16649 = mix(_16634, _3449._m10 + _16636, _4112);
                _16648 = _16639 * (1.0 - _4074);
            }
            else
            {
                _16650 = _16633;
                _16649 = _16634;
                _16648 = _16639;
            }
            bool _7599;
            float _16698;
            do
            {
                _7599 = _328._m43.x <= 0.0;
                if (_7599)
                {
                    _16698 = 1.0;
                    break;
                }
                float4 _7609 = _328._m42 * float4(_3449._m0, 1.0);
                float _7611 = _7609.w;
                if (_7611 > 0.0)
                {
                    float2 _7628 = float2(((_7609.x / _7611) * 0.5) + 0.5, 0.5 - ((_7609.y / _7611) * 0.5));
                    bool _7631 = all(_7628 >= float2(0.0));
                    bool _7637;
                    if (_7631)
                    {
                        _7637 = all(_7628 <= float2(1.0));
                    }
                    else
                    {
                        _7637 = _7631;
                    }
                    if (_7637)
                    {
                        float4 _7641 = _1487.sample(_1487Smplr, _7628, level(0.0));
                        if (abs(_7641.y - _7611) < ((0.02999999932944774627685546875 * _7611) + 0.0500000007450580596923828125))
                        {
                            _16698 = _7641.x;
                            break;
                        }
                    }
                }
                float _16697;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16697 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16697 = gl_FragCoord.z;
                }
                float _7687 = (_328._m9.x * _328._m9.y) / ((_16697 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                float4 _7696 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                if (abs(_7696.y - _7687) < ((0.02999999932944774627685546875 * _7687) + 0.0500000007450580596923828125))
                {
                    _16698 = _7696.x;
                    break;
                }
                _16698 = 1.0;
                break;
            } while(false);
            float4 _3604 = out.m_3443;
            float3 _7733 = powr(fast::max((powr(fast::max(_3604.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16650 * (1.0 - (in.m_3382 * _328._m16))) * _16698) + _16649)) + _16648, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3443.x = _7733.x;
            out.m_3443.y = _7733.y;
            out.m_3443.z = _7733.z;
            float4 _3617 = out.m_3443;
            float _7741 = _328._m6.w * _328._m34;
            float3 _7815 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7816 = -_7815;
            float _7768 = _7816.z;
            float _7772 = fast::min(_7768, _3449._m0.z);
            float _7776 = fast::max(_7768, _3449._m0.z);
            float _7779 = _7776 - _7772;
            float _16779;
            if (_7779 > 1.0)
            {
                _16779 = ((fast::min(_7776, _328._m35) - fast::min(_7772, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7772, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7776, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7779;
            }
            else
            {
                _16779 = exp((-fast::max((0.5 * (_7772 + _7776)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3630 = mix(_3617.xyz, _328._m6.xyz, float3(_7741 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3459 * mix(_16779, 1.0, _328._m36))));
            out.m_3443.x = _3630.x;
            out.m_3443.y = _3630.y;
            out.m_3443.z = _3630.z;
            if (_328._m43.z > 0.0)
            {
                float _16781;
                do
                {
                    if (_7599)
                    {
                        _16781 = 1.0;
                        break;
                    }
                    float4 _7911 = _328._m42 * float4(_3449._m0, 1.0);
                    float _7913 = _7911.w;
                    if (_7913 > 0.0)
                    {
                        float2 _7930 = float2(((_7911.x / _7913) * 0.5) + 0.5, 0.5 - ((_7911.y / _7913) * 0.5));
                        bool _7933 = all(_7930 >= float2(0.0));
                        bool _7939;
                        if (_7933)
                        {
                            _7939 = all(_7930 <= float2(1.0));
                        }
                        else
                        {
                            _7939 = _7933;
                        }
                        if (_7939)
                        {
                            float4 _7943 = _1487.sample(_1487Smplr, _7930, level(0.0));
                            if (abs(_7943.y - _7913) < ((0.02999999932944774627685546875 * _7913) + 0.0500000007450580596923828125))
                            {
                                _16781 = _7943.x;
                                break;
                            }
                        }
                    }
                    float _16780;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16780 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16780 = gl_FragCoord.z;
                    }
                    float _7989 = (_328._m9.x * _328._m9.y) / ((_16780 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _7998 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_7998.y - _7989) < ((0.02999999932944774627685546875 * _7989) + 0.0500000007450580596923828125))
                    {
                        _16781 = _7998.x;
                        break;
                    }
                    _16781 = 1.0;
                    break;
                } while(false);
                out.m_3443.x = _16781;
                out.m_3443.y = _16781;
                out.m_3443.z = _16781;
            }
            float _16786;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16786 = 0.0;
                    break;
                }
                float _16782;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16782 = 0.0;
                        break;
                    }
                    _16782 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7816, _3449._m0));
                    break;
                } while(false);
                float _16785;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16785 = 0.0;
                        break;
                    }
                    float _16784;
                    _16784 = 0.0;
                    for (int _16783 = 0; _16783 < 16; )
                    {
                        float2 _8113 = mix(_7816.xy, _3449._m0.xy, float2((float(_16783) + 0.5) * 0.0625));
                        float2 _8124 = fast::min(_8113 - _328._m8.xy, _328._m8.zw - _8113);
                        _16784 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_8124.x, _8124.y)));
                        _16783++;
                        continue;
                    }
                    _16785 = 1.0 - exp(-(((_16784 * 0.375) * distance(_7816.xy, _3449._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16786 = _328._m6.w * fast::max(_16782, _16785);
                break;
            } while(false);
            if (_16786 > 0.0)
            {
                float4 _3662 = out.m_3443;
                float3 _8164 = fast::normalize(_3449._m0 + _7815);
                float4 _8198 = _901.sample(_901Smplr, float3(-_8164.x, _8164.yz));
                float _8221 = fast::max(dot(_8164, _328._m31.xyz), 0.0);
                float _8225 = 1.0 - abs(_8164.z);
                float _16788;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16788 = 0.0;
                        break;
                    }
                    float3 _8280 = fast::normalize(_8164);
                    float _8282 = _8280.z;
                    float _16787;
                    if (_8282 > 0.0)
                    {
                        _16787 = fast::clamp((fast::max(_328._m35 - _7768, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7768, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8282 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16787 = 1.0;
                    }
                    _16788 = (_7741 * (1.0 - smoothstep(0.0, _328._m7.z, _8282))) * mix(_16787, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3670 = mix(_3662.xyz, mix((_8198.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8221 * _8221) * _8221) * _8221) * _8225) * _8225) + (0.5 * powr(_8221, 64.0)))), _328._m6.xyz, float3(fast::max(_16788, _328._m6.w * _328._m30.w))), float3(_16786));
                out.m_3443.x = _3670.x;
                out.m_3443.y = _3670.y;
                out.m_3443.z = _3670.z;
            }
        }
        else
        {
            float4 _15612;
            if ((_1002._m14 & 33554432) == 33554432)
            {
                float3 _8412 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8413 = -_8412;
                float3 _8368 = fast::normalize(_3449._m0 + _8412);
                float3 _8373 = faceforward(fast::normalize(_3449._m1), _8368, _3449._m1);
                float _8378 = fast::clamp(1.0 + dot(_8373, _8368), 0.0, 1.0);
                float3 _8381 = reflect(_8368, _8373);
                float4 _8429 = _901.sample(_901Smplr, float3(-_8381.x, _8381.yz));
                float _8452 = fast::max(dot(_8381, _328._m31.xyz), 0.0);
                float _8456 = 1.0 - abs(_8381.z);
                float _15611;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15611 = 0.0;
                        break;
                    }
                    float3 _8511 = fast::normalize(_8381);
                    float _8513 = _8511.z;
                    float _15610;
                    if (_8513 > 0.0)
                    {
                        float _8517 = _8413.z;
                        _15610 = fast::clamp((fast::max(_328._m35 - _8517, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8517, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8513 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15610 = 1.0;
                    }
                    _15611 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8513))) * mix(_15610, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8440 = mix((_8429.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8452 * _8452) * _8452) * _8452) * _8456) * _8456) + (0.5 * powr(_8452, 64.0)))), _328._m6.xyz, float3(fast::max(_15611, _328._m6.w * _328._m30.w)));
                _15612 = float4(_8440, mix(0.07999999821186065673828125, 1.0, (((_8378 * _8378) * _8378) * _8378) * _8378)) * _3449._m8;
            }
            else
            {
                float4 _15609;
                do
                {
                    if ((_1002._m14 & 2048) == 2048)
                    {
                        _15609 = mix(_1117.sample(_1117Smplr, _3449._m6), _1121.sample(_1121Smplr, _3449._m6), float4(_1002._m21));
                        break;
                    }
                    _15609 = _1117.sample(_1117Smplr, _3449._m6);
                    break;
                } while(false);
                _15612 = _15609 * _3449._m8;
            }
            float4 _15615;
            if (_328._m26 == 2)
            {
                float3 _15613;
                do
                {
                    int3 _8675 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8702 = (((((_8675.z * int(_328._m5._m3.y)) + _8675.y) * int(_328._m5._m3.x)) + _8675.x) * 2) + 1;
                    if (_1330._m0[_8702] < 3)
                    {
                        _15613 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_8702] < 6)
                        {
                            _15613 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_8702] < 9)
                            {
                                _15613 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15613 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8624 = _15613 * (0.5 + dot(_15612.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15304 = _15612;
                _15304.x = _8624.x;
                _15304.y = _8624.y;
                _15304.z = _8624.z;
                _15615 = _15304;
            }
            else
            {
                _15615 = _15612;
            }
            out.m_3443 = _15615;
            if ((_1002._m14 & 65536) == 65536)
            {
                float _8747 = fast::clamp((_3459 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15815;
                float3 _15816;
                float3 _15821;
                if (_8747 < 1.0)
                {
                    float4 _15743;
                    float3 _15744;
                    if ((_1002._m14 & 131072) == 131072)
                    {
                        _15744 = fast::normalize(_3449._m3);
                        _15743 = float4(_15615.xyz, powr(1.0 + _1002._m11, 4.0));
                    }
                    else
                    {
                        float3 _8879 = float3(_3449._m6, 1.0);
                        float3 _8890 = float3(_1002._m9, _1002._m9, 1.0);
                        float3 _8914 = float3(_3449._m6, 2.0);
                        float4 _8915 = _978.sample(_978Smplr, _8914.xy, uint(rint(_8914.z)));
                        float2 _8947;
                        _8947.x = _978.calculate_clamped_lod(_978Smplr, _3449._m6);
                        _8947.y = _978.calculate_unclamped_lod(_978Smplr, _3449._m6);
                        float _8969 = powr(1.0 + (_1002._m11 * _8915.w), 4.0);
                        _15744 = fast::normalize(float3x3(_3449._m4, _3449._m5, _3449._m3) * (((_978.sample(_978Smplr, _8879.xy, uint(rint(_8879.z))).xyz * 2.0) - float3(1.0)) * _8890));
                        _15743 = float4(_8915.xyz * _1002._m10, _8969 * fast::min(1.0 / (1.0 + (_8969 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8879.xy, uint(rint(_8879.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8890), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8969 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8879.xy, uint(rint(_8879.z)), level(fast::max(1.0, _8947.x))).xyz * 2.0) - float3(1.0)) * _8890), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9021 = powr(fast::max(_15743.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15319;
                    _15319.x = _9021.x;
                    _15319.y = _9021.y;
                    _15319.z = _9021.z;
                    float _9029 = fract(sin(dot(_3449._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8759 = sin(_9029);
                    float _8761 = cos(_9029);
                    float3 _9144 = fast::normalize(_3449._m1);
                    float _9165 = 0.5 * _9144.z;
                    float4 _9203 = _1419.sample(_1419Smplr, _3449._m7);
                    float4 _9210 = _1419.sample(_1419Smplr, _3449._m7);
                    float _9175 = fast::max(0.25, _9203.y) * (1.0 - (_9210.x * _328._m16));
                    float3 _15746;
                    _15746 = float3(0.0);
                    for (int _15745 = 0; _15745 < _328._m27; )
                    {
                        float3 _9263 = (_328._m29[_15745]._m1.xyz * _328._m29[_15745]._m1.w) * _328._m13;
                        _15746 += (powr(fast::max(mix(float3(dot(_9263, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9263, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15745]._m0.z, 0.0));
                        _15745++;
                        continue;
                    }
                    float3 _9198 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _9144, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9175, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9165)) + (((_15746 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9175), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9165));
                    float3 _15758;
                    float3 _15761;
                    if (_328._m23 == 0)
                    {
                        int3 _9304 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9325 = ((((_9304.z * int(_328._m5._m3.y)) + _9304.y) * int(_328._m5._m3.x)) + _9304.x) * 2;
                        int _9331 = _9325 + 1;
                        float3 _15759;
                        float3 _15762;
                        _15762 = float3(0.0);
                        _15759 = float3(0.0);
                        float3 _16462;
                        float3 _16463;
                        for (int _15747 = 0; _15747 < _1330._m0[_9331]; _15762 = _16463, _15759 = _16462, _15747++)
                        {
                            int _9074 = _1330._m0[_9325] + _15747;
                            do
                            {
                                float3 _9368 = _2935._m1[_1347._m0[_9074]]._m0.xyz - _3449._m0;
                                float _9377 = fast::clamp(1.0 - (length(_9368) / _2935._m1[_1347._m0[_9074]]._m0.w), 0.0, 1.0);
                                if (_9377 <= 0.0)
                                {
                                    _16463 = _15762;
                                    _16462 = _15759;
                                    break;
                                }
                                float3 _9391 = fast::normalize(_328._m2 * float4(_9368, 0.0)).xyz;
                                float _9406 = dot(_9391, _15744);
                                float _16310;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _16310 = abs(_9406);
                                }
                                else
                                {
                                    _16310 = fast::max(0.0, _9406);
                                }
                                if ((_9377 * _16310) <= 0.0)
                                {
                                    _16463 = _15762;
                                    _16462 = _15759;
                                    break;
                                }
                                float3 _9478 = (_2935._m1[_1347._m0[_9074]]._m1.xyz * _2935._m1[_1347._m0[_9074]]._m1.w) * _328._m13;
                                float3 _9491 = powr(fast::max(mix(float3(dot(_9478, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9478, float3(_328._m14)) * _9377, float3(0.0)), float3(2.2000000476837158203125));
                                float _16368;
                                do
                                {
                                    if (_2935._m1[_1347._m0[_9074]]._m2.x < 0.0)
                                    {
                                        _16368 = 1.0;
                                        break;
                                    }
                                    float2 _9554 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _9561 = _2935._m1[_1347._m0[_9074]]._m2 / _9554;
                                    float3 _9571 = _3449._m0 - _2935._m1[_1347._m0[_9074]]._m0.xyz;
                                    float _9583 = ((_2935._m1[_1347._m0[_9074]]._m0.w * 3.0) * (length(_9571) / _2935._m1[_1347._m0[_9074]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9605 = (_3449._m0 + ((_3449._m1 * _9583) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_9571)), 0.0)))) - _2935._m1[_1347._m0[_9074]]._m0.xyz;
                                    float _9611 = length(_9605) / _2935._m1[_1347._m0[_9074]]._m0.w;
                                    float3 _9742 = abs(_9605);
                                    float _9744 = _9742.x;
                                    float _9746 = _9742.y;
                                    bool _9747 = _9744 >= _9746;
                                    bool _9755;
                                    if (_9747)
                                    {
                                        _9755 = _9744 >= _9742.z;
                                    }
                                    else
                                    {
                                        _9755 = _9747;
                                    }
                                    int _16313;
                                    if (_9755)
                                    {
                                        _16313 = (_9605.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9781 = _9746 >= _9744;
                                        bool _9789;
                                        if (_9781)
                                        {
                                            _9789 = _9746 >= _9742.z;
                                        }
                                        else
                                        {
                                            _9789 = _9781;
                                        }
                                        int _16315;
                                        if (_9789)
                                        {
                                            _16315 = (_9605.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16315 = (_9605.z > 0.0) ? 4 : 5;
                                        }
                                        _16313 = _16315;
                                    }
                                    float3 _16318;
                                    float3 _16323;
                                    if (_16313 == 0)
                                    {
                                        _16323 = float3(0.0, -1.0, 0.0);
                                        _16318 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16319;
                                        float3 _16324;
                                        if (_16313 == 1)
                                        {
                                            _16324 = float3(0.0, -1.0, 0.0);
                                            _16319 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16320;
                                            float3 _16325;
                                            if (_16313 == 2)
                                            {
                                                _16325 = float3(0.0, 0.0, 1.0);
                                                _16320 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9853 = _16313 == 3;
                                                float3 _16321;
                                                if (_9853)
                                                {
                                                    _16321 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16321 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16313 == 4));
                                                }
                                                _16325 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9853));
                                                _16320 = _16321;
                                            }
                                            _16324 = _16325;
                                            _16319 = _16320;
                                        }
                                        _16323 = _16324;
                                        _16318 = _16319;
                                    }
                                    float2 _9623 = float2(0.5) / _9554;
                                    float2 _9626 = _9561 + _9623;
                                    float2 _9632 = (_9561 + float2(0.03125)) - _9623;
                                    float _9639 = _9377 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                    int _16328;
                                    if (_9639 > 0.300000011920928955078125)
                                    {
                                        _16328 = 1;
                                    }
                                    else
                                    {
                                        _16328 = (_9639 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9652 = max(1, (_328._m18 / _16328));
                                    float _16330;
                                    _16330 = 0.0;
                                    float _9726;
                                    for (int _16329 = 0; _16329 < _9652; _16330 = _9726, _16329++)
                                    {
                                        float3 _9698 = _9605 + (((_16318 * ((_8761 * _2551[_16329].x) - (_8759 * _2551[_16329].y))) - (_16323 * ((_8759 * _2551[_16329].x) + (_8761 * _2551[_16329].y)))) * _9583);
                                        float3 _9870 = abs(_9698);
                                        float _9872 = _9870.x;
                                        float _9874 = _9870.y;
                                        bool _9875 = _9872 >= _9874;
                                        bool _9883;
                                        if (_9875)
                                        {
                                            _9883 = _9872 >= _9870.z;
                                        }
                                        else
                                        {
                                            _9883 = _9875;
                                        }
                                        float _16331;
                                        float _16336;
                                        float _16341;
                                        int _16346;
                                        if (_9883)
                                        {
                                            bool _9889 = _9698.x > 0.0;
                                            float _16332;
                                            if (_9889)
                                            {
                                                _16332 = -_9698.z;
                                            }
                                            else
                                            {
                                                _16332 = _9698.z;
                                            }
                                            _16346 = _9889 ? 0 : 1;
                                            _16341 = _9872;
                                            _16336 = -_9698.y;
                                            _16331 = _16332;
                                        }
                                        else
                                        {
                                            bool _9909 = _9874 >= _9872;
                                            bool _9917;
                                            if (_9909)
                                            {
                                                _9917 = _9874 >= _9870.z;
                                            }
                                            else
                                            {
                                                _9917 = _9909;
                                            }
                                            float _16333;
                                            float _16338;
                                            float _16343;
                                            int _16348;
                                            if (_9917)
                                            {
                                                bool _9923 = _9698.y > 0.0;
                                                float _16339;
                                                if (_9923)
                                                {
                                                    _16339 = _9698.z;
                                                }
                                                else
                                                {
                                                    _16339 = -_9698.z;
                                                }
                                                _16348 = _9923 ? 2 : 3;
                                                _16343 = _9874;
                                                _16338 = _16339;
                                                _16333 = _9698.x;
                                            }
                                            else
                                            {
                                                bool _9941 = _9698.z > 0.0;
                                                float _16335;
                                                if (_9941)
                                                {
                                                    _16335 = _9698.x;
                                                }
                                                else
                                                {
                                                    _16335 = -_9698.x;
                                                }
                                                _16348 = _9941 ? 4 : 5;
                                                _16343 = _9870.z;
                                                _16338 = -_9698.y;
                                                _16333 = _16335;
                                            }
                                            _16346 = _16348;
                                            _16341 = _16343;
                                            _16336 = _16338;
                                            _16331 = _16333;
                                        }
                                        float2 _9966 = (float2(_16331, _16336) / float2(2.0 * _16341)) + float2(0.5);
                                        _9966.y = 1.0 - _9966.y;
                                        float3 _9722 = float3(fast::clamp(_9561 + (_9966 * float2(0.03125)), _9626, _9632), _9611);
                                        float _16351;
                                        do
                                        {
                                            if (_16346 == 0)
                                            {
                                                _16351 = _2284.sample_compare(_2284Smplr, _9722.xy, _9611);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16346 == 1)
                                                {
                                                    _16351 = _2295.sample_compare(_2295Smplr, _9722.xy, _9611);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16346 == 2)
                                                    {
                                                        _16351 = _2306.sample_compare(_2306Smplr, _9722.xy, _9611);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16346 == 3)
                                                        {
                                                            _16351 = _2317.sample_compare(_2317Smplr, _9722.xy, _9611);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16346 == 4)
                                                            {
                                                                _16351 = _2328.sample_compare(_2328Smplr, _9722.xy, _9611);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16351 = _2335.sample_compare(_2335Smplr, _9722.xy, _9611);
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
                                        _9726 = _16330 + _16351;
                                    }
                                    _16368 = _16330 / float(_9652);
                                    break;
                                } while(false);
                                if (_16368 <= 0.0)
                                {
                                    _16463 = _15762;
                                    _16462 = _15759;
                                    break;
                                }
                                _16463 = _15762 + ((_9491 * _16310) * _16368);
                                _16462 = _15759 + (((_9491 * _16368) * _15319.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9391 + _3454), _15744)), _15743.w));
                                break;
                            } while(false);
                        }
                        _15761 = _15762;
                        _15758 = _15759;
                    }
                    else
                    {
                        _15761 = float3(0.0);
                        _15758 = float3(0.0);
                    }
                    float3 _15757;
                    float3 _15760;
                    _15760 = _15761;
                    _15757 = _15758;
                    spvUnsafeArray<uint4, 4> _9042;
                    float3 _17290;
                    float3 _17291;
                    for (int _15748 = 0; _15748 < _2965._m0; _15760 = _17291, _15757 = _17290, _15748++)
                    {
                        _9042[0] = _2972._m0[0u];
                        _9042[1] = _2972._m0[1u];
                        _9042[2] = _2972._m0[2u];
                        _9042[3] = _2972._m0[3u];
                        if ((_9042[_15748 >> 7][(_15748 >> 5) & 3] & (1u << uint(_15748 & 31))) != 0u)
                        {
                            float3 _16282;
                            float3 _16283;
                            do
                            {
                                float3 _10092 = _2965._m1[_15748]._m0.xyz - _3449._m0;
                                float _10101 = fast::clamp(1.0 - (length(_10092) / _2965._m1[_15748]._m0.w), 0.0, 1.0);
                                if (_10101 <= 0.0)
                                {
                                    _16283 = _15760;
                                    _16282 = _15757;
                                    break;
                                }
                                float3 _10115 = fast::normalize(_328._m2 * float4(_10092, 0.0)).xyz;
                                float _10130 = dot(_10115, _15744);
                                float _16130;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _16130 = abs(_10130);
                                }
                                else
                                {
                                    _16130 = fast::max(0.0, _10130);
                                }
                                if ((_10101 * _16130) <= 0.0)
                                {
                                    _16283 = _15760;
                                    _16282 = _15757;
                                    break;
                                }
                                float3 _10202 = (_2965._m1[_15748]._m1.xyz * _2965._m1[_15748]._m1.w) * _328._m13;
                                float3 _10215 = powr(fast::max(mix(float3(dot(_10202, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10202, float3(_328._m14)) * _10101, float3(0.0)), float3(2.2000000476837158203125));
                                float _16188;
                                do
                                {
                                    if (_2965._m1[_15748]._m2.x < 0.0)
                                    {
                                        _16188 = 1.0;
                                        break;
                                    }
                                    float2 _10278 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _10285 = _2965._m1[_15748]._m2 / _10278;
                                    float3 _10295 = _3449._m0 - _2965._m1[_15748]._m0.xyz;
                                    float _10307 = ((_2965._m1[_15748]._m0.w * 3.0) * (length(_10295) / _2965._m1[_15748]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10329 = (_3449._m0 + ((_3449._m1 * _10307) * (1.0 - fast::max(dot(_3449._m1, fast::normalize(-_10295)), 0.0)))) - _2965._m1[_15748]._m0.xyz;
                                    float _10335 = length(_10329) / _2965._m1[_15748]._m0.w;
                                    float3 _10466 = abs(_10329);
                                    float _10468 = _10466.x;
                                    float _10470 = _10466.y;
                                    bool _10471 = _10468 >= _10470;
                                    bool _10479;
                                    if (_10471)
                                    {
                                        _10479 = _10468 >= _10466.z;
                                    }
                                    else
                                    {
                                        _10479 = _10471;
                                    }
                                    int _16133;
                                    if (_10479)
                                    {
                                        _16133 = (_10329.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10505 = _10470 >= _10468;
                                        bool _10513;
                                        if (_10505)
                                        {
                                            _10513 = _10470 >= _10466.z;
                                        }
                                        else
                                        {
                                            _10513 = _10505;
                                        }
                                        int _16135;
                                        if (_10513)
                                        {
                                            _16135 = (_10329.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16135 = (_10329.z > 0.0) ? 4 : 5;
                                        }
                                        _16133 = _16135;
                                    }
                                    float3 _16138;
                                    float3 _16143;
                                    if (_16133 == 0)
                                    {
                                        _16143 = float3(0.0, -1.0, 0.0);
                                        _16138 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16139;
                                        float3 _16144;
                                        if (_16133 == 1)
                                        {
                                            _16144 = float3(0.0, -1.0, 0.0);
                                            _16139 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16140;
                                            float3 _16145;
                                            if (_16133 == 2)
                                            {
                                                _16145 = float3(0.0, 0.0, 1.0);
                                                _16140 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10577 = _16133 == 3;
                                                float3 _16141;
                                                if (_10577)
                                                {
                                                    _16141 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16141 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16133 == 4));
                                                }
                                                _16145 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10577));
                                                _16140 = _16141;
                                            }
                                            _16144 = _16145;
                                            _16139 = _16140;
                                        }
                                        _16143 = _16144;
                                        _16138 = _16139;
                                    }
                                    float2 _10347 = float2(0.5) / _10278;
                                    float2 _10350 = _10285 + _10347;
                                    float2 _10356 = (_10285 + float2(0.03125)) - _10347;
                                    float _10363 = _10101 * fast::clamp(1.0 - (_3459 * 0.00048828125), 0.0, 1.0);
                                    int _16148;
                                    if (_10363 > 0.300000011920928955078125)
                                    {
                                        _16148 = 1;
                                    }
                                    else
                                    {
                                        _16148 = (_10363 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10376 = max(1, (_328._m18 / _16148));
                                    float _16150;
                                    _16150 = 0.0;
                                    float _10450;
                                    for (int _16149 = 0; _16149 < _10376; _16150 = _10450, _16149++)
                                    {
                                        float3 _10422 = _10329 + (((_16138 * ((_8761 * _2551[_16149].x) - (_8759 * _2551[_16149].y))) - (_16143 * ((_8759 * _2551[_16149].x) + (_8761 * _2551[_16149].y)))) * _10307);
                                        float3 _10594 = abs(_10422);
                                        float _10596 = _10594.x;
                                        float _10598 = _10594.y;
                                        bool _10599 = _10596 >= _10598;
                                        bool _10607;
                                        if (_10599)
                                        {
                                            _10607 = _10596 >= _10594.z;
                                        }
                                        else
                                        {
                                            _10607 = _10599;
                                        }
                                        float _16151;
                                        float _16156;
                                        float _16161;
                                        int _16166;
                                        if (_10607)
                                        {
                                            bool _10613 = _10422.x > 0.0;
                                            float _16152;
                                            if (_10613)
                                            {
                                                _16152 = -_10422.z;
                                            }
                                            else
                                            {
                                                _16152 = _10422.z;
                                            }
                                            _16166 = _10613 ? 0 : 1;
                                            _16161 = _10596;
                                            _16156 = -_10422.y;
                                            _16151 = _16152;
                                        }
                                        else
                                        {
                                            bool _10633 = _10598 >= _10596;
                                            bool _10641;
                                            if (_10633)
                                            {
                                                _10641 = _10598 >= _10594.z;
                                            }
                                            else
                                            {
                                                _10641 = _10633;
                                            }
                                            float _16153;
                                            float _16158;
                                            float _16163;
                                            int _16168;
                                            if (_10641)
                                            {
                                                bool _10647 = _10422.y > 0.0;
                                                float _16159;
                                                if (_10647)
                                                {
                                                    _16159 = _10422.z;
                                                }
                                                else
                                                {
                                                    _16159 = -_10422.z;
                                                }
                                                _16168 = _10647 ? 2 : 3;
                                                _16163 = _10598;
                                                _16158 = _16159;
                                                _16153 = _10422.x;
                                            }
                                            else
                                            {
                                                bool _10665 = _10422.z > 0.0;
                                                float _16155;
                                                if (_10665)
                                                {
                                                    _16155 = _10422.x;
                                                }
                                                else
                                                {
                                                    _16155 = -_10422.x;
                                                }
                                                _16168 = _10665 ? 4 : 5;
                                                _16163 = _10594.z;
                                                _16158 = -_10422.y;
                                                _16153 = _16155;
                                            }
                                            _16166 = _16168;
                                            _16161 = _16163;
                                            _16156 = _16158;
                                            _16151 = _16153;
                                        }
                                        float2 _10690 = (float2(_16151, _16156) / float2(2.0 * _16161)) + float2(0.5);
                                        _10690.y = 1.0 - _10690.y;
                                        float3 _10446 = float3(fast::clamp(_10285 + (_10690 * float2(0.03125)), _10350, _10356), _10335);
                                        float _16171;
                                        do
                                        {
                                            if (_16166 == 0)
                                            {
                                                _16171 = _2284.sample_compare(_2284Smplr, _10446.xy, _10335);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16166 == 1)
                                                {
                                                    _16171 = _2295.sample_compare(_2295Smplr, _10446.xy, _10335);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16166 == 2)
                                                    {
                                                        _16171 = _2306.sample_compare(_2306Smplr, _10446.xy, _10335);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16166 == 3)
                                                        {
                                                            _16171 = _2317.sample_compare(_2317Smplr, _10446.xy, _10335);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16166 == 4)
                                                            {
                                                                _16171 = _2328.sample_compare(_2328Smplr, _10446.xy, _10335);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16171 = _2335.sample_compare(_2335Smplr, _10446.xy, _10335);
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
                                        _10450 = _16150 + _16171;
                                    }
                                    _16188 = _16150 / float(_10376);
                                    break;
                                } while(false);
                                if (_16188 <= 0.0)
                                {
                                    _16283 = _15760;
                                    _16282 = _15757;
                                    break;
                                }
                                _16283 = _15760 + ((_10215 * _16130) * _16188);
                                _16282 = _15757 + (((_10215 * _16188) * _15319.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10115 + _3454), _15744)), _15743.w));
                                break;
                            } while(false);
                            _17291 = _16283;
                            _17290 = _16282;
                        }
                        else
                        {
                            _17291 = _15760;
                            _17290 = _15757;
                        }
                    }
                    float3 _15811;
                    do
                    {
                        float4 _10866 = _1404.sample(_1404Smplr, _3449._m7);
                        float3 _10874 = ((_10866.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10792 = length(_10874);
                        if (_10792 == 0.0)
                        {
                            _15811 = _15760;
                            break;
                        }
                        float _10818 = _10792 * ((dot(_3449._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10874)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10818 == 0.0)
                        {
                            _15811 = _15760;
                            break;
                        }
                        float3 _10834 = (_3449._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10889 = floor(_10834);
                        float3 _10892 = _10834 - _10889;
                        float3 _10900 = (_10892 * _10892) * (float3(3.0) - (_10892 * 2.0));
                        float3 _10974 = fract(_10889 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10983 = _10974 + float3(dot(_10974, _10974.yxz + float3(19.1900005340576171875)));
                        float _10985 = _10983.x;
                        float _10987 = _10983.y;
                        float _10990 = _10983.z;
                        float3 _11017 = fract((_10889 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11026 = _11017 + float3(dot(_11017, _11017.yxz + float3(19.1900005340576171875)));
                        float _11028 = _11026.x;
                        float _11030 = _11026.y;
                        float _11033 = _11026.z;
                        float _10914 = _10900.x;
                        float3 _11060 = fract((_10889 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11069 = _11060 + float3(dot(_11060, _11060.yxz + float3(19.1900005340576171875)));
                        float _11071 = _11069.x;
                        float _11073 = _11069.y;
                        float _11076 = _11069.z;
                        float3 _11103 = fract((_10889 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11112 = _11103 + float3(dot(_11103, _11103.yxz + float3(19.1900005340576171875)));
                        float _11114 = _11112.x;
                        float _11116 = _11112.y;
                        float _11119 = _11112.z;
                        float _10932 = _10900.z;
                        float3 _11146 = fract((_10889 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11155 = _11146 + float3(dot(_11146, _11146.yxz + float3(19.1900005340576171875)));
                        float _11157 = _11155.x;
                        float _11159 = _11155.y;
                        float _11162 = _11155.z;
                        float3 _11189 = fract((_10889 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11198 = _11189 + float3(dot(_11189, _11189.yxz + float3(19.1900005340576171875)));
                        float _11200 = _11198.x;
                        float _11202 = _11198.y;
                        float _11205 = _11198.z;
                        float3 _11232 = fract((_10889 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11241 = _11232 + float3(dot(_11232, _11232.yxz + float3(19.1900005340576171875)));
                        float _11243 = _11241.x;
                        float _11245 = _11241.y;
                        float _11248 = _11241.z;
                        float3 _11275 = fract((_10889 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11284 = _11275 + float3(dot(_11275, _11275.yxz + float3(19.1900005340576171875)));
                        float _11286 = _11284.x;
                        float _11288 = _11284.y;
                        float _11291 = _11284.z;
                        float _10969 = mix(mix(mix(dot(_10892, float3(-1.0) + (fract(float3((_10985 + _10987) * _10990, (_10985 + _10990) * _10987, (_10987 + _10990) * _10985)) * 2.0)), dot(_10892 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11028 + _11030) * _11033, (_11028 + _11033) * _11030, (_11030 + _11033) * _11028)) * 2.0)), _10914), mix(dot(_10892 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11071 + _11073) * _11076, (_11071 + _11076) * _11073, (_11073 + _11076) * _11071)) * 2.0)), dot(_10892 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11114 + _11116) * _11119, (_11114 + _11119) * _11116, (_11116 + _11119) * _11114)) * 2.0)), _10914), _10932), mix(mix(dot(_10892 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11157 + _11159) * _11162, (_11157 + _11162) * _11159, (_11159 + _11162) * _11157)) * 2.0)), dot(_10892 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11200 + _11202) * _11205, (_11200 + _11205) * _11202, (_11202 + _11205) * _11200)) * 2.0)), _10914), mix(dot(_10892 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11243 + _11245) * _11248, (_11243 + _11248) * _11245, (_11245 + _11248) * _11243)) * 2.0)), dot(_10892 - float3(1.0), float3(-1.0) + (fract(float3((_11286 + _11288) * _11291, (_11286 + _11291) * _11288, (_11288 + _11291) * _11286)) * 2.0)), _10914), _10932), _10900.y);
                        _15811 = _15760 + fast::max(float3(0.0), ((_9198 + _15760) * _10818) * fast::clamp(powr(1.019999980926513671875 - abs(_10969), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11336 = (_1002._m7 & 112) != int(0u);
                    bool _11340 = (_1002._m7 & 8) != int(0u);
                    bool _11343 = _1002._m14 != 0;
                    float3 _15813;
                    float3 _15814;
                    _15814 = _15811;
                    _15813 = _15757;
                    float3 _17304;
                    float3 _17305;
                    float _17450;
                    float _16043;
                    for (int _15812 = 0; _15812 < _328._m27; _16043 = _17450, _15814 = _17305, _15813 = _17304, _15812++)
                    {
                        float3 _11363 = fast::normalize(_328._m2 * float4(_328._m29[_15812]._m0.xyz, 0.0)).xyz;
                        float _11367 = dot(_11363, _15744);
                        float _16011;
                        if ((_11336 || _11340) || _11343)
                        {
                            _16011 = abs(_11367);
                        }
                        else
                        {
                            _16011 = fast::max(0.0, _11367);
                        }
                        if (_16011 <= 0.0)
                        {
                            _17450 = _16043;
                            _17305 = _15814;
                            _17304 = _15813;
                            continue;
                        }
                        float _16059;
                        if (_328._m29[_15812]._m5 > 0.0)
                        {
                            float _11482 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15812]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11482 <= 0.0)
                            {
                                _17450 = _16043;
                                _17305 = _15814;
                                _17304 = _15813;
                                continue;
                            }
                            _16059 = _11482;
                        }
                        else
                        {
                            _16059 = 1.0;
                        }
                        float _16038;
                        do
                        {
                            if (_328._m29[_15812]._m3 == 0)
                            {
                                _16038 = 1.0;
                                break;
                            }
                            float2 _11534 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                            bool _16030;
                            float _16039;
                            int _16014 = 0;
                            for (;;)
                            {
                                if (_16014 < _328._m29[_15812]._m3)
                                {
                                    int _11617 = _16014 / 4;
                                    int _11619 = spvSMod(_16014, 4);
                                    float4 _11635 = _328._m29[_15812]._m7[_16014] * float4(_3449._m0 + (_9144 * _328._m29[_15812]._m2[_11617][_11619]), 1.0);
                                    float _11638 = _11635.x * 0.5;
                                    float _11639 = _11638 + 0.5;
                                    float _11642 = _11635.y * 0.5;
                                    float _11643 = 0.5 - _11642;
                                    float _11645 = _11635.z;
                                    float3 _11646 = float3(_11639, _11643, _11645);
                                    float _11662 = _11534.x * 2.0;
                                    float _11663 = fast::min(fast::min(_11639, _11643), fast::min(0.5 - _11638, _11642 + 0.5)) - _11662;
                                    if ((isunordered(_11663, 0.0) || _11663 < 0.0))
                                    {
                                        _16014++;
                                        continue;
                                    }
                                    float _11711 = float(_328._m29[_15812]._m4 + _16014);
                                    int _16015;
                                    float _16016;
                                    _16016 = 0.0;
                                    _16015 = -1;
                                    float _16037;
                                    for (; _16015 <= 1; _16016 = _16037, _16015++)
                                    {
                                        _16037 = _16016;
                                        for (int _16035 = -1; _16035 <= 1; )
                                        {
                                            float4 _11738 = float4(_11646.xy + (float2(float(_16015), float(_16035)) * _11534), _11711, _11645);
                                            _16037 += _1854.sample_compare(_1854Smplr, _11738.xy, uint(rint(_11738.z)), _11645);
                                            _16035++;
                                            continue;
                                        }
                                    }
                                    float _11752 = _16016 * 0.111111111938953399658203125;
                                    int _11683 = _16014 + 1;
                                    bool _11689 = _328._m29[_15812]._m6 > 0.0;
                                    float _16017;
                                    if ((_11683 == _328._m29[_15812]._m3) && _11689)
                                    {
                                        _16017 = mix(1.0, _11752, fast::clamp(_11663 / _328._m29[_15812]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16017 = _11752;
                                    }
                                    float _11559 = _11663 * 10.0;
                                    bool _11561 = _11559 < 1.0;
                                    bool _11568;
                                    if (_11561)
                                    {
                                        _11568 = _11683 < _328._m29[_15812]._m3;
                                    }
                                    else
                                    {
                                        _11568 = _11561;
                                    }
                                    float _16027;
                                    if (_11568)
                                    {
                                        float4 _11777 = _328._m29[_15812]._m7[_11683] * float4(_3449._m0 + (_9144 * _328._m29[_15812]._m2[_11683 / 4][spvSMod(_11683, 4)]), 1.0);
                                        float _11780 = _11777.x * 0.5;
                                        float _11781 = _11780 + 0.5;
                                        float _11784 = _11777.y * 0.5;
                                        float _11785 = 0.5 - _11784;
                                        float _11787 = _11777.z;
                                        float3 _11788 = float3(_11781, _11785, _11787);
                                        float _11805 = fast::min(fast::min(_11781, _11785), fast::min(0.5 - _11780, _11784 + 0.5)) - _11662;
                                        float _16028;
                                        if (_11805 >= 0.0)
                                        {
                                            float _11853 = float(_328._m29[_15812]._m4 + _11683);
                                            int _16022;
                                            float _16023;
                                            _16023 = 0.0;
                                            _16022 = -1;
                                            float _16034;
                                            for (; _16022 <= 1; _16023 = _16034, _16022++)
                                            {
                                                _16034 = _16023;
                                                for (int _16032 = -1; _16032 <= 1; )
                                                {
                                                    float4 _11880 = float4(_11788.xy + (float2(float(_16022), float(_16032)) * _11534), _11853, _11787);
                                                    _16034 += _1854.sample_compare(_1854Smplr, _11880.xy, uint(rint(_11880.z)), _11787);
                                                    _16032++;
                                                    continue;
                                                }
                                            }
                                            float _11894 = _16023 * 0.111111111938953399658203125;
                                            float _16024;
                                            if (((_16014 + 2) == _328._m29[_15812]._m3) && _11689)
                                            {
                                                _16024 = mix(1.0, _11894, fast::clamp(_11805 / _328._m29[_15812]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16024 = _11894;
                                            }
                                            _16028 = mix(_16024, _16017, _11559);
                                        }
                                        else
                                        {
                                            float _16029;
                                            if (_11689)
                                            {
                                                _16029 = mix(1.0, _16017, _11559);
                                            }
                                            else
                                            {
                                                _16029 = _16017;
                                            }
                                            _16028 = _16029;
                                        }
                                        _16027 = _16028;
                                    }
                                    else
                                    {
                                        _16027 = _16017;
                                    }
                                    _16039 = _16027;
                                    _16030 = true;
                                    break;
                                }
                                else
                                {
                                    _16039 = _16043;
                                    _16030 = false;
                                    break;
                                }
                            }
                            if (_16030)
                            {
                                _16038 = _16039;
                                break;
                            }
                            _16038 = 1.0;
                            break;
                        } while(false);
                        float _11409 = _16059 * _16038;
                        if (_11409 <= 0.0)
                        {
                            _17450 = _16038;
                            _17305 = _15814;
                            _17304 = _15813;
                            continue;
                        }
                        float3 _11914 = (_328._m29[_15812]._m1.xyz * _328._m29[_15812]._m1.w) * _328._m13;
                        float3 _11927 = powr(fast::max(mix(float3(dot(_11914, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11914, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17450 = _16038;
                        _17305 = _15814 + ((_11927 * _16011) * _11409);
                        _17304 = _15813 + (((_11927 * _11409) * _15319.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11363 + _3454), _15744)), _15743.w));
                    }
                    _15821 = _15813;
                    _15816 = _15814;
                    _15815 = _9198;
                }
                else
                {
                    _15821 = float3(0.0);
                    _15816 = float3(0.0);
                    _15815 = float3(0.0);
                }
                float3 _15830;
                float3 _15831;
                float3 _15832;
                if (_8747 > 0.0)
                {
                    float3 _8785 = float3(_8747);
                    bool _11979;
                    if (_3469)
                    {
                        _11979 = (_1002._m7 & 120) == 0;
                    }
                    else
                    {
                        _11979 = _3469;
                    }
                    float3 _11982 = fast::normalize(_3449._m1);
                    float3 _15818;
                    _15818 = float3(0.0);
                    float3 _17306;
                    for (int _15817 = 0; _15817 < _328._m27; _15818 = _17306, _15817++)
                    {
                        float _11995 = dot(_328._m29[_15817]._m0.xyz, _11982);
                        float _15989;
                        if (_11979)
                        {
                            _15989 = fast::max(0.0, _11995);
                        }
                        else
                        {
                            _15989 = abs(_11995);
                        }
                        if (_15989 <= 0.0)
                        {
                            _17306 = _15818;
                            continue;
                        }
                        float _15991;
                        if (_328._m29[_15817]._m5 > 0.0)
                        {
                            _15991 = mix(1.0, _1739.sample(_1739Smplr, (((_3449._m0.xy + (_328._m41.xy * (_328._m41.z - _3449._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15817]._m5 * fast::clamp(1.0 - ((_3449._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15991 = 1.0;
                        }
                        float _16004;
                        if (_15991 > 0.0)
                        {
                            float _15994;
                            do
                            {
                                int _12111 = _328._m29[_15817]._m3 - 1;
                                if (_12111 < 0)
                                {
                                    _15994 = 1.0;
                                    break;
                                }
                                float4 _12192 = _328._m29[_15817]._m7[_12111] * float4(_3449._m0 + (_11982 * _328._m29[_15817]._m2[_12111 / 4][spvSMod(_12111, 4)]), 1.0);
                                float _12195 = _12192.x * 0.5;
                                float _12196 = _12195 + 0.5;
                                float _12199 = _12192.y * 0.5;
                                float _12200 = 0.5 - _12199;
                                float _12202 = _12192.z;
                                float _12220 = fast::min(fast::min(_12196, _12200), fast::min(0.5 - _12195, _12199 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12220, 0.0) || _12220 < 0.0))
                                {
                                    _15994 = 1.0;
                                    break;
                                }
                                float4 _12147 = float4(_12196, _12200, float(_328._m29[_15817]._m4 + _12111), _12202);
                                float _12149 = _1854.sample_compare(_1854Smplr, _12147.xy, uint(rint(_12147.z)), _12202);
                                float _15993;
                                if (_328._m29[_15817]._m6 > 0.0)
                                {
                                    _15993 = mix(1.0, _12149, fast::clamp(_12220 / _328._m29[_15817]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15993 = _12149;
                                }
                                _15994 = _15993;
                                break;
                            } while(false);
                            _16004 = _15991 * _15994;
                        }
                        else
                        {
                            _16004 = _15991;
                        }
                        float3 _12242 = (_328._m29[_15817]._m1.xyz * _328._m29[_15817]._m1.w) * _328._m13;
                        _17306 = _15818 + ((powr(fast::max(mix(float3(dot(_12242, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12242, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15989) * _16004);
                    }
                    _15832 = mix(_15815, _3449._m9, _8785);
                    _15831 = mix(_15816, _3449._m10 + _15818, _8785);
                    _15830 = _15821 * (1.0 - _8747);
                }
                else
                {
                    _15832 = _15815;
                    _15831 = _15816;
                    _15830 = _15821;
                }
                float _15880;
                do
                {
                    if (_328._m43.x <= 0.0)
                    {
                        _15880 = 1.0;
                        break;
                    }
                    float4 _12282 = _328._m42 * float4(_3449._m0, 1.0);
                    float _12284 = _12282.w;
                    if (_12284 > 0.0)
                    {
                        float2 _12301 = float2(((_12282.x / _12284) * 0.5) + 0.5, 0.5 - ((_12282.y / _12284) * 0.5));
                        bool _12304 = all(_12301 >= float2(0.0));
                        bool _12310;
                        if (_12304)
                        {
                            _12310 = all(_12301 <= float2(1.0));
                        }
                        else
                        {
                            _12310 = _12304;
                        }
                        if (_12310)
                        {
                            float4 _12314 = _1487.sample(_1487Smplr, _12301, level(0.0));
                            if (abs(_12314.y - _12284) < ((0.02999999932944774627685546875 * _12284) + 0.0500000007450580596923828125))
                            {
                                _15880 = _12314.x;
                                break;
                            }
                        }
                    }
                    float _15879;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15879 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15879 = gl_FragCoord.z;
                    }
                    float _12360 = (_328._m9.x * _328._m9.y) / ((_15879 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _12369 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_12369.y - _12360) < ((0.02999999932944774627685546875 * _12360) + 0.0500000007450580596923828125))
                    {
                        _15880 = _12369.x;
                        break;
                    }
                    _15880 = 1.0;
                    break;
                } while(false);
                float4 _3756 = out.m_3443;
                float3 _12406 = powr(fast::max((powr(fast::max(_3756.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15832 * (1.0 - (in.m_3382 * _328._m16))) * _15880) + _15831, float3(_1002._m19))) + (_15830 * _1002._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3443.x = _12406.x;
                out.m_3443.y = _12406.y;
                out.m_3443.z = _12406.z;
            }
            if ((_1002._m14 & 262144) == 262144)
            {
                float4 _3782 = out.m_3443;
                float3 _3784 = _3782.xyz + (_15615.xyz * _1002._m20);
                out.m_3443.x = _3784.x;
                out.m_3443.y = _3784.y;
                out.m_3443.z = _3784.z;
            }
            float4 _3792 = out.m_3443;
            float4 _15987;
            do
            {
                float _12539 = _328._m6.w * _328._m34;
                float3 _12613 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12614 = -_12613;
                float _12566 = _12614.z;
                float _12570 = fast::min(_12566, _3449._m0.z);
                float _12574 = fast::max(_12566, _3449._m0.z);
                float _12577 = _12574 - _12570;
                float _15964;
                if (_12577 > 1.0)
                {
                    _15964 = ((fast::min(_12574, _328._m35) - fast::min(_12570, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12570, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12574, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12577;
                }
                else
                {
                    _15964 = exp((-fast::max((0.5 * (_12570 + _12574)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12553 = _12539 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3459 * mix(_15964, 1.0, _328._m36));
                float _15969;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15969 = 0.0;
                        break;
                    }
                    float _15965;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15965 = 0.0;
                            break;
                        }
                        _15965 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12614, _3449._m0));
                        break;
                    } while(false);
                    float _15968;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15968 = 0.0;
                            break;
                        }
                        float _15967;
                        _15967 = 0.0;
                        for (int _15966 = 0; _15966 < 16; )
                        {
                            float2 _12781 = mix(_12614.xy, _3449._m0.xy, float2((float(_15966) + 0.5) * 0.0625));
                            float2 _12792 = fast::min(_12781 - _328._m8.xy, _328._m8.zw - _12781);
                            _15967 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12792.x, _12792.y)));
                            _15966++;
                            continue;
                        }
                        _15968 = 1.0 - exp(-(((_15967 * 0.375) * distance(_12614.xy, _3449._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15969 = _328._m6.w * fast::max(_15965, _15968);
                    break;
                } while(false);
                float _15976;
                if ((_1002._m14 & 16777216) == 16777216)
                {
                    _15976 = 1.0 - smoothstep(_1002._m24, _1002._m25, _3459);
                }
                else
                {
                    _15976 = 1.0;
                }
                if ((_1002._m14 & 67108864) == 67108864)
                {
                    float3 _12448 = mix(_3792.xyz, _328._m6.xyz, float3(_12553));
                    float4 _15566;
                    _15566.x = _12448.x;
                    _15566.y = _12448.y;
                    _15566.z = _12448.z;
                    float3 _12832 = fast::normalize(_3449._m0 + _12613);
                    float4 _12866 = _901.sample(_901Smplr, float3(-_12832.x, _12832.yz));
                    float _12889 = fast::max(dot(_12832, _328._m31.xyz), 0.0);
                    float _12893 = 1.0 - abs(_12832.z);
                    float _15982;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15982 = 0.0;
                            break;
                        }
                        float3 _12948 = fast::normalize(_12832);
                        float _12950 = _12948.z;
                        float _15981;
                        if (_12950 > 0.0)
                        {
                            _15981 = fast::clamp((fast::max(_328._m35 - _12566, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12566, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12950 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15981 = 1.0;
                        }
                        _15982 = (_12539 * (1.0 - smoothstep(0.0, _328._m7.z, _12950))) * mix(_15981, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15987 = float4(mix(_15566.xyz, mix((_12866.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12889 * _12889) * _12889) * _12889) * _12893) * _12893) + (0.5 * powr(_12889, 64.0)))), _328._m6.xyz, float3(fast::max(_15982, _328._m6.w * _328._m30.w))), float3(_15969)), _3792.w * _15976);
                    break;
                }
                float4 _15988;
                if (_1002._m26 < 0.0)
                {
                    if (_15976 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12489 = mix(_3792.xyz, _328._m6.xyz, float3(_12553));
                    float4 _15588 = _3792;
                    _15588.x = _12489.x;
                    _15588.y = _12489.y;
                    _15588.z = _12489.z;
                    float3 _13033 = fast::normalize(_3449._m0 + _12613);
                    float4 _13067 = _901.sample(_901Smplr, float3(-_13033.x, _13033.yz));
                    float _13090 = fast::max(dot(_13033, _328._m31.xyz), 0.0);
                    float _13094 = 1.0 - abs(_13033.z);
                    float _15978;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15978 = 0.0;
                            break;
                        }
                        float3 _13149 = fast::normalize(_13033);
                        float _13151 = _13149.z;
                        float _15977;
                        if (_13151 > 0.0)
                        {
                            _15977 = fast::clamp((fast::max(_328._m35 - _12566, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12566, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13151 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15977 = 1.0;
                        }
                        _15978 = (_12539 * (1.0 - smoothstep(0.0, _328._m7.z, _13151))) * mix(_15977, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12502 = mix(_15588.xyz, mix((_13067.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_13090 * _13090) * _13090) * _13090) * _13094) * _13094) + (0.5 * powr(_13090, 64.0)))), _328._m6.xyz, float3(fast::max(_15978, _328._m6.w * _328._m30.w))), float3(_15969));
                    float4 _15601 = _15588;
                    _15601.x = _12502.x;
                    _15601.y = _12502.y;
                    _15601.z = _12502.z;
                    _15988 = _15601;
                }
                else
                {
                    _15988 = mix(float4(_1002._m26, _1002._m26, _1002._m26, _1002._m27), _3792, float4(((1.0 - _12553) * (1.0 - _15969)) * _15976));
                }
                _15987 = _15988;
                break;
            } while(false);
            out.m_3443 = _15987;
        }
        if (_328._m26 == 1)
        {
            float3 _16789;
            do
            {
                int3 _13278 = clamp(int3(floor(((_3449._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13305 = (((((_13278.z * int(_328._m5._m3.y)) + _13278.y) * int(_328._m5._m3.x)) + _13278.x) * 2) + 1;
                if (_1330._m0[_13305] < 3)
                {
                    _16789 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1330._m0[_13305] < 6)
                    {
                        _16789 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_13305] < 9)
                        {
                            _16789 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16789 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3443.x = _16789.x;
            out.m_3443.y = _16789.y;
            out.m_3443.z = _16789.z;
        }
        break;
    } while(false);
    return out;
}


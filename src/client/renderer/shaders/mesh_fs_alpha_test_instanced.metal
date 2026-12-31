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

constant float _15470 = {};
constant float4 _17557 = {};

constant spvUnsafeArray<float2, 16> _2551 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3440 [[color(0)]];
    float m_3401 [[color(1)]];
};

struct main0_in
{
    float3 m_3446_m0 [[user(locn0)]];
    float3 m_3446_m1 [[user(locn1)]];
    float3 m_3446_m2 [[user(locn2)]];
    float3 m_3446_m3 [[user(locn3)]];
    float3 m_3446_m4 [[user(locn4)]];
    float3 m_3446_m5 [[user(locn5)]];
    float2 m_3446_m6 [[user(locn6)]];
    float3 m_3446_m7 [[user(locn7)]];
    float4 m_3446_m8 [[user(locn8)]];
    float3 m_3446_m9 [[user(locn9)]];
    float3 m_3446_m10 [[user(locn10)]];
    float m_3446_m11 [[user(locn11)]];
    float m_3404 [[user(locn12), flat]];
    float m_3382 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _326& _328 [[buffer(0)]], constant _2970& _2972 [[buffer(1)]], constant _1000& _1002 [[buffer(2)]], const device _2933& _2935 [[buffer(3)]], const device _2963& _2965 [[buffer(4)]], const device _1328& _1330 [[buffer(5)]], const device _1345& _1347 [[buffer(6)]], texture2d_array<float> _978 [[texture(0)]], depth2d<float> _2284 [[texture(1)]], depth2d<float> _2295 [[texture(2)]], depth2d<float> _2306 [[texture(3)]], depth2d<float> _2317 [[texture(4)]], depth2d<float> _2328 [[texture(5)]], depth2d<float> _2335 [[texture(6)]], texture3d<float> _1404 [[texture(7)]], texture3d<float> _1419 [[texture(8)]], texturecube<float> _901 [[texture(9)]], texture2d<float> _1117 [[texture(10)]], texture2d<float> _1121 [[texture(11)]], depth2d_array<float> _1854 [[texture(12)]], texture2d<float> _1739 [[texture(13)]], texture2d<float> _1487 [[texture(14)]], sampler _978Smplr [[sampler(0)]], sampler _2284Smplr [[sampler(1)]], sampler _2295Smplr [[sampler(2)]], sampler _2306Smplr [[sampler(3)]], sampler _2317Smplr [[sampler(4)]], sampler _2328Smplr [[sampler(5)]], sampler _2335Smplr [[sampler(6)]], sampler _1404Smplr [[sampler(7)]], sampler _1419Smplr [[sampler(8)]], sampler _901Smplr [[sampler(9)]], sampler _1117Smplr [[sampler(10)]], sampler _1121Smplr [[sampler(11)]], sampler _1854Smplr [[sampler(12)]], sampler _1739Smplr [[sampler(13)]], sampler _1487Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _257 _3446 = {};
    _3446._m0 = in.m_3446_m0;
    _3446._m1 = in.m_3446_m1;
    _3446._m2 = in.m_3446_m2;
    _3446._m3 = in.m_3446_m3;
    _3446._m4 = in.m_3446_m4;
    _3446._m5 = in.m_3446_m5;
    _3446._m6 = in.m_3446_m6;
    _3446._m7 = in.m_3446_m7;
    _3446._m8 = in.m_3446_m8;
    _3446._m9 = in.m_3446_m9;
    _3446._m10 = in.m_3446_m10;
    _3446._m11 = in.m_3446_m11;
    do
    {
        out.m_3401 = gl_FragCoord.z;
        bool _3406 = in.m_3404 > 0.0;
        bool _3415;
        if (_3406)
        {
            _3415 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3404;
        }
        else
        {
            _3415 = _3406;
        }
        if (_3415)
        {
            discard_fragment();
        }
        bool _3420 = in.m_3404 < 0.0;
        bool _3430;
        if (_3420)
        {
            _3430 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3404);
        }
        else
        {
            _3430 = _3420;
        }
        if (_3430)
        {
            discard_fragment();
        }
        if (_328._m25 != 0)
        {
            out.m_3440 = float4(1.0);
            break;
        }
        float3 _3451 = fast::normalize(-_3446._m2);
        float _3456 = length(_3446._m2);
        bool _3466 = _1002._m14 == 0;
        if (_3466)
        {
            float3 _3902 = float3(_3446._m6, 0.0);
            float4 _3903 = _978.sample(_978Smplr, _3902.xy, uint(rint(_3902.z)));
            if ((_1002._m7 & 1024) == 1024)
            {
                if (_3903.w < _1002._m8)
                {
                    discard_fragment();
                }
            }
            float4 _16330;
            do
            {
                if (int3(_978.get_width(), _978.get_height(), _978.get_array_size()).z < 4)
                {
                    _16330 = float4(0.0);
                    break;
                }
                float3 _3920 = float3(_3446._m6, 3.0);
                _16330 = _978.sample(_978Smplr, _3920.xy, uint(rint(_3920.z)));
                break;
            } while(false);
            float3 _3501 = _3903.xyz * (1.0 - _16330.w);
            _3903.x = _3501.x;
            _3903.y = _3501.y;
            _3903.z = _3501.z;
            float3 _3520 = _3903.xyz + ((_1002._m31[0] * _16330.x).xyz * _16330.w);
            float4 _14840 = _3903;
            _14840.x = _3520.x;
            _14840.y = _3520.y;
            _14840.z = _3520.z;
            float3 _3539 = _14840.xyz + ((_1002._m31[1] * _16330.y).xyz * _16330.w);
            float4 _14848 = _14840;
            _14848.x = _3539.x;
            _14848.y = _3539.y;
            _14848.z = _3539.z;
            float3 _3558 = _14848.xyz + ((_1002._m31[2] * _16330.z).xyz * _16330.w);
            float4 _14856 = _14848;
            _14856.x = _3558.x;
            _14856.y = _3558.y;
            _14856.z = _3558.z;
            float4 _16335;
            if (_328._m26 == 2)
            {
                float3 _16333;
                do
                {
                    int3 _3983 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4010 = (((((_3983.z * int(_328._m5._m3.y)) + _3983.y) * int(_328._m5._m3.x)) + _3983.x) * 2) + 1;
                    if (_1330._m0[_4010] < 3)
                    {
                        _16333 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_4010] < 6)
                        {
                            _16333 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_4010] < 9)
                            {
                                _16333 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16333 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3932 = _16333 * (0.5 + dot(_14856.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _14865 = _14856;
                _14865.x = _3932.x;
                _14865.y = _3932.y;
                _14865.z = _3932.z;
                _16335 = _14865;
            }
            else
            {
                _16335 = _14856;
            }
            out.m_3440 = _16335 * _3446._m8;
            float _4055 = fast::clamp((_3456 - _328._m17) * 0.0078125, 0.0, 1.0);
            float3 _16473;
            float3 _16474;
            float3 _16479;
            if (_4055 < 1.0)
            {
                float4 _16401;
                float3 _16402;
                if ((_1002._m14 & 131072) == 131072)
                {
                    _16402 = fast::normalize(_3446._m3);
                    _16401 = float4(_16335.xyz, powr(1.0 + _1002._m11, 4.0));
                }
                else
                {
                    float3 _4187 = float3(_3446._m6, 1.0);
                    float3 _4198 = float3(_1002._m9, _1002._m9, 1.0);
                    float3 _4222 = float3(_3446._m6, 2.0);
                    float4 _4223 = _978.sample(_978Smplr, _4222.xy, uint(rint(_4222.z)));
                    float2 _4255;
                    _4255.x = _978.calculate_clamped_lod(_978Smplr, _3446._m6);
                    _4255.y = _978.calculate_unclamped_lod(_978Smplr, _3446._m6);
                    float _4277 = powr(1.0 + (_1002._m11 * _4223.w), 4.0);
                    _16402 = fast::normalize(float3x3(_3446._m4, _3446._m5, _3446._m3) * (((_978.sample(_978Smplr, _4187.xy, uint(rint(_4187.z))).xyz * 2.0) - float3(1.0)) * _4198));
                    _16401 = float4(_4223.xyz * _1002._m10, _4277 * fast::min(1.0 / (1.0 + (_4277 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4187.xy, uint(rint(_4187.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4198), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4277 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _4187.xy, uint(rint(_4187.z)), level(fast::max(1.0, _4255.x))).xyz * 2.0) - float3(1.0)) * _4198), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4329 = powr(fast::max(_16401.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _14880;
                _14880.x = _4329.x;
                _14880.y = _4329.y;
                _14880.z = _4329.z;
                float _4337 = fract(sin(dot(_3446._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4067 = sin(_4337);
                float _4069 = cos(_4337);
                float3 _4452 = fast::normalize(_3446._m1);
                float _4473 = 0.5 * _4452.z;
                float4 _4511 = _1419.sample(_1419Smplr, _3446._m7);
                float4 _4518 = _1419.sample(_1419Smplr, _3446._m7);
                float _4483 = fast::max(0.25, _4511.y) * (1.0 - (_4518.x * _328._m16));
                float3 _16404;
                _16404 = float3(0.0);
                for (int _16403 = 0; _16403 < _328._m27; )
                {
                    float3 _4571 = (_328._m29[_16403]._m1.xyz * _328._m29[_16403]._m1.w) * _328._m13;
                    _16404 += (powr(fast::max(mix(float3(dot(_4571, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4571, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_16403]._m0.z, 0.0));
                    _16403++;
                    continue;
                }
                float3 _4506 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _4452, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _4483, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4473)) + (((_16404 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4483), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4473));
                float3 _16416;
                float3 _16419;
                if (_328._m23 == 0)
                {
                    int3 _4612 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _4633 = ((((_4612.z * int(_328._m5._m3.y)) + _4612.y) * int(_328._m5._m3.x)) + _4612.x) * 2;
                    int _4639 = _4633 + 1;
                    float3 _16417;
                    float3 _16420;
                    _16420 = float3(0.0);
                    _16417 = float3(0.0);
                    float3 _17099;
                    float3 _17100;
                    for (int _16405 = 0; _16405 < _1330._m0[_4639]; _16420 = _17100, _16417 = _17099, _16405++)
                    {
                        int _4382 = _1330._m0[_4633] + _16405;
                        do
                        {
                            float3 _4676 = _2935._m1[_1347._m0[_4382]]._m0.xyz - _3446._m0;
                            float _4685 = fast::clamp(1.0 - (length(_4676) / _2935._m1[_1347._m0[_4382]]._m0.w), 0.0, 1.0);
                            if (_4685 <= 0.0)
                            {
                                _17100 = _16420;
                                _17099 = _16417;
                                break;
                            }
                            float3 _4699 = fast::normalize(_328._m2 * float4(_4676, 0.0)).xyz;
                            float _4714 = dot(_4699, _16402);
                            float _16947;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _16947 = abs(_4714);
                            }
                            else
                            {
                                _16947 = fast::max(0.0, _4714);
                            }
                            if ((_4685 * _16947) <= 0.0)
                            {
                                _17100 = _16420;
                                _17099 = _16417;
                                break;
                            }
                            float3 _4786 = (_2935._m1[_1347._m0[_4382]]._m1.xyz * _2935._m1[_1347._m0[_4382]]._m1.w) * _328._m13;
                            float3 _4799 = powr(fast::max(mix(float3(dot(_4786, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4786, float3(_328._m14)) * _4685, float3(0.0)), float3(2.2000000476837158203125));
                            float _17005;
                            do
                            {
                                if (_2935._m1[_1347._m0[_4382]]._m2.x < 0.0)
                                {
                                    _17005 = 1.0;
                                    break;
                                }
                                float2 _4862 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _4869 = _2935._m1[_1347._m0[_4382]]._m2 / _4862;
                                float3 _4879 = _3446._m0 - _2935._m1[_1347._m0[_4382]]._m0.xyz;
                                float _4891 = ((_2935._m1[_1347._m0[_4382]]._m0.w * 3.0) * (length(_4879) / _2935._m1[_1347._m0[_4382]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4913 = (_3446._m0 + ((_3446._m1 * _4891) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_4879)), 0.0)))) - _2935._m1[_1347._m0[_4382]]._m0.xyz;
                                float _4919 = length(_4913) / _2935._m1[_1347._m0[_4382]]._m0.w;
                                float3 _5050 = abs(_4913);
                                float _5052 = _5050.x;
                                float _5054 = _5050.y;
                                bool _5055 = _5052 >= _5054;
                                bool _5063;
                                if (_5055)
                                {
                                    _5063 = _5052 >= _5050.z;
                                }
                                else
                                {
                                    _5063 = _5055;
                                }
                                int _16950;
                                if (_5063)
                                {
                                    _16950 = (_4913.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5089 = _5054 >= _5052;
                                    bool _5097;
                                    if (_5089)
                                    {
                                        _5097 = _5054 >= _5050.z;
                                    }
                                    else
                                    {
                                        _5097 = _5089;
                                    }
                                    int _16952;
                                    if (_5097)
                                    {
                                        _16952 = (_4913.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16952 = (_4913.z > 0.0) ? 4 : 5;
                                    }
                                    _16950 = _16952;
                                }
                                float3 _16955;
                                float3 _16960;
                                if (_16950 == 0)
                                {
                                    _16960 = float3(0.0, -1.0, 0.0);
                                    _16955 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16956;
                                    float3 _16961;
                                    if (_16950 == 1)
                                    {
                                        _16961 = float3(0.0, -1.0, 0.0);
                                        _16956 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16957;
                                        float3 _16962;
                                        if (_16950 == 2)
                                        {
                                            _16962 = float3(0.0, 0.0, 1.0);
                                            _16957 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5161 = _16950 == 3;
                                            float3 _16958;
                                            if (_5161)
                                            {
                                                _16958 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16958 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16950 == 4));
                                            }
                                            _16962 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5161));
                                            _16957 = _16958;
                                        }
                                        _16961 = _16962;
                                        _16956 = _16957;
                                    }
                                    _16960 = _16961;
                                    _16955 = _16956;
                                }
                                float2 _4931 = float2(0.5) / _4862;
                                float2 _4934 = _4869 + _4931;
                                float2 _4940 = (_4869 + float2(0.03125)) - _4931;
                                float _4947 = _4685 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                int _16965;
                                if (_4947 > 0.300000011920928955078125)
                                {
                                    _16965 = 1;
                                }
                                else
                                {
                                    _16965 = (_4947 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4960 = max(1, (_328._m18 / _16965));
                                float _16967;
                                _16967 = 0.0;
                                float _5034;
                                for (int _16966 = 0; _16966 < _4960; _16967 = _5034, _16966++)
                                {
                                    float3 _5006 = _4913 + (((_16955 * ((_4069 * _2551[_16966].x) - (_4067 * _2551[_16966].y))) - (_16960 * ((_4067 * _2551[_16966].x) + (_4069 * _2551[_16966].y)))) * _4891);
                                    float3 _5178 = abs(_5006);
                                    float _5180 = _5178.x;
                                    float _5182 = _5178.y;
                                    bool _5183 = _5180 >= _5182;
                                    bool _5191;
                                    if (_5183)
                                    {
                                        _5191 = _5180 >= _5178.z;
                                    }
                                    else
                                    {
                                        _5191 = _5183;
                                    }
                                    float _16968;
                                    float _16973;
                                    float _16978;
                                    int _16983;
                                    if (_5191)
                                    {
                                        bool _5197 = _5006.x > 0.0;
                                        float _16969;
                                        if (_5197)
                                        {
                                            _16969 = -_5006.z;
                                        }
                                        else
                                        {
                                            _16969 = _5006.z;
                                        }
                                        _16983 = _5197 ? 0 : 1;
                                        _16978 = _5180;
                                        _16973 = -_5006.y;
                                        _16968 = _16969;
                                    }
                                    else
                                    {
                                        bool _5217 = _5182 >= _5180;
                                        bool _5225;
                                        if (_5217)
                                        {
                                            _5225 = _5182 >= _5178.z;
                                        }
                                        else
                                        {
                                            _5225 = _5217;
                                        }
                                        float _16970;
                                        float _16975;
                                        float _16980;
                                        int _16985;
                                        if (_5225)
                                        {
                                            bool _5231 = _5006.y > 0.0;
                                            float _16976;
                                            if (_5231)
                                            {
                                                _16976 = _5006.z;
                                            }
                                            else
                                            {
                                                _16976 = -_5006.z;
                                            }
                                            _16985 = _5231 ? 2 : 3;
                                            _16980 = _5182;
                                            _16975 = _16976;
                                            _16970 = _5006.x;
                                        }
                                        else
                                        {
                                            bool _5249 = _5006.z > 0.0;
                                            float _16972;
                                            if (_5249)
                                            {
                                                _16972 = _5006.x;
                                            }
                                            else
                                            {
                                                _16972 = -_5006.x;
                                            }
                                            _16985 = _5249 ? 4 : 5;
                                            _16980 = _5178.z;
                                            _16975 = -_5006.y;
                                            _16970 = _16972;
                                        }
                                        _16983 = _16985;
                                        _16978 = _16980;
                                        _16973 = _16975;
                                        _16968 = _16970;
                                    }
                                    float2 _5274 = (float2(_16968, _16973) / float2(2.0 * _16978)) + float2(0.5);
                                    _5274.y = 1.0 - _5274.y;
                                    float3 _5030 = float3(fast::clamp(_4869 + (_5274 * float2(0.03125)), _4934, _4940), _4919);
                                    float _16988;
                                    do
                                    {
                                        if (_16983 == 0)
                                        {
                                            _16988 = _2284.sample_compare(_2284Smplr, _5030.xy, _4919);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16983 == 1)
                                            {
                                                _16988 = _2295.sample_compare(_2295Smplr, _5030.xy, _4919);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16983 == 2)
                                                {
                                                    _16988 = _2306.sample_compare(_2306Smplr, _5030.xy, _4919);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16983 == 3)
                                                    {
                                                        _16988 = _2317.sample_compare(_2317Smplr, _5030.xy, _4919);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16983 == 4)
                                                        {
                                                            _16988 = _2328.sample_compare(_2328Smplr, _5030.xy, _4919);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16988 = _2335.sample_compare(_2335Smplr, _5030.xy, _4919);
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
                                    _5034 = _16967 + _16988;
                                }
                                _17005 = _16967 / float(_4960);
                                break;
                            } while(false);
                            if (_17005 <= 0.0)
                            {
                                _17100 = _16420;
                                _17099 = _16417;
                                break;
                            }
                            _17100 = _16420 + ((_4799 * _16947) * _17005);
                            _17099 = _16417 + (((_4799 * _17005) * _14880.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4699 + _3451), _16402)), _16401.w));
                            break;
                        } while(false);
                    }
                    _16419 = _16420;
                    _16416 = _16417;
                }
                else
                {
                    _16419 = float3(0.0);
                    _16416 = float3(0.0);
                }
                float3 _16415;
                float3 _16418;
                _16418 = _16419;
                _16415 = _16416;
                spvUnsafeArray<uint4, 4> _4350;
                float3 _17292;
                float3 _17293;
                for (int _16406 = 0; _16406 < _2965._m0; _16418 = _17293, _16415 = _17292, _16406++)
                {
                    _4350[0] = _2972._m0[0u];
                    _4350[1] = _2972._m0[1u];
                    _4350[2] = _2972._m0[2u];
                    _4350[3] = _2972._m0[3u];
                    if ((_4350[_16406 >> 7][(_16406 >> 5) & 3] & (1u << uint(_16406 & 31))) != 0u)
                    {
                        float3 _16919;
                        float3 _16920;
                        do
                        {
                            float3 _5400 = _2965._m1[_16406]._m0.xyz - _3446._m0;
                            float _5409 = fast::clamp(1.0 - (length(_5400) / _2965._m1[_16406]._m0.w), 0.0, 1.0);
                            if (_5409 <= 0.0)
                            {
                                _16920 = _16418;
                                _16919 = _16415;
                                break;
                            }
                            float3 _5423 = fast::normalize(_328._m2 * float4(_5400, 0.0)).xyz;
                            float _5438 = dot(_5423, _16402);
                            float _16767;
                            if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                            {
                                _16767 = abs(_5438);
                            }
                            else
                            {
                                _16767 = fast::max(0.0, _5438);
                            }
                            if ((_5409 * _16767) <= 0.0)
                            {
                                _16920 = _16418;
                                _16919 = _16415;
                                break;
                            }
                            float3 _5510 = (_2965._m1[_16406]._m1.xyz * _2965._m1[_16406]._m1.w) * _328._m13;
                            float3 _5523 = powr(fast::max(mix(float3(dot(_5510, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5510, float3(_328._m14)) * _5409, float3(0.0)), float3(2.2000000476837158203125));
                            float _16825;
                            do
                            {
                                if (_2965._m1[_16406]._m2.x < 0.0)
                                {
                                    _16825 = 1.0;
                                    break;
                                }
                                float2 _5586 = float2(int2(_2284.get_width(), _2284.get_height()));
                                float2 _5593 = _2965._m1[_16406]._m2 / _5586;
                                float3 _5603 = _3446._m0 - _2965._m1[_16406]._m0.xyz;
                                float _5615 = ((_2965._m1[_16406]._m0.w * 3.0) * (length(_5603) / _2965._m1[_16406]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5637 = (_3446._m0 + ((_3446._m1 * _5615) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_5603)), 0.0)))) - _2965._m1[_16406]._m0.xyz;
                                float _5643 = length(_5637) / _2965._m1[_16406]._m0.w;
                                float3 _5774 = abs(_5637);
                                float _5776 = _5774.x;
                                float _5778 = _5774.y;
                                bool _5779 = _5776 >= _5778;
                                bool _5787;
                                if (_5779)
                                {
                                    _5787 = _5776 >= _5774.z;
                                }
                                else
                                {
                                    _5787 = _5779;
                                }
                                int _16770;
                                if (_5787)
                                {
                                    _16770 = (_5637.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5813 = _5778 >= _5776;
                                    bool _5821;
                                    if (_5813)
                                    {
                                        _5821 = _5778 >= _5774.z;
                                    }
                                    else
                                    {
                                        _5821 = _5813;
                                    }
                                    int _16772;
                                    if (_5821)
                                    {
                                        _16772 = (_5637.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16772 = (_5637.z > 0.0) ? 4 : 5;
                                    }
                                    _16770 = _16772;
                                }
                                float3 _16775;
                                float3 _16780;
                                if (_16770 == 0)
                                {
                                    _16780 = float3(0.0, -1.0, 0.0);
                                    _16775 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16776;
                                    float3 _16781;
                                    if (_16770 == 1)
                                    {
                                        _16781 = float3(0.0, -1.0, 0.0);
                                        _16776 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16777;
                                        float3 _16782;
                                        if (_16770 == 2)
                                        {
                                            _16782 = float3(0.0, 0.0, 1.0);
                                            _16777 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5885 = _16770 == 3;
                                            float3 _16778;
                                            if (_5885)
                                            {
                                                _16778 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16778 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16770 == 4));
                                            }
                                            _16782 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5885));
                                            _16777 = _16778;
                                        }
                                        _16781 = _16782;
                                        _16776 = _16777;
                                    }
                                    _16780 = _16781;
                                    _16775 = _16776;
                                }
                                float2 _5655 = float2(0.5) / _5586;
                                float2 _5658 = _5593 + _5655;
                                float2 _5664 = (_5593 + float2(0.03125)) - _5655;
                                float _5671 = _5409 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                int _16785;
                                if (_5671 > 0.300000011920928955078125)
                                {
                                    _16785 = 1;
                                }
                                else
                                {
                                    _16785 = (_5671 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5684 = max(1, (_328._m18 / _16785));
                                float _16787;
                                _16787 = 0.0;
                                float _5758;
                                for (int _16786 = 0; _16786 < _5684; _16787 = _5758, _16786++)
                                {
                                    float3 _5730 = _5637 + (((_16775 * ((_4069 * _2551[_16786].x) - (_4067 * _2551[_16786].y))) - (_16780 * ((_4067 * _2551[_16786].x) + (_4069 * _2551[_16786].y)))) * _5615);
                                    float3 _5902 = abs(_5730);
                                    float _5904 = _5902.x;
                                    float _5906 = _5902.y;
                                    bool _5907 = _5904 >= _5906;
                                    bool _5915;
                                    if (_5907)
                                    {
                                        _5915 = _5904 >= _5902.z;
                                    }
                                    else
                                    {
                                        _5915 = _5907;
                                    }
                                    float _16788;
                                    float _16793;
                                    float _16798;
                                    int _16803;
                                    if (_5915)
                                    {
                                        bool _5921 = _5730.x > 0.0;
                                        float _16789;
                                        if (_5921)
                                        {
                                            _16789 = -_5730.z;
                                        }
                                        else
                                        {
                                            _16789 = _5730.z;
                                        }
                                        _16803 = _5921 ? 0 : 1;
                                        _16798 = _5904;
                                        _16793 = -_5730.y;
                                        _16788 = _16789;
                                    }
                                    else
                                    {
                                        bool _5941 = _5906 >= _5904;
                                        bool _5949;
                                        if (_5941)
                                        {
                                            _5949 = _5906 >= _5902.z;
                                        }
                                        else
                                        {
                                            _5949 = _5941;
                                        }
                                        float _16790;
                                        float _16795;
                                        float _16800;
                                        int _16805;
                                        if (_5949)
                                        {
                                            bool _5955 = _5730.y > 0.0;
                                            float _16796;
                                            if (_5955)
                                            {
                                                _16796 = _5730.z;
                                            }
                                            else
                                            {
                                                _16796 = -_5730.z;
                                            }
                                            _16805 = _5955 ? 2 : 3;
                                            _16800 = _5906;
                                            _16795 = _16796;
                                            _16790 = _5730.x;
                                        }
                                        else
                                        {
                                            bool _5973 = _5730.z > 0.0;
                                            float _16792;
                                            if (_5973)
                                            {
                                                _16792 = _5730.x;
                                            }
                                            else
                                            {
                                                _16792 = -_5730.x;
                                            }
                                            _16805 = _5973 ? 4 : 5;
                                            _16800 = _5902.z;
                                            _16795 = -_5730.y;
                                            _16790 = _16792;
                                        }
                                        _16803 = _16805;
                                        _16798 = _16800;
                                        _16793 = _16795;
                                        _16788 = _16790;
                                    }
                                    float2 _5998 = (float2(_16788, _16793) / float2(2.0 * _16798)) + float2(0.5);
                                    _5998.y = 1.0 - _5998.y;
                                    float3 _5754 = float3(fast::clamp(_5593 + (_5998 * float2(0.03125)), _5658, _5664), _5643);
                                    float _16808;
                                    do
                                    {
                                        if (_16803 == 0)
                                        {
                                            _16808 = _2284.sample_compare(_2284Smplr, _5754.xy, _5643);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16803 == 1)
                                            {
                                                _16808 = _2295.sample_compare(_2295Smplr, _5754.xy, _5643);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16803 == 2)
                                                {
                                                    _16808 = _2306.sample_compare(_2306Smplr, _5754.xy, _5643);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16803 == 3)
                                                    {
                                                        _16808 = _2317.sample_compare(_2317Smplr, _5754.xy, _5643);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16803 == 4)
                                                        {
                                                            _16808 = _2328.sample_compare(_2328Smplr, _5754.xy, _5643);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16808 = _2335.sample_compare(_2335Smplr, _5754.xy, _5643);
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
                                    _5758 = _16787 + _16808;
                                }
                                _16825 = _16787 / float(_5684);
                                break;
                            } while(false);
                            if (_16825 <= 0.0)
                            {
                                _16920 = _16418;
                                _16919 = _16415;
                                break;
                            }
                            _16920 = _16418 + ((_5523 * _16767) * _16825);
                            _16919 = _16415 + (((_5523 * _16825) * _14880.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5423 + _3451), _16402)), _16401.w));
                            break;
                        } while(false);
                        _17293 = _16920;
                        _17292 = _16919;
                    }
                    else
                    {
                        _17293 = _16418;
                        _17292 = _16415;
                    }
                }
                float3 _16469;
                do
                {
                    float4 _6174 = _1404.sample(_1404Smplr, _3446._m7);
                    float3 _6182 = ((_6174.xyz * 2.0) - float3(1.0)) * _328._m15;
                    float _6100 = length(_6182);
                    if (_6100 == 0.0)
                    {
                        _16469 = _16418;
                        break;
                    }
                    float _6126 = _6100 * ((dot(_3446._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _6182)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6126 == 0.0)
                    {
                        _16469 = _16418;
                        break;
                    }
                    float3 _6142 = (_3446._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                    float3 _6197 = floor(_6142);
                    float3 _6200 = _6142 - _6197;
                    float3 _6208 = (_6200 * _6200) * (float3(3.0) - (_6200 * 2.0));
                    float3 _6282 = fract(_6197 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6291 = _6282 + float3(dot(_6282, _6282.yxz + float3(19.1900005340576171875)));
                    float _6293 = _6291.x;
                    float _6295 = _6291.y;
                    float _6298 = _6291.z;
                    float3 _6325 = fract((_6197 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6334 = _6325 + float3(dot(_6325, _6325.yxz + float3(19.1900005340576171875)));
                    float _6336 = _6334.x;
                    float _6338 = _6334.y;
                    float _6341 = _6334.z;
                    float _6222 = _6208.x;
                    float3 _6368 = fract((_6197 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6377 = _6368 + float3(dot(_6368, _6368.yxz + float3(19.1900005340576171875)));
                    float _6379 = _6377.x;
                    float _6381 = _6377.y;
                    float _6384 = _6377.z;
                    float3 _6411 = fract((_6197 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6420 = _6411 + float3(dot(_6411, _6411.yxz + float3(19.1900005340576171875)));
                    float _6422 = _6420.x;
                    float _6424 = _6420.y;
                    float _6427 = _6420.z;
                    float _6240 = _6208.z;
                    float3 _6454 = fract((_6197 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6463 = _6454 + float3(dot(_6454, _6454.yxz + float3(19.1900005340576171875)));
                    float _6465 = _6463.x;
                    float _6467 = _6463.y;
                    float _6470 = _6463.z;
                    float3 _6497 = fract((_6197 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6506 = _6497 + float3(dot(_6497, _6497.yxz + float3(19.1900005340576171875)));
                    float _6508 = _6506.x;
                    float _6510 = _6506.y;
                    float _6513 = _6506.z;
                    float3 _6540 = fract((_6197 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6549 = _6540 + float3(dot(_6540, _6540.yxz + float3(19.1900005340576171875)));
                    float _6551 = _6549.x;
                    float _6553 = _6549.y;
                    float _6556 = _6549.z;
                    float3 _6583 = fract((_6197 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6592 = _6583 + float3(dot(_6583, _6583.yxz + float3(19.1900005340576171875)));
                    float _6594 = _6592.x;
                    float _6596 = _6592.y;
                    float _6599 = _6592.z;
                    float _6277 = mix(mix(mix(dot(_6200, float3(-1.0) + (fract(float3((_6293 + _6295) * _6298, (_6293 + _6298) * _6295, (_6295 + _6298) * _6293)) * 2.0)), dot(_6200 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6336 + _6338) * _6341, (_6336 + _6341) * _6338, (_6338 + _6341) * _6336)) * 2.0)), _6222), mix(dot(_6200 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6379 + _6381) * _6384, (_6379 + _6384) * _6381, (_6381 + _6384) * _6379)) * 2.0)), dot(_6200 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6422 + _6424) * _6427, (_6422 + _6427) * _6424, (_6424 + _6427) * _6422)) * 2.0)), _6222), _6240), mix(mix(dot(_6200 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6465 + _6467) * _6470, (_6465 + _6470) * _6467, (_6467 + _6470) * _6465)) * 2.0)), dot(_6200 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6508 + _6510) * _6513, (_6508 + _6513) * _6510, (_6510 + _6513) * _6508)) * 2.0)), _6222), mix(dot(_6200 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6551 + _6553) * _6556, (_6551 + _6556) * _6553, (_6553 + _6556) * _6551)) * 2.0)), dot(_6200 - float3(1.0), float3(-1.0) + (fract(float3((_6594 + _6596) * _6599, (_6594 + _6599) * _6596, (_6596 + _6599) * _6594)) * 2.0)), _6222), _6240), _6208.y);
                    _16469 = _16418 + fast::max(float3(0.0), ((_4506 + _16418) * _6126) * fast::clamp(powr(1.019999980926513671875 - abs(_6277), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6644 = (_1002._m7 & 112) != int(0u);
                bool _6648 = (_1002._m7 & 8) != int(0u);
                bool _6651 = _1002._m14 != 0;
                float3 _16471;
                float3 _16472;
                _16472 = _16469;
                _16471 = _16415;
                float3 _17306;
                float3 _17307;
                float _17452;
                float _16682;
                for (int _16470 = 0; _16470 < _328._m27; _16682 = _17452, _16472 = _17307, _16471 = _17306, _16470++)
                {
                    float3 _6671 = fast::normalize(_328._m2 * float4(_328._m29[_16470]._m0.xyz, 0.0)).xyz;
                    float _6675 = dot(_6671, _16402);
                    float _16650;
                    if ((_6644 || _6648) || _6651)
                    {
                        _16650 = abs(_6675);
                    }
                    else
                    {
                        _16650 = fast::max(0.0, _6675);
                    }
                    if (_16650 <= 0.0)
                    {
                        _17452 = _16682;
                        _17307 = _16472;
                        _17306 = _16471;
                        continue;
                    }
                    float _16696;
                    if (_328._m29[_16470]._m5 > 0.0)
                    {
                        float _6790 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16470]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        if (_6790 <= 0.0)
                        {
                            _17452 = _16682;
                            _17307 = _16472;
                            _17306 = _16471;
                            continue;
                        }
                        _16696 = _6790;
                    }
                    else
                    {
                        _16696 = 1.0;
                    }
                    float _16677;
                    do
                    {
                        if (_328._m29[_16470]._m3 == 0)
                        {
                            _16677 = 1.0;
                            break;
                        }
                        float2 _6842 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                        bool _16669;
                        float _16678;
                        int _16653 = 0;
                        for (;;)
                        {
                            if (_16653 < _328._m29[_16470]._m3)
                            {
                                int _6925 = _16653 / 4;
                                int _6927 = spvSMod(_16653, 4);
                                float4 _6943 = _328._m29[_16470]._m7[_16653] * float4(_3446._m0 + (_4452 * _328._m29[_16470]._m2[_6925][_6927]), 1.0);
                                float _6946 = _6943.x * 0.5;
                                float _6947 = _6946 + 0.5;
                                float _6950 = _6943.y * 0.5;
                                float _6951 = 0.5 - _6950;
                                float _6953 = _6943.z;
                                float3 _6954 = float3(_6947, _6951, _6953);
                                float _6970 = _6842.x * 2.0;
                                float _6971 = fast::min(fast::min(_6947, _6951), fast::min(0.5 - _6946, _6950 + 0.5)) - _6970;
                                if ((isunordered(_6971, 0.0) || _6971 < 0.0))
                                {
                                    _16653++;
                                    continue;
                                }
                                float _7019 = float(_328._m29[_16470]._m4 + _16653);
                                int _16654;
                                float _16655;
                                _16655 = 0.0;
                                _16654 = -1;
                                float _16676;
                                for (; _16654 <= 1; _16655 = _16676, _16654++)
                                {
                                    _16676 = _16655;
                                    for (int _16674 = -1; _16674 <= 1; )
                                    {
                                        float4 _7046 = float4(_6954.xy + (float2(float(_16654), float(_16674)) * _6842), _7019, _6953);
                                        _16676 += _1854.sample_compare(_1854Smplr, _7046.xy, uint(rint(_7046.z)), _6953);
                                        _16674++;
                                        continue;
                                    }
                                }
                                float _7060 = _16655 * 0.111111111938953399658203125;
                                int _6991 = _16653 + 1;
                                bool _6997 = _328._m29[_16470]._m6 > 0.0;
                                float _16656;
                                if ((_6991 == _328._m29[_16470]._m3) && _6997)
                                {
                                    _16656 = mix(1.0, _7060, fast::clamp(_6971 / _328._m29[_16470]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16656 = _7060;
                                }
                                float _6867 = _6971 * 10.0;
                                bool _6869 = _6867 < 1.0;
                                bool _6876;
                                if (_6869)
                                {
                                    _6876 = _6991 < _328._m29[_16470]._m3;
                                }
                                else
                                {
                                    _6876 = _6869;
                                }
                                float _16666;
                                if (_6876)
                                {
                                    float4 _7085 = _328._m29[_16470]._m7[_6991] * float4(_3446._m0 + (_4452 * _328._m29[_16470]._m2[_6991 / 4][spvSMod(_6991, 4)]), 1.0);
                                    float _7088 = _7085.x * 0.5;
                                    float _7089 = _7088 + 0.5;
                                    float _7092 = _7085.y * 0.5;
                                    float _7093 = 0.5 - _7092;
                                    float _7095 = _7085.z;
                                    float3 _7096 = float3(_7089, _7093, _7095);
                                    float _7113 = fast::min(fast::min(_7089, _7093), fast::min(0.5 - _7088, _7092 + 0.5)) - _6970;
                                    float _16667;
                                    if (_7113 >= 0.0)
                                    {
                                        float _7161 = float(_328._m29[_16470]._m4 + _6991);
                                        int _16661;
                                        float _16662;
                                        _16662 = 0.0;
                                        _16661 = -1;
                                        float _16673;
                                        for (; _16661 <= 1; _16662 = _16673, _16661++)
                                        {
                                            _16673 = _16662;
                                            for (int _16671 = -1; _16671 <= 1; )
                                            {
                                                float4 _7188 = float4(_7096.xy + (float2(float(_16661), float(_16671)) * _6842), _7161, _7095);
                                                _16673 += _1854.sample_compare(_1854Smplr, _7188.xy, uint(rint(_7188.z)), _7095);
                                                _16671++;
                                                continue;
                                            }
                                        }
                                        float _7202 = _16662 * 0.111111111938953399658203125;
                                        float _16663;
                                        if (((_16653 + 2) == _328._m29[_16470]._m3) && _6997)
                                        {
                                            _16663 = mix(1.0, _7202, fast::clamp(_7113 / _328._m29[_16470]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16663 = _7202;
                                        }
                                        _16667 = mix(_16663, _16656, _6867);
                                    }
                                    else
                                    {
                                        float _16668;
                                        if (_6997)
                                        {
                                            _16668 = mix(1.0, _16656, _6867);
                                        }
                                        else
                                        {
                                            _16668 = _16656;
                                        }
                                        _16667 = _16668;
                                    }
                                    _16666 = _16667;
                                }
                                else
                                {
                                    _16666 = _16656;
                                }
                                _16678 = _16666;
                                _16669 = true;
                                break;
                            }
                            else
                            {
                                _16678 = _16682;
                                _16669 = false;
                                break;
                            }
                        }
                        if (_16669)
                        {
                            _16677 = _16678;
                            break;
                        }
                        _16677 = 1.0;
                        break;
                    } while(false);
                    float _6717 = _16696 * _16677;
                    if (_6717 <= 0.0)
                    {
                        _17452 = _16677;
                        _17307 = _16472;
                        _17306 = _16471;
                        continue;
                    }
                    float3 _7222 = (_328._m29[_16470]._m1.xyz * _328._m29[_16470]._m1.w) * _328._m13;
                    float3 _7235 = powr(fast::max(mix(float3(dot(_7222, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7222, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17452 = _16677;
                    _17307 = _16472 + ((_7235 * _16650) * _6717);
                    _17306 = _16471 + (((_7235 * _6717) * _14880.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6671 + _3451), _16402)), _16401.w));
                }
                _16479 = _16471;
                _16474 = _16472;
                _16473 = _4506;
            }
            else
            {
                _16479 = float3(0.0);
                _16474 = float3(0.0);
                _16473 = float3(0.0);
            }
            float3 _16488;
            float3 _16489;
            float3 _16490;
            if (_4055 > 0.0)
            {
                float3 _4093 = float3(_4055);
                bool _7287;
                if (_3466)
                {
                    _7287 = (_1002._m7 & 120) == 0;
                }
                else
                {
                    _7287 = _3466;
                }
                float3 _7290 = fast::normalize(_3446._m1);
                float3 _16476;
                _16476 = float3(0.0);
                float3 _17308;
                for (int _16475 = 0; _16475 < _328._m27; _16476 = _17308, _16475++)
                {
                    float _7303 = dot(_328._m29[_16475]._m0.xyz, _7290);
                    float _16628;
                    if (_7287)
                    {
                        _16628 = fast::max(0.0, _7303);
                    }
                    else
                    {
                        _16628 = abs(_7303);
                    }
                    if (_16628 <= 0.0)
                    {
                        _17308 = _16476;
                        continue;
                    }
                    float _16630;
                    if (_328._m29[_16475]._m5 > 0.0)
                    {
                        _16630 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_16475]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16630 = 1.0;
                    }
                    float _16643;
                    if (_16630 > 0.0)
                    {
                        float _16633;
                        do
                        {
                            int _7419 = _328._m29[_16475]._m3 - 1;
                            if (_7419 < 0)
                            {
                                _16633 = 1.0;
                                break;
                            }
                            float4 _7500 = _328._m29[_16475]._m7[_7419] * float4(_3446._m0 + (_7290 * _328._m29[_16475]._m2[_7419 / 4][spvSMod(_7419, 4)]), 1.0);
                            float _7503 = _7500.x * 0.5;
                            float _7504 = _7503 + 0.5;
                            float _7507 = _7500.y * 0.5;
                            float _7508 = 0.5 - _7507;
                            float _7510 = _7500.z;
                            float _7528 = fast::min(fast::min(_7504, _7508), fast::min(0.5 - _7503, _7507 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7528, 0.0) || _7528 < 0.0))
                            {
                                _16633 = 1.0;
                                break;
                            }
                            float4 _7455 = float4(_7504, _7508, float(_328._m29[_16475]._m4 + _7419), _7510);
                            float _7457 = _1854.sample_compare(_1854Smplr, _7455.xy, uint(rint(_7455.z)), _7510);
                            float _16632;
                            if (_328._m29[_16475]._m6 > 0.0)
                            {
                                _16632 = mix(1.0, _7457, fast::clamp(_7528 / _328._m29[_16475]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16632 = _7457;
                            }
                            _16633 = _16632;
                            break;
                        } while(false);
                        _16643 = _16630 * _16633;
                    }
                    else
                    {
                        _16643 = _16630;
                    }
                    float3 _7550 = (_328._m29[_16475]._m1.xyz * _328._m29[_16475]._m1.w) * _328._m13;
                    _17308 = _16476 + ((powr(fast::max(mix(float3(dot(_7550, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7550, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16628) * _16643);
                }
                _16490 = mix(_16473, _3446._m9, _4093);
                _16489 = mix(_16474, _3446._m10 + _16476, _4093);
                _16488 = _16479 * (1.0 - _4055);
            }
            else
            {
                _16490 = _16473;
                _16489 = _16474;
                _16488 = _16479;
            }
            float _16538;
            do
            {
                if (_328._m43.x <= 0.0)
                {
                    _16538 = 1.0;
                    break;
                }
                float4 _7590 = _328._m42 * float4(_3446._m0, 1.0);
                float _7592 = _7590.w;
                if (_7592 > 0.0)
                {
                    float2 _7609 = float2(((_7590.x / _7592) * 0.5) + 0.5, 0.5 - ((_7590.y / _7592) * 0.5));
                    bool _7612 = all(_7609 >= float2(0.0));
                    bool _7618;
                    if (_7612)
                    {
                        _7618 = all(_7609 <= float2(1.0));
                    }
                    else
                    {
                        _7618 = _7612;
                    }
                    if (_7618)
                    {
                        float4 _7622 = _1487.sample(_1487Smplr, _7609, level(0.0));
                        if (abs(_7622.y - _7592) < ((0.02999999932944774627685546875 * _7592) + 0.0500000007450580596923828125))
                        {
                            _16538 = _7622.x;
                            break;
                        }
                    }
                }
                float _16537;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _16537 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _16537 = gl_FragCoord.z;
                }
                float _7668 = (_328._m9.x * _328._m9.y) / ((_16537 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                float4 _7677 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                if (abs(_7677.y - _7668) < ((0.02999999932944774627685546875 * _7668) + 0.0500000007450580596923828125))
                {
                    _16538 = _7677.x;
                    break;
                }
                _16538 = 1.0;
                break;
            } while(false);
            float4 _3601 = out.m_3440;
            float3 _7714 = powr(fast::max((powr(fast::max(_3601.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_16490 * (1.0 - (in.m_3382 * _328._m16))) * _16538) + _16489)) + _16488, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3440.x = _7714.x;
            out.m_3440.y = _7714.y;
            out.m_3440.z = _7714.z;
            float4 _3614 = out.m_3440;
            float _7722 = _328._m6.w * _328._m34;
            float3 _7796 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
            float3 _7797 = -_7796;
            float _7749 = _7797.z;
            float _7753 = fast::min(_7749, _3446._m0.z);
            float _7757 = fast::max(_7749, _3446._m0.z);
            float _7760 = _7757 - _7753;
            float _16619;
            if (_7760 > 1.0)
            {
                _16619 = ((fast::min(_7757, _328._m35) - fast::min(_7753, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_7753, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_7757, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _7760;
            }
            else
            {
                _16619 = exp((-fast::max((0.5 * (_7753 + _7757)) - _328._m35, 0.0)) / _328._m37);
            }
            float3 _3627 = mix(_3614.xyz, _328._m6.xyz, float3(_7722 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3456 * mix(_16619, 1.0, _328._m36))));
            out.m_3440.x = _3627.x;
            out.m_3440.y = _3627.y;
            out.m_3440.z = _3627.z;
            float _16624;
            do
            {
                if (_328._m6.w <= 0.0)
                {
                    _16624 = 0.0;
                    break;
                }
                float _16620;
                do
                {
                    if (_328._m28.y <= 0.0)
                    {
                        _16620 = 0.0;
                        break;
                    }
                    _16620 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_7797, _3446._m0));
                    break;
                } while(false);
                float _16623;
                do
                {
                    if (_328._m7.w <= 0.0)
                    {
                        _16623 = 0.0;
                        break;
                    }
                    float _16622;
                    _16622 = 0.0;
                    for (int _16621 = 0; _16621 < 16; )
                    {
                        float2 _7964 = mix(_7797.xy, _3446._m0.xy, float2((float(_16621) + 0.5) * 0.0625));
                        float2 _7975 = fast::min(_7964 - _328._m8.xy, _328._m8.zw - _7964);
                        _16622 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_7975.x, _7975.y)));
                        _16621++;
                        continue;
                    }
                    _16623 = 1.0 - exp(-(((_16622 * 0.375) * distance(_7797.xy, _3446._m0.xy)) / _328._m7.w));
                    break;
                } while(false);
                _16624 = _328._m6.w * fast::max(_16620, _16623);
                break;
            } while(false);
            if (_16624 > 0.0)
            {
                float4 _3643 = out.m_3440;
                float3 _8015 = fast::normalize(_3446._m0 + _7796);
                float4 _8049 = _901.sample(_901Smplr, float3(-_8015.x, _8015.yz));
                float _8072 = fast::max(dot(_8015, _328._m31.xyz), 0.0);
                float _8076 = 1.0 - abs(_8015.z);
                float _16626;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _16626 = 0.0;
                        break;
                    }
                    float3 _8131 = fast::normalize(_8015);
                    float _8133 = _8131.z;
                    float _16625;
                    if (_8133 > 0.0)
                    {
                        _16625 = fast::clamp((fast::max(_328._m35 - _7749, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_7749, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8133 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16625 = 1.0;
                    }
                    _16626 = (_7722 * (1.0 - smoothstep(0.0, _328._m7.z, _8133))) * mix(_16625, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _3651 = mix(_3643.xyz, mix((_8049.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8072 * _8072) * _8072) * _8072) * _8076) * _8076) + (0.5 * powr(_8072, 64.0)))), _328._m6.xyz, float3(fast::max(_16626, _328._m6.w * _328._m30.w))), float3(_16624));
                out.m_3440.x = _3651.x;
                out.m_3440.y = _3651.y;
                out.m_3440.z = _3651.z;
            }
        }
        else
        {
            float4 _15452;
            if ((_1002._m14 & 33554432) == 33554432)
            {
                float3 _8263 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _8264 = -_8263;
                float3 _8219 = fast::normalize(_3446._m0 + _8263);
                float3 _8224 = faceforward(fast::normalize(_3446._m1), _8219, _3446._m1);
                float _8229 = fast::clamp(1.0 + dot(_8224, _8219), 0.0, 1.0);
                float3 _8232 = reflect(_8219, _8224);
                float4 _8280 = _901.sample(_901Smplr, float3(-_8232.x, _8232.yz));
                float _8303 = fast::max(dot(_8232, _328._m31.xyz), 0.0);
                float _8307 = 1.0 - abs(_8232.z);
                float _15451;
                do
                {
                    if (_328._m7.z <= 0.0)
                    {
                        _15451 = 0.0;
                        break;
                    }
                    float3 _8362 = fast::normalize(_8232);
                    float _8364 = _8362.z;
                    float _15450;
                    if (_8364 > 0.0)
                    {
                        float _8368 = _8264.z;
                        _15450 = fast::clamp((fast::max(_328._m35 - _8368, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_8368, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_8364 * _328._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15450 = 1.0;
                    }
                    _15451 = ((_328._m6.w * _328._m34) * (1.0 - smoothstep(0.0, _328._m7.z, _8364))) * mix(_15450, 1.0, _328._m36);
                    break;
                } while(false);
                float3 _8291 = mix((_8280.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_8303 * _8303) * _8303) * _8303) * _8307) * _8307) + (0.5 * powr(_8303, 64.0)))), _328._m6.xyz, float3(fast::max(_15451, _328._m6.w * _328._m30.w)));
                _15452 = float4(_8291, mix(0.07999999821186065673828125, 1.0, (((_8229 * _8229) * _8229) * _8229) * _8229)) * _3446._m8;
            }
            else
            {
                float4 _15449;
                do
                {
                    if ((_1002._m14 & 2048) == 2048)
                    {
                        _15449 = mix(_1117.sample(_1117Smplr, _3446._m6), _1121.sample(_1121Smplr, _3446._m6), float4(_1002._m21));
                        break;
                    }
                    _15449 = _1117.sample(_1117Smplr, _3446._m6);
                    break;
                } while(false);
                _15452 = _15449 * _3446._m8;
            }
            float4 _15455;
            if (_328._m26 == 2)
            {
                float3 _15453;
                do
                {
                    int3 _8526 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                    int _8553 = (((((_8526.z * int(_328._m5._m3.y)) + _8526.y) * int(_328._m5._m3.x)) + _8526.x) * 2) + 1;
                    if (_1330._m0[_8553] < 3)
                    {
                        _15453 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_8553] < 6)
                        {
                            _15453 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1330._m0[_8553] < 9)
                            {
                                _15453 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15453 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8475 = _15453 * (0.5 + dot(_15452.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15144 = _15452;
                _15144.x = _8475.x;
                _15144.y = _8475.y;
                _15144.z = _8475.z;
                _15455 = _15144;
            }
            else
            {
                _15455 = _15452;
            }
            out.m_3440 = _15455;
            if ((_1002._m14 & 65536) == 65536)
            {
                float _8598 = fast::clamp((_3456 - _328._m17) * 0.0078125, 0.0, 1.0);
                float3 _15655;
                float3 _15656;
                float3 _15661;
                if (_8598 < 1.0)
                {
                    float4 _15583;
                    float3 _15584;
                    if ((_1002._m14 & 131072) == 131072)
                    {
                        _15584 = fast::normalize(_3446._m3);
                        _15583 = float4(_15455.xyz, powr(1.0 + _1002._m11, 4.0));
                    }
                    else
                    {
                        float3 _8730 = float3(_3446._m6, 1.0);
                        float3 _8741 = float3(_1002._m9, _1002._m9, 1.0);
                        float3 _8765 = float3(_3446._m6, 2.0);
                        float4 _8766 = _978.sample(_978Smplr, _8765.xy, uint(rint(_8765.z)));
                        float2 _8798;
                        _8798.x = _978.calculate_clamped_lod(_978Smplr, _3446._m6);
                        _8798.y = _978.calculate_unclamped_lod(_978Smplr, _3446._m6);
                        float _8820 = powr(1.0 + (_1002._m11 * _8766.w), 4.0);
                        _15584 = fast::normalize(float3x3(_3446._m4, _3446._m5, _3446._m3) * (((_978.sample(_978Smplr, _8730.xy, uint(rint(_8730.z))).xyz * 2.0) - float3(1.0)) * _8741));
                        _15583 = float4(_8766.xyz * _1002._m10, _8820 * fast::min(1.0 / (1.0 + (_8820 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8730.xy, uint(rint(_8730.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8741), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_8820 * ((1.0 / fast::clamp(length(((_978.sample(_978Smplr, _8730.xy, uint(rint(_8730.z)), level(fast::max(1.0, _8798.x))).xyz * 2.0) - float3(1.0)) * _8741), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _8872 = powr(fast::max(_15583.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15159;
                    _15159.x = _8872.x;
                    _15159.y = _8872.y;
                    _15159.z = _8872.z;
                    float _8880 = fract(sin(dot(_3446._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8610 = sin(_8880);
                    float _8612 = cos(_8880);
                    float3 _8995 = fast::normalize(_3446._m1);
                    float _9016 = 0.5 * _8995.z;
                    float4 _9054 = _1419.sample(_1419Smplr, _3446._m7);
                    float4 _9061 = _1419.sample(_1419Smplr, _3446._m7);
                    float _9026 = fast::max(0.25, _9054.y) * (1.0 - (_9061.x * _328._m16));
                    float3 _15586;
                    _15586 = float3(0.0);
                    for (int _15585 = 0; _15585 < _328._m27; )
                    {
                        float3 _9114 = (_328._m29[_15585]._m1.xyz * _328._m29[_15585]._m1.w) * _328._m13;
                        _15586 += (powr(fast::max(mix(float3(dot(_9114, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9114, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_328._m29[_15585]._m0.z, 0.0));
                        _15585++;
                        continue;
                    }
                    float3 _9049 = (powr(fast::max((powr(float3(2.0) + _901.sample(_901Smplr, _8995, level(6.0)).xyz, float3(2.0)) * float3(_328._m12)) * _9026, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9016)) + (((_15586 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9026), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9016));
                    float3 _15598;
                    float3 _15601;
                    if (_328._m23 == 0)
                    {
                        int3 _9155 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                        int _9176 = ((((_9155.z * int(_328._m5._m3.y)) + _9155.y) * int(_328._m5._m3.x)) + _9155.x) * 2;
                        int _9182 = _9176 + 1;
                        float3 _15599;
                        float3 _15602;
                        _15602 = float3(0.0);
                        _15599 = float3(0.0);
                        float3 _16302;
                        float3 _16303;
                        for (int _15587 = 0; _15587 < _1330._m0[_9182]; _15602 = _16303, _15599 = _16302, _15587++)
                        {
                            int _8925 = _1330._m0[_9176] + _15587;
                            do
                            {
                                float3 _9219 = _2935._m1[_1347._m0[_8925]]._m0.xyz - _3446._m0;
                                float _9228 = fast::clamp(1.0 - (length(_9219) / _2935._m1[_1347._m0[_8925]]._m0.w), 0.0, 1.0);
                                if (_9228 <= 0.0)
                                {
                                    _16303 = _15602;
                                    _16302 = _15599;
                                    break;
                                }
                                float3 _9242 = fast::normalize(_328._m2 * float4(_9219, 0.0)).xyz;
                                float _9257 = dot(_9242, _15584);
                                float _16150;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _16150 = abs(_9257);
                                }
                                else
                                {
                                    _16150 = fast::max(0.0, _9257);
                                }
                                if ((_9228 * _16150) <= 0.0)
                                {
                                    _16303 = _15602;
                                    _16302 = _15599;
                                    break;
                                }
                                float3 _9329 = (_2935._m1[_1347._m0[_8925]]._m1.xyz * _2935._m1[_1347._m0[_8925]]._m1.w) * _328._m13;
                                float3 _9342 = powr(fast::max(mix(float3(dot(_9329, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9329, float3(_328._m14)) * _9228, float3(0.0)), float3(2.2000000476837158203125));
                                float _16208;
                                do
                                {
                                    if (_2935._m1[_1347._m0[_8925]]._m2.x < 0.0)
                                    {
                                        _16208 = 1.0;
                                        break;
                                    }
                                    float2 _9405 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _9412 = _2935._m1[_1347._m0[_8925]]._m2 / _9405;
                                    float3 _9422 = _3446._m0 - _2935._m1[_1347._m0[_8925]]._m0.xyz;
                                    float _9434 = ((_2935._m1[_1347._m0[_8925]]._m0.w * 3.0) * (length(_9422) / _2935._m1[_1347._m0[_8925]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9456 = (_3446._m0 + ((_3446._m1 * _9434) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_9422)), 0.0)))) - _2935._m1[_1347._m0[_8925]]._m0.xyz;
                                    float _9462 = length(_9456) / _2935._m1[_1347._m0[_8925]]._m0.w;
                                    float3 _9593 = abs(_9456);
                                    float _9595 = _9593.x;
                                    float _9597 = _9593.y;
                                    bool _9598 = _9595 >= _9597;
                                    bool _9606;
                                    if (_9598)
                                    {
                                        _9606 = _9595 >= _9593.z;
                                    }
                                    else
                                    {
                                        _9606 = _9598;
                                    }
                                    int _16153;
                                    if (_9606)
                                    {
                                        _16153 = (_9456.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9632 = _9597 >= _9595;
                                        bool _9640;
                                        if (_9632)
                                        {
                                            _9640 = _9597 >= _9593.z;
                                        }
                                        else
                                        {
                                            _9640 = _9632;
                                        }
                                        int _16155;
                                        if (_9640)
                                        {
                                            _16155 = (_9456.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16155 = (_9456.z > 0.0) ? 4 : 5;
                                        }
                                        _16153 = _16155;
                                    }
                                    float3 _16158;
                                    float3 _16163;
                                    if (_16153 == 0)
                                    {
                                        _16163 = float3(0.0, -1.0, 0.0);
                                        _16158 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16159;
                                        float3 _16164;
                                        if (_16153 == 1)
                                        {
                                            _16164 = float3(0.0, -1.0, 0.0);
                                            _16159 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16160;
                                            float3 _16165;
                                            if (_16153 == 2)
                                            {
                                                _16165 = float3(0.0, 0.0, 1.0);
                                                _16160 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9704 = _16153 == 3;
                                                float3 _16161;
                                                if (_9704)
                                                {
                                                    _16161 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16161 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16153 == 4));
                                                }
                                                _16165 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9704));
                                                _16160 = _16161;
                                            }
                                            _16164 = _16165;
                                            _16159 = _16160;
                                        }
                                        _16163 = _16164;
                                        _16158 = _16159;
                                    }
                                    float2 _9474 = float2(0.5) / _9405;
                                    float2 _9477 = _9412 + _9474;
                                    float2 _9483 = (_9412 + float2(0.03125)) - _9474;
                                    float _9490 = _9228 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                    int _16168;
                                    if (_9490 > 0.300000011920928955078125)
                                    {
                                        _16168 = 1;
                                    }
                                    else
                                    {
                                        _16168 = (_9490 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9503 = max(1, (_328._m18 / _16168));
                                    float _16170;
                                    _16170 = 0.0;
                                    float _9577;
                                    for (int _16169 = 0; _16169 < _9503; _16170 = _9577, _16169++)
                                    {
                                        float3 _9549 = _9456 + (((_16158 * ((_8612 * _2551[_16169].x) - (_8610 * _2551[_16169].y))) - (_16163 * ((_8610 * _2551[_16169].x) + (_8612 * _2551[_16169].y)))) * _9434);
                                        float3 _9721 = abs(_9549);
                                        float _9723 = _9721.x;
                                        float _9725 = _9721.y;
                                        bool _9726 = _9723 >= _9725;
                                        bool _9734;
                                        if (_9726)
                                        {
                                            _9734 = _9723 >= _9721.z;
                                        }
                                        else
                                        {
                                            _9734 = _9726;
                                        }
                                        float _16171;
                                        float _16176;
                                        float _16181;
                                        int _16186;
                                        if (_9734)
                                        {
                                            bool _9740 = _9549.x > 0.0;
                                            float _16172;
                                            if (_9740)
                                            {
                                                _16172 = -_9549.z;
                                            }
                                            else
                                            {
                                                _16172 = _9549.z;
                                            }
                                            _16186 = _9740 ? 0 : 1;
                                            _16181 = _9723;
                                            _16176 = -_9549.y;
                                            _16171 = _16172;
                                        }
                                        else
                                        {
                                            bool _9760 = _9725 >= _9723;
                                            bool _9768;
                                            if (_9760)
                                            {
                                                _9768 = _9725 >= _9721.z;
                                            }
                                            else
                                            {
                                                _9768 = _9760;
                                            }
                                            float _16173;
                                            float _16178;
                                            float _16183;
                                            int _16188;
                                            if (_9768)
                                            {
                                                bool _9774 = _9549.y > 0.0;
                                                float _16179;
                                                if (_9774)
                                                {
                                                    _16179 = _9549.z;
                                                }
                                                else
                                                {
                                                    _16179 = -_9549.z;
                                                }
                                                _16188 = _9774 ? 2 : 3;
                                                _16183 = _9725;
                                                _16178 = _16179;
                                                _16173 = _9549.x;
                                            }
                                            else
                                            {
                                                bool _9792 = _9549.z > 0.0;
                                                float _16175;
                                                if (_9792)
                                                {
                                                    _16175 = _9549.x;
                                                }
                                                else
                                                {
                                                    _16175 = -_9549.x;
                                                }
                                                _16188 = _9792 ? 4 : 5;
                                                _16183 = _9721.z;
                                                _16178 = -_9549.y;
                                                _16173 = _16175;
                                            }
                                            _16186 = _16188;
                                            _16181 = _16183;
                                            _16176 = _16178;
                                            _16171 = _16173;
                                        }
                                        float2 _9817 = (float2(_16171, _16176) / float2(2.0 * _16181)) + float2(0.5);
                                        _9817.y = 1.0 - _9817.y;
                                        float3 _9573 = float3(fast::clamp(_9412 + (_9817 * float2(0.03125)), _9477, _9483), _9462);
                                        float _16191;
                                        do
                                        {
                                            if (_16186 == 0)
                                            {
                                                _16191 = _2284.sample_compare(_2284Smplr, _9573.xy, _9462);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16186 == 1)
                                                {
                                                    _16191 = _2295.sample_compare(_2295Smplr, _9573.xy, _9462);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16186 == 2)
                                                    {
                                                        _16191 = _2306.sample_compare(_2306Smplr, _9573.xy, _9462);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16186 == 3)
                                                        {
                                                            _16191 = _2317.sample_compare(_2317Smplr, _9573.xy, _9462);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16186 == 4)
                                                            {
                                                                _16191 = _2328.sample_compare(_2328Smplr, _9573.xy, _9462);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16191 = _2335.sample_compare(_2335Smplr, _9573.xy, _9462);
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
                                        _9577 = _16170 + _16191;
                                    }
                                    _16208 = _16170 / float(_9503);
                                    break;
                                } while(false);
                                if (_16208 <= 0.0)
                                {
                                    _16303 = _15602;
                                    _16302 = _15599;
                                    break;
                                }
                                _16303 = _15602 + ((_9342 * _16150) * _16208);
                                _16302 = _15599 + (((_9342 * _16208) * _15159.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9242 + _3451), _15584)), _15583.w));
                                break;
                            } while(false);
                        }
                        _15601 = _15602;
                        _15598 = _15599;
                    }
                    else
                    {
                        _15601 = float3(0.0);
                        _15598 = float3(0.0);
                    }
                    float3 _15597;
                    float3 _15600;
                    _15600 = _15601;
                    _15597 = _15598;
                    spvUnsafeArray<uint4, 4> _8893;
                    float3 _17128;
                    float3 _17129;
                    for (int _15588 = 0; _15588 < _2965._m0; _15600 = _17129, _15597 = _17128, _15588++)
                    {
                        _8893[0] = _2972._m0[0u];
                        _8893[1] = _2972._m0[1u];
                        _8893[2] = _2972._m0[2u];
                        _8893[3] = _2972._m0[3u];
                        if ((_8893[_15588 >> 7][(_15588 >> 5) & 3] & (1u << uint(_15588 & 31))) != 0u)
                        {
                            float3 _16122;
                            float3 _16123;
                            do
                            {
                                float3 _9943 = _2965._m1[_15588]._m0.xyz - _3446._m0;
                                float _9952 = fast::clamp(1.0 - (length(_9943) / _2965._m1[_15588]._m0.w), 0.0, 1.0);
                                if (_9952 <= 0.0)
                                {
                                    _16123 = _15600;
                                    _16122 = _15597;
                                    break;
                                }
                                float3 _9966 = fast::normalize(_328._m2 * float4(_9943, 0.0)).xyz;
                                float _9981 = dot(_9966, _15584);
                                float _15970;
                                if ((((_1002._m7 & 112) != int(0u)) || ((_1002._m7 & 8) != int(0u))) || (_1002._m14 != 0))
                                {
                                    _15970 = abs(_9981);
                                }
                                else
                                {
                                    _15970 = fast::max(0.0, _9981);
                                }
                                if ((_9952 * _15970) <= 0.0)
                                {
                                    _16123 = _15600;
                                    _16122 = _15597;
                                    break;
                                }
                                float3 _10053 = (_2965._m1[_15588]._m1.xyz * _2965._m1[_15588]._m1.w) * _328._m13;
                                float3 _10066 = powr(fast::max(mix(float3(dot(_10053, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10053, float3(_328._m14)) * _9952, float3(0.0)), float3(2.2000000476837158203125));
                                float _16028;
                                do
                                {
                                    if (_2965._m1[_15588]._m2.x < 0.0)
                                    {
                                        _16028 = 1.0;
                                        break;
                                    }
                                    float2 _10129 = float2(int2(_2284.get_width(), _2284.get_height()));
                                    float2 _10136 = _2965._m1[_15588]._m2 / _10129;
                                    float3 _10146 = _3446._m0 - _2965._m1[_15588]._m0.xyz;
                                    float _10158 = ((_2965._m1[_15588]._m0.w * 3.0) * (length(_10146) / _2965._m1[_15588]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10180 = (_3446._m0 + ((_3446._m1 * _10158) * (1.0 - fast::max(dot(_3446._m1, fast::normalize(-_10146)), 0.0)))) - _2965._m1[_15588]._m0.xyz;
                                    float _10186 = length(_10180) / _2965._m1[_15588]._m0.w;
                                    float3 _10317 = abs(_10180);
                                    float _10319 = _10317.x;
                                    float _10321 = _10317.y;
                                    bool _10322 = _10319 >= _10321;
                                    bool _10330;
                                    if (_10322)
                                    {
                                        _10330 = _10319 >= _10317.z;
                                    }
                                    else
                                    {
                                        _10330 = _10322;
                                    }
                                    int _15973;
                                    if (_10330)
                                    {
                                        _15973 = (_10180.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10356 = _10321 >= _10319;
                                        bool _10364;
                                        if (_10356)
                                        {
                                            _10364 = _10321 >= _10317.z;
                                        }
                                        else
                                        {
                                            _10364 = _10356;
                                        }
                                        int _15975;
                                        if (_10364)
                                        {
                                            _15975 = (_10180.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _15975 = (_10180.z > 0.0) ? 4 : 5;
                                        }
                                        _15973 = _15975;
                                    }
                                    float3 _15978;
                                    float3 _15983;
                                    if (_15973 == 0)
                                    {
                                        _15983 = float3(0.0, -1.0, 0.0);
                                        _15978 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _15979;
                                        float3 _15984;
                                        if (_15973 == 1)
                                        {
                                            _15984 = float3(0.0, -1.0, 0.0);
                                            _15979 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _15980;
                                            float3 _15985;
                                            if (_15973 == 2)
                                            {
                                                _15985 = float3(0.0, 0.0, 1.0);
                                                _15980 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10428 = _15973 == 3;
                                                float3 _15981;
                                                if (_10428)
                                                {
                                                    _15981 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _15981 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_15973 == 4));
                                                }
                                                _15985 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10428));
                                                _15980 = _15981;
                                            }
                                            _15984 = _15985;
                                            _15979 = _15980;
                                        }
                                        _15983 = _15984;
                                        _15978 = _15979;
                                    }
                                    float2 _10198 = float2(0.5) / _10129;
                                    float2 _10201 = _10136 + _10198;
                                    float2 _10207 = (_10136 + float2(0.03125)) - _10198;
                                    float _10214 = _9952 * fast::clamp(1.0 - (_3456 * 0.00048828125), 0.0, 1.0);
                                    int _15988;
                                    if (_10214 > 0.300000011920928955078125)
                                    {
                                        _15988 = 1;
                                    }
                                    else
                                    {
                                        _15988 = (_10214 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10227 = max(1, (_328._m18 / _15988));
                                    float _15990;
                                    _15990 = 0.0;
                                    float _10301;
                                    for (int _15989 = 0; _15989 < _10227; _15990 = _10301, _15989++)
                                    {
                                        float3 _10273 = _10180 + (((_15978 * ((_8612 * _2551[_15989].x) - (_8610 * _2551[_15989].y))) - (_15983 * ((_8610 * _2551[_15989].x) + (_8612 * _2551[_15989].y)))) * _10158);
                                        float3 _10445 = abs(_10273);
                                        float _10447 = _10445.x;
                                        float _10449 = _10445.y;
                                        bool _10450 = _10447 >= _10449;
                                        bool _10458;
                                        if (_10450)
                                        {
                                            _10458 = _10447 >= _10445.z;
                                        }
                                        else
                                        {
                                            _10458 = _10450;
                                        }
                                        float _15991;
                                        float _15996;
                                        float _16001;
                                        int _16006;
                                        if (_10458)
                                        {
                                            bool _10464 = _10273.x > 0.0;
                                            float _15992;
                                            if (_10464)
                                            {
                                                _15992 = -_10273.z;
                                            }
                                            else
                                            {
                                                _15992 = _10273.z;
                                            }
                                            _16006 = _10464 ? 0 : 1;
                                            _16001 = _10447;
                                            _15996 = -_10273.y;
                                            _15991 = _15992;
                                        }
                                        else
                                        {
                                            bool _10484 = _10449 >= _10447;
                                            bool _10492;
                                            if (_10484)
                                            {
                                                _10492 = _10449 >= _10445.z;
                                            }
                                            else
                                            {
                                                _10492 = _10484;
                                            }
                                            float _15993;
                                            float _15998;
                                            float _16003;
                                            int _16008;
                                            if (_10492)
                                            {
                                                bool _10498 = _10273.y > 0.0;
                                                float _15999;
                                                if (_10498)
                                                {
                                                    _15999 = _10273.z;
                                                }
                                                else
                                                {
                                                    _15999 = -_10273.z;
                                                }
                                                _16008 = _10498 ? 2 : 3;
                                                _16003 = _10449;
                                                _15998 = _15999;
                                                _15993 = _10273.x;
                                            }
                                            else
                                            {
                                                bool _10516 = _10273.z > 0.0;
                                                float _15995;
                                                if (_10516)
                                                {
                                                    _15995 = _10273.x;
                                                }
                                                else
                                                {
                                                    _15995 = -_10273.x;
                                                }
                                                _16008 = _10516 ? 4 : 5;
                                                _16003 = _10445.z;
                                                _15998 = -_10273.y;
                                                _15993 = _15995;
                                            }
                                            _16006 = _16008;
                                            _16001 = _16003;
                                            _15996 = _15998;
                                            _15991 = _15993;
                                        }
                                        float2 _10541 = (float2(_15991, _15996) / float2(2.0 * _16001)) + float2(0.5);
                                        _10541.y = 1.0 - _10541.y;
                                        float3 _10297 = float3(fast::clamp(_10136 + (_10541 * float2(0.03125)), _10201, _10207), _10186);
                                        float _16011;
                                        do
                                        {
                                            if (_16006 == 0)
                                            {
                                                _16011 = _2284.sample_compare(_2284Smplr, _10297.xy, _10186);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16006 == 1)
                                                {
                                                    _16011 = _2295.sample_compare(_2295Smplr, _10297.xy, _10186);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16006 == 2)
                                                    {
                                                        _16011 = _2306.sample_compare(_2306Smplr, _10297.xy, _10186);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16006 == 3)
                                                        {
                                                            _16011 = _2317.sample_compare(_2317Smplr, _10297.xy, _10186);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16006 == 4)
                                                            {
                                                                _16011 = _2328.sample_compare(_2328Smplr, _10297.xy, _10186);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16011 = _2335.sample_compare(_2335Smplr, _10297.xy, _10186);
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
                                        _10301 = _15990 + _16011;
                                    }
                                    _16028 = _15990 / float(_10227);
                                    break;
                                } while(false);
                                if (_16028 <= 0.0)
                                {
                                    _16123 = _15600;
                                    _16122 = _15597;
                                    break;
                                }
                                _16123 = _15600 + ((_10066 * _15970) * _16028);
                                _16122 = _15597 + (((_10066 * _16028) * _15159.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9966 + _3451), _15584)), _15583.w));
                                break;
                            } while(false);
                            _17129 = _16123;
                            _17128 = _16122;
                        }
                        else
                        {
                            _17129 = _15600;
                            _17128 = _15597;
                        }
                    }
                    float3 _15651;
                    do
                    {
                        float4 _10717 = _1404.sample(_1404Smplr, _3446._m7);
                        float3 _10725 = ((_10717.xyz * 2.0) - float3(1.0)) * _328._m15;
                        float _10643 = length(_10725);
                        if (_10643 == 0.0)
                        {
                            _15651 = _15600;
                            break;
                        }
                        float _10669 = _10643 * ((dot(_3446._m3, fast::normalize(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz) * _10725)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10669 == 0.0)
                        {
                            _15651 = _15600;
                            break;
                        }
                        float3 _10685 = (_3446._m0 * 0.0500000007450580596923828125) + float3(float(_328._m11) * 0.0005000000237487256526947021484375);
                        float3 _10740 = floor(_10685);
                        float3 _10743 = _10685 - _10740;
                        float3 _10751 = (_10743 * _10743) * (float3(3.0) - (_10743 * 2.0));
                        float3 _10825 = fract(_10740 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10834 = _10825 + float3(dot(_10825, _10825.yxz + float3(19.1900005340576171875)));
                        float _10836 = _10834.x;
                        float _10838 = _10834.y;
                        float _10841 = _10834.z;
                        float3 _10868 = fract((_10740 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10877 = _10868 + float3(dot(_10868, _10868.yxz + float3(19.1900005340576171875)));
                        float _10879 = _10877.x;
                        float _10881 = _10877.y;
                        float _10884 = _10877.z;
                        float _10765 = _10751.x;
                        float3 _10911 = fract((_10740 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10920 = _10911 + float3(dot(_10911, _10911.yxz + float3(19.1900005340576171875)));
                        float _10922 = _10920.x;
                        float _10924 = _10920.y;
                        float _10927 = _10920.z;
                        float3 _10954 = fract((_10740 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _10963 = _10954 + float3(dot(_10954, _10954.yxz + float3(19.1900005340576171875)));
                        float _10965 = _10963.x;
                        float _10967 = _10963.y;
                        float _10970 = _10963.z;
                        float _10783 = _10751.z;
                        float3 _10997 = fract((_10740 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11006 = _10997 + float3(dot(_10997, _10997.yxz + float3(19.1900005340576171875)));
                        float _11008 = _11006.x;
                        float _11010 = _11006.y;
                        float _11013 = _11006.z;
                        float3 _11040 = fract((_10740 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11049 = _11040 + float3(dot(_11040, _11040.yxz + float3(19.1900005340576171875)));
                        float _11051 = _11049.x;
                        float _11053 = _11049.y;
                        float _11056 = _11049.z;
                        float3 _11083 = fract((_10740 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11092 = _11083 + float3(dot(_11083, _11083.yxz + float3(19.1900005340576171875)));
                        float _11094 = _11092.x;
                        float _11096 = _11092.y;
                        float _11099 = _11092.z;
                        float3 _11126 = fract((_10740 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11135 = _11126 + float3(dot(_11126, _11126.yxz + float3(19.1900005340576171875)));
                        float _11137 = _11135.x;
                        float _11139 = _11135.y;
                        float _11142 = _11135.z;
                        float _10820 = mix(mix(mix(dot(_10743, float3(-1.0) + (fract(float3((_10836 + _10838) * _10841, (_10836 + _10841) * _10838, (_10838 + _10841) * _10836)) * 2.0)), dot(_10743 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_10879 + _10881) * _10884, (_10879 + _10884) * _10881, (_10881 + _10884) * _10879)) * 2.0)), _10765), mix(dot(_10743 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10922 + _10924) * _10927, (_10922 + _10927) * _10924, (_10924 + _10927) * _10922)) * 2.0)), dot(_10743 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_10965 + _10967) * _10970, (_10965 + _10970) * _10967, (_10967 + _10970) * _10965)) * 2.0)), _10765), _10783), mix(mix(dot(_10743 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11008 + _11010) * _11013, (_11008 + _11013) * _11010, (_11010 + _11013) * _11008)) * 2.0)), dot(_10743 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11051 + _11053) * _11056, (_11051 + _11056) * _11053, (_11053 + _11056) * _11051)) * 2.0)), _10765), mix(dot(_10743 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11094 + _11096) * _11099, (_11094 + _11099) * _11096, (_11096 + _11099) * _11094)) * 2.0)), dot(_10743 - float3(1.0), float3(-1.0) + (fract(float3((_11137 + _11139) * _11142, (_11137 + _11142) * _11139, (_11139 + _11142) * _11137)) * 2.0)), _10765), _10783), _10751.y);
                        _15651 = _15600 + fast::max(float3(0.0), ((_9049 + _15600) * _10669) * fast::clamp(powr(1.019999980926513671875 - abs(_10820), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11187 = (_1002._m7 & 112) != int(0u);
                    bool _11191 = (_1002._m7 & 8) != int(0u);
                    bool _11194 = _1002._m14 != 0;
                    float3 _15653;
                    float3 _15654;
                    _15654 = _15651;
                    _15653 = _15597;
                    float3 _17142;
                    float3 _17143;
                    float _17288;
                    float _15883;
                    for (int _15652 = 0; _15652 < _328._m27; _15883 = _17288, _15654 = _17143, _15653 = _17142, _15652++)
                    {
                        float3 _11214 = fast::normalize(_328._m2 * float4(_328._m29[_15652]._m0.xyz, 0.0)).xyz;
                        float _11218 = dot(_11214, _15584);
                        float _15851;
                        if ((_11187 || _11191) || _11194)
                        {
                            _15851 = abs(_11218);
                        }
                        else
                        {
                            _15851 = fast::max(0.0, _11218);
                        }
                        if (_15851 <= 0.0)
                        {
                            _17288 = _15883;
                            _17143 = _15654;
                            _17142 = _15653;
                            continue;
                        }
                        float _15899;
                        if (_328._m29[_15652]._m5 > 0.0)
                        {
                            float _11333 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15652]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                            if (_11333 <= 0.0)
                            {
                                _17288 = _15883;
                                _17143 = _15654;
                                _17142 = _15653;
                                continue;
                            }
                            _15899 = _11333;
                        }
                        else
                        {
                            _15899 = 1.0;
                        }
                        float _15878;
                        do
                        {
                            if (_328._m29[_15652]._m3 == 0)
                            {
                                _15878 = 1.0;
                                break;
                            }
                            float2 _11385 = float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy);
                            bool _15870;
                            float _15879;
                            int _15854 = 0;
                            for (;;)
                            {
                                if (_15854 < _328._m29[_15652]._m3)
                                {
                                    int _11468 = _15854 / 4;
                                    int _11470 = spvSMod(_15854, 4);
                                    float4 _11486 = _328._m29[_15652]._m7[_15854] * float4(_3446._m0 + (_8995 * _328._m29[_15652]._m2[_11468][_11470]), 1.0);
                                    float _11489 = _11486.x * 0.5;
                                    float _11490 = _11489 + 0.5;
                                    float _11493 = _11486.y * 0.5;
                                    float _11494 = 0.5 - _11493;
                                    float _11496 = _11486.z;
                                    float3 _11497 = float3(_11490, _11494, _11496);
                                    float _11513 = _11385.x * 2.0;
                                    float _11514 = fast::min(fast::min(_11490, _11494), fast::min(0.5 - _11489, _11493 + 0.5)) - _11513;
                                    if ((isunordered(_11514, 0.0) || _11514 < 0.0))
                                    {
                                        _15854++;
                                        continue;
                                    }
                                    float _11562 = float(_328._m29[_15652]._m4 + _15854);
                                    int _15855;
                                    float _15856;
                                    _15856 = 0.0;
                                    _15855 = -1;
                                    float _15877;
                                    for (; _15855 <= 1; _15856 = _15877, _15855++)
                                    {
                                        _15877 = _15856;
                                        for (int _15875 = -1; _15875 <= 1; )
                                        {
                                            float4 _11589 = float4(_11497.xy + (float2(float(_15855), float(_15875)) * _11385), _11562, _11496);
                                            _15877 += _1854.sample_compare(_1854Smplr, _11589.xy, uint(rint(_11589.z)), _11496);
                                            _15875++;
                                            continue;
                                        }
                                    }
                                    float _11603 = _15856 * 0.111111111938953399658203125;
                                    int _11534 = _15854 + 1;
                                    bool _11540 = _328._m29[_15652]._m6 > 0.0;
                                    float _15857;
                                    if ((_11534 == _328._m29[_15652]._m3) && _11540)
                                    {
                                        _15857 = mix(1.0, _11603, fast::clamp(_11514 / _328._m29[_15652]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15857 = _11603;
                                    }
                                    float _11410 = _11514 * 10.0;
                                    bool _11412 = _11410 < 1.0;
                                    bool _11419;
                                    if (_11412)
                                    {
                                        _11419 = _11534 < _328._m29[_15652]._m3;
                                    }
                                    else
                                    {
                                        _11419 = _11412;
                                    }
                                    float _15867;
                                    if (_11419)
                                    {
                                        float4 _11628 = _328._m29[_15652]._m7[_11534] * float4(_3446._m0 + (_8995 * _328._m29[_15652]._m2[_11534 / 4][spvSMod(_11534, 4)]), 1.0);
                                        float _11631 = _11628.x * 0.5;
                                        float _11632 = _11631 + 0.5;
                                        float _11635 = _11628.y * 0.5;
                                        float _11636 = 0.5 - _11635;
                                        float _11638 = _11628.z;
                                        float3 _11639 = float3(_11632, _11636, _11638);
                                        float _11656 = fast::min(fast::min(_11632, _11636), fast::min(0.5 - _11631, _11635 + 0.5)) - _11513;
                                        float _15868;
                                        if (_11656 >= 0.0)
                                        {
                                            float _11704 = float(_328._m29[_15652]._m4 + _11534);
                                            int _15862;
                                            float _15863;
                                            _15863 = 0.0;
                                            _15862 = -1;
                                            float _15874;
                                            for (; _15862 <= 1; _15863 = _15874, _15862++)
                                            {
                                                _15874 = _15863;
                                                for (int _15872 = -1; _15872 <= 1; )
                                                {
                                                    float4 _11731 = float4(_11639.xy + (float2(float(_15862), float(_15872)) * _11385), _11704, _11638);
                                                    _15874 += _1854.sample_compare(_1854Smplr, _11731.xy, uint(rint(_11731.z)), _11638);
                                                    _15872++;
                                                    continue;
                                                }
                                            }
                                            float _11745 = _15863 * 0.111111111938953399658203125;
                                            float _15864;
                                            if (((_15854 + 2) == _328._m29[_15652]._m3) && _11540)
                                            {
                                                _15864 = mix(1.0, _11745, fast::clamp(_11656 / _328._m29[_15652]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15864 = _11745;
                                            }
                                            _15868 = mix(_15864, _15857, _11410);
                                        }
                                        else
                                        {
                                            float _15869;
                                            if (_11540)
                                            {
                                                _15869 = mix(1.0, _15857, _11410);
                                            }
                                            else
                                            {
                                                _15869 = _15857;
                                            }
                                            _15868 = _15869;
                                        }
                                        _15867 = _15868;
                                    }
                                    else
                                    {
                                        _15867 = _15857;
                                    }
                                    _15879 = _15867;
                                    _15870 = true;
                                    break;
                                }
                                else
                                {
                                    _15879 = _15883;
                                    _15870 = false;
                                    break;
                                }
                            }
                            if (_15870)
                            {
                                _15878 = _15879;
                                break;
                            }
                            _15878 = 1.0;
                            break;
                        } while(false);
                        float _11260 = _15899 * _15878;
                        if (_11260 <= 0.0)
                        {
                            _17288 = _15878;
                            _17143 = _15654;
                            _17142 = _15653;
                            continue;
                        }
                        float3 _11765 = (_328._m29[_15652]._m1.xyz * _328._m29[_15652]._m1.w) * _328._m13;
                        float3 _11778 = powr(fast::max(mix(float3(dot(_11765, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _11765, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17288 = _15878;
                        _17143 = _15654 + ((_11778 * _15851) * _11260);
                        _17142 = _15653 + (((_11778 * _11260) * _15159.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11214 + _3451), _15584)), _15583.w));
                    }
                    _15661 = _15653;
                    _15656 = _15654;
                    _15655 = _9049;
                }
                else
                {
                    _15661 = float3(0.0);
                    _15656 = float3(0.0);
                    _15655 = float3(0.0);
                }
                float3 _15670;
                float3 _15671;
                float3 _15672;
                if (_8598 > 0.0)
                {
                    float3 _8636 = float3(_8598);
                    bool _11830;
                    if (_3466)
                    {
                        _11830 = (_1002._m7 & 120) == 0;
                    }
                    else
                    {
                        _11830 = _3466;
                    }
                    float3 _11833 = fast::normalize(_3446._m1);
                    float3 _15658;
                    _15658 = float3(0.0);
                    float3 _17144;
                    for (int _15657 = 0; _15657 < _328._m27; _15658 = _17144, _15657++)
                    {
                        float _11846 = dot(_328._m29[_15657]._m0.xyz, _11833);
                        float _15829;
                        if (_11830)
                        {
                            _15829 = fast::max(0.0, _11846);
                        }
                        else
                        {
                            _15829 = abs(_11846);
                        }
                        if (_15829 <= 0.0)
                        {
                            _17144 = _15658;
                            continue;
                        }
                        float _15831;
                        if (_328._m29[_15657]._m5 > 0.0)
                        {
                            _15831 = mix(1.0, _1739.sample(_1739Smplr, (((_3446._m0.xy + (_328._m41.xy * (_328._m41.z - _3446._m0.z))) - _328._m40.xy) * _328._m40.zw), level(0.0)).x, _328._m29[_15657]._m5 * fast::clamp(1.0 - ((_3446._m0.z - _328._m41.z) * _328._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15831 = 1.0;
                        }
                        float _15844;
                        if (_15831 > 0.0)
                        {
                            float _15834;
                            do
                            {
                                int _11962 = _328._m29[_15657]._m3 - 1;
                                if (_11962 < 0)
                                {
                                    _15834 = 1.0;
                                    break;
                                }
                                float4 _12043 = _328._m29[_15657]._m7[_11962] * float4(_3446._m0 + (_11833 * _328._m29[_15657]._m2[_11962 / 4][spvSMod(_11962, 4)]), 1.0);
                                float _12046 = _12043.x * 0.5;
                                float _12047 = _12046 + 0.5;
                                float _12050 = _12043.y * 0.5;
                                float _12051 = 0.5 - _12050;
                                float _12053 = _12043.z;
                                float _12071 = fast::min(fast::min(_12047, _12051), fast::min(0.5 - _12046, _12050 + 0.5)) - ((float2(1.0) / float2(int3(_1854.get_width(), _1854.get_height(), _1854.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12071, 0.0) || _12071 < 0.0))
                                {
                                    _15834 = 1.0;
                                    break;
                                }
                                float4 _11998 = float4(_12047, _12051, float(_328._m29[_15657]._m4 + _11962), _12053);
                                float _12000 = _1854.sample_compare(_1854Smplr, _11998.xy, uint(rint(_11998.z)), _12053);
                                float _15833;
                                if (_328._m29[_15657]._m6 > 0.0)
                                {
                                    _15833 = mix(1.0, _12000, fast::clamp(_12071 / _328._m29[_15657]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15833 = _12000;
                                }
                                _15834 = _15833;
                                break;
                            } while(false);
                            _15844 = _15831 * _15834;
                        }
                        else
                        {
                            _15844 = _15831;
                        }
                        float3 _12093 = (_328._m29[_15657]._m1.xyz * _328._m29[_15657]._m1.w) * _328._m13;
                        _17144 = _15658 + ((powr(fast::max(mix(float3(dot(_12093, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12093, float3(_328._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15829) * _15844);
                    }
                    _15672 = mix(_15655, _3446._m9, _8636);
                    _15671 = mix(_15656, _3446._m10 + _15658, _8636);
                    _15670 = _15661 * (1.0 - _8598);
                }
                else
                {
                    _15672 = _15655;
                    _15671 = _15656;
                    _15670 = _15661;
                }
                float _15720;
                do
                {
                    if (_328._m43.x <= 0.0)
                    {
                        _15720 = 1.0;
                        break;
                    }
                    float4 _12133 = _328._m42 * float4(_3446._m0, 1.0);
                    float _12135 = _12133.w;
                    if (_12135 > 0.0)
                    {
                        float2 _12152 = float2(((_12133.x / _12135) * 0.5) + 0.5, 0.5 - ((_12133.y / _12135) * 0.5));
                        bool _12155 = all(_12152 >= float2(0.0));
                        bool _12161;
                        if (_12155)
                        {
                            _12161 = all(_12152 <= float2(1.0));
                        }
                        else
                        {
                            _12161 = _12155;
                        }
                        if (_12161)
                        {
                            float4 _12165 = _1487.sample(_1487Smplr, _12152, level(0.0));
                            if (abs(_12165.y - _12135) < ((0.02999999932944774627685546875 * _12135) + 0.0500000007450580596923828125))
                            {
                                _15720 = _12165.x;
                                break;
                            }
                        }
                    }
                    float _15719;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _15719 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _15719 = gl_FragCoord.z;
                    }
                    float _12211 = (_328._m9.x * _328._m9.y) / ((_15719 * (_328._m9.y - _328._m9.x)) + _328._m9.x);
                    float4 _12220 = _1487.sample(_1487Smplr, (gl_FragCoord.xy / float2(_328._m0.zw)), level(0.0));
                    if (abs(_12220.y - _12211) < ((0.02999999932944774627685546875 * _12211) + 0.0500000007450580596923828125))
                    {
                        _15720 = _12220.x;
                        break;
                    }
                    _15720 = 1.0;
                    break;
                } while(false);
                float4 _3737 = out.m_3440;
                float3 _12257 = powr(fast::max((powr(fast::max(_3737.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_15672 * (1.0 - (in.m_3382 * _328._m16))) * _15720) + _15671, float3(_1002._m19))) + (_15670 * _1002._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3440.x = _12257.x;
                out.m_3440.y = _12257.y;
                out.m_3440.z = _12257.z;
            }
            if ((_1002._m14 & 262144) == 262144)
            {
                float4 _3763 = out.m_3440;
                float3 _3765 = _3763.xyz + (_15455.xyz * _1002._m20);
                out.m_3440.x = _3765.x;
                out.m_3440.y = _3765.y;
                out.m_3440.z = _3765.z;
            }
            float4 _3773 = out.m_3440;
            float4 _15827;
            do
            {
                float _12390 = _328._m6.w * _328._m34;
                float3 _12464 = transpose(float3x3(_328._m2[0].xyz, _328._m2[1].xyz, _328._m2[2].xyz)) * _328._m2[3].xyz;
                float3 _12465 = -_12464;
                float _12417 = _12465.z;
                float _12421 = fast::min(_12417, _3446._m0.z);
                float _12425 = fast::max(_12417, _3446._m0.z);
                float _12428 = _12425 - _12421;
                float _15804;
                if (_12428 > 1.0)
                {
                    _15804 = ((fast::min(_12425, _328._m35) - fast::min(_12421, _328._m35)) + (_328._m37 * (exp((-fast::max(fast::max(_12421, _328._m35) - _328._m35, 0.0)) / _328._m37) - exp((-fast::max(fast::max(_12425, _328._m35) - _328._m35, 0.0)) / _328._m37)))) / _12428;
                }
                else
                {
                    _15804 = exp((-fast::max((0.5 * (_12421 + _12425)) - _328._m35, 0.0)) / _328._m37);
                }
                float _12404 = _12390 * smoothstep(_328._m7.x, fast::max(_328._m7.y, _328._m7.x + 1.0), _3456 * mix(_15804, 1.0, _328._m36));
                float _15809;
                do
                {
                    if (_328._m6.w <= 0.0)
                    {
                        _15809 = 0.0;
                        break;
                    }
                    float _15805;
                    do
                    {
                        if (_328._m28.y <= 0.0)
                        {
                            _15805 = 0.0;
                            break;
                        }
                        _15805 = smoothstep(_328._m28.x, fast::max(_328._m28.y, _328._m28.x + 1.0), distance(_12465, _3446._m0));
                        break;
                    } while(false);
                    float _15808;
                    do
                    {
                        if (_328._m7.w <= 0.0)
                        {
                            _15808 = 0.0;
                            break;
                        }
                        float _15807;
                        _15807 = 0.0;
                        for (int _15806 = 0; _15806 < 16; )
                        {
                            float2 _12632 = mix(_12465.xy, _3446._m0.xy, float2((float(_15806) + 0.5) * 0.0625));
                            float2 _12643 = fast::min(_12632 - _328._m8.xy, _328._m8.zw - _12632);
                            _15807 += (1.0 - smoothstep(0.0, _328._m7.w, fast::min(_12643.x, _12643.y)));
                            _15806++;
                            continue;
                        }
                        _15808 = 1.0 - exp(-(((_15807 * 0.375) * distance(_12465.xy, _3446._m0.xy)) / _328._m7.w));
                        break;
                    } while(false);
                    _15809 = _328._m6.w * fast::max(_15805, _15808);
                    break;
                } while(false);
                float _15816;
                if ((_1002._m14 & 16777216) == 16777216)
                {
                    _15816 = 1.0 - smoothstep(_1002._m24, _1002._m25, _3456);
                }
                else
                {
                    _15816 = 1.0;
                }
                if ((_1002._m14 & 67108864) == 67108864)
                {
                    float3 _12299 = mix(_3773.xyz, _328._m6.xyz, float3(_12404));
                    float4 _15406;
                    _15406.x = _12299.x;
                    _15406.y = _12299.y;
                    _15406.z = _12299.z;
                    float3 _12683 = fast::normalize(_3446._m0 + _12464);
                    float4 _12717 = _901.sample(_901Smplr, float3(-_12683.x, _12683.yz));
                    float _12740 = fast::max(dot(_12683, _328._m31.xyz), 0.0);
                    float _12744 = 1.0 - abs(_12683.z);
                    float _15822;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15822 = 0.0;
                            break;
                        }
                        float3 _12799 = fast::normalize(_12683);
                        float _12801 = _12799.z;
                        float _15821;
                        if (_12801 > 0.0)
                        {
                            _15821 = fast::clamp((fast::max(_328._m35 - _12417, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12417, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_12801 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15821 = 1.0;
                        }
                        _15822 = (_12390 * (1.0 - smoothstep(0.0, _328._m7.z, _12801))) * mix(_15821, 1.0, _328._m36);
                        break;
                    } while(false);
                    _15827 = float4(mix(_15406.xyz, mix((_12717.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12740 * _12740) * _12740) * _12740) * _12744) * _12744) + (0.5 * powr(_12740, 64.0)))), _328._m6.xyz, float3(fast::max(_15822, _328._m6.w * _328._m30.w))), float3(_15809)), _3773.w * _15816);
                    break;
                }
                float4 _15828;
                if (_1002._m26 < 0.0)
                {
                    if (_15816 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _12340 = mix(_3773.xyz, _328._m6.xyz, float3(_12404));
                    float4 _15428 = _3773;
                    _15428.x = _12340.x;
                    _15428.y = _12340.y;
                    _15428.z = _12340.z;
                    float3 _12884 = fast::normalize(_3446._m0 + _12464);
                    float4 _12918 = _901.sample(_901Smplr, float3(-_12884.x, _12884.yz));
                    float _12941 = fast::max(dot(_12884, _328._m31.xyz), 0.0);
                    float _12945 = 1.0 - abs(_12884.z);
                    float _15818;
                    do
                    {
                        if (_328._m7.z <= 0.0)
                        {
                            _15818 = 0.0;
                            break;
                        }
                        float3 _13000 = fast::normalize(_12884);
                        float _13002 = _13000.z;
                        float _15817;
                        if (_13002 > 0.0)
                        {
                            _15817 = fast::clamp((fast::max(_328._m35 - _12417, 0.0) + (_328._m37 * exp((-fast::max(fast::max(_12417, _328._m35) - _328._m35, 0.0)) / _328._m37))) / (_13002 * _328._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15817 = 1.0;
                        }
                        _15818 = (_12390 * (1.0 - smoothstep(0.0, _328._m7.z, _13002))) * mix(_15817, 1.0, _328._m36);
                        break;
                    } while(false);
                    float3 _12353 = mix(_15428.xyz, mix((_12918.xyz * _328._m30.xyz) + (_328._m33.xyz * ((((((_12941 * _12941) * _12941) * _12941) * _12945) * _12945) + (0.5 * powr(_12941, 64.0)))), _328._m6.xyz, float3(fast::max(_15818, _328._m6.w * _328._m30.w))), float3(_15809));
                    float4 _15441 = _15428;
                    _15441.x = _12353.x;
                    _15441.y = _12353.y;
                    _15441.z = _12353.z;
                    _15828 = _15441;
                }
                else
                {
                    _15828 = mix(float4(_1002._m26, _1002._m26, _1002._m26, _1002._m27), _3773, float4(((1.0 - _12404) * (1.0 - _15809)) * _15816));
                }
                _15827 = _15828;
                break;
            } while(false);
            out.m_3440 = _15827;
        }
        if (_328._m26 == 1)
        {
            float3 _16627;
            do
            {
                int3 _13129 = clamp(int3(floor(((_3446._m0 - _328._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_328._m5._m3.xyz) - int3(1));
                int _13156 = (((((_13129.z * int(_328._m5._m3.y)) + _13129.y) * int(_328._m5._m3.x)) + _13129.x) * 2) + 1;
                if (_1330._m0[_13156] < 3)
                {
                    _16627 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1330._m0[_13156] < 6)
                    {
                        _16627 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1330._m0[_13156] < 9)
                        {
                            _16627 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16627 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3440.x = _16627.x;
            out.m_3440.y = _16627.y;
            out.m_3440.z = _16627.z;
        }
        break;
    } while(false);
    return out;
}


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

struct _259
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

struct _326
{
    float4 _m0;
    float4 _m1;
    float4 _m2;
    float4 _m3;
};

struct _331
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

struct _333
{
    int4 _m0;
    float4x4 _m1;
    float4x4 _m2;
    float4x4 _m3;
    float4x4 _m4;
    _326 _m5;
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
    _331 _m29[2];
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

struct _1036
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

struct _1381
{
    int _m0[1];
};

struct _1398
{
    int _m0[1];
};

struct _2842
{
    float4 _m0;
    float4 _m1;
    float2 _m2;
};

struct _2844
{
    int _m0;
    _2842 _m1[1];
};

struct _2874
{
    int _m0;
    _2842 _m1[1];
};

struct _2881
{
    uint4 _m0[4];
    float _m1;
};

constant float _15619 = {};
constant float3 _15628 = {};
constant float4 _15653 = {};
constant float4 _17536 = {};

constant spvUnsafeArray<float2, 16> _2461 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3450 [[color(0)]];
    float m_3409 [[color(1)]];
};

struct main0_in
{
    float3 m_3456_m0 [[user(locn0)]];
    float3 m_3456_m1 [[user(locn1)]];
    float3 m_3456_m2 [[user(locn2)]];
    float3 m_3456_m3 [[user(locn3)]];
    float3 m_3456_m4 [[user(locn4)]];
    float3 m_3456_m5 [[user(locn5)]];
    float2 m_3456_m6 [[user(locn6)]];
    float3 m_3456_m7 [[user(locn7)]];
    float4 m_3456_m8 [[user(locn8)]];
    float3 m_3456_m9 [[user(locn9)]];
    float3 m_3456_m10 [[user(locn10)]];
    float m_3456_m11 [[user(locn11)]];
    float m_3414 [[user(locn12), flat]];
    float m_3294 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _333& _335 [[buffer(0)]], constant _2881& _2883 [[buffer(1)]], constant _1036& _1038 [[buffer(2)]], const device _2844& _2846 [[buffer(3)]], const device _2874& _2876 [[buffer(4)]], const device _1381& _1383 [[buffer(5)]], const device _1398& _1400 [[buffer(6)]], texture2d_array<float> _1013 [[texture(0)]], depth2d<float> _2194 [[texture(1)]], depth2d<float> _2205 [[texture(2)]], depth2d<float> _2216 [[texture(3)]], depth2d<float> _2227 [[texture(4)]], depth2d<float> _2238 [[texture(5)]], depth2d<float> _2245 [[texture(6)]], texture3d<float> _1457 [[texture(7)]], texture3d<float> _1472 [[texture(8)]], texturecube<float> _908 [[texture(9)]], texture2d<float> _1175 [[texture(10)]], texture2d<float> _1179 [[texture(11)]], depth2d_array<float> _1764 [[texture(12)]], texture2d<float> _1649 [[texture(13)]], sampler _1013Smplr [[sampler(0)]], sampler _2194Smplr [[sampler(1)]], sampler _2205Smplr [[sampler(2)]], sampler _2216Smplr [[sampler(3)]], sampler _2227Smplr [[sampler(4)]], sampler _2238Smplr [[sampler(5)]], sampler _2245Smplr [[sampler(6)]], sampler _1457Smplr [[sampler(7)]], sampler _1472Smplr [[sampler(8)]], sampler _908Smplr [[sampler(9)]], sampler _1175Smplr [[sampler(10)]], sampler _1179Smplr [[sampler(11)]], sampler _1764Smplr [[sampler(12)]], sampler _1649Smplr [[sampler(13)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _259 _3456 = {};
    _3456._m0 = in.m_3456_m0;
    _3456._m1 = in.m_3456_m1;
    _3456._m2 = in.m_3456_m2;
    _3456._m3 = in.m_3456_m3;
    _3456._m4 = in.m_3456_m4;
    _3456._m5 = in.m_3456_m5;
    _3456._m6 = in.m_3456_m6;
    _3456._m7 = in.m_3456_m7;
    _3456._m8 = in.m_3456_m8;
    _3456._m9 = in.m_3456_m9;
    _3456._m10 = in.m_3456_m10;
    _3456._m11 = in.m_3456_m11;
    do
    {
        out.m_3409 = gl_FragCoord.z;
        bool _3416 = in.m_3414 > 0.0;
        bool _3425;
        if (_3416)
        {
            _3425 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < in.m_3414;
        }
        else
        {
            _3425 = _3416;
        }
        if (_3425)
        {
            discard_fragment();
        }
        bool _3430 = in.m_3414 < 0.0;
        bool _3440;
        if (_3430)
        {
            _3440 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + in.m_3414);
        }
        else
        {
            _3440 = _3430;
        }
        if (_3440)
        {
            discard_fragment();
        }
        if (_335._m25 != 0)
        {
            out.m_3450 = float4(1.0);
            break;
        }
        float3 _3461 = fast::normalize(-_3456._m2);
        float _3466 = length(_3456._m2);
        bool _3476 = _1038._m14 == 0;
        if (_3476)
        {
            float3 _3914 = float3(_3456._m6, 0.0);
            float4 _3915 = _1013.sample(_1013Smplr, _3914.xy, uint(rint(_3914.z)));
            float4 _16396;
            do
            {
                if (int3(_1013.get_width(), _1013.get_height(), _1013.get_array_size()).z < 4)
                {
                    _16396 = float4(0.0);
                    break;
                }
                float3 _3932 = float3(_3456._m6, 3.0);
                _16396 = _1013.sample(_1013Smplr, _3932.xy, uint(rint(_3932.z)));
                break;
            } while(false);
            float3 _3496 = _3915.xyz * (1.0 - _16396.w);
            _3915.x = _3496.x;
            _3915.y = _3496.y;
            _3915.z = _3496.z;
            float3 _3515 = _3915.xyz + ((_1038._m34[0] * _16396.x).xyz * _16396.w);
            float4 _14989 = _3915;
            _14989.x = _3515.x;
            _14989.y = _3515.y;
            _14989.z = _3515.z;
            float3 _3534 = _14989.xyz + ((_1038._m34[1] * _16396.y).xyz * _16396.w);
            float4 _14997 = _14989;
            _14997.x = _3534.x;
            _14997.y = _3534.y;
            _14997.z = _3534.z;
            float3 _3553 = _14997.xyz + ((_1038._m34[2] * _16396.z).xyz * _16396.w);
            float4 _15005 = _14997;
            _15005.x = _3553.x;
            _15005.y = _3553.y;
            _15005.z = _3553.z;
            float4 _16400;
            if (_335._m26 == 2)
            {
                float3 _16398;
                do
                {
                    int3 _3995 = clamp(int3(floor(((_3456._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4022 = (((((_3995.z * int(_335._m5._m3.y)) + _3995.y) * int(_335._m5._m3.x)) + _3995.x) * 2) + 1;
                    if (_1383._m0[_4022] < 3)
                    {
                        _16398 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1383._m0[_4022] < 6)
                        {
                            _16398 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1383._m0[_4022] < 9)
                            {
                                _16398 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16398 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _3944 = _16398 * (0.5 + dot(_15005.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15014 = _15005;
                _15014.x = _3944.x;
                _15014.y = _3944.y;
                _15014.z = _3944.z;
                _16400 = _15014;
            }
            else
            {
                _16400 = _15005;
            }
            out.m_3450 = _16400 * _3456._m8;
            float _4059 = fast::clamp((_3466 - _335._m17) * 0.0078125, 0.0, 1.0);
            float3 _16523;
            float3 _16524;
            float3 _16529;
            float4 _16544;
            float3 _16548;
            if (_4059 < 1.0)
            {
                float4 _16451;
                float3 _16452;
                if ((_1038._m14 & 131072) == 131072)
                {
                    _16452 = fast::normalize(_3456._m3);
                    _16451 = float4(_16400.xyz, powr(1.0 + _1038._m11, 4.0));
                }
                else
                {
                    float3 _4191 = float3(_3456._m6, 1.0);
                    float3 _4202 = float3(_1038._m9, _1038._m9, 1.0);
                    float3 _4227 = float3(_3456._m6, 2.0);
                    float4 _4228 = _1013.sample(_1013Smplr, _4227.xy, uint(rint(_4227.z)));
                    float3 _4233 = _4228.xyz * _1038._m10;
                    float4 _15020;
                    _15020.x = _4233.x;
                    _15020.y = _4233.y;
                    _15020.z = _4233.z;
                    float2 _4260;
                    _4260.x = _1013.calculate_clamped_lod(_1013Smplr, _3456._m6);
                    _4260.y = _1013.calculate_unclamped_lod(_1013Smplr, _3456._m6);
                    float _4282 = powr(1.0 + (_1038._m11 * _4228.w), 4.0);
                    _16452 = fast::normalize(float3x3(_3456._m4, _3456._m5, _3456._m3) * (((_1013.sample(_1013Smplr, _4191.xy, uint(rint(_4191.z))).xyz * 2.0) - float3(1.0)) * _4202));
                    _16451 = float4(_15020.xyz * powr((_4282 + 8.0) / (powr(1.0 + _1038._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4282 * fast::min(1.0 / (1.0 + (_4282 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4191.xy, uint(rint(_4191.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4202), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4282 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _4191.xy, uint(rint(_4191.z)), level(fast::max(1.0, _4260.x))).xyz * 2.0) - float3(1.0)) * _4202), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4353 = powr(fast::max(_16451.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15035 = _16451;
                _15035.x = _4353.x;
                _15035.y = _4353.y;
                _15035.z = _4353.z;
                float _4361 = fract(sin(dot(_3456._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4071 = sin(_4361);
                float _4073 = cos(_4361);
                float3 _4476 = fast::normalize(_3456._m1);
                float _4497 = 0.5 * _4476.z;
                float4 _4535 = _1472.sample(_1472Smplr, _3456._m7);
                float4 _4542 = _1472.sample(_1472Smplr, _3456._m7);
                float _4507 = fast::max(0.25, _4535.y) * (1.0 - (_4542.x * _335._m16));
                float3 _16454;
                _16454 = float3(0.0);
                for (int _16453 = 0; _16453 < _335._m27; )
                {
                    float3 _4595 = (_335._m29[_16453]._m1.xyz * _335._m29[_16453]._m1.w) * _335._m13;
                    _16454 += (powr(fast::max(mix(float3(dot(_4595, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4595, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16453]._m0.z, 0.0));
                    _16453++;
                    continue;
                }
                float3 _4530 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _4476, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _4507, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4497)) + (((_16454 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4507), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4497));
                float3 _16466;
                float3 _16469;
                if (_335._m23 == 0)
                {
                    int3 _4636 = clamp(int3(floor(((_3456._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _4657 = ((((_4636.z * int(_335._m5._m3.y)) + _4636.y) * int(_335._m5._m3.x)) + _4636.x) * 2;
                    int _4663 = _4657 + 1;
                    float3 _16467;
                    float3 _16470;
                    _16470 = float3(0.0);
                    _16467 = float3(0.0);
                    float3 _17076;
                    float3 _17077;
                    for (int _16455 = 0; _16455 < _1383._m0[_4663]; _16470 = _17077, _16467 = _17076, _16455++)
                    {
                        int _4406 = _1383._m0[_4657] + _16455;
                        do
                        {
                            float3 _4700 = _2846._m1[_1400._m0[_4406]]._m0.xyz - _3456._m0;
                            float _4709 = fast::clamp(1.0 - (length(_4700) / _2846._m1[_1400._m0[_4406]]._m0.w), 0.0, 1.0);
                            if (_4709 <= 0.0)
                            {
                                _17077 = _16470;
                                _17076 = _16467;
                                break;
                            }
                            float3 _4723 = fast::normalize(_335._m2 * float4(_4700, 0.0)).xyz;
                            float _4738 = dot(_4723, _16452);
                            float _16924;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m14 != 0))
                            {
                                _16924 = abs(_4738);
                            }
                            else
                            {
                                _16924 = fast::max(0.0, _4738);
                            }
                            if ((_4709 * _16924) <= 0.0)
                            {
                                _17077 = _16470;
                                _17076 = _16467;
                                break;
                            }
                            float3 _4810 = (_2846._m1[_1400._m0[_4406]]._m1.xyz * _2846._m1[_1400._m0[_4406]]._m1.w) * _335._m13;
                            float3 _4823 = powr(fast::max(mix(float3(dot(_4810, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4810, float3(_335._m14)) * _4709, float3(0.0)), float3(2.2000000476837158203125));
                            float _16982;
                            do
                            {
                                if (_2846._m1[_1400._m0[_4406]]._m2.x < 0.0)
                                {
                                    _16982 = 1.0;
                                    break;
                                }
                                float2 _4886 = float2(int2(_2194.get_width(), _2194.get_height()));
                                float2 _4893 = _2846._m1[_1400._m0[_4406]]._m2 / _4886;
                                float3 _4903 = _3456._m0 - _2846._m1[_1400._m0[_4406]]._m0.xyz;
                                float _4915 = ((_2846._m1[_1400._m0[_4406]]._m0.w * 3.0) * (length(_4903) / _2846._m1[_1400._m0[_4406]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _4937 = (_3456._m0 + ((_3456._m1 * _4915) * (1.0 - fast::max(dot(_3456._m1, fast::normalize(-_4903)), 0.0)))) - _2846._m1[_1400._m0[_4406]]._m0.xyz;
                                float _4943 = length(_4937) / _2846._m1[_1400._m0[_4406]]._m0.w;
                                float3 _5074 = abs(_4937);
                                float _5076 = _5074.x;
                                float _5078 = _5074.y;
                                bool _5079 = _5076 >= _5078;
                                bool _5087;
                                if (_5079)
                                {
                                    _5087 = _5076 >= _5074.z;
                                }
                                else
                                {
                                    _5087 = _5079;
                                }
                                int _16927;
                                if (_5087)
                                {
                                    _16927 = (_4937.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5113 = _5078 >= _5076;
                                    bool _5121;
                                    if (_5113)
                                    {
                                        _5121 = _5078 >= _5074.z;
                                    }
                                    else
                                    {
                                        _5121 = _5113;
                                    }
                                    int _16929;
                                    if (_5121)
                                    {
                                        _16929 = (_4937.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16929 = (_4937.z > 0.0) ? 4 : 5;
                                    }
                                    _16927 = _16929;
                                }
                                float3 _16932;
                                float3 _16937;
                                if (_16927 == 0)
                                {
                                    _16937 = float3(0.0, -1.0, 0.0);
                                    _16932 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16933;
                                    float3 _16938;
                                    if (_16927 == 1)
                                    {
                                        _16938 = float3(0.0, -1.0, 0.0);
                                        _16933 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16934;
                                        float3 _16939;
                                        if (_16927 == 2)
                                        {
                                            _16939 = float3(0.0, 0.0, 1.0);
                                            _16934 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5185 = _16927 == 3;
                                            float3 _16935;
                                            if (_5185)
                                            {
                                                _16935 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16935 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16927 == 4));
                                            }
                                            _16939 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5185));
                                            _16934 = _16935;
                                        }
                                        _16938 = _16939;
                                        _16933 = _16934;
                                    }
                                    _16937 = _16938;
                                    _16932 = _16933;
                                }
                                float2 _4955 = float2(0.5) / _4886;
                                float2 _4958 = _4893 + _4955;
                                float2 _4964 = (_4893 + float2(0.03125)) - _4955;
                                float _4971 = _4709 * fast::clamp(1.0 - (_3466 * 0.00048828125), 0.0, 1.0);
                                int _16942;
                                if (_4971 > 0.300000011920928955078125)
                                {
                                    _16942 = 1;
                                }
                                else
                                {
                                    _16942 = (_4971 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _4984 = max(1, (_335._m18 / _16942));
                                float _16944;
                                _16944 = 0.0;
                                float _5058;
                                for (int _16943 = 0; _16943 < _4984; _16944 = _5058, _16943++)
                                {
                                    float3 _5030 = _4937 + (((_16932 * ((_4073 * _2461[_16943].x) - (_4071 * _2461[_16943].y))) - (_16937 * ((_4071 * _2461[_16943].x) + (_4073 * _2461[_16943].y)))) * _4915);
                                    float3 _5202 = abs(_5030);
                                    float _5204 = _5202.x;
                                    float _5206 = _5202.y;
                                    bool _5207 = _5204 >= _5206;
                                    bool _5215;
                                    if (_5207)
                                    {
                                        _5215 = _5204 >= _5202.z;
                                    }
                                    else
                                    {
                                        _5215 = _5207;
                                    }
                                    float _16945;
                                    float _16950;
                                    float _16955;
                                    int _16960;
                                    if (_5215)
                                    {
                                        bool _5221 = _5030.x > 0.0;
                                        float _16946;
                                        if (_5221)
                                        {
                                            _16946 = -_5030.z;
                                        }
                                        else
                                        {
                                            _16946 = _5030.z;
                                        }
                                        _16960 = _5221 ? 0 : 1;
                                        _16955 = _5204;
                                        _16950 = -_5030.y;
                                        _16945 = _16946;
                                    }
                                    else
                                    {
                                        bool _5241 = _5206 >= _5204;
                                        bool _5249;
                                        if (_5241)
                                        {
                                            _5249 = _5206 >= _5202.z;
                                        }
                                        else
                                        {
                                            _5249 = _5241;
                                        }
                                        float _16947;
                                        float _16952;
                                        float _16957;
                                        int _16962;
                                        if (_5249)
                                        {
                                            bool _5255 = _5030.y > 0.0;
                                            float _16953;
                                            if (_5255)
                                            {
                                                _16953 = _5030.z;
                                            }
                                            else
                                            {
                                                _16953 = -_5030.z;
                                            }
                                            _16962 = _5255 ? 2 : 3;
                                            _16957 = _5206;
                                            _16952 = _16953;
                                            _16947 = _5030.x;
                                        }
                                        else
                                        {
                                            bool _5273 = _5030.z > 0.0;
                                            float _16949;
                                            if (_5273)
                                            {
                                                _16949 = _5030.x;
                                            }
                                            else
                                            {
                                                _16949 = -_5030.x;
                                            }
                                            _16962 = _5273 ? 4 : 5;
                                            _16957 = _5202.z;
                                            _16952 = -_5030.y;
                                            _16947 = _16949;
                                        }
                                        _16960 = _16962;
                                        _16955 = _16957;
                                        _16950 = _16952;
                                        _16945 = _16947;
                                    }
                                    float2 _5298 = (float2(_16945, _16950) / float2(2.0 * _16955)) + float2(0.5);
                                    _5298.y = 1.0 - _5298.y;
                                    float3 _5054 = float3(fast::clamp(_4893 + (_5298 * float2(0.03125)), _4958, _4964), _4943);
                                    float _16965;
                                    do
                                    {
                                        if (_16960 == 0)
                                        {
                                            _16965 = _2194.sample_compare(_2194Smplr, _5054.xy, _4943);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16960 == 1)
                                            {
                                                _16965 = _2205.sample_compare(_2205Smplr, _5054.xy, _4943);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16960 == 2)
                                                {
                                                    _16965 = _2216.sample_compare(_2216Smplr, _5054.xy, _4943);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16960 == 3)
                                                    {
                                                        _16965 = _2227.sample_compare(_2227Smplr, _5054.xy, _4943);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16960 == 4)
                                                        {
                                                            _16965 = _2238.sample_compare(_2238Smplr, _5054.xy, _4943);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16965 = _2245.sample_compare(_2245Smplr, _5054.xy, _4943);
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
                                    _5058 = _16944 + _16965;
                                }
                                _16982 = _16944 / float(_4984);
                                break;
                            } while(false);
                            if (_16982 <= 0.0)
                            {
                                _17077 = _16470;
                                _17076 = _16467;
                                break;
                            }
                            _17077 = _16470 + ((_4823 * _16924) * _16982);
                            _17076 = _16467 + (((_4823 * _16982) * _15035.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4723 + _3461), _16452)), _16451.w));
                            break;
                        } while(false);
                    }
                    _16469 = _16470;
                    _16466 = _16467;
                }
                else
                {
                    _16469 = float3(0.0);
                    _16466 = float3(0.0);
                }
                float3 _16465;
                float3 _16468;
                _16468 = _16469;
                _16465 = _16466;
                spvUnsafeArray<uint4, 4> _4374;
                float3 _17269;
                float3 _17270;
                for (int _16456 = 0; _16456 < _2876._m0; _16468 = _17270, _16465 = _17269, _16456++)
                {
                    _4374[0] = _2883._m0[0u];
                    _4374[1] = _2883._m0[1u];
                    _4374[2] = _2883._m0[2u];
                    _4374[3] = _2883._m0[3u];
                    if ((_4374[_16456 >> 7][(_16456 >> 5) & 3] & (1u << uint(_16456 & 31))) != 0u)
                    {
                        float3 _16896;
                        float3 _16897;
                        do
                        {
                            float3 _5424 = _2876._m1[_16456]._m0.xyz - _3456._m0;
                            float _5433 = fast::clamp(1.0 - (length(_5424) / _2876._m1[_16456]._m0.w), 0.0, 1.0);
                            if (_5433 <= 0.0)
                            {
                                _16897 = _16468;
                                _16896 = _16465;
                                break;
                            }
                            float3 _5447 = fast::normalize(_335._m2 * float4(_5424, 0.0)).xyz;
                            float _5462 = dot(_5447, _16452);
                            float _16744;
                            if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m14 != 0))
                            {
                                _16744 = abs(_5462);
                            }
                            else
                            {
                                _16744 = fast::max(0.0, _5462);
                            }
                            if ((_5433 * _16744) <= 0.0)
                            {
                                _16897 = _16468;
                                _16896 = _16465;
                                break;
                            }
                            float3 _5534 = (_2876._m1[_16456]._m1.xyz * _2876._m1[_16456]._m1.w) * _335._m13;
                            float3 _5547 = powr(fast::max(mix(float3(dot(_5534, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5534, float3(_335._m14)) * _5433, float3(0.0)), float3(2.2000000476837158203125));
                            float _16802;
                            do
                            {
                                if (_2876._m1[_16456]._m2.x < 0.0)
                                {
                                    _16802 = 1.0;
                                    break;
                                }
                                float2 _5610 = float2(int2(_2194.get_width(), _2194.get_height()));
                                float2 _5617 = _2876._m1[_16456]._m2 / _5610;
                                float3 _5627 = _3456._m0 - _2876._m1[_16456]._m0.xyz;
                                float _5639 = ((_2876._m1[_16456]._m0.w * 3.0) * (length(_5627) / _2876._m1[_16456]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5661 = (_3456._m0 + ((_3456._m1 * _5639) * (1.0 - fast::max(dot(_3456._m1, fast::normalize(-_5627)), 0.0)))) - _2876._m1[_16456]._m0.xyz;
                                float _5667 = length(_5661) / _2876._m1[_16456]._m0.w;
                                float3 _5798 = abs(_5661);
                                float _5800 = _5798.x;
                                float _5802 = _5798.y;
                                bool _5803 = _5800 >= _5802;
                                bool _5811;
                                if (_5803)
                                {
                                    _5811 = _5800 >= _5798.z;
                                }
                                else
                                {
                                    _5811 = _5803;
                                }
                                int _16747;
                                if (_5811)
                                {
                                    _16747 = (_5661.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5837 = _5802 >= _5800;
                                    bool _5845;
                                    if (_5837)
                                    {
                                        _5845 = _5802 >= _5798.z;
                                    }
                                    else
                                    {
                                        _5845 = _5837;
                                    }
                                    int _16749;
                                    if (_5845)
                                    {
                                        _16749 = (_5661.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _16749 = (_5661.z > 0.0) ? 4 : 5;
                                    }
                                    _16747 = _16749;
                                }
                                float3 _16752;
                                float3 _16757;
                                if (_16747 == 0)
                                {
                                    _16757 = float3(0.0, -1.0, 0.0);
                                    _16752 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _16753;
                                    float3 _16758;
                                    if (_16747 == 1)
                                    {
                                        _16758 = float3(0.0, -1.0, 0.0);
                                        _16753 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _16754;
                                        float3 _16759;
                                        if (_16747 == 2)
                                        {
                                            _16759 = float3(0.0, 0.0, 1.0);
                                            _16754 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5909 = _16747 == 3;
                                            float3 _16755;
                                            if (_5909)
                                            {
                                                _16755 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _16755 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16747 == 4));
                                            }
                                            _16759 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5909));
                                            _16754 = _16755;
                                        }
                                        _16758 = _16759;
                                        _16753 = _16754;
                                    }
                                    _16757 = _16758;
                                    _16752 = _16753;
                                }
                                float2 _5679 = float2(0.5) / _5610;
                                float2 _5682 = _5617 + _5679;
                                float2 _5688 = (_5617 + float2(0.03125)) - _5679;
                                float _5695 = _5433 * fast::clamp(1.0 - (_3466 * 0.00048828125), 0.0, 1.0);
                                int _16762;
                                if (_5695 > 0.300000011920928955078125)
                                {
                                    _16762 = 1;
                                }
                                else
                                {
                                    _16762 = (_5695 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5708 = max(1, (_335._m18 / _16762));
                                float _16764;
                                _16764 = 0.0;
                                float _5782;
                                for (int _16763 = 0; _16763 < _5708; _16764 = _5782, _16763++)
                                {
                                    float3 _5754 = _5661 + (((_16752 * ((_4073 * _2461[_16763].x) - (_4071 * _2461[_16763].y))) - (_16757 * ((_4071 * _2461[_16763].x) + (_4073 * _2461[_16763].y)))) * _5639);
                                    float3 _5926 = abs(_5754);
                                    float _5928 = _5926.x;
                                    float _5930 = _5926.y;
                                    bool _5931 = _5928 >= _5930;
                                    bool _5939;
                                    if (_5931)
                                    {
                                        _5939 = _5928 >= _5926.z;
                                    }
                                    else
                                    {
                                        _5939 = _5931;
                                    }
                                    float _16765;
                                    float _16770;
                                    float _16775;
                                    int _16780;
                                    if (_5939)
                                    {
                                        bool _5945 = _5754.x > 0.0;
                                        float _16766;
                                        if (_5945)
                                        {
                                            _16766 = -_5754.z;
                                        }
                                        else
                                        {
                                            _16766 = _5754.z;
                                        }
                                        _16780 = _5945 ? 0 : 1;
                                        _16775 = _5928;
                                        _16770 = -_5754.y;
                                        _16765 = _16766;
                                    }
                                    else
                                    {
                                        bool _5965 = _5930 >= _5928;
                                        bool _5973;
                                        if (_5965)
                                        {
                                            _5973 = _5930 >= _5926.z;
                                        }
                                        else
                                        {
                                            _5973 = _5965;
                                        }
                                        float _16767;
                                        float _16772;
                                        float _16777;
                                        int _16782;
                                        if (_5973)
                                        {
                                            bool _5979 = _5754.y > 0.0;
                                            float _16773;
                                            if (_5979)
                                            {
                                                _16773 = _5754.z;
                                            }
                                            else
                                            {
                                                _16773 = -_5754.z;
                                            }
                                            _16782 = _5979 ? 2 : 3;
                                            _16777 = _5930;
                                            _16772 = _16773;
                                            _16767 = _5754.x;
                                        }
                                        else
                                        {
                                            bool _5997 = _5754.z > 0.0;
                                            float _16769;
                                            if (_5997)
                                            {
                                                _16769 = _5754.x;
                                            }
                                            else
                                            {
                                                _16769 = -_5754.x;
                                            }
                                            _16782 = _5997 ? 4 : 5;
                                            _16777 = _5926.z;
                                            _16772 = -_5754.y;
                                            _16767 = _16769;
                                        }
                                        _16780 = _16782;
                                        _16775 = _16777;
                                        _16770 = _16772;
                                        _16765 = _16767;
                                    }
                                    float2 _6022 = (float2(_16765, _16770) / float2(2.0 * _16775)) + float2(0.5);
                                    _6022.y = 1.0 - _6022.y;
                                    float3 _5778 = float3(fast::clamp(_5617 + (_6022 * float2(0.03125)), _5682, _5688), _5667);
                                    float _16785;
                                    do
                                    {
                                        if (_16780 == 0)
                                        {
                                            _16785 = _2194.sample_compare(_2194Smplr, _5778.xy, _5667);
                                            break;
                                        }
                                        else
                                        {
                                            if (_16780 == 1)
                                            {
                                                _16785 = _2205.sample_compare(_2205Smplr, _5778.xy, _5667);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16780 == 2)
                                                {
                                                    _16785 = _2216.sample_compare(_2216Smplr, _5778.xy, _5667);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16780 == 3)
                                                    {
                                                        _16785 = _2227.sample_compare(_2227Smplr, _5778.xy, _5667);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16780 == 4)
                                                        {
                                                            _16785 = _2238.sample_compare(_2238Smplr, _5778.xy, _5667);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _16785 = _2245.sample_compare(_2245Smplr, _5778.xy, _5667);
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
                                    _5782 = _16764 + _16785;
                                }
                                _16802 = _16764 / float(_5708);
                                break;
                            } while(false);
                            if (_16802 <= 0.0)
                            {
                                _16897 = _16468;
                                _16896 = _16465;
                                break;
                            }
                            _16897 = _16468 + ((_5547 * _16744) * _16802);
                            _16896 = _16465 + (((_5547 * _16802) * _15035.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5447 + _3461), _16452)), _16451.w));
                            break;
                        } while(false);
                        _17270 = _16897;
                        _17269 = _16896;
                    }
                    else
                    {
                        _17270 = _16468;
                        _17269 = _16465;
                    }
                }
                float3 _16519;
                do
                {
                    float4 _6198 = _1457.sample(_1457Smplr, _3456._m7);
                    float3 _6206 = ((_6198.xyz * 2.0) - float3(1.0)) * _335._m15;
                    float _6124 = length(_6206);
                    if (_6124 == 0.0)
                    {
                        _16519 = _16468;
                        break;
                    }
                    float _6150 = _6124 * ((dot(_3456._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _6206)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6150 == 0.0)
                    {
                        _16519 = _16468;
                        break;
                    }
                    float3 _6166 = (_3456._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                    float3 _6221 = floor(_6166);
                    float3 _6224 = _6166 - _6221;
                    float3 _6232 = (_6224 * _6224) * (float3(3.0) - (_6224 * 2.0));
                    float3 _6306 = fract(_6221 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6315 = _6306 + float3(dot(_6306, _6306.yxz + float3(19.1900005340576171875)));
                    float _6317 = _6315.x;
                    float _6319 = _6315.y;
                    float _6322 = _6315.z;
                    float3 _6349 = fract((_6221 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6358 = _6349 + float3(dot(_6349, _6349.yxz + float3(19.1900005340576171875)));
                    float _6360 = _6358.x;
                    float _6362 = _6358.y;
                    float _6365 = _6358.z;
                    float _6246 = _6232.x;
                    float3 _6392 = fract((_6221 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6401 = _6392 + float3(dot(_6392, _6392.yxz + float3(19.1900005340576171875)));
                    float _6403 = _6401.x;
                    float _6405 = _6401.y;
                    float _6408 = _6401.z;
                    float3 _6435 = fract((_6221 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6444 = _6435 + float3(dot(_6435, _6435.yxz + float3(19.1900005340576171875)));
                    float _6446 = _6444.x;
                    float _6448 = _6444.y;
                    float _6451 = _6444.z;
                    float _6264 = _6232.z;
                    float3 _6478 = fract((_6221 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6487 = _6478 + float3(dot(_6478, _6478.yxz + float3(19.1900005340576171875)));
                    float _6489 = _6487.x;
                    float _6491 = _6487.y;
                    float _6494 = _6487.z;
                    float3 _6521 = fract((_6221 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6530 = _6521 + float3(dot(_6521, _6521.yxz + float3(19.1900005340576171875)));
                    float _6532 = _6530.x;
                    float _6534 = _6530.y;
                    float _6537 = _6530.z;
                    float3 _6564 = fract((_6221 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6573 = _6564 + float3(dot(_6564, _6564.yxz + float3(19.1900005340576171875)));
                    float _6575 = _6573.x;
                    float _6577 = _6573.y;
                    float _6580 = _6573.z;
                    float3 _6607 = fract((_6221 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6616 = _6607 + float3(dot(_6607, _6607.yxz + float3(19.1900005340576171875)));
                    float _6618 = _6616.x;
                    float _6620 = _6616.y;
                    float _6623 = _6616.z;
                    float _6301 = mix(mix(mix(dot(_6224, float3(-1.0) + (fract(float3((_6317 + _6319) * _6322, (_6317 + _6322) * _6319, (_6319 + _6322) * _6317)) * 2.0)), dot(_6224 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6360 + _6362) * _6365, (_6360 + _6365) * _6362, (_6362 + _6365) * _6360)) * 2.0)), _6246), mix(dot(_6224 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6403 + _6405) * _6408, (_6403 + _6408) * _6405, (_6405 + _6408) * _6403)) * 2.0)), dot(_6224 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6446 + _6448) * _6451, (_6446 + _6451) * _6448, (_6448 + _6451) * _6446)) * 2.0)), _6246), _6264), mix(mix(dot(_6224 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6489 + _6491) * _6494, (_6489 + _6494) * _6491, (_6491 + _6494) * _6489)) * 2.0)), dot(_6224 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6532 + _6534) * _6537, (_6532 + _6537) * _6534, (_6534 + _6537) * _6532)) * 2.0)), _6246), mix(dot(_6224 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6575 + _6577) * _6580, (_6575 + _6580) * _6577, (_6577 + _6580) * _6575)) * 2.0)), dot(_6224 - float3(1.0), float3(-1.0) + (fract(float3((_6618 + _6620) * _6623, (_6618 + _6623) * _6620, (_6620 + _6623) * _6618)) * 2.0)), _6246), _6264), _6232.y);
                    _16519 = _16468 + fast::max(float3(0.0), ((_4530 + _16468) * _6150) * fast::clamp(powr(1.019999980926513671875 - abs(_6301), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6668 = (_1038._m7 & 112) != int(0u);
                bool _6672 = (_1038._m7 & 8) != int(0u);
                bool _6675 = _1038._m14 != 0;
                float3 _16521;
                float3 _16522;
                _16522 = _16519;
                _16521 = _16465;
                float3 _17283;
                float3 _17284;
                float _17429;
                float _16660;
                for (int _16520 = 0; _16520 < _335._m27; _16660 = _17429, _16522 = _17284, _16521 = _17283, _16520++)
                {
                    float3 _6695 = fast::normalize(_335._m2 * float4(_335._m29[_16520]._m0.xyz, 0.0)).xyz;
                    float _6699 = dot(_6695, _16452);
                    float _16628;
                    if ((_6668 || _6672) || _6675)
                    {
                        _16628 = abs(_6699);
                    }
                    else
                    {
                        _16628 = fast::max(0.0, _6699);
                    }
                    if (_16628 <= 0.0)
                    {
                        _17429 = _16660;
                        _17284 = _16522;
                        _17283 = _16521;
                        continue;
                    }
                    float _16673;
                    if (_335._m29[_16520]._m5 > 0.0)
                    {
                        float _6814 = mix(1.0, _1649.sample(_1649Smplr, (((_3456._m0.xy + (_335._m41.xy * (_335._m41.z - _3456._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16520]._m5 * fast::clamp(1.0 - ((_3456._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        if (_6814 <= 0.0)
                        {
                            _17429 = _16660;
                            _17284 = _16522;
                            _17283 = _16521;
                            continue;
                        }
                        _16673 = _6814;
                    }
                    else
                    {
                        _16673 = 1.0;
                    }
                    float _16655;
                    do
                    {
                        if (_335._m29[_16520]._m3 == 0)
                        {
                            _16655 = 1.0;
                            break;
                        }
                        float2 _6866 = float2(1.0) / float2(int3(_1764.get_width(), _1764.get_height(), _1764.get_array_size()).xy);
                        bool _16647;
                        float _16656;
                        int _16631 = 0;
                        for (;;)
                        {
                            if (_16631 < _335._m29[_16520]._m3)
                            {
                                int _6949 = _16631 / 4;
                                int _6951 = spvSMod(_16631, 4);
                                float4 _6967 = _335._m29[_16520]._m7[_16631] * float4(_3456._m0 + (_4476 * _335._m29[_16520]._m2[_6949][_6951]), 1.0);
                                float _6970 = _6967.x * 0.5;
                                float _6971 = _6970 + 0.5;
                                float _6974 = _6967.y * 0.5;
                                float _6975 = 0.5 - _6974;
                                float _6977 = _6967.z;
                                float3 _6978 = float3(_6971, _6975, _6977);
                                float _6994 = _6866.x * 2.0;
                                float _6995 = fast::min(fast::min(_6971, _6975), fast::min(0.5 - _6970, _6974 + 0.5)) - _6994;
                                if ((isunordered(_6995, 0.0) || _6995 < 0.0))
                                {
                                    _16631++;
                                    continue;
                                }
                                float _7043 = float(_335._m29[_16520]._m4 + _16631);
                                int _16632;
                                float _16633;
                                _16633 = 0.0;
                                _16632 = -1;
                                float _16654;
                                for (; _16632 <= 1; _16633 = _16654, _16632++)
                                {
                                    _16654 = _16633;
                                    for (int _16652 = -1; _16652 <= 1; )
                                    {
                                        float4 _7070 = float4(_6978.xy + (float2(float(_16632), float(_16652)) * _6866), _7043, _6977);
                                        _16654 += _1764.sample_compare(_1764Smplr, _7070.xy, uint(rint(_7070.z)), _6977);
                                        _16652++;
                                        continue;
                                    }
                                }
                                float _7084 = _16633 * 0.111111111938953399658203125;
                                int _7015 = _16631 + 1;
                                bool _7021 = _335._m29[_16520]._m6 > 0.0;
                                float _16634;
                                if ((_7015 == _335._m29[_16520]._m3) && _7021)
                                {
                                    _16634 = mix(1.0, _7084, fast::clamp(_6995 / _335._m29[_16520]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16634 = _7084;
                                }
                                float _6891 = _6995 * 10.0;
                                bool _6893 = _6891 < 1.0;
                                bool _6900;
                                if (_6893)
                                {
                                    _6900 = _7015 < _335._m29[_16520]._m3;
                                }
                                else
                                {
                                    _6900 = _6893;
                                }
                                float _16644;
                                if (_6900)
                                {
                                    float4 _7109 = _335._m29[_16520]._m7[_7015] * float4(_3456._m0 + (_4476 * _335._m29[_16520]._m2[_7015 / 4][spvSMod(_7015, 4)]), 1.0);
                                    float _7112 = _7109.x * 0.5;
                                    float _7113 = _7112 + 0.5;
                                    float _7116 = _7109.y * 0.5;
                                    float _7117 = 0.5 - _7116;
                                    float _7119 = _7109.z;
                                    float3 _7120 = float3(_7113, _7117, _7119);
                                    float _7137 = fast::min(fast::min(_7113, _7117), fast::min(0.5 - _7112, _7116 + 0.5)) - _6994;
                                    float _16645;
                                    if (_7137 >= 0.0)
                                    {
                                        float _7185 = float(_335._m29[_16520]._m4 + _7015);
                                        int _16639;
                                        float _16640;
                                        _16640 = 0.0;
                                        _16639 = -1;
                                        float _16651;
                                        for (; _16639 <= 1; _16640 = _16651, _16639++)
                                        {
                                            _16651 = _16640;
                                            for (int _16649 = -1; _16649 <= 1; )
                                            {
                                                float4 _7212 = float4(_7120.xy + (float2(float(_16639), float(_16649)) * _6866), _7185, _7119);
                                                _16651 += _1764.sample_compare(_1764Smplr, _7212.xy, uint(rint(_7212.z)), _7119);
                                                _16649++;
                                                continue;
                                            }
                                        }
                                        float _7226 = _16640 * 0.111111111938953399658203125;
                                        float _16641;
                                        if (((_16631 + 2) == _335._m29[_16520]._m3) && _7021)
                                        {
                                            _16641 = mix(1.0, _7226, fast::clamp(_7137 / _335._m29[_16520]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _16641 = _7226;
                                        }
                                        _16645 = mix(_16641, _16634, _6891);
                                    }
                                    else
                                    {
                                        float _16646;
                                        if (_7021)
                                        {
                                            _16646 = mix(1.0, _16634, _6891);
                                        }
                                        else
                                        {
                                            _16646 = _16634;
                                        }
                                        _16645 = _16646;
                                    }
                                    _16644 = _16645;
                                }
                                else
                                {
                                    _16644 = _16634;
                                }
                                _16656 = _16644;
                                _16647 = true;
                                break;
                            }
                            else
                            {
                                _16656 = _16660;
                                _16647 = false;
                                break;
                            }
                        }
                        if (_16647)
                        {
                            _16655 = _16656;
                            break;
                        }
                        _16655 = 1.0;
                        break;
                    } while(false);
                    float _6741 = _16673 * _16655;
                    if (_6741 <= 0.0)
                    {
                        _17429 = _16655;
                        _17284 = _16522;
                        _17283 = _16521;
                        continue;
                    }
                    float3 _7246 = (_335._m29[_16520]._m1.xyz * _335._m29[_16520]._m1.w) * _335._m13;
                    float3 _7259 = powr(fast::max(mix(float3(dot(_7246, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7246, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _17429 = _16655;
                    _17284 = _16522 + ((_7259 * _16628) * _6741);
                    _17283 = _16521 + (((_7259 * _6741) * _15035.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6695 + _3461), _16452)), _16451.w));
                }
                _16548 = _16452;
                _16544 = _15035;
                _16529 = _16521;
                _16524 = _16522;
                _16523 = _4530;
            }
            else
            {
                _16548 = _15628;
                _16544 = _15653;
                _16529 = float3(0.0);
                _16524 = float3(0.0);
                _16523 = float3(0.0);
            }
            float3 _16538;
            float3 _16539;
            float3 _16540;
            if (_4059 > 0.0)
            {
                float3 _4097 = float3(_4059);
                bool _7311;
                if (_3476)
                {
                    _7311 = (_1038._m7 & 120) == 0;
                }
                else
                {
                    _7311 = _3476;
                }
                float3 _7314 = fast::normalize(_3456._m1);
                float3 _16526;
                _16526 = float3(0.0);
                float3 _17285;
                for (int _16525 = 0; _16525 < _335._m27; _16526 = _17285, _16525++)
                {
                    float _7327 = dot(_335._m29[_16525]._m0.xyz, _7314);
                    float _16606;
                    if (_7311)
                    {
                        _16606 = fast::max(0.0, _7327);
                    }
                    else
                    {
                        _16606 = abs(_7327);
                    }
                    if (_16606 <= 0.0)
                    {
                        _17285 = _16526;
                        continue;
                    }
                    float _16608;
                    if (_335._m29[_16525]._m5 > 0.0)
                    {
                        _16608 = mix(1.0, _1649.sample(_1649Smplr, (((_3456._m0.xy + (_335._m41.xy * (_335._m41.z - _3456._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_16525]._m5 * fast::clamp(1.0 - ((_3456._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _16608 = 1.0;
                    }
                    float _16621;
                    if (_16608 > 0.0)
                    {
                        float _16611;
                        do
                        {
                            int _7443 = _335._m29[_16525]._m3 - 1;
                            if (_7443 < 0)
                            {
                                _16611 = 1.0;
                                break;
                            }
                            float4 _7524 = _335._m29[_16525]._m7[_7443] * float4(_3456._m0 + (_7314 * _335._m29[_16525]._m2[_7443 / 4][spvSMod(_7443, 4)]), 1.0);
                            float _7527 = _7524.x * 0.5;
                            float _7528 = _7527 + 0.5;
                            float _7531 = _7524.y * 0.5;
                            float _7532 = 0.5 - _7531;
                            float _7534 = _7524.z;
                            float _7552 = fast::min(fast::min(_7528, _7532), fast::min(0.5 - _7527, _7531 + 0.5)) - ((float2(1.0) / float2(int3(_1764.get_width(), _1764.get_height(), _1764.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7552, 0.0) || _7552 < 0.0))
                            {
                                _16611 = 1.0;
                                break;
                            }
                            float4 _7479 = float4(_7528, _7532, float(_335._m29[_16525]._m4 + _7443), _7534);
                            float _7481 = _1764.sample_compare(_1764Smplr, _7479.xy, uint(rint(_7479.z)), _7534);
                            float _16610;
                            if (_335._m29[_16525]._m6 > 0.0)
                            {
                                _16610 = mix(1.0, _7481, fast::clamp(_7552 / _335._m29[_16525]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _16610 = _7481;
                            }
                            _16611 = _16610;
                            break;
                        } while(false);
                        _16621 = _16608 * _16611;
                    }
                    else
                    {
                        _16621 = _16608;
                    }
                    float3 _7574 = (_335._m29[_16525]._m1.xyz * _335._m29[_16525]._m1.w) * _335._m13;
                    _17285 = _16526 + ((powr(fast::max(mix(float3(dot(_7574, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7574, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16606) * _16621);
                }
                _16540 = mix(_16523, _3456._m9, _4097);
                _16539 = mix(_16524, _3456._m10 + _16526, _4097);
                _16538 = _16529 * (1.0 - _4059);
            }
            else
            {
                _16540 = _16523;
                _16539 = _16524;
                _16538 = _16529;
            }
            float4 _3596 = out.m_3450;
            float3 _7608 = powr(fast::max((powr(fast::max(_3596.xyz, float3(0.0)), float3(2.2000000476837158203125)) * ((_16540 * (1.0 - (in.m_3294 * _335._m16))) + _16539)) + _16538, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3450.x = _7608.x;
            out.m_3450.y = _7608.y;
            out.m_3450.z = _7608.z;
            if (_1038._m31 > 0.0)
            {
                float3 _16591;
                do
                {
                    float _7636 = 1.0 - _4059;
                    if (_7636 <= 0.0)
                    {
                        _16591 = out.m_3450.xyz;
                        break;
                    }
                    float3x3 _7651 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz));
                    float3 _7658 = _7651 * reflect(-_3461, _16548);
                    float _7728 = _7658.z;
                    float _7754 = fast::max(dot(_7658, _335._m31.xyz), 0.0);
                    float _7758 = 1.0 - abs(_7728);
                    float _16588;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _16588 = 0.0;
                            break;
                        }
                        float3 _7813 = fast::normalize(_7658);
                        float _7815 = _7813.z;
                        float _16587;
                        if (_7815 > 0.0)
                        {
                            float3 _7879 = -(_7651 * _335._m2[3].xyz);
                            float _7819 = _7879.z;
                            _16587 = fast::clamp((fast::max(_335._m35 - _7819, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_7819, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_7815 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16587 = 1.0;
                        }
                        _16588 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _7815))) * mix(_16587, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _16590;
                    _16590 = float3(0.0);
                    for (int _16589 = 0; _16589 < _335._m27; )
                    {
                        float3 _7943 = (_335._m29[_16589]._m1.xyz * _335._m29[_16589]._m1.w) * _335._m13;
                        _16590 += (powr(fast::max(mix(float3(dot(_7943, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7943, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_16589]._m0.z, 0.0));
                        _16589++;
                        continue;
                    }
                    float _7682 = 1.0 - fast::clamp(dot(_16548, _3461), 0.0, 1.0);
                    float _7685 = _7682 * _7682;
                    float3 _7689 = fast::min(_16544.xyz, float3(1.0));
                    float3 _7965 = fast::max(powr(fast::max(out.m_3450.xyz, float3(0.0)), float3(2.2000000476837158203125)) + ((((_7689 + ((float3(1.0) - _7689) * ((_7685 * _7685) * _7682))) * mix(_16590 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_908.sample(_908Smplr, float3(-_7658.x, _7658.y, _7728), level(fast::clamp(7.0 - log2(_16544.w + 1.0), 0.0, 6.0))).xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_7754 * _7754) * _7754) * _7754) * _7758) * _7758) + (0.5 * powr(_7754, 64.0)))), _335._m6.xyz, float3(fast::max(_16588, _335._m6.w * _335._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _7728)))) * _1038._m31) * _7636), float3(0.0));
                    _16591 = powr(_7965, float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3450.x = _16591.x;
                out.m_3450.y = _16591.y;
                out.m_3450.z = _16591.z;
            }
            float4 _3626 = out.m_3450;
            float _7974 = _335._m6.w * _335._m34;
            float3 _8048 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
            float3 _8049 = -_8048;
            float _8001 = _8049.z;
            float _8005 = fast::min(_8001, _3456._m0.z);
            float _8009 = fast::max(_8001, _3456._m0.z);
            float _8012 = _8009 - _8005;
            float _16597;
            if (_8012 > 1.0)
            {
                _16597 = ((fast::min(_8009, _335._m35) - fast::min(_8005, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_8005, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_8009, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _8012;
            }
            else
            {
                _16597 = exp((-fast::max((0.5 * (_8005 + _8009)) - _335._m35, 0.0)) / _335._m37);
            }
            float3 _3639 = mix(_3626.xyz, _335._m6.xyz, float3(_7974 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3466 * mix(_16597, 1.0, _335._m36))));
            out.m_3450.x = _3639.x;
            out.m_3450.y = _3639.y;
            out.m_3450.z = _3639.z;
            float _16602;
            do
            {
                if (_335._m6.w <= 0.0)
                {
                    _16602 = 0.0;
                    break;
                }
                float _16598;
                do
                {
                    if (_335._m28.y <= 0.0)
                    {
                        _16598 = 0.0;
                        break;
                    }
                    _16598 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_8049, _3456._m0));
                    break;
                } while(false);
                float _16601;
                do
                {
                    if (_335._m7.w <= 0.0)
                    {
                        _16601 = 0.0;
                        break;
                    }
                    float _16600;
                    _16600 = 0.0;
                    for (int _16599 = 0; _16599 < 16; )
                    {
                        float2 _8216 = mix(_8049.xy, _3456._m0.xy, float2((float(_16599) + 0.5) * 0.0625));
                        float2 _8227 = fast::min(_8216 - _335._m8.xy, _335._m8.zw - _8216);
                        _16600 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_8227.x, _8227.y)));
                        _16599++;
                        continue;
                    }
                    _16601 = 1.0 - exp(-(((_16600 * 0.375) * distance(_8049.xy, _3456._m0.xy)) / _335._m7.w));
                    break;
                } while(false);
                _16602 = _335._m6.w * fast::max(_16598, _16601);
                break;
            } while(false);
            if (_16602 > 0.0)
            {
                float4 _3655 = out.m_3450;
                float3 _8267 = fast::normalize(_3456._m0 + _8048);
                float4 _8301 = _908.sample(_908Smplr, float3(-_8267.x, _8267.yz));
                float _8324 = fast::max(dot(_8267, _335._m31.xyz), 0.0);
                float _8328 = 1.0 - abs(_8267.z);
                float _16604;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _16604 = 0.0;
                        break;
                    }
                    float3 _8383 = fast::normalize(_8267);
                    float _8385 = _8383.z;
                    float _16603;
                    if (_8385 > 0.0)
                    {
                        _16603 = fast::clamp((fast::max(_335._m35 - _8001, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8001, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8385 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16603 = 1.0;
                    }
                    _16604 = (_7974 * (1.0 - smoothstep(0.0, _335._m7.z, _8385))) * mix(_16603, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _3663 = mix(_3655.xyz, mix((_8301.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8324 * _8324) * _8324) * _8324) * _8328) * _8328) + (0.5 * powr(_8324, 64.0)))), _335._m6.xyz, float3(fast::max(_16604, _335._m6.w * _335._m30.w))), float3(_16602));
                out.m_3450.x = _3663.x;
                out.m_3450.y = _3663.y;
                out.m_3450.z = _3663.z;
            }
        }
        else
        {
            float4 _15601;
            if ((_1038._m14 & 33554432) == 33554432)
            {
                float3 _8515 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _8516 = -_8515;
                float3 _8471 = fast::normalize(_3456._m0 + _8515);
                float3 _8476 = faceforward(fast::normalize(_3456._m1), _8471, _3456._m1);
                float _8481 = fast::clamp(1.0 + dot(_8476, _8471), 0.0, 1.0);
                float3 _8484 = reflect(_8471, _8476);
                float4 _8532 = _908.sample(_908Smplr, float3(-_8484.x, _8484.yz));
                float _8555 = fast::max(dot(_8484, _335._m31.xyz), 0.0);
                float _8559 = 1.0 - abs(_8484.z);
                float _15600;
                do
                {
                    if (_335._m7.z <= 0.0)
                    {
                        _15600 = 0.0;
                        break;
                    }
                    float3 _8614 = fast::normalize(_8484);
                    float _8616 = _8614.z;
                    float _15599;
                    if (_8616 > 0.0)
                    {
                        float _8620 = _8516.z;
                        _15599 = fast::clamp((fast::max(_335._m35 - _8620, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_8620, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_8616 * _335._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _15599 = 1.0;
                    }
                    _15600 = ((_335._m6.w * _335._m34) * (1.0 - smoothstep(0.0, _335._m7.z, _8616))) * mix(_15599, 1.0, _335._m36);
                    break;
                } while(false);
                float3 _8543 = mix((_8532.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_8555 * _8555) * _8555) * _8555) * _8559) * _8559) + (0.5 * powr(_8555, 64.0)))), _335._m6.xyz, float3(fast::max(_15600, _335._m6.w * _335._m30.w)));
                _15601 = float4(_8543, mix(0.07999999821186065673828125, 1.0, (((_8481 * _8481) * _8481) * _8481) * _8481)) * _3456._m8;
            }
            else
            {
                float4 _15598;
                do
                {
                    if ((_1038._m14 & 2048) == 2048)
                    {
                        _15598 = mix(_1175.sample(_1175Smplr, _3456._m6), _1179.sample(_1179Smplr, _3456._m6), float4(_1038._m21));
                        break;
                    }
                    _15598 = _1175.sample(_1175Smplr, _3456._m6);
                    break;
                } while(false);
                _15601 = _15598 * _3456._m8;
            }
            float4 _15604;
            if (_335._m26 == 2)
            {
                float3 _15602;
                do
                {
                    int3 _8778 = clamp(int3(floor(((_3456._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                    int _8805 = (((((_8778.z * int(_335._m5._m3.y)) + _8778.y) * int(_335._m5._m3.x)) + _8778.x) * 2) + 1;
                    if (_1383._m0[_8805] < 3)
                    {
                        _15602 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1383._m0[_8805] < 6)
                        {
                            _15602 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1383._m0[_8805] < 9)
                            {
                                _15602 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _15602 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _8727 = _15602 * (0.5 + dot(_15601.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15298 = _15601;
                _15298.x = _8727.x;
                _15298.y = _8727.y;
                _15298.z = _8727.z;
                _15604 = _15298;
            }
            else
            {
                _15604 = _15601;
            }
            out.m_3450 = _15604;
            if ((_1038._m14 & 65536) == 65536)
            {
                float _8842 = fast::clamp((_3466 - _335._m17) * 0.0078125, 0.0, 1.0);
                float3 _15804;
                float3 _15805;
                float3 _15810;
                if (_8842 < 1.0)
                {
                    float4 _15732;
                    float3 _15733;
                    if ((_1038._m14 & 131072) == 131072)
                    {
                        _15733 = fast::normalize(_3456._m3);
                        _15732 = float4(_15604.xyz, powr(1.0 + _1038._m11, 4.0));
                    }
                    else
                    {
                        float3 _8974 = float3(_3456._m6, 1.0);
                        float3 _8985 = float3(_1038._m9, _1038._m9, 1.0);
                        float3 _9010 = float3(_3456._m6, 2.0);
                        float4 _9011 = _1013.sample(_1013Smplr, _9010.xy, uint(rint(_9010.z)));
                        float3 _9016 = _9011.xyz * _1038._m10;
                        float4 _15304;
                        _15304.x = _9016.x;
                        _15304.y = _9016.y;
                        _15304.z = _9016.z;
                        float2 _9043;
                        _9043.x = _1013.calculate_clamped_lod(_1013Smplr, _3456._m6);
                        _9043.y = _1013.calculate_unclamped_lod(_1013Smplr, _3456._m6);
                        float _9065 = powr(1.0 + (_1038._m11 * _9011.w), 4.0);
                        _15733 = fast::normalize(float3x3(_3456._m4, _3456._m5, _3456._m3) * (((_1013.sample(_1013Smplr, _8974.xy, uint(rint(_8974.z))).xyz * 2.0) - float3(1.0)) * _8985));
                        _15732 = float4(_15304.xyz * powr((_9065 + 8.0) / (powr(1.0 + _1038._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9065 * fast::min(1.0 / (1.0 + (_9065 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _8974.xy, uint(rint(_8974.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _8985), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9065 * ((1.0 / fast::clamp(length(((_1013.sample(_1013Smplr, _8974.xy, uint(rint(_8974.z)), level(fast::max(1.0, _9043.x))).xyz * 2.0) - float3(1.0)) * _8985), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9136 = powr(fast::max(_15732.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _15319;
                    _15319.x = _9136.x;
                    _15319.y = _9136.y;
                    _15319.z = _9136.z;
                    float _9144 = fract(sin(dot(_3456._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _8854 = sin(_9144);
                    float _8856 = cos(_9144);
                    float3 _9259 = fast::normalize(_3456._m1);
                    float _9280 = 0.5 * _9259.z;
                    float4 _9318 = _1472.sample(_1472Smplr, _3456._m7);
                    float4 _9325 = _1472.sample(_1472Smplr, _3456._m7);
                    float _9290 = fast::max(0.25, _9318.y) * (1.0 - (_9325.x * _335._m16));
                    float3 _15735;
                    _15735 = float3(0.0);
                    for (int _15734 = 0; _15734 < _335._m27; )
                    {
                        float3 _9378 = (_335._m29[_15734]._m1.xyz * _335._m29[_15734]._m1.w) * _335._m13;
                        _15735 += (powr(fast::max(mix(float3(dot(_9378, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9378, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_335._m29[_15734]._m0.z, 0.0));
                        _15734++;
                        continue;
                    }
                    float3 _9313 = (powr(fast::max((powr(float3(2.0) + _908.sample(_908Smplr, _9259, level(6.0)).xyz, float3(2.0)) * float3(_335._m12)) * _9290, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9280)) + (((_15735 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9290), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9280));
                    float3 _15747;
                    float3 _15750;
                    if (_335._m23 == 0)
                    {
                        int3 _9419 = clamp(int3(floor(((_3456._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                        int _9440 = ((((_9419.z * int(_335._m5._m3.y)) + _9419.y) * int(_335._m5._m3.x)) + _9419.x) * 2;
                        int _9446 = _9440 + 1;
                        float3 _15748;
                        float3 _15751;
                        _15751 = float3(0.0);
                        _15748 = float3(0.0);
                        float3 _16369;
                        float3 _16370;
                        for (int _15736 = 0; _15736 < _1383._m0[_9446]; _15751 = _16370, _15748 = _16369, _15736++)
                        {
                            int _9189 = _1383._m0[_9440] + _15736;
                            do
                            {
                                float3 _9483 = _2846._m1[_1400._m0[_9189]]._m0.xyz - _3456._m0;
                                float _9492 = fast::clamp(1.0 - (length(_9483) / _2846._m1[_1400._m0[_9189]]._m0.w), 0.0, 1.0);
                                if (_9492 <= 0.0)
                                {
                                    _16370 = _15751;
                                    _16369 = _15748;
                                    break;
                                }
                                float3 _9506 = fast::normalize(_335._m2 * float4(_9483, 0.0)).xyz;
                                float _9521 = dot(_9506, _15733);
                                float _16217;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m14 != 0))
                                {
                                    _16217 = abs(_9521);
                                }
                                else
                                {
                                    _16217 = fast::max(0.0, _9521);
                                }
                                if ((_9492 * _16217) <= 0.0)
                                {
                                    _16370 = _15751;
                                    _16369 = _15748;
                                    break;
                                }
                                float3 _9593 = (_2846._m1[_1400._m0[_9189]]._m1.xyz * _2846._m1[_1400._m0[_9189]]._m1.w) * _335._m13;
                                float3 _9606 = powr(fast::max(mix(float3(dot(_9593, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _9593, float3(_335._m14)) * _9492, float3(0.0)), float3(2.2000000476837158203125));
                                float _16275;
                                do
                                {
                                    if (_2846._m1[_1400._m0[_9189]]._m2.x < 0.0)
                                    {
                                        _16275 = 1.0;
                                        break;
                                    }
                                    float2 _9669 = float2(int2(_2194.get_width(), _2194.get_height()));
                                    float2 _9676 = _2846._m1[_1400._m0[_9189]]._m2 / _9669;
                                    float3 _9686 = _3456._m0 - _2846._m1[_1400._m0[_9189]]._m0.xyz;
                                    float _9698 = ((_2846._m1[_1400._m0[_9189]]._m0.w * 3.0) * (length(_9686) / _2846._m1[_1400._m0[_9189]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _9720 = (_3456._m0 + ((_3456._m1 * _9698) * (1.0 - fast::max(dot(_3456._m1, fast::normalize(-_9686)), 0.0)))) - _2846._m1[_1400._m0[_9189]]._m0.xyz;
                                    float _9726 = length(_9720) / _2846._m1[_1400._m0[_9189]]._m0.w;
                                    float3 _9857 = abs(_9720);
                                    float _9859 = _9857.x;
                                    float _9861 = _9857.y;
                                    bool _9862 = _9859 >= _9861;
                                    bool _9870;
                                    if (_9862)
                                    {
                                        _9870 = _9859 >= _9857.z;
                                    }
                                    else
                                    {
                                        _9870 = _9862;
                                    }
                                    int _16220;
                                    if (_9870)
                                    {
                                        _16220 = (_9720.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _9896 = _9861 >= _9859;
                                        bool _9904;
                                        if (_9896)
                                        {
                                            _9904 = _9861 >= _9857.z;
                                        }
                                        else
                                        {
                                            _9904 = _9896;
                                        }
                                        int _16222;
                                        if (_9904)
                                        {
                                            _16222 = (_9720.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16222 = (_9720.z > 0.0) ? 4 : 5;
                                        }
                                        _16220 = _16222;
                                    }
                                    float3 _16225;
                                    float3 _16230;
                                    if (_16220 == 0)
                                    {
                                        _16230 = float3(0.0, -1.0, 0.0);
                                        _16225 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16226;
                                        float3 _16231;
                                        if (_16220 == 1)
                                        {
                                            _16231 = float3(0.0, -1.0, 0.0);
                                            _16226 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16227;
                                            float3 _16232;
                                            if (_16220 == 2)
                                            {
                                                _16232 = float3(0.0, 0.0, 1.0);
                                                _16227 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _9968 = _16220 == 3;
                                                float3 _16228;
                                                if (_9968)
                                                {
                                                    _16228 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16228 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16220 == 4));
                                                }
                                                _16232 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_9968));
                                                _16227 = _16228;
                                            }
                                            _16231 = _16232;
                                            _16226 = _16227;
                                        }
                                        _16230 = _16231;
                                        _16225 = _16226;
                                    }
                                    float2 _9738 = float2(0.5) / _9669;
                                    float2 _9741 = _9676 + _9738;
                                    float2 _9747 = (_9676 + float2(0.03125)) - _9738;
                                    float _9754 = _9492 * fast::clamp(1.0 - (_3466 * 0.00048828125), 0.0, 1.0);
                                    int _16235;
                                    if (_9754 > 0.300000011920928955078125)
                                    {
                                        _16235 = 1;
                                    }
                                    else
                                    {
                                        _16235 = (_9754 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _9767 = max(1, (_335._m18 / _16235));
                                    float _16237;
                                    _16237 = 0.0;
                                    float _9841;
                                    for (int _16236 = 0; _16236 < _9767; _16237 = _9841, _16236++)
                                    {
                                        float3 _9813 = _9720 + (((_16225 * ((_8856 * _2461[_16236].x) - (_8854 * _2461[_16236].y))) - (_16230 * ((_8854 * _2461[_16236].x) + (_8856 * _2461[_16236].y)))) * _9698);
                                        float3 _9985 = abs(_9813);
                                        float _9987 = _9985.x;
                                        float _9989 = _9985.y;
                                        bool _9990 = _9987 >= _9989;
                                        bool _9998;
                                        if (_9990)
                                        {
                                            _9998 = _9987 >= _9985.z;
                                        }
                                        else
                                        {
                                            _9998 = _9990;
                                        }
                                        float _16238;
                                        float _16243;
                                        float _16248;
                                        int _16253;
                                        if (_9998)
                                        {
                                            bool _10004 = _9813.x > 0.0;
                                            float _16239;
                                            if (_10004)
                                            {
                                                _16239 = -_9813.z;
                                            }
                                            else
                                            {
                                                _16239 = _9813.z;
                                            }
                                            _16253 = _10004 ? 0 : 1;
                                            _16248 = _9987;
                                            _16243 = -_9813.y;
                                            _16238 = _16239;
                                        }
                                        else
                                        {
                                            bool _10024 = _9989 >= _9987;
                                            bool _10032;
                                            if (_10024)
                                            {
                                                _10032 = _9989 >= _9985.z;
                                            }
                                            else
                                            {
                                                _10032 = _10024;
                                            }
                                            float _16240;
                                            float _16245;
                                            float _16250;
                                            int _16255;
                                            if (_10032)
                                            {
                                                bool _10038 = _9813.y > 0.0;
                                                float _16246;
                                                if (_10038)
                                                {
                                                    _16246 = _9813.z;
                                                }
                                                else
                                                {
                                                    _16246 = -_9813.z;
                                                }
                                                _16255 = _10038 ? 2 : 3;
                                                _16250 = _9989;
                                                _16245 = _16246;
                                                _16240 = _9813.x;
                                            }
                                            else
                                            {
                                                bool _10056 = _9813.z > 0.0;
                                                float _16242;
                                                if (_10056)
                                                {
                                                    _16242 = _9813.x;
                                                }
                                                else
                                                {
                                                    _16242 = -_9813.x;
                                                }
                                                _16255 = _10056 ? 4 : 5;
                                                _16250 = _9985.z;
                                                _16245 = -_9813.y;
                                                _16240 = _16242;
                                            }
                                            _16253 = _16255;
                                            _16248 = _16250;
                                            _16243 = _16245;
                                            _16238 = _16240;
                                        }
                                        float2 _10081 = (float2(_16238, _16243) / float2(2.0 * _16248)) + float2(0.5);
                                        _10081.y = 1.0 - _10081.y;
                                        float3 _9837 = float3(fast::clamp(_9676 + (_10081 * float2(0.03125)), _9741, _9747), _9726);
                                        float _16258;
                                        do
                                        {
                                            if (_16253 == 0)
                                            {
                                                _16258 = _2194.sample_compare(_2194Smplr, _9837.xy, _9726);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16253 == 1)
                                                {
                                                    _16258 = _2205.sample_compare(_2205Smplr, _9837.xy, _9726);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16253 == 2)
                                                    {
                                                        _16258 = _2216.sample_compare(_2216Smplr, _9837.xy, _9726);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16253 == 3)
                                                        {
                                                            _16258 = _2227.sample_compare(_2227Smplr, _9837.xy, _9726);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16253 == 4)
                                                            {
                                                                _16258 = _2238.sample_compare(_2238Smplr, _9837.xy, _9726);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16258 = _2245.sample_compare(_2245Smplr, _9837.xy, _9726);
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
                                        _9841 = _16237 + _16258;
                                    }
                                    _16275 = _16237 / float(_9767);
                                    break;
                                } while(false);
                                if (_16275 <= 0.0)
                                {
                                    _16370 = _15751;
                                    _16369 = _15748;
                                    break;
                                }
                                _16370 = _15751 + ((_9606 * _16217) * _16275);
                                _16369 = _15748 + (((_9606 * _16275) * _15319.xyz) * powr(fast::max(0.0, dot(fast::normalize(_9506 + _3461), _15733)), _15732.w));
                                break;
                            } while(false);
                        }
                        _15750 = _15751;
                        _15747 = _15748;
                    }
                    else
                    {
                        _15750 = float3(0.0);
                        _15747 = float3(0.0);
                    }
                    float3 _15746;
                    float3 _15749;
                    _15749 = _15750;
                    _15746 = _15747;
                    spvUnsafeArray<uint4, 4> _9157;
                    float3 _17105;
                    float3 _17106;
                    for (int _15737 = 0; _15737 < _2876._m0; _15749 = _17106, _15746 = _17105, _15737++)
                    {
                        _9157[0] = _2883._m0[0u];
                        _9157[1] = _2883._m0[1u];
                        _9157[2] = _2883._m0[2u];
                        _9157[3] = _2883._m0[3u];
                        if ((_9157[_15737 >> 7][(_15737 >> 5) & 3] & (1u << uint(_15737 & 31))) != 0u)
                        {
                            float3 _16189;
                            float3 _16190;
                            do
                            {
                                float3 _10207 = _2876._m1[_15737]._m0.xyz - _3456._m0;
                                float _10216 = fast::clamp(1.0 - (length(_10207) / _2876._m1[_15737]._m0.w), 0.0, 1.0);
                                if (_10216 <= 0.0)
                                {
                                    _16190 = _15749;
                                    _16189 = _15746;
                                    break;
                                }
                                float3 _10230 = fast::normalize(_335._m2 * float4(_10207, 0.0)).xyz;
                                float _10245 = dot(_10230, _15733);
                                float _16037;
                                if ((((_1038._m7 & 112) != int(0u)) || ((_1038._m7 & 8) != int(0u))) || (_1038._m14 != 0))
                                {
                                    _16037 = abs(_10245);
                                }
                                else
                                {
                                    _16037 = fast::max(0.0, _10245);
                                }
                                if ((_10216 * _16037) <= 0.0)
                                {
                                    _16190 = _15749;
                                    _16189 = _15746;
                                    break;
                                }
                                float3 _10317 = (_2876._m1[_15737]._m1.xyz * _2876._m1[_15737]._m1.w) * _335._m13;
                                float3 _10330 = powr(fast::max(mix(float3(dot(_10317, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10317, float3(_335._m14)) * _10216, float3(0.0)), float3(2.2000000476837158203125));
                                float _16095;
                                do
                                {
                                    if (_2876._m1[_15737]._m2.x < 0.0)
                                    {
                                        _16095 = 1.0;
                                        break;
                                    }
                                    float2 _10393 = float2(int2(_2194.get_width(), _2194.get_height()));
                                    float2 _10400 = _2876._m1[_15737]._m2 / _10393;
                                    float3 _10410 = _3456._m0 - _2876._m1[_15737]._m0.xyz;
                                    float _10422 = ((_2876._m1[_15737]._m0.w * 3.0) * (length(_10410) / _2876._m1[_15737]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10444 = (_3456._m0 + ((_3456._m1 * _10422) * (1.0 - fast::max(dot(_3456._m1, fast::normalize(-_10410)), 0.0)))) - _2876._m1[_15737]._m0.xyz;
                                    float _10450 = length(_10444) / _2876._m1[_15737]._m0.w;
                                    float3 _10581 = abs(_10444);
                                    float _10583 = _10581.x;
                                    float _10585 = _10581.y;
                                    bool _10586 = _10583 >= _10585;
                                    bool _10594;
                                    if (_10586)
                                    {
                                        _10594 = _10583 >= _10581.z;
                                    }
                                    else
                                    {
                                        _10594 = _10586;
                                    }
                                    int _16040;
                                    if (_10594)
                                    {
                                        _16040 = (_10444.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10620 = _10585 >= _10583;
                                        bool _10628;
                                        if (_10620)
                                        {
                                            _10628 = _10585 >= _10581.z;
                                        }
                                        else
                                        {
                                            _10628 = _10620;
                                        }
                                        int _16042;
                                        if (_10628)
                                        {
                                            _16042 = (_10444.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16042 = (_10444.z > 0.0) ? 4 : 5;
                                        }
                                        _16040 = _16042;
                                    }
                                    float3 _16045;
                                    float3 _16050;
                                    if (_16040 == 0)
                                    {
                                        _16050 = float3(0.0, -1.0, 0.0);
                                        _16045 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16046;
                                        float3 _16051;
                                        if (_16040 == 1)
                                        {
                                            _16051 = float3(0.0, -1.0, 0.0);
                                            _16046 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16047;
                                            float3 _16052;
                                            if (_16040 == 2)
                                            {
                                                _16052 = float3(0.0, 0.0, 1.0);
                                                _16047 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10692 = _16040 == 3;
                                                float3 _16048;
                                                if (_10692)
                                                {
                                                    _16048 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16048 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16040 == 4));
                                                }
                                                _16052 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10692));
                                                _16047 = _16048;
                                            }
                                            _16051 = _16052;
                                            _16046 = _16047;
                                        }
                                        _16050 = _16051;
                                        _16045 = _16046;
                                    }
                                    float2 _10462 = float2(0.5) / _10393;
                                    float2 _10465 = _10400 + _10462;
                                    float2 _10471 = (_10400 + float2(0.03125)) - _10462;
                                    float _10478 = _10216 * fast::clamp(1.0 - (_3466 * 0.00048828125), 0.0, 1.0);
                                    int _16055;
                                    if (_10478 > 0.300000011920928955078125)
                                    {
                                        _16055 = 1;
                                    }
                                    else
                                    {
                                        _16055 = (_10478 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10491 = max(1, (_335._m18 / _16055));
                                    float _16057;
                                    _16057 = 0.0;
                                    float _10565;
                                    for (int _16056 = 0; _16056 < _10491; _16057 = _10565, _16056++)
                                    {
                                        float3 _10537 = _10444 + (((_16045 * ((_8856 * _2461[_16056].x) - (_8854 * _2461[_16056].y))) - (_16050 * ((_8854 * _2461[_16056].x) + (_8856 * _2461[_16056].y)))) * _10422);
                                        float3 _10709 = abs(_10537);
                                        float _10711 = _10709.x;
                                        float _10713 = _10709.y;
                                        bool _10714 = _10711 >= _10713;
                                        bool _10722;
                                        if (_10714)
                                        {
                                            _10722 = _10711 >= _10709.z;
                                        }
                                        else
                                        {
                                            _10722 = _10714;
                                        }
                                        float _16058;
                                        float _16063;
                                        float _16068;
                                        int _16073;
                                        if (_10722)
                                        {
                                            bool _10728 = _10537.x > 0.0;
                                            float _16059;
                                            if (_10728)
                                            {
                                                _16059 = -_10537.z;
                                            }
                                            else
                                            {
                                                _16059 = _10537.z;
                                            }
                                            _16073 = _10728 ? 0 : 1;
                                            _16068 = _10711;
                                            _16063 = -_10537.y;
                                            _16058 = _16059;
                                        }
                                        else
                                        {
                                            bool _10748 = _10713 >= _10711;
                                            bool _10756;
                                            if (_10748)
                                            {
                                                _10756 = _10713 >= _10709.z;
                                            }
                                            else
                                            {
                                                _10756 = _10748;
                                            }
                                            float _16060;
                                            float _16065;
                                            float _16070;
                                            int _16075;
                                            if (_10756)
                                            {
                                                bool _10762 = _10537.y > 0.0;
                                                float _16066;
                                                if (_10762)
                                                {
                                                    _16066 = _10537.z;
                                                }
                                                else
                                                {
                                                    _16066 = -_10537.z;
                                                }
                                                _16075 = _10762 ? 2 : 3;
                                                _16070 = _10713;
                                                _16065 = _16066;
                                                _16060 = _10537.x;
                                            }
                                            else
                                            {
                                                bool _10780 = _10537.z > 0.0;
                                                float _16062;
                                                if (_10780)
                                                {
                                                    _16062 = _10537.x;
                                                }
                                                else
                                                {
                                                    _16062 = -_10537.x;
                                                }
                                                _16075 = _10780 ? 4 : 5;
                                                _16070 = _10709.z;
                                                _16065 = -_10537.y;
                                                _16060 = _16062;
                                            }
                                            _16073 = _16075;
                                            _16068 = _16070;
                                            _16063 = _16065;
                                            _16058 = _16060;
                                        }
                                        float2 _10805 = (float2(_16058, _16063) / float2(2.0 * _16068)) + float2(0.5);
                                        _10805.y = 1.0 - _10805.y;
                                        float3 _10561 = float3(fast::clamp(_10400 + (_10805 * float2(0.03125)), _10465, _10471), _10450);
                                        float _16078;
                                        do
                                        {
                                            if (_16073 == 0)
                                            {
                                                _16078 = _2194.sample_compare(_2194Smplr, _10561.xy, _10450);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16073 == 1)
                                                {
                                                    _16078 = _2205.sample_compare(_2205Smplr, _10561.xy, _10450);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16073 == 2)
                                                    {
                                                        _16078 = _2216.sample_compare(_2216Smplr, _10561.xy, _10450);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16073 == 3)
                                                        {
                                                            _16078 = _2227.sample_compare(_2227Smplr, _10561.xy, _10450);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16073 == 4)
                                                            {
                                                                _16078 = _2238.sample_compare(_2238Smplr, _10561.xy, _10450);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16078 = _2245.sample_compare(_2245Smplr, _10561.xy, _10450);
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
                                        _10565 = _16057 + _16078;
                                    }
                                    _16095 = _16057 / float(_10491);
                                    break;
                                } while(false);
                                if (_16095 <= 0.0)
                                {
                                    _16190 = _15749;
                                    _16189 = _15746;
                                    break;
                                }
                                _16190 = _15749 + ((_10330 * _16037) * _16095);
                                _16189 = _15746 + (((_10330 * _16095) * _15319.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10230 + _3461), _15733)), _15732.w));
                                break;
                            } while(false);
                            _17106 = _16190;
                            _17105 = _16189;
                        }
                        else
                        {
                            _17106 = _15749;
                            _17105 = _15746;
                        }
                    }
                    float3 _15800;
                    do
                    {
                        float4 _10981 = _1457.sample(_1457Smplr, _3456._m7);
                        float3 _10989 = ((_10981.xyz * 2.0) - float3(1.0)) * _335._m15;
                        float _10907 = length(_10989);
                        if (_10907 == 0.0)
                        {
                            _15800 = _15749;
                            break;
                        }
                        float _10933 = _10907 * ((dot(_3456._m3, fast::normalize(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz) * _10989)) < (-0.25)) ? 0.25 : 1.0);
                        if (_10933 == 0.0)
                        {
                            _15800 = _15749;
                            break;
                        }
                        float3 _10949 = (_3456._m0 * 0.0500000007450580596923828125) + float3(float(_335._m11) * 0.0005000000237487256526947021484375);
                        float3 _11004 = floor(_10949);
                        float3 _11007 = _10949 - _11004;
                        float3 _11015 = (_11007 * _11007) * (float3(3.0) - (_11007 * 2.0));
                        float3 _11089 = fract(_11004 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11098 = _11089 + float3(dot(_11089, _11089.yxz + float3(19.1900005340576171875)));
                        float _11100 = _11098.x;
                        float _11102 = _11098.y;
                        float _11105 = _11098.z;
                        float3 _11132 = fract((_11004 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11141 = _11132 + float3(dot(_11132, _11132.yxz + float3(19.1900005340576171875)));
                        float _11143 = _11141.x;
                        float _11145 = _11141.y;
                        float _11148 = _11141.z;
                        float _11029 = _11015.x;
                        float3 _11175 = fract((_11004 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11184 = _11175 + float3(dot(_11175, _11175.yxz + float3(19.1900005340576171875)));
                        float _11186 = _11184.x;
                        float _11188 = _11184.y;
                        float _11191 = _11184.z;
                        float3 _11218 = fract((_11004 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11227 = _11218 + float3(dot(_11218, _11218.yxz + float3(19.1900005340576171875)));
                        float _11229 = _11227.x;
                        float _11231 = _11227.y;
                        float _11234 = _11227.z;
                        float _11047 = _11015.z;
                        float3 _11261 = fract((_11004 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11270 = _11261 + float3(dot(_11261, _11261.yxz + float3(19.1900005340576171875)));
                        float _11272 = _11270.x;
                        float _11274 = _11270.y;
                        float _11277 = _11270.z;
                        float3 _11304 = fract((_11004 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11313 = _11304 + float3(dot(_11304, _11304.yxz + float3(19.1900005340576171875)));
                        float _11315 = _11313.x;
                        float _11317 = _11313.y;
                        float _11320 = _11313.z;
                        float3 _11347 = fract((_11004 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11356 = _11347 + float3(dot(_11347, _11347.yxz + float3(19.1900005340576171875)));
                        float _11358 = _11356.x;
                        float _11360 = _11356.y;
                        float _11363 = _11356.z;
                        float3 _11390 = fract((_11004 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11399 = _11390 + float3(dot(_11390, _11390.yxz + float3(19.1900005340576171875)));
                        float _11401 = _11399.x;
                        float _11403 = _11399.y;
                        float _11406 = _11399.z;
                        float _11084 = mix(mix(mix(dot(_11007, float3(-1.0) + (fract(float3((_11100 + _11102) * _11105, (_11100 + _11105) * _11102, (_11102 + _11105) * _11100)) * 2.0)), dot(_11007 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11143 + _11145) * _11148, (_11143 + _11148) * _11145, (_11145 + _11148) * _11143)) * 2.0)), _11029), mix(dot(_11007 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11186 + _11188) * _11191, (_11186 + _11191) * _11188, (_11188 + _11191) * _11186)) * 2.0)), dot(_11007 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11229 + _11231) * _11234, (_11229 + _11234) * _11231, (_11231 + _11234) * _11229)) * 2.0)), _11029), _11047), mix(mix(dot(_11007 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11272 + _11274) * _11277, (_11272 + _11277) * _11274, (_11274 + _11277) * _11272)) * 2.0)), dot(_11007 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11315 + _11317) * _11320, (_11315 + _11320) * _11317, (_11317 + _11320) * _11315)) * 2.0)), _11029), mix(dot(_11007 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_11358 + _11360) * _11363, (_11358 + _11363) * _11360, (_11360 + _11363) * _11358)) * 2.0)), dot(_11007 - float3(1.0), float3(-1.0) + (fract(float3((_11401 + _11403) * _11406, (_11401 + _11406) * _11403, (_11403 + _11406) * _11401)) * 2.0)), _11029), _11047), _11015.y);
                        _15800 = _15749 + fast::max(float3(0.0), ((_9313 + _15749) * _10933) * fast::clamp(powr(1.019999980926513671875 - abs(_11084), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _11451 = (_1038._m7 & 112) != int(0u);
                    bool _11455 = (_1038._m7 & 8) != int(0u);
                    bool _11458 = _1038._m14 != 0;
                    float3 _15802;
                    float3 _15803;
                    _15803 = _15800;
                    _15802 = _15746;
                    float3 _17119;
                    float3 _17120;
                    float _17265;
                    float _15950;
                    for (int _15801 = 0; _15801 < _335._m27; _15950 = _17265, _15803 = _17120, _15802 = _17119, _15801++)
                    {
                        float3 _11478 = fast::normalize(_335._m2 * float4(_335._m29[_15801]._m0.xyz, 0.0)).xyz;
                        float _11482 = dot(_11478, _15733);
                        float _15918;
                        if ((_11451 || _11455) || _11458)
                        {
                            _15918 = abs(_11482);
                        }
                        else
                        {
                            _15918 = fast::max(0.0, _11482);
                        }
                        if (_15918 <= 0.0)
                        {
                            _17265 = _15950;
                            _17120 = _15803;
                            _17119 = _15802;
                            continue;
                        }
                        float _15966;
                        if (_335._m29[_15801]._m5 > 0.0)
                        {
                            float _11597 = mix(1.0, _1649.sample(_1649Smplr, (((_3456._m0.xy + (_335._m41.xy * (_335._m41.z - _3456._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_15801]._m5 * fast::clamp(1.0 - ((_3456._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                            if (_11597 <= 0.0)
                            {
                                _17265 = _15950;
                                _17120 = _15803;
                                _17119 = _15802;
                                continue;
                            }
                            _15966 = _11597;
                        }
                        else
                        {
                            _15966 = 1.0;
                        }
                        float _15945;
                        do
                        {
                            if (_335._m29[_15801]._m3 == 0)
                            {
                                _15945 = 1.0;
                                break;
                            }
                            float2 _11649 = float2(1.0) / float2(int3(_1764.get_width(), _1764.get_height(), _1764.get_array_size()).xy);
                            bool _15937;
                            float _15946;
                            int _15921 = 0;
                            for (;;)
                            {
                                if (_15921 < _335._m29[_15801]._m3)
                                {
                                    int _11732 = _15921 / 4;
                                    int _11734 = spvSMod(_15921, 4);
                                    float4 _11750 = _335._m29[_15801]._m7[_15921] * float4(_3456._m0 + (_9259 * _335._m29[_15801]._m2[_11732][_11734]), 1.0);
                                    float _11753 = _11750.x * 0.5;
                                    float _11754 = _11753 + 0.5;
                                    float _11757 = _11750.y * 0.5;
                                    float _11758 = 0.5 - _11757;
                                    float _11760 = _11750.z;
                                    float3 _11761 = float3(_11754, _11758, _11760);
                                    float _11777 = _11649.x * 2.0;
                                    float _11778 = fast::min(fast::min(_11754, _11758), fast::min(0.5 - _11753, _11757 + 0.5)) - _11777;
                                    if ((isunordered(_11778, 0.0) || _11778 < 0.0))
                                    {
                                        _15921++;
                                        continue;
                                    }
                                    float _11826 = float(_335._m29[_15801]._m4 + _15921);
                                    int _15922;
                                    float _15923;
                                    _15923 = 0.0;
                                    _15922 = -1;
                                    float _15944;
                                    for (; _15922 <= 1; _15923 = _15944, _15922++)
                                    {
                                        _15944 = _15923;
                                        for (int _15942 = -1; _15942 <= 1; )
                                        {
                                            float4 _11853 = float4(_11761.xy + (float2(float(_15922), float(_15942)) * _11649), _11826, _11760);
                                            _15944 += _1764.sample_compare(_1764Smplr, _11853.xy, uint(rint(_11853.z)), _11760);
                                            _15942++;
                                            continue;
                                        }
                                    }
                                    float _11867 = _15923 * 0.111111111938953399658203125;
                                    int _11798 = _15921 + 1;
                                    bool _11804 = _335._m29[_15801]._m6 > 0.0;
                                    float _15924;
                                    if ((_11798 == _335._m29[_15801]._m3) && _11804)
                                    {
                                        _15924 = mix(1.0, _11867, fast::clamp(_11778 / _335._m29[_15801]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _15924 = _11867;
                                    }
                                    float _11674 = _11778 * 10.0;
                                    bool _11676 = _11674 < 1.0;
                                    bool _11683;
                                    if (_11676)
                                    {
                                        _11683 = _11798 < _335._m29[_15801]._m3;
                                    }
                                    else
                                    {
                                        _11683 = _11676;
                                    }
                                    float _15934;
                                    if (_11683)
                                    {
                                        float4 _11892 = _335._m29[_15801]._m7[_11798] * float4(_3456._m0 + (_9259 * _335._m29[_15801]._m2[_11798 / 4][spvSMod(_11798, 4)]), 1.0);
                                        float _11895 = _11892.x * 0.5;
                                        float _11896 = _11895 + 0.5;
                                        float _11899 = _11892.y * 0.5;
                                        float _11900 = 0.5 - _11899;
                                        float _11902 = _11892.z;
                                        float3 _11903 = float3(_11896, _11900, _11902);
                                        float _11920 = fast::min(fast::min(_11896, _11900), fast::min(0.5 - _11895, _11899 + 0.5)) - _11777;
                                        float _15935;
                                        if (_11920 >= 0.0)
                                        {
                                            float _11968 = float(_335._m29[_15801]._m4 + _11798);
                                            int _15929;
                                            float _15930;
                                            _15930 = 0.0;
                                            _15929 = -1;
                                            float _15941;
                                            for (; _15929 <= 1; _15930 = _15941, _15929++)
                                            {
                                                _15941 = _15930;
                                                for (int _15939 = -1; _15939 <= 1; )
                                                {
                                                    float4 _11995 = float4(_11903.xy + (float2(float(_15929), float(_15939)) * _11649), _11968, _11902);
                                                    _15941 += _1764.sample_compare(_1764Smplr, _11995.xy, uint(rint(_11995.z)), _11902);
                                                    _15939++;
                                                    continue;
                                                }
                                            }
                                            float _12009 = _15930 * 0.111111111938953399658203125;
                                            float _15931;
                                            if (((_15921 + 2) == _335._m29[_15801]._m3) && _11804)
                                            {
                                                _15931 = mix(1.0, _12009, fast::clamp(_11920 / _335._m29[_15801]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _15931 = _12009;
                                            }
                                            _15935 = mix(_15931, _15924, _11674);
                                        }
                                        else
                                        {
                                            float _15936;
                                            if (_11804)
                                            {
                                                _15936 = mix(1.0, _15924, _11674);
                                            }
                                            else
                                            {
                                                _15936 = _15924;
                                            }
                                            _15935 = _15936;
                                        }
                                        _15934 = _15935;
                                    }
                                    else
                                    {
                                        _15934 = _15924;
                                    }
                                    _15946 = _15934;
                                    _15937 = true;
                                    break;
                                }
                                else
                                {
                                    _15946 = _15950;
                                    _15937 = false;
                                    break;
                                }
                            }
                            if (_15937)
                            {
                                _15945 = _15946;
                                break;
                            }
                            _15945 = 1.0;
                            break;
                        } while(false);
                        float _11524 = _15966 * _15945;
                        if (_11524 <= 0.0)
                        {
                            _17265 = _15945;
                            _17120 = _15803;
                            _17119 = _15802;
                            continue;
                        }
                        float3 _12029 = (_335._m29[_15801]._m1.xyz * _335._m29[_15801]._m1.w) * _335._m13;
                        float3 _12042 = powr(fast::max(mix(float3(dot(_12029, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12029, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _17265 = _15945;
                        _17120 = _15803 + ((_12042 * _15918) * _11524);
                        _17119 = _15802 + (((_12042 * _11524) * _15319.xyz) * powr(fast::max(0.0, dot(fast::normalize(_11478 + _3461), _15733)), _15732.w));
                    }
                    _15810 = _15802;
                    _15805 = _15803;
                    _15804 = _9313;
                }
                else
                {
                    _15810 = float3(0.0);
                    _15805 = float3(0.0);
                    _15804 = float3(0.0);
                }
                float3 _15819;
                float3 _15820;
                float3 _15821;
                if (_8842 > 0.0)
                {
                    float3 _8880 = float3(_8842);
                    bool _12094;
                    if (_3476)
                    {
                        _12094 = (_1038._m7 & 120) == 0;
                    }
                    else
                    {
                        _12094 = _3476;
                    }
                    float3 _12097 = fast::normalize(_3456._m1);
                    float3 _15807;
                    _15807 = float3(0.0);
                    float3 _17121;
                    for (int _15806 = 0; _15806 < _335._m27; _15807 = _17121, _15806++)
                    {
                        float _12110 = dot(_335._m29[_15806]._m0.xyz, _12097);
                        float _15896;
                        if (_12094)
                        {
                            _15896 = fast::max(0.0, _12110);
                        }
                        else
                        {
                            _15896 = abs(_12110);
                        }
                        if (_15896 <= 0.0)
                        {
                            _17121 = _15807;
                            continue;
                        }
                        float _15898;
                        if (_335._m29[_15806]._m5 > 0.0)
                        {
                            _15898 = mix(1.0, _1649.sample(_1649Smplr, (((_3456._m0.xy + (_335._m41.xy * (_335._m41.z - _3456._m0.z))) - _335._m40.xy) * _335._m40.zw), level(0.0)).x, _335._m29[_15806]._m5 * fast::clamp(1.0 - ((_3456._m0.z - _335._m41.z) * _335._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _15898 = 1.0;
                        }
                        float _15911;
                        if (_15898 > 0.0)
                        {
                            float _15901;
                            do
                            {
                                int _12226 = _335._m29[_15806]._m3 - 1;
                                if (_12226 < 0)
                                {
                                    _15901 = 1.0;
                                    break;
                                }
                                float4 _12307 = _335._m29[_15806]._m7[_12226] * float4(_3456._m0 + (_12097 * _335._m29[_15806]._m2[_12226 / 4][spvSMod(_12226, 4)]), 1.0);
                                float _12310 = _12307.x * 0.5;
                                float _12311 = _12310 + 0.5;
                                float _12314 = _12307.y * 0.5;
                                float _12315 = 0.5 - _12314;
                                float _12317 = _12307.z;
                                float _12335 = fast::min(fast::min(_12311, _12315), fast::min(0.5 - _12310, _12314 + 0.5)) - ((float2(1.0) / float2(int3(_1764.get_width(), _1764.get_height(), _1764.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12335, 0.0) || _12335 < 0.0))
                                {
                                    _15901 = 1.0;
                                    break;
                                }
                                float4 _12262 = float4(_12311, _12315, float(_335._m29[_15806]._m4 + _12226), _12317);
                                float _12264 = _1764.sample_compare(_1764Smplr, _12262.xy, uint(rint(_12262.z)), _12317);
                                float _15900;
                                if (_335._m29[_15806]._m6 > 0.0)
                                {
                                    _15900 = mix(1.0, _12264, fast::clamp(_12335 / _335._m29[_15806]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _15900 = _12264;
                                }
                                _15901 = _15900;
                                break;
                            } while(false);
                            _15911 = _15898 * _15901;
                        }
                        else
                        {
                            _15911 = _15898;
                        }
                        float3 _12357 = (_335._m29[_15806]._m1.xyz * _335._m29[_15806]._m1.w) * _335._m13;
                        _17121 = _15807 + ((powr(fast::max(mix(float3(dot(_12357, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12357, float3(_335._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _15896) * _15911);
                    }
                    _15821 = mix(_15804, _3456._m9, _8880);
                    _15820 = mix(_15805, _3456._m10 + _15807, _8880);
                    _15819 = _15810 * (1.0 - _8842);
                }
                else
                {
                    _15821 = _15804;
                    _15820 = _15805;
                    _15819 = _15810;
                }
                float4 _3749 = out.m_3450;
                float3 _12391 = powr(fast::max((powr(fast::max(_3749.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), (_15821 * (1.0 - (in.m_3294 * _335._m16))) + _15820, float3(_1038._m19))) + (_15819 * _1038._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3450.x = _12391.x;
                out.m_3450.y = _12391.y;
                out.m_3450.z = _12391.z;
            }
            if ((_1038._m14 & 262144) == 262144)
            {
                float4 _3775 = out.m_3450;
                float3 _3777 = _3775.xyz + (_15604.xyz * _1038._m20);
                out.m_3450.x = _3777.x;
                out.m_3450.y = _3777.y;
                out.m_3450.z = _3777.z;
            }
            float4 _3785 = out.m_3450;
            float4 _15894;
            do
            {
                float _12519 = _335._m6.w * _335._m34;
                float3 _12593 = transpose(float3x3(_335._m2[0].xyz, _335._m2[1].xyz, _335._m2[2].xyz)) * _335._m2[3].xyz;
                float3 _12594 = -_12593;
                float _12546 = _12594.z;
                float _12550 = fast::min(_12546, _3456._m0.z);
                float _12554 = fast::max(_12546, _3456._m0.z);
                float _12557 = _12554 - _12550;
                float _15871;
                if (_12557 > 1.0)
                {
                    _15871 = ((fast::min(_12554, _335._m35) - fast::min(_12550, _335._m35)) + (_335._m37 * (exp((-fast::max(fast::max(_12550, _335._m35) - _335._m35, 0.0)) / _335._m37) - exp((-fast::max(fast::max(_12554, _335._m35) - _335._m35, 0.0)) / _335._m37)))) / _12557;
                }
                else
                {
                    _15871 = exp((-fast::max((0.5 * (_12550 + _12554)) - _335._m35, 0.0)) / _335._m37);
                }
                float _12533 = _12519 * smoothstep(_335._m7.x, fast::max(_335._m7.y, _335._m7.x + 1.0), _3466 * mix(_15871, 1.0, _335._m36));
                float _15876;
                do
                {
                    if (_335._m6.w <= 0.0)
                    {
                        _15876 = 0.0;
                        break;
                    }
                    float _15872;
                    do
                    {
                        if (_335._m28.y <= 0.0)
                        {
                            _15872 = 0.0;
                            break;
                        }
                        _15872 = smoothstep(_335._m28.x, fast::max(_335._m28.y, _335._m28.x + 1.0), distance(_12594, _3456._m0));
                        break;
                    } while(false);
                    float _15875;
                    do
                    {
                        if (_335._m7.w <= 0.0)
                        {
                            _15875 = 0.0;
                            break;
                        }
                        float _15874;
                        _15874 = 0.0;
                        for (int _15873 = 0; _15873 < 16; )
                        {
                            float2 _12761 = mix(_12594.xy, _3456._m0.xy, float2((float(_15873) + 0.5) * 0.0625));
                            float2 _12772 = fast::min(_12761 - _335._m8.xy, _335._m8.zw - _12761);
                            _15874 += (1.0 - smoothstep(0.0, _335._m7.w, fast::min(_12772.x, _12772.y)));
                            _15873++;
                            continue;
                        }
                        _15875 = 1.0 - exp(-(((_15874 * 0.375) * distance(_12594.xy, _3456._m0.xy)) / _335._m7.w));
                        break;
                    } while(false);
                    _15876 = _335._m6.w * fast::max(_15872, _15875);
                    break;
                } while(false);
                float _15883;
                if ((_1038._m14 & 16777216) == 16777216)
                {
                    _15883 = 1.0 - smoothstep(_1038._m24, _1038._m25, _3466);
                }
                else
                {
                    _15883 = 1.0;
                }
                if ((_1038._m14 & 67108864) == 67108864)
                {
                    float3 _12433 = mix(_3785.xyz, _335._m6.xyz, float3(_12533));
                    float4 _15555;
                    _15555.x = _12433.x;
                    _15555.y = _12433.y;
                    _15555.z = _12433.z;
                    float3 _12812 = fast::normalize(_3456._m0 + _12593);
                    float4 _12846 = _908.sample(_908Smplr, float3(-_12812.x, _12812.yz));
                    float _12869 = fast::max(dot(_12812, _335._m31.xyz), 0.0);
                    float _12873 = 1.0 - abs(_12812.z);
                    float _15889;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _15889 = 0.0;
                            break;
                        }
                        float3 _12928 = fast::normalize(_12812);
                        float _12930 = _12928.z;
                        float _15888;
                        if (_12930 > 0.0)
                        {
                            _15888 = fast::clamp((fast::max(_335._m35 - _12546, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_12546, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_12930 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15888 = 1.0;
                        }
                        _15889 = (_12519 * (1.0 - smoothstep(0.0, _335._m7.z, _12930))) * mix(_15888, 1.0, _335._m36);
                        break;
                    } while(false);
                    _15894 = float4(mix(_15555.xyz, mix((_12846.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_12869 * _12869) * _12869) * _12869) * _12873) * _12873) + (0.5 * powr(_12869, 64.0)))), _335._m6.xyz, float3(fast::max(_15889, _335._m6.w * _335._m30.w))), float3(_15876)), _3785.w * _15883);
                    break;
                }
                float4 _15895;
                if (_1038._m26 < 0.0)
                {
                    float3 _12470 = mix(_3785.xyz, _335._m6.xyz, float3(_12533));
                    float4 _15577 = _3785;
                    _15577.x = _12470.x;
                    _15577.y = _12470.y;
                    _15577.z = _12470.z;
                    float3 _13013 = fast::normalize(_3456._m0 + _12593);
                    float4 _13047 = _908.sample(_908Smplr, float3(-_13013.x, _13013.yz));
                    float _13070 = fast::max(dot(_13013, _335._m31.xyz), 0.0);
                    float _13074 = 1.0 - abs(_13013.z);
                    float _15885;
                    do
                    {
                        if (_335._m7.z <= 0.0)
                        {
                            _15885 = 0.0;
                            break;
                        }
                        float3 _13129 = fast::normalize(_13013);
                        float _13131 = _13129.z;
                        float _15884;
                        if (_13131 > 0.0)
                        {
                            _15884 = fast::clamp((fast::max(_335._m35 - _12546, 0.0) + (_335._m37 * exp((-fast::max(fast::max(_12546, _335._m35) - _335._m35, 0.0)) / _335._m37))) / (_13131 * _335._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _15884 = 1.0;
                        }
                        _15885 = (_12519 * (1.0 - smoothstep(0.0, _335._m7.z, _13131))) * mix(_15884, 1.0, _335._m36);
                        break;
                    } while(false);
                    float3 _12483 = mix(_15577.xyz, mix((_13047.xyz * _335._m30.xyz) + (_335._m33.xyz * ((((((_13070 * _13070) * _13070) * _13070) * _13074) * _13074) + (0.5 * powr(_13070, 64.0)))), _335._m6.xyz, float3(fast::max(_15885, _335._m6.w * _335._m30.w))), float3(_15876));
                    float4 _15590 = _15577;
                    _15590.x = _12483.x;
                    _15590.y = _12483.y;
                    _15590.z = _12483.z;
                    _15895 = _15590;
                }
                else
                {
                    _15895 = mix(float4(_1038._m26, _1038._m26, _1038._m26, _1038._m27), _3785, float4(((1.0 - _12533) * (1.0 - _15876)) * _15883));
                }
                _15894 = _15895;
                break;
            } while(false);
            out.m_3450 = _15894;
        }
        if (_335._m26 == 1)
        {
            float3 _16605;
            do
            {
                int3 _13258 = clamp(int3(floor(((_3456._m0 - _335._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_335._m5._m3.xyz) - int3(1));
                int _13285 = (((((_13258.z * int(_335._m5._m3.y)) + _13258.y) * int(_335._m5._m3.x)) + _13258.x) * 2) + 1;
                if (_1383._m0[_13285] < 3)
                {
                    _16605 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1383._m0[_13285] < 6)
                    {
                        _16605 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1383._m0[_13285] < 9)
                        {
                            _16605 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _16605 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3450.x = _16605.x;
            out.m_3450.y = _16605.y;
            out.m_3450.z = _16605.z;
        }
        break;
    } while(false);
    return out;
}


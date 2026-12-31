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

constant float _16449 = {};
constant float3 _16458 = {};
constant float4 _16483 = {};
constant float4 _18503 = {};

constant spvUnsafeArray<float2, 16> _2626 = spvUnsafeArray<float2, 16>({ float2(0.2770744860172271728515625, 0.69514548778533935546875), float2(-0.59327852725982666015625, -0.1203283965587615966796875), float2(0.449474990367889404296875, 0.246909797191619873046875), float2(-0.1460638940334320068359375, -0.5679666996002197265625), float2(0.64004981517791748046875, -0.407194793224334716796875), float2(-0.3631913959980010986328125, 0.79357779026031494140625), float2(0.124885700643062591552734375, -0.897523820400238037109375), float2(-0.7720317840576171875, 0.443845808506011962890625), float2(0.88518059253692626953125, 0.1653372943401336669921875), float2(-0.52380120754241943359375, -0.726029574871063232421875), float2(0.3642682135105133056640625, 0.596805393695831298828125), float2(-0.833170115947723388671875, -0.33283460140228271484375), float2(0.552725970745086669921875, -0.698580920696258544921875), float2(-0.24071229994297027587890625, 0.3153156936168670654296875), float2(0.72694051265716552734375, -0.14306400716304779052734375), float2(-0.64446747303009033203125, 0.64446747303009033203125) });

struct main0_out
{
    float4 m_3620 [[color(0)]];
    float m_3578 [[color(1)]];
};

struct main0_in
{
    float3 m_3626_m0 [[user(locn0)]];
    float3 m_3626_m1 [[user(locn1)]];
    float3 m_3626_m2 [[user(locn2)]];
    float3 m_3626_m3 [[user(locn3)]];
    float3 m_3626_m4 [[user(locn4)]];
    float3 m_3626_m5 [[user(locn5)]];
    float2 m_3626_m6 [[user(locn6)]];
    float3 m_3626_m7 [[user(locn7)]];
    float4 m_3626_m8 [[user(locn8)]];
    float3 m_3626_m9 [[user(locn9)]];
    float3 m_3626_m10 [[user(locn10)]];
    float m_3626_m11 [[user(locn11)]];
    float m_3456 [[user(locn13)]];
};

fragment main0_out main0(main0_in in [[stage_in]], constant _336& _338 [[buffer(0)]], constant _3044& _3046 [[buffer(1)]], constant _1039& _1041 [[buffer(2)]], const device _3007& _3009 [[buffer(3)]], const device _3037& _3039 [[buffer(4)]], const device _1389& _1391 [[buffer(5)]], const device _1406& _1408 [[buffer(6)]], texture2d_array<float> _1016 [[texture(0)]], depth2d<float> _2359 [[texture(1)]], depth2d<float> _2370 [[texture(2)]], depth2d<float> _2381 [[texture(3)]], depth2d<float> _2392 [[texture(4)]], depth2d<float> _2403 [[texture(5)]], depth2d<float> _2410 [[texture(6)]], texture3d<float> _1465 [[texture(7)]], texture3d<float> _1480 [[texture(8)]], texturecube<float> _911 [[texture(9)]], texture2d<float> _1178 [[texture(10)]], texture2d<float> _1182 [[texture(11)]], depth2d_array<float> _1929 [[texture(12)]], texture2d<float> _1814 [[texture(13)]], texture2d<float> _1542 [[texture(14)]], sampler _1016Smplr [[sampler(0)]], sampler _2359Smplr [[sampler(1)]], sampler _2370Smplr [[sampler(2)]], sampler _2381Smplr [[sampler(3)]], sampler _2392Smplr [[sampler(4)]], sampler _2403Smplr [[sampler(5)]], sampler _2410Smplr [[sampler(6)]], sampler _1465Smplr [[sampler(7)]], sampler _1480Smplr [[sampler(8)]], sampler _911Smplr [[sampler(9)]], sampler _1178Smplr [[sampler(10)]], sampler _1182Smplr [[sampler(11)]], sampler _1929Smplr [[sampler(12)]], sampler _1814Smplr [[sampler(13)]], sampler _1542Smplr [[sampler(14)]], float4 gl_FragCoord [[position]])
{
    main0_out out = {};
    _262 _3626 = {};
    _3626._m0 = in.m_3626_m0;
    _3626._m1 = in.m_3626_m1;
    _3626._m2 = in.m_3626_m2;
    _3626._m3 = in.m_3626_m3;
    _3626._m4 = in.m_3626_m4;
    _3626._m5 = in.m_3626_m5;
    _3626._m6 = in.m_3626_m6;
    _3626._m7 = in.m_3626_m7;
    _3626._m8 = in.m_3626_m8;
    _3626._m9 = in.m_3626_m9;
    _3626._m10 = in.m_3626_m10;
    _3626._m11 = in.m_3626_m11;
    do
    {
        out.m_3578 = gl_FragCoord.z;
        bool _3583 = _3046._m1 > 0.0;
        bool _3593;
        if (_3583)
        {
            _3593 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) < _3046._m1;
        }
        else
        {
            _3593 = _3583;
        }
        if (_3593)
        {
            discard_fragment();
        }
        bool _3599 = _3046._m1 < 0.0;
        bool _3610;
        if (_3599)
        {
            _3610 = fract(52.98291778564453125 * fract(dot(gl_FragCoord.xy, float2(0.067110560834407806396484375, 0.005837149918079376220703125)))) >= (1.0 + _3046._m1);
        }
        else
        {
            _3610 = _3599;
        }
        if (_3610)
        {
            discard_fragment();
        }
        if (_338._m25 != 0)
        {
            out.m_3620 = float4(1.0);
            break;
        }
        float3 _3631 = fast::normalize(-_3626._m2);
        float _3636 = length(_3626._m2);
        bool _3646 = _1041._m14 == 0;
        if (_3646)
        {
            float3 _4117 = float3(_3626._m6, 0.0);
            float4 _4118 = _1016.sample(_1016Smplr, _4117.xy, uint(rint(_4117.z)));
            if ((_1041._m7 & 1024) == 1024)
            {
                if (_4118.w < _1041._m8)
                {
                    discard_fragment();
                }
            }
            float4 _17280;
            do
            {
                if (int3(_1016.get_width(), _1016.get_height(), _1016.get_array_size()).z < 4)
                {
                    _17280 = float4(0.0);
                    break;
                }
                float3 _4135 = float3(_3626._m6, 3.0);
                _17280 = _1016.sample(_1016Smplr, _4135.xy, uint(rint(_4135.z)));
                break;
            } while(false);
            float3 _3681 = _4118.xyz * (1.0 - _17280.w);
            _4118.x = _3681.x;
            _4118.y = _3681.y;
            _4118.z = _3681.z;
            float3 _3700 = _4118.xyz + ((_1041._m34[0] * _17280.x).xyz * _17280.w);
            float4 _15803 = _4118;
            _15803.x = _3700.x;
            _15803.y = _3700.y;
            _15803.z = _3700.z;
            float3 _3719 = _15803.xyz + ((_1041._m34[1] * _17280.y).xyz * _17280.w);
            float4 _15811 = _15803;
            _15811.x = _3719.x;
            _15811.y = _3719.y;
            _15811.z = _3719.z;
            float3 _3738 = _15811.xyz + ((_1041._m34[2] * _17280.z).xyz * _17280.w);
            float4 _15819 = _15811;
            _15819.x = _3738.x;
            _15819.y = _3738.y;
            _15819.z = _3738.z;
            float4 _17285;
            if (_338._m26 == 2)
            {
                float3 _17283;
                do
                {
                    int3 _4198 = clamp(int3(floor(((_3626._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _4225 = (((((_4198.z * int(_338._m5._m3.y)) + _4198.y) * int(_338._m5._m3.x)) + _4198.x) * 2) + 1;
                    if (_1391._m0[_4225] < 3)
                    {
                        _17283 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_4225] < 6)
                        {
                            _17283 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1391._m0[_4225] < 9)
                            {
                                _17283 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _17283 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _4147 = _17283 * (0.5 + dot(_15819.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _15828 = _15819;
                _15828.x = _4147.x;
                _15828.y = _4147.y;
                _15828.z = _4147.z;
                _17285 = _15828;
            }
            else
            {
                _17285 = _15819;
            }
            out.m_3620 = _17285 * _3626._m8;
            float _4267 = fast::clamp((_3636 - _338._m17) * 0.0078125, 0.0, 1.0);
            float3 _17423;
            float3 _17424;
            float3 _17429;
            float4 _17444;
            float3 _17448;
            if (_4267 < 1.0)
            {
                float4 _17351;
                float3 _17352;
                if ((_1041._m14 & 131072) == 131072)
                {
                    _17352 = fast::normalize(_3626._m3);
                    _17351 = float4(_17285.xyz, powr(1.0 + _1041._m11, 4.0));
                }
                else
                {
                    float3 _4399 = float3(_3626._m6, 1.0);
                    float3 _4410 = float3(_1041._m9, _1041._m9, 1.0);
                    float3 _4435 = float3(_3626._m6, 2.0);
                    float4 _4436 = _1016.sample(_1016Smplr, _4435.xy, uint(rint(_4435.z)));
                    float3 _4441 = _4436.xyz * _1041._m10;
                    float4 _15834;
                    _15834.x = _4441.x;
                    _15834.y = _4441.y;
                    _15834.z = _4441.z;
                    float2 _4468;
                    _4468.x = _1016.calculate_clamped_lod(_1016Smplr, _3626._m6);
                    _4468.y = _1016.calculate_unclamped_lod(_1016Smplr, _3626._m6);
                    float _4490 = powr(1.0 + (_1041._m11 * _4436.w), 4.0);
                    _17352 = fast::normalize(float3x3(_3626._m4, _3626._m5, _3626._m3) * (((_1016.sample(_1016Smplr, _4399.xy, uint(rint(_4399.z))).xyz * 2.0) - float3(1.0)) * _4410));
                    _17351 = float4(_15834.xyz * powr((_4490 + 8.0) / (powr(1.0 + _1041._m11, 4.0) + 8.0), 0.4545454680919647216796875), _4490 * fast::min(1.0 / (1.0 + (_4490 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _4399.xy, uint(rint(_4399.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _4410), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_4490 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _4399.xy, uint(rint(_4399.z)), level(fast::max(1.0, _4468.x))).xyz * 2.0) - float3(1.0)) * _4410), 0.0, 1.0)) - 1.0)))));
                }
                float3 _4561 = powr(fast::max(_17351.xyz, float3(0.0)), float3(2.2000000476837158203125));
                float4 _15849 = _17351;
                _15849.x = _4561.x;
                _15849.y = _4561.y;
                _15849.z = _4561.z;
                float _4569 = fract(sin(dot(_3626._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                float _4279 = sin(_4569);
                float _4281 = cos(_4569);
                float3 _4684 = fast::normalize(_3626._m1);
                float _4705 = 0.5 * _4684.z;
                float4 _4743 = _1480.sample(_1480Smplr, _3626._m7);
                float4 _4750 = _1480.sample(_1480Smplr, _3626._m7);
                float _4715 = fast::max(0.25, _4743.y) * (1.0 - (_4750.x * _338._m16));
                float3 _17354;
                _17354 = float3(0.0);
                for (int _17353 = 0; _17353 < _338._m27; )
                {
                    float3 _4803 = (_338._m29[_17353]._m1.xyz * _338._m29[_17353]._m1.w) * _338._m13;
                    _17354 += (powr(fast::max(mix(float3(dot(_4803, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _4803, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_17353]._m0.z, 0.0));
                    _17353++;
                    continue;
                }
                float3 _4738 = (powr(fast::max((powr(float3(2.0) + _911.sample(_911Smplr, _4684, level(6.0)).xyz, float3(2.0)) * float3(_338._m12)) * _4715, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _4705)) + (((_17354 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_4715), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _4705));
                float3 _17366;
                float3 _17369;
                if (_338._m23 == 0)
                {
                    int3 _4844 = clamp(int3(floor(((_3626._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _4865 = ((((_4844.z * int(_338._m5._m3.y)) + _4844.y) * int(_338._m5._m3.x)) + _4844.x) * 2;
                    int _4871 = _4865 + 1;
                    float3 _17367;
                    float3 _17370;
                    _17370 = float3(0.0);
                    _17367 = float3(0.0);
                    float3 _18043;
                    float3 _18044;
                    for (int _17355 = 0; _17355 < _1391._m0[_4871]; _17370 = _18044, _17367 = _18043, _17355++)
                    {
                        int _4614 = _1391._m0[_4865] + _17355;
                        do
                        {
                            float3 _4908 = _3009._m1[_1408._m0[_4614]]._m0.xyz - _3626._m0;
                            float _4917 = fast::clamp(1.0 - (length(_4908) / _3009._m1[_1408._m0[_4614]]._m0.w), 0.0, 1.0);
                            if (_4917 <= 0.0)
                            {
                                _18044 = _17370;
                                _18043 = _17367;
                                break;
                            }
                            float3 _4931 = fast::normalize(_338._m2 * float4(_4908, 0.0)).xyz;
                            float _4946 = dot(_4931, _17352);
                            float _17891;
                            if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                            {
                                _17891 = abs(_4946);
                            }
                            else
                            {
                                _17891 = fast::max(0.0, _4946);
                            }
                            if ((_4917 * _17891) <= 0.0)
                            {
                                _18044 = _17370;
                                _18043 = _17367;
                                break;
                            }
                            float3 _5018 = (_3009._m1[_1408._m0[_4614]]._m1.xyz * _3009._m1[_1408._m0[_4614]]._m1.w) * _338._m13;
                            float3 _5031 = powr(fast::max(mix(float3(dot(_5018, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5018, float3(_338._m14)) * _4917, float3(0.0)), float3(2.2000000476837158203125));
                            float _17949;
                            do
                            {
                                if (_3009._m1[_1408._m0[_4614]]._m2.x < 0.0)
                                {
                                    _17949 = 1.0;
                                    break;
                                }
                                float2 _5094 = float2(int2(_2359.get_width(), _2359.get_height()));
                                float2 _5101 = _3009._m1[_1408._m0[_4614]]._m2 / _5094;
                                float3 _5111 = _3626._m0 - _3009._m1[_1408._m0[_4614]]._m0.xyz;
                                float _5123 = ((_3009._m1[_1408._m0[_4614]]._m0.w * 3.0) * (length(_5111) / _3009._m1[_1408._m0[_4614]]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5145 = (_3626._m0 + ((_3626._m1 * _5123) * (1.0 - fast::max(dot(_3626._m1, fast::normalize(-_5111)), 0.0)))) - _3009._m1[_1408._m0[_4614]]._m0.xyz;
                                float _5151 = length(_5145) / _3009._m1[_1408._m0[_4614]]._m0.w;
                                float3 _5282 = abs(_5145);
                                float _5284 = _5282.x;
                                float _5286 = _5282.y;
                                bool _5287 = _5284 >= _5286;
                                bool _5295;
                                if (_5287)
                                {
                                    _5295 = _5284 >= _5282.z;
                                }
                                else
                                {
                                    _5295 = _5287;
                                }
                                int _17894;
                                if (_5295)
                                {
                                    _17894 = (_5145.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _5321 = _5286 >= _5284;
                                    bool _5329;
                                    if (_5321)
                                    {
                                        _5329 = _5286 >= _5282.z;
                                    }
                                    else
                                    {
                                        _5329 = _5321;
                                    }
                                    int _17896;
                                    if (_5329)
                                    {
                                        _17896 = (_5145.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17896 = (_5145.z > 0.0) ? 4 : 5;
                                    }
                                    _17894 = _17896;
                                }
                                float3 _17899;
                                float3 _17904;
                                if (_17894 == 0)
                                {
                                    _17904 = float3(0.0, -1.0, 0.0);
                                    _17899 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17900;
                                    float3 _17905;
                                    if (_17894 == 1)
                                    {
                                        _17905 = float3(0.0, -1.0, 0.0);
                                        _17900 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17901;
                                        float3 _17906;
                                        if (_17894 == 2)
                                        {
                                            _17906 = float3(0.0, 0.0, 1.0);
                                            _17901 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _5393 = _17894 == 3;
                                            float3 _17902;
                                            if (_5393)
                                            {
                                                _17902 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17902 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17894 == 4));
                                            }
                                            _17906 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_5393));
                                            _17901 = _17902;
                                        }
                                        _17905 = _17906;
                                        _17900 = _17901;
                                    }
                                    _17904 = _17905;
                                    _17899 = _17900;
                                }
                                float2 _5163 = float2(0.5) / _5094;
                                float2 _5166 = _5101 + _5163;
                                float2 _5172 = (_5101 + float2(0.03125)) - _5163;
                                float _5179 = _4917 * fast::clamp(1.0 - (_3636 * 0.00048828125), 0.0, 1.0);
                                int _17909;
                                if (_5179 > 0.300000011920928955078125)
                                {
                                    _17909 = 1;
                                }
                                else
                                {
                                    _17909 = (_5179 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5192 = max(1, (_338._m18 / _17909));
                                float _17911;
                                _17911 = 0.0;
                                float _5266;
                                for (int _17910 = 0; _17910 < _5192; _17911 = _5266, _17910++)
                                {
                                    float3 _5238 = _5145 + (((_17899 * ((_4281 * _2626[_17910].x) - (_4279 * _2626[_17910].y))) - (_17904 * ((_4279 * _2626[_17910].x) + (_4281 * _2626[_17910].y)))) * _5123);
                                    float3 _5410 = abs(_5238);
                                    float _5412 = _5410.x;
                                    float _5414 = _5410.y;
                                    bool _5415 = _5412 >= _5414;
                                    bool _5423;
                                    if (_5415)
                                    {
                                        _5423 = _5412 >= _5410.z;
                                    }
                                    else
                                    {
                                        _5423 = _5415;
                                    }
                                    float _17912;
                                    float _17917;
                                    float _17922;
                                    int _17927;
                                    if (_5423)
                                    {
                                        bool _5429 = _5238.x > 0.0;
                                        float _17913;
                                        if (_5429)
                                        {
                                            _17913 = -_5238.z;
                                        }
                                        else
                                        {
                                            _17913 = _5238.z;
                                        }
                                        _17927 = _5429 ? 0 : 1;
                                        _17922 = _5412;
                                        _17917 = -_5238.y;
                                        _17912 = _17913;
                                    }
                                    else
                                    {
                                        bool _5449 = _5414 >= _5412;
                                        bool _5457;
                                        if (_5449)
                                        {
                                            _5457 = _5414 >= _5410.z;
                                        }
                                        else
                                        {
                                            _5457 = _5449;
                                        }
                                        float _17914;
                                        float _17919;
                                        float _17924;
                                        int _17929;
                                        if (_5457)
                                        {
                                            bool _5463 = _5238.y > 0.0;
                                            float _17920;
                                            if (_5463)
                                            {
                                                _17920 = _5238.z;
                                            }
                                            else
                                            {
                                                _17920 = -_5238.z;
                                            }
                                            _17929 = _5463 ? 2 : 3;
                                            _17924 = _5414;
                                            _17919 = _17920;
                                            _17914 = _5238.x;
                                        }
                                        else
                                        {
                                            bool _5481 = _5238.z > 0.0;
                                            float _17916;
                                            if (_5481)
                                            {
                                                _17916 = _5238.x;
                                            }
                                            else
                                            {
                                                _17916 = -_5238.x;
                                            }
                                            _17929 = _5481 ? 4 : 5;
                                            _17924 = _5410.z;
                                            _17919 = -_5238.y;
                                            _17914 = _17916;
                                        }
                                        _17927 = _17929;
                                        _17922 = _17924;
                                        _17917 = _17919;
                                        _17912 = _17914;
                                    }
                                    float2 _5506 = (float2(_17912, _17917) / float2(2.0 * _17922)) + float2(0.5);
                                    _5506.y = 1.0 - _5506.y;
                                    float3 _5262 = float3(fast::clamp(_5101 + (_5506 * float2(0.03125)), _5166, _5172), _5151);
                                    float _17932;
                                    do
                                    {
                                        if (_17927 == 0)
                                        {
                                            _17932 = _2359.sample_compare(_2359Smplr, _5262.xy, _5151);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17927 == 1)
                                            {
                                                _17932 = _2370.sample_compare(_2370Smplr, _5262.xy, _5151);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17927 == 2)
                                                {
                                                    _17932 = _2381.sample_compare(_2381Smplr, _5262.xy, _5151);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17927 == 3)
                                                    {
                                                        _17932 = _2392.sample_compare(_2392Smplr, _5262.xy, _5151);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17927 == 4)
                                                        {
                                                            _17932 = _2403.sample_compare(_2403Smplr, _5262.xy, _5151);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17932 = _2410.sample_compare(_2410Smplr, _5262.xy, _5151);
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
                                    _5266 = _17911 + _17932;
                                }
                                _17949 = _17911 / float(_5192);
                                break;
                            } while(false);
                            if (_17949 <= 0.0)
                            {
                                _18044 = _17370;
                                _18043 = _17367;
                                break;
                            }
                            _18044 = _17370 + ((_5031 * _17891) * _17949);
                            _18043 = _17367 + (((_5031 * _17949) * _15849.xyz) * powr(fast::max(0.0, dot(fast::normalize(_4931 + _3631), _17352)), _17351.w));
                            break;
                        } while(false);
                    }
                    _17369 = _17370;
                    _17366 = _17367;
                }
                else
                {
                    _17369 = float3(0.0);
                    _17366 = float3(0.0);
                }
                float3 _17365;
                float3 _17368;
                _17368 = _17369;
                _17365 = _17366;
                spvUnsafeArray<uint4, 4> _4582;
                float3 _18236;
                float3 _18237;
                for (int _17356 = 0; _17356 < _3039._m0; _17368 = _18237, _17365 = _18236, _17356++)
                {
                    _4582[0] = _3046._m0[0u];
                    _4582[1] = _3046._m0[1u];
                    _4582[2] = _3046._m0[2u];
                    _4582[3] = _3046._m0[3u];
                    if ((_4582[_17356 >> 7][(_17356 >> 5) & 3] & (1u << uint(_17356 & 31))) != 0u)
                    {
                        float3 _17863;
                        float3 _17864;
                        do
                        {
                            float3 _5632 = _3039._m1[_17356]._m0.xyz - _3626._m0;
                            float _5641 = fast::clamp(1.0 - (length(_5632) / _3039._m1[_17356]._m0.w), 0.0, 1.0);
                            if (_5641 <= 0.0)
                            {
                                _17864 = _17368;
                                _17863 = _17365;
                                break;
                            }
                            float3 _5655 = fast::normalize(_338._m2 * float4(_5632, 0.0)).xyz;
                            float _5670 = dot(_5655, _17352);
                            float _17711;
                            if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                            {
                                _17711 = abs(_5670);
                            }
                            else
                            {
                                _17711 = fast::max(0.0, _5670);
                            }
                            if ((_5641 * _17711) <= 0.0)
                            {
                                _17864 = _17368;
                                _17863 = _17365;
                                break;
                            }
                            float3 _5742 = (_3039._m1[_17356]._m1.xyz * _3039._m1[_17356]._m1.w) * _338._m13;
                            float3 _5755 = powr(fast::max(mix(float3(dot(_5742, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _5742, float3(_338._m14)) * _5641, float3(0.0)), float3(2.2000000476837158203125));
                            float _17769;
                            do
                            {
                                if (_3039._m1[_17356]._m2.x < 0.0)
                                {
                                    _17769 = 1.0;
                                    break;
                                }
                                float2 _5818 = float2(int2(_2359.get_width(), _2359.get_height()));
                                float2 _5825 = _3039._m1[_17356]._m2 / _5818;
                                float3 _5835 = _3626._m0 - _3039._m1[_17356]._m0.xyz;
                                float _5847 = ((_3039._m1[_17356]._m0.w * 3.0) * (length(_5835) / _3039._m1[_17356]._m0.w)) * 0.004999999888241291046142578125;
                                float3 _5869 = (_3626._m0 + ((_3626._m1 * _5847) * (1.0 - fast::max(dot(_3626._m1, fast::normalize(-_5835)), 0.0)))) - _3039._m1[_17356]._m0.xyz;
                                float _5875 = length(_5869) / _3039._m1[_17356]._m0.w;
                                float3 _6006 = abs(_5869);
                                float _6008 = _6006.x;
                                float _6010 = _6006.y;
                                bool _6011 = _6008 >= _6010;
                                bool _6019;
                                if (_6011)
                                {
                                    _6019 = _6008 >= _6006.z;
                                }
                                else
                                {
                                    _6019 = _6011;
                                }
                                int _17714;
                                if (_6019)
                                {
                                    _17714 = (_5869.x > 0.0) ? 0 : 1;
                                }
                                else
                                {
                                    bool _6045 = _6010 >= _6008;
                                    bool _6053;
                                    if (_6045)
                                    {
                                        _6053 = _6010 >= _6006.z;
                                    }
                                    else
                                    {
                                        _6053 = _6045;
                                    }
                                    int _17716;
                                    if (_6053)
                                    {
                                        _17716 = (_5869.y > 0.0) ? 2 : 3;
                                    }
                                    else
                                    {
                                        _17716 = (_5869.z > 0.0) ? 4 : 5;
                                    }
                                    _17714 = _17716;
                                }
                                float3 _17719;
                                float3 _17724;
                                if (_17714 == 0)
                                {
                                    _17724 = float3(0.0, -1.0, 0.0);
                                    _17719 = float3(0.0, 0.0, -1.0);
                                }
                                else
                                {
                                    float3 _17720;
                                    float3 _17725;
                                    if (_17714 == 1)
                                    {
                                        _17725 = float3(0.0, -1.0, 0.0);
                                        _17720 = float3(0.0, 0.0, 1.0);
                                    }
                                    else
                                    {
                                        float3 _17721;
                                        float3 _17726;
                                        if (_17714 == 2)
                                        {
                                            _17726 = float3(0.0, 0.0, 1.0);
                                            _17721 = float3(1.0, 0.0, 0.0);
                                        }
                                        else
                                        {
                                            bool _6117 = _17714 == 3;
                                            float3 _17722;
                                            if (_6117)
                                            {
                                                _17722 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                _17722 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17714 == 4));
                                            }
                                            _17726 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_6117));
                                            _17721 = _17722;
                                        }
                                        _17725 = _17726;
                                        _17720 = _17721;
                                    }
                                    _17724 = _17725;
                                    _17719 = _17720;
                                }
                                float2 _5887 = float2(0.5) / _5818;
                                float2 _5890 = _5825 + _5887;
                                float2 _5896 = (_5825 + float2(0.03125)) - _5887;
                                float _5903 = _5641 * fast::clamp(1.0 - (_3636 * 0.00048828125), 0.0, 1.0);
                                int _17729;
                                if (_5903 > 0.300000011920928955078125)
                                {
                                    _17729 = 1;
                                }
                                else
                                {
                                    _17729 = (_5903 > 0.100000001490116119384765625) ? 2 : 4;
                                }
                                int _5916 = max(1, (_338._m18 / _17729));
                                float _17731;
                                _17731 = 0.0;
                                float _5990;
                                for (int _17730 = 0; _17730 < _5916; _17731 = _5990, _17730++)
                                {
                                    float3 _5962 = _5869 + (((_17719 * ((_4281 * _2626[_17730].x) - (_4279 * _2626[_17730].y))) - (_17724 * ((_4279 * _2626[_17730].x) + (_4281 * _2626[_17730].y)))) * _5847);
                                    float3 _6134 = abs(_5962);
                                    float _6136 = _6134.x;
                                    float _6138 = _6134.y;
                                    bool _6139 = _6136 >= _6138;
                                    bool _6147;
                                    if (_6139)
                                    {
                                        _6147 = _6136 >= _6134.z;
                                    }
                                    else
                                    {
                                        _6147 = _6139;
                                    }
                                    float _17732;
                                    float _17737;
                                    float _17742;
                                    int _17747;
                                    if (_6147)
                                    {
                                        bool _6153 = _5962.x > 0.0;
                                        float _17733;
                                        if (_6153)
                                        {
                                            _17733 = -_5962.z;
                                        }
                                        else
                                        {
                                            _17733 = _5962.z;
                                        }
                                        _17747 = _6153 ? 0 : 1;
                                        _17742 = _6136;
                                        _17737 = -_5962.y;
                                        _17732 = _17733;
                                    }
                                    else
                                    {
                                        bool _6173 = _6138 >= _6136;
                                        bool _6181;
                                        if (_6173)
                                        {
                                            _6181 = _6138 >= _6134.z;
                                        }
                                        else
                                        {
                                            _6181 = _6173;
                                        }
                                        float _17734;
                                        float _17739;
                                        float _17744;
                                        int _17749;
                                        if (_6181)
                                        {
                                            bool _6187 = _5962.y > 0.0;
                                            float _17740;
                                            if (_6187)
                                            {
                                                _17740 = _5962.z;
                                            }
                                            else
                                            {
                                                _17740 = -_5962.z;
                                            }
                                            _17749 = _6187 ? 2 : 3;
                                            _17744 = _6138;
                                            _17739 = _17740;
                                            _17734 = _5962.x;
                                        }
                                        else
                                        {
                                            bool _6205 = _5962.z > 0.0;
                                            float _17736;
                                            if (_6205)
                                            {
                                                _17736 = _5962.x;
                                            }
                                            else
                                            {
                                                _17736 = -_5962.x;
                                            }
                                            _17749 = _6205 ? 4 : 5;
                                            _17744 = _6134.z;
                                            _17739 = -_5962.y;
                                            _17734 = _17736;
                                        }
                                        _17747 = _17749;
                                        _17742 = _17744;
                                        _17737 = _17739;
                                        _17732 = _17734;
                                    }
                                    float2 _6230 = (float2(_17732, _17737) / float2(2.0 * _17742)) + float2(0.5);
                                    _6230.y = 1.0 - _6230.y;
                                    float3 _5986 = float3(fast::clamp(_5825 + (_6230 * float2(0.03125)), _5890, _5896), _5875);
                                    float _17752;
                                    do
                                    {
                                        if (_17747 == 0)
                                        {
                                            _17752 = _2359.sample_compare(_2359Smplr, _5986.xy, _5875);
                                            break;
                                        }
                                        else
                                        {
                                            if (_17747 == 1)
                                            {
                                                _17752 = _2370.sample_compare(_2370Smplr, _5986.xy, _5875);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17747 == 2)
                                                {
                                                    _17752 = _2381.sample_compare(_2381Smplr, _5986.xy, _5875);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17747 == 3)
                                                    {
                                                        _17752 = _2392.sample_compare(_2392Smplr, _5986.xy, _5875);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17747 == 4)
                                                        {
                                                            _17752 = _2403.sample_compare(_2403Smplr, _5986.xy, _5875);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            _17752 = _2410.sample_compare(_2410Smplr, _5986.xy, _5875);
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
                                    _5990 = _17731 + _17752;
                                }
                                _17769 = _17731 / float(_5916);
                                break;
                            } while(false);
                            if (_17769 <= 0.0)
                            {
                                _17864 = _17368;
                                _17863 = _17365;
                                break;
                            }
                            _17864 = _17368 + ((_5755 * _17711) * _17769);
                            _17863 = _17365 + (((_5755 * _17769) * _15849.xyz) * powr(fast::max(0.0, dot(fast::normalize(_5655 + _3631), _17352)), _17351.w));
                            break;
                        } while(false);
                        _18237 = _17864;
                        _18236 = _17863;
                    }
                    else
                    {
                        _18237 = _17368;
                        _18236 = _17365;
                    }
                }
                float3 _17419;
                do
                {
                    float4 _6406 = _1465.sample(_1465Smplr, _3626._m7);
                    float3 _6414 = ((_6406.xyz * 2.0) - float3(1.0)) * _338._m15;
                    float _6332 = length(_6414);
                    if (_6332 == 0.0)
                    {
                        _17419 = _17368;
                        break;
                    }
                    float _6358 = _6332 * ((dot(_3626._m3, fast::normalize(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz) * _6414)) < (-0.25)) ? 0.25 : 1.0);
                    if (_6358 == 0.0)
                    {
                        _17419 = _17368;
                        break;
                    }
                    float3 _6374 = (_3626._m0 * 0.0500000007450580596923828125) + float3(float(_338._m11) * 0.0005000000237487256526947021484375);
                    float3 _6429 = floor(_6374);
                    float3 _6432 = _6374 - _6429;
                    float3 _6440 = (_6432 * _6432) * (float3(3.0) - (_6432 * 2.0));
                    float3 _6514 = fract(_6429 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6523 = _6514 + float3(dot(_6514, _6514.yxz + float3(19.1900005340576171875)));
                    float _6525 = _6523.x;
                    float _6527 = _6523.y;
                    float _6530 = _6523.z;
                    float3 _6557 = fract((_6429 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6566 = _6557 + float3(dot(_6557, _6557.yxz + float3(19.1900005340576171875)));
                    float _6568 = _6566.x;
                    float _6570 = _6566.y;
                    float _6573 = _6566.z;
                    float _6454 = _6440.x;
                    float3 _6600 = fract((_6429 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6609 = _6600 + float3(dot(_6600, _6600.yxz + float3(19.1900005340576171875)));
                    float _6611 = _6609.x;
                    float _6613 = _6609.y;
                    float _6616 = _6609.z;
                    float3 _6643 = fract((_6429 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6652 = _6643 + float3(dot(_6643, _6643.yxz + float3(19.1900005340576171875)));
                    float _6654 = _6652.x;
                    float _6656 = _6652.y;
                    float _6659 = _6652.z;
                    float _6472 = _6440.z;
                    float3 _6686 = fract((_6429 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6695 = _6686 + float3(dot(_6686, _6686.yxz + float3(19.1900005340576171875)));
                    float _6697 = _6695.x;
                    float _6699 = _6695.y;
                    float _6702 = _6695.z;
                    float3 _6729 = fract((_6429 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6738 = _6729 + float3(dot(_6729, _6729.yxz + float3(19.1900005340576171875)));
                    float _6740 = _6738.x;
                    float _6742 = _6738.y;
                    float _6745 = _6738.z;
                    float3 _6772 = fract((_6429 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6781 = _6772 + float3(dot(_6772, _6772.yxz + float3(19.1900005340576171875)));
                    float _6783 = _6781.x;
                    float _6785 = _6781.y;
                    float _6788 = _6781.z;
                    float3 _6815 = fract((_6429 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                    float3 _6824 = _6815 + float3(dot(_6815, _6815.yxz + float3(19.1900005340576171875)));
                    float _6826 = _6824.x;
                    float _6828 = _6824.y;
                    float _6831 = _6824.z;
                    float _6509 = mix(mix(mix(dot(_6432, float3(-1.0) + (fract(float3((_6525 + _6527) * _6530, (_6525 + _6530) * _6527, (_6527 + _6530) * _6525)) * 2.0)), dot(_6432 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_6568 + _6570) * _6573, (_6568 + _6573) * _6570, (_6570 + _6573) * _6568)) * 2.0)), _6454), mix(dot(_6432 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6611 + _6613) * _6616, (_6611 + _6616) * _6613, (_6613 + _6616) * _6611)) * 2.0)), dot(_6432 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_6654 + _6656) * _6659, (_6654 + _6659) * _6656, (_6656 + _6659) * _6654)) * 2.0)), _6454), _6472), mix(mix(dot(_6432 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6697 + _6699) * _6702, (_6697 + _6702) * _6699, (_6699 + _6702) * _6697)) * 2.0)), dot(_6432 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_6740 + _6742) * _6745, (_6740 + _6745) * _6742, (_6742 + _6745) * _6740)) * 2.0)), _6454), mix(dot(_6432 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_6783 + _6785) * _6788, (_6783 + _6788) * _6785, (_6785 + _6788) * _6783)) * 2.0)), dot(_6432 - float3(1.0), float3(-1.0) + (fract(float3((_6826 + _6828) * _6831, (_6826 + _6831) * _6828, (_6828 + _6831) * _6826)) * 2.0)), _6454), _6472), _6440.y);
                    _17419 = _17368 + fast::max(float3(0.0), ((_4738 + _17368) * _6358) * fast::clamp(powr(1.019999980926513671875 - abs(_6509), 5.0), 0.0, 1.0));
                    break;
                } while(false);
                bool _6876 = (_1041._m7 & 112) != int(0u);
                bool _6880 = (_1041._m7 & 8) != int(0u);
                bool _6883 = _1041._m14 != 0;
                float3 _17421;
                float3 _17422;
                _17422 = _17419;
                _17421 = _17365;
                float3 _18250;
                float3 _18251;
                float _18396;
                float _17626;
                for (int _17420 = 0; _17420 < _338._m27; _17626 = _18396, _17422 = _18251, _17421 = _18250, _17420++)
                {
                    float3 _6903 = fast::normalize(_338._m2 * float4(_338._m29[_17420]._m0.xyz, 0.0)).xyz;
                    float _6907 = dot(_6903, _17352);
                    float _17594;
                    if ((_6876 || _6880) || _6883)
                    {
                        _17594 = abs(_6907);
                    }
                    else
                    {
                        _17594 = fast::max(0.0, _6907);
                    }
                    if (_17594 <= 0.0)
                    {
                        _18396 = _17626;
                        _18251 = _17422;
                        _18250 = _17421;
                        continue;
                    }
                    float _17640;
                    if (_338._m29[_17420]._m5 > 0.0)
                    {
                        float _7022 = mix(1.0, _1814.sample(_1814Smplr, (((_3626._m0.xy + (_338._m41.xy * (_338._m41.z - _3626._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_17420]._m5 * fast::clamp(1.0 - ((_3626._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                        if (_7022 <= 0.0)
                        {
                            _18396 = _17626;
                            _18251 = _17422;
                            _18250 = _17421;
                            continue;
                        }
                        _17640 = _7022;
                    }
                    else
                    {
                        _17640 = 1.0;
                    }
                    float _17621;
                    do
                    {
                        if (_338._m29[_17420]._m3 == 0)
                        {
                            _17621 = 1.0;
                            break;
                        }
                        float2 _7074 = float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy);
                        bool _17613;
                        float _17622;
                        int _17597 = 0;
                        for (;;)
                        {
                            if (_17597 < _338._m29[_17420]._m3)
                            {
                                int _7157 = _17597 / 4;
                                int _7159 = spvSMod(_17597, 4);
                                float4 _7175 = _338._m29[_17420]._m7[_17597] * float4(_3626._m0 + (_4684 * _338._m29[_17420]._m2[_7157][_7159]), 1.0);
                                float _7178 = _7175.x * 0.5;
                                float _7179 = _7178 + 0.5;
                                float _7182 = _7175.y * 0.5;
                                float _7183 = 0.5 - _7182;
                                float _7185 = _7175.z;
                                float3 _7186 = float3(_7179, _7183, _7185);
                                float _7202 = _7074.x * 2.0;
                                float _7203 = fast::min(fast::min(_7179, _7183), fast::min(0.5 - _7178, _7182 + 0.5)) - _7202;
                                if ((isunordered(_7203, 0.0) || _7203 < 0.0))
                                {
                                    _17597++;
                                    continue;
                                }
                                float _7251 = float(_338._m29[_17420]._m4 + _17597);
                                int _17598;
                                float _17599;
                                _17599 = 0.0;
                                _17598 = -1;
                                float _17620;
                                for (; _17598 <= 1; _17599 = _17620, _17598++)
                                {
                                    _17620 = _17599;
                                    for (int _17618 = -1; _17618 <= 1; )
                                    {
                                        float4 _7278 = float4(_7186.xy + (float2(float(_17598), float(_17618)) * _7074), _7251, _7185);
                                        _17620 += _1929.sample_compare(_1929Smplr, _7278.xy, uint(rint(_7278.z)), _7185);
                                        _17618++;
                                        continue;
                                    }
                                }
                                float _7292 = _17599 * 0.111111111938953399658203125;
                                int _7223 = _17597 + 1;
                                bool _7229 = _338._m29[_17420]._m6 > 0.0;
                                float _17600;
                                if ((_7223 == _338._m29[_17420]._m3) && _7229)
                                {
                                    _17600 = mix(1.0, _7292, fast::clamp(_7203 / _338._m29[_17420]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _17600 = _7292;
                                }
                                float _7099 = _7203 * 10.0;
                                bool _7101 = _7099 < 1.0;
                                bool _7108;
                                if (_7101)
                                {
                                    _7108 = _7223 < _338._m29[_17420]._m3;
                                }
                                else
                                {
                                    _7108 = _7101;
                                }
                                float _17610;
                                if (_7108)
                                {
                                    float4 _7317 = _338._m29[_17420]._m7[_7223] * float4(_3626._m0 + (_4684 * _338._m29[_17420]._m2[_7223 / 4][spvSMod(_7223, 4)]), 1.0);
                                    float _7320 = _7317.x * 0.5;
                                    float _7321 = _7320 + 0.5;
                                    float _7324 = _7317.y * 0.5;
                                    float _7325 = 0.5 - _7324;
                                    float _7327 = _7317.z;
                                    float3 _7328 = float3(_7321, _7325, _7327);
                                    float _7345 = fast::min(fast::min(_7321, _7325), fast::min(0.5 - _7320, _7324 + 0.5)) - _7202;
                                    float _17611;
                                    if (_7345 >= 0.0)
                                    {
                                        float _7393 = float(_338._m29[_17420]._m4 + _7223);
                                        int _17605;
                                        float _17606;
                                        _17606 = 0.0;
                                        _17605 = -1;
                                        float _17617;
                                        for (; _17605 <= 1; _17606 = _17617, _17605++)
                                        {
                                            _17617 = _17606;
                                            for (int _17615 = -1; _17615 <= 1; )
                                            {
                                                float4 _7420 = float4(_7328.xy + (float2(float(_17605), float(_17615)) * _7074), _7393, _7327);
                                                _17617 += _1929.sample_compare(_1929Smplr, _7420.xy, uint(rint(_7420.z)), _7327);
                                                _17615++;
                                                continue;
                                            }
                                        }
                                        float _7434 = _17606 * 0.111111111938953399658203125;
                                        float _17607;
                                        if (((_17597 + 2) == _338._m29[_17420]._m3) && _7229)
                                        {
                                            _17607 = mix(1.0, _7434, fast::clamp(_7345 / _338._m29[_17420]._m6, 0.0, 1.0));
                                        }
                                        else
                                        {
                                            _17607 = _7434;
                                        }
                                        _17611 = mix(_17607, _17600, _7099);
                                    }
                                    else
                                    {
                                        float _17612;
                                        if (_7229)
                                        {
                                            _17612 = mix(1.0, _17600, _7099);
                                        }
                                        else
                                        {
                                            _17612 = _17600;
                                        }
                                        _17611 = _17612;
                                    }
                                    _17610 = _17611;
                                }
                                else
                                {
                                    _17610 = _17600;
                                }
                                _17622 = _17610;
                                _17613 = true;
                                break;
                            }
                            else
                            {
                                _17622 = _17626;
                                _17613 = false;
                                break;
                            }
                        }
                        if (_17613)
                        {
                            _17621 = _17622;
                            break;
                        }
                        _17621 = 1.0;
                        break;
                    } while(false);
                    float _6949 = _17640 * _17621;
                    if (_6949 <= 0.0)
                    {
                        _18396 = _17621;
                        _18251 = _17422;
                        _18250 = _17421;
                        continue;
                    }
                    float3 _7454 = (_338._m29[_17420]._m1.xyz * _338._m29[_17420]._m1.w) * _338._m13;
                    float3 _7467 = powr(fast::max(mix(float3(dot(_7454, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7454, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125));
                    _18396 = _17621;
                    _18251 = _17422 + ((_7467 * _17594) * _6949);
                    _18250 = _17421 + (((_7467 * _6949) * _15849.xyz) * powr(fast::max(0.0, dot(fast::normalize(_6903 + _3631), _17352)), _17351.w));
                }
                _17448 = _17352;
                _17444 = _15849;
                _17429 = _17421;
                _17424 = _17422;
                _17423 = _4738;
            }
            else
            {
                _17448 = _16458;
                _17444 = _16483;
                _17429 = float3(0.0);
                _17424 = float3(0.0);
                _17423 = float3(0.0);
            }
            float3 _17438;
            float3 _17439;
            float3 _17440;
            if (_4267 > 0.0)
            {
                float3 _4305 = float3(_4267);
                bool _7519;
                if (_3646)
                {
                    _7519 = (_1041._m7 & 120) == 0;
                }
                else
                {
                    _7519 = _3646;
                }
                float3 _7522 = fast::normalize(_3626._m1);
                float3 _17426;
                _17426 = float3(0.0);
                float3 _18252;
                for (int _17425 = 0; _17425 < _338._m27; _17426 = _18252, _17425++)
                {
                    float _7535 = dot(_338._m29[_17425]._m0.xyz, _7522);
                    float _17572;
                    if (_7519)
                    {
                        _17572 = fast::max(0.0, _7535);
                    }
                    else
                    {
                        _17572 = abs(_7535);
                    }
                    if (_17572 <= 0.0)
                    {
                        _18252 = _17426;
                        continue;
                    }
                    float _17574;
                    if (_338._m29[_17425]._m5 > 0.0)
                    {
                        _17574 = mix(1.0, _1814.sample(_1814Smplr, (((_3626._m0.xy + (_338._m41.xy * (_338._m41.z - _3626._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_17425]._m5 * fast::clamp(1.0 - ((_3626._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                    }
                    else
                    {
                        _17574 = 1.0;
                    }
                    float _17587;
                    if (_17574 > 0.0)
                    {
                        float _17577;
                        do
                        {
                            int _7651 = _338._m29[_17425]._m3 - 1;
                            if (_7651 < 0)
                            {
                                _17577 = 1.0;
                                break;
                            }
                            float4 _7732 = _338._m29[_17425]._m7[_7651] * float4(_3626._m0 + (_7522 * _338._m29[_17425]._m2[_7651 / 4][spvSMod(_7651, 4)]), 1.0);
                            float _7735 = _7732.x * 0.5;
                            float _7736 = _7735 + 0.5;
                            float _7739 = _7732.y * 0.5;
                            float _7740 = 0.5 - _7739;
                            float _7742 = _7732.z;
                            float _7760 = fast::min(fast::min(_7736, _7740), fast::min(0.5 - _7735, _7739 + 0.5)) - ((float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy)).x * 2.0);
                            if ((isunordered(_7760, 0.0) || _7760 < 0.0))
                            {
                                _17577 = 1.0;
                                break;
                            }
                            float4 _7687 = float4(_7736, _7740, float(_338._m29[_17425]._m4 + _7651), _7742);
                            float _7689 = _1929.sample_compare(_1929Smplr, _7687.xy, uint(rint(_7687.z)), _7742);
                            float _17576;
                            if (_338._m29[_17425]._m6 > 0.0)
                            {
                                _17576 = mix(1.0, _7689, fast::clamp(_7760 / _338._m29[_17425]._m6, 0.0, 1.0));
                            }
                            else
                            {
                                _17576 = _7689;
                            }
                            _17577 = _17576;
                            break;
                        } while(false);
                        _17587 = _17574 * _17577;
                    }
                    else
                    {
                        _17587 = _17574;
                    }
                    float3 _7782 = (_338._m29[_17425]._m1.xyz * _338._m29[_17425]._m1.w) * _338._m13;
                    _18252 = _17426 + ((powr(fast::max(mix(float3(dot(_7782, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _7782, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _17572) * _17587);
                }
                _17440 = mix(_17423, _3626._m9, _4305);
                _17439 = mix(_17424, _3626._m10 + _17426, _4305);
                _17438 = _17429 * (1.0 - _4267);
            }
            else
            {
                _17440 = _17423;
                _17439 = _17424;
                _17438 = _17429;
            }
            bool _7821;
            float _17491;
            do
            {
                _7821 = _338._m42.x <= 0.0;
                if (_7821)
                {
                    _17491 = 1.0;
                    break;
                }
                float _17487;
                if (gl_FragCoord.z >= 0.89999997615814208984375)
                {
                    _17487 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                }
                else
                {
                    _17487 = gl_FragCoord.z;
                }
                float _7851 = (_338._m9.x * _338._m9.y) / ((_17487 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                int2 _7854 = int2(_1542.get_width(), _1542.get_height());
                float2 _7866 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_7854)) - float2(0.5);
                int2 _7869 = int2(floor(_7866));
                float2 _7873 = _7866 - float2(_7869);
                float _7876 = (0.02999999932944774627685546875 * _7851) + 0.0500000007450580596923828125;
                float _17489;
                float _17490;
                _17490 = 0.0;
                _17489 = 0.0;
                for (int _17488 = 0; _17488 < 4; )
                {
                    int2 _7886 = int2(_17488 & 1, _17488 >> 1);
                    float4 _7896 = _1542.read(uint2(clamp(_7869 + _7886, int2(0), _7854 - int2(1))), 0);
                    float2 _7903 = mix(float2(1.0) - _7873, _7873, float2(_7886));
                    float _7909 = (_7896.y - _7851) / _7876;
                    float _7919 = 1.0 + (_7909 * _7909);
                    float _7925 = ((_7903.x * _7903.y) + 0.001000000047497451305389404296875) / (_7919 * _7919);
                    _17490 += _7925;
                    _17489 += (_7896.x * _7925);
                    _17488++;
                    continue;
                }
                _17491 = _17489 / _17490;
                break;
            } while(false);
            float4 _3781 = out.m_3620;
            float3 _7964 = powr(fast::max((powr(fast::max(_3781.xyz, float3(0.0)), float3(2.2000000476837158203125)) * (((_17440 * (1.0 - (in.m_3456 * _338._m16))) * _17491) + _17439)) + _17438, float3(0.0)), float3(0.4545454680919647216796875));
            out.m_3620.x = _7964.x;
            out.m_3620.y = _7964.y;
            out.m_3620.z = _7964.z;
            if (_1041._m31 > 0.0)
            {
                float3 _17549;
                do
                {
                    float _7992 = 1.0 - _4267;
                    if (_7992 <= 0.0)
                    {
                        _17549 = out.m_3620.xyz;
                        break;
                    }
                    float3x3 _8007 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz));
                    float3 _8014 = _8007 * reflect(-_3631, _17448);
                    float _8086 = _8014.z;
                    float _8112 = fast::max(dot(_8014, _338._m31.xyz), 0.0);
                    float _8116 = 1.0 - abs(_8086);
                    float _17541;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _17541 = 0.0;
                            break;
                        }
                        float3 _8171 = fast::normalize(_8014);
                        float _8173 = _8171.z;
                        float _17540;
                        if (_8173 > 0.0)
                        {
                            float3 _8237 = -(_8007 * _338._m2[3].xyz);
                            float _8177 = _8237.z;
                            _17540 = fast::clamp((fast::max(_338._m35 - _8177, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_8177, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_8173 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _17540 = 1.0;
                        }
                        _17541 = ((_338._m6.w * _338._m34) * (1.0 - smoothstep(0.0, _338._m7.z, _8173))) * mix(_17540, 1.0, _338._m36);
                        break;
                    } while(false);
                    float3 _17543;
                    _17543 = float3(0.0);
                    for (int _17542 = 0; _17542 < _338._m27; )
                    {
                        float3 _8301 = (_338._m29[_17542]._m1.xyz * _338._m29[_17542]._m1.w) * _338._m13;
                        _17543 += (powr(fast::max(mix(float3(dot(_8301, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _8301, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_17542]._m0.z, 0.0));
                        _17542++;
                        continue;
                    }
                    float _8038 = 1.0 - fast::clamp(dot(_17448, _3631), 0.0, 1.0);
                    float _8041 = _8038 * _8038;
                    float3 _8045 = fast::min(_17444.xyz, float3(1.0));
                    float _17548;
                    do
                    {
                        if (_7821)
                        {
                            _17548 = 1.0;
                            break;
                        }
                        float _17544;
                        if (gl_FragCoord.z >= 0.89999997615814208984375)
                        {
                            _17544 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                        }
                        else
                        {
                            _17544 = gl_FragCoord.z;
                        }
                        float _8370 = (_338._m9.x * _338._m9.y) / ((_17544 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                        int2 _8373 = int2(_1542.get_width(), _1542.get_height());
                        float2 _8385 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_8373)) - float2(0.5);
                        int2 _8388 = int2(floor(_8385));
                        float2 _8392 = _8385 - float2(_8388);
                        float _8395 = (0.02999999932944774627685546875 * _8370) + 0.0500000007450580596923828125;
                        float _17546;
                        float _17547;
                        _17547 = 0.0;
                        _17546 = 0.0;
                        for (int _17545 = 0; _17545 < 4; )
                        {
                            int2 _8405 = int2(_17545 & 1, _17545 >> 1);
                            float4 _8415 = _1542.read(uint2(clamp(_8388 + _8405, int2(0), _8373 - int2(1))), 0);
                            float2 _8422 = mix(float2(1.0) - _8392, _8392, float2(_8405));
                            float _8428 = (_8415.y - _8370) / _8395;
                            float _8438 = 1.0 + (_8428 * _8428);
                            float _8444 = ((_8422.x * _8422.y) + 0.001000000047497451305389404296875) / (_8438 * _8438);
                            _17547 += _8444;
                            _17546 += (_8415.x * _8444);
                            _17545++;
                            continue;
                        }
                        _17548 = _17546 / _17547;
                        break;
                    } while(false);
                    float3 _8471 = fast::max(powr(fast::max(out.m_3620.xyz, float3(0.0)), float3(2.2000000476837158203125)) + (((((_8045 + ((float3(1.0) - _8045) * ((_8041 * _8041) * _8038))) * mix(_17543 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375), powr(fast::max(mix((_911.sample(_911Smplr, float3(-_8014.x, _8014.y, _8086), level(fast::clamp(7.0 - log2(_17444.w + 1.0), 0.0, 6.0))).xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_8112 * _8112) * _8112) * _8112) * _8116) * _8116) + (0.5 * powr(_8112, 64.0)))), _338._m6.xyz, float3(fast::max(_17541, _338._m6.w * _338._m30.w))), float3(0.0)), float3(2.2000000476837158203125)), float3(smoothstep(-0.100000001490116119384765625, 0.100000001490116119384765625, _8086)))) * _17548) * _1041._m31) * _7992), float3(0.0));
                    _17549 = powr(_8471, float3(0.4545454680919647216796875));
                    break;
                } while(false);
                out.m_3620.x = _17549.x;
                out.m_3620.y = _17549.y;
                out.m_3620.z = _17549.z;
            }
            float4 _3811 = out.m_3620;
            float _8480 = _338._m6.w * _338._m34;
            float3 _8554 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
            float3 _8555 = -_8554;
            float _8507 = _8555.z;
            float _8511 = fast::min(_8507, _3626._m0.z);
            float _8515 = fast::max(_8507, _3626._m0.z);
            float _8518 = _8515 - _8511;
            float _17558;
            if (_8518 > 1.0)
            {
                _17558 = ((fast::min(_8515, _338._m35) - fast::min(_8511, _338._m35)) + (_338._m37 * (exp((-fast::max(fast::max(_8511, _338._m35) - _338._m35, 0.0)) / _338._m37) - exp((-fast::max(fast::max(_8515, _338._m35) - _338._m35, 0.0)) / _338._m37)))) / _8518;
            }
            else
            {
                _17558 = exp((-fast::max((0.5 * (_8511 + _8515)) - _338._m35, 0.0)) / _338._m37);
            }
            float3 _3824 = mix(_3811.xyz, _338._m6.xyz, float3(_8480 * smoothstep(_338._m7.x, fast::max(_338._m7.y, _338._m7.x + 1.0), _3636 * mix(_17558, 1.0, _338._m36))));
            out.m_3620.x = _3824.x;
            out.m_3620.y = _3824.y;
            out.m_3620.z = _3824.z;
            if (_338._m42.z > 0.0)
            {
                float _17563;
                do
                {
                    if (_7821)
                    {
                        _17563 = 1.0;
                        break;
                    }
                    float _17559;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _17559 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _17559 = gl_FragCoord.z;
                    }
                    float _8679 = (_338._m9.x * _338._m9.y) / ((_17559 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                    int2 _8682 = int2(_1542.get_width(), _1542.get_height());
                    float2 _8694 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_8682)) - float2(0.5);
                    int2 _8697 = int2(floor(_8694));
                    float2 _8701 = _8694 - float2(_8697);
                    float _8704 = (0.02999999932944774627685546875 * _8679) + 0.0500000007450580596923828125;
                    float _17561;
                    float _17562;
                    _17562 = 0.0;
                    _17561 = 0.0;
                    for (int _17560 = 0; _17560 < 4; )
                    {
                        int2 _8714 = int2(_17560 & 1, _17560 >> 1);
                        float4 _8724 = _1542.read(uint2(clamp(_8697 + _8714, int2(0), _8682 - int2(1))), 0);
                        float2 _8731 = mix(float2(1.0) - _8701, _8701, float2(_8714));
                        float _8737 = (_8724.y - _8679) / _8704;
                        float _8747 = 1.0 + (_8737 * _8737);
                        float _8753 = ((_8731.x * _8731.y) + 0.001000000047497451305389404296875) / (_8747 * _8747);
                        _17562 += _8753;
                        _17561 += (_8724.x * _8753);
                        _17560++;
                        continue;
                    }
                    _17563 = _17561 / _17562;
                    break;
                } while(false);
                out.m_3620.x = _17563;
                out.m_3620.y = _17563;
                out.m_3620.z = _17563;
            }
            float _17568;
            do
            {
                if (_338._m6.w <= 0.0)
                {
                    _17568 = 0.0;
                    break;
                }
                float _17564;
                do
                {
                    if (_338._m28.y <= 0.0)
                    {
                        _17564 = 0.0;
                        break;
                    }
                    _17564 = smoothstep(_338._m28.x, fast::max(_338._m28.y, _338._m28.x + 1.0), distance(_8555, _3626._m0));
                    break;
                } while(false);
                float _17567;
                do
                {
                    if (_338._m7.w <= 0.0)
                    {
                        _17567 = 0.0;
                        break;
                    }
                    float _17566;
                    _17566 = 0.0;
                    for (int _17565 = 0; _17565 < 16; )
                    {
                        float2 _8870 = mix(_8555.xy, _3626._m0.xy, float2((float(_17565) + 0.5) * 0.0625));
                        float2 _8881 = fast::min(_8870 - _338._m8.xy, _338._m8.zw - _8870);
                        _17566 += (1.0 - smoothstep(0.0, _338._m7.w, fast::min(_8881.x, _8881.y)));
                        _17565++;
                        continue;
                    }
                    _17567 = 1.0 - exp(-(((_17566 * 0.375) * distance(_8555.xy, _3626._m0.xy)) / _338._m7.w));
                    break;
                } while(false);
                _17568 = _338._m6.w * fast::max(_17564, _17567);
                break;
            } while(false);
            if (_17568 > 0.0)
            {
                float4 _3853 = out.m_3620;
                float3 _8921 = fast::normalize(_3626._m0 + _8554);
                float4 _8955 = _911.sample(_911Smplr, float3(-_8921.x, _8921.yz));
                float _8978 = fast::max(dot(_8921, _338._m31.xyz), 0.0);
                float _8982 = 1.0 - abs(_8921.z);
                float _17570;
                do
                {
                    if (_338._m7.z <= 0.0)
                    {
                        _17570 = 0.0;
                        break;
                    }
                    float3 _9037 = fast::normalize(_8921);
                    float _9039 = _9037.z;
                    float _17569;
                    if (_9039 > 0.0)
                    {
                        _17569 = fast::clamp((fast::max(_338._m35 - _8507, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_8507, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_9039 * _338._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _17569 = 1.0;
                    }
                    _17570 = (_8480 * (1.0 - smoothstep(0.0, _338._m7.z, _9039))) * mix(_17569, 1.0, _338._m36);
                    break;
                } while(false);
                float3 _3861 = mix(_3853.xyz, mix((_8955.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_8978 * _8978) * _8978) * _8978) * _8982) * _8982) + (0.5 * powr(_8978, 64.0)))), _338._m6.xyz, float3(fast::max(_17570, _338._m6.w * _338._m30.w))), float3(_17568));
                out.m_3620.x = _3861.x;
                out.m_3620.y = _3861.y;
                out.m_3620.z = _3861.z;
            }
        }
        else
        {
            float4 _16431;
            if ((_1041._m14 & 33554432) == 33554432)
            {
                float3 _9169 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
                float3 _9170 = -_9169;
                float3 _9125 = fast::normalize(_3626._m0 + _9169);
                float3 _9130 = faceforward(fast::normalize(_3626._m1), _9125, _3626._m1);
                float _9135 = fast::clamp(1.0 + dot(_9130, _9125), 0.0, 1.0);
                float3 _9138 = reflect(_9125, _9130);
                float4 _9186 = _911.sample(_911Smplr, float3(-_9138.x, _9138.yz));
                float _9209 = fast::max(dot(_9138, _338._m31.xyz), 0.0);
                float _9213 = 1.0 - abs(_9138.z);
                float _16430;
                do
                {
                    if (_338._m7.z <= 0.0)
                    {
                        _16430 = 0.0;
                        break;
                    }
                    float3 _9268 = fast::normalize(_9138);
                    float _9270 = _9268.z;
                    float _16429;
                    if (_9270 > 0.0)
                    {
                        float _9274 = _9170.z;
                        _16429 = fast::clamp((fast::max(_338._m35 - _9274, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_9274, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_9270 * _338._m7.y), 0.0, 1.0);
                    }
                    else
                    {
                        _16429 = 1.0;
                    }
                    _16430 = ((_338._m6.w * _338._m34) * (1.0 - smoothstep(0.0, _338._m7.z, _9270))) * mix(_16429, 1.0, _338._m36);
                    break;
                } while(false);
                float3 _9197 = mix((_9186.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_9209 * _9209) * _9209) * _9209) * _9213) * _9213) + (0.5 * powr(_9209, 64.0)))), _338._m6.xyz, float3(fast::max(_16430, _338._m6.w * _338._m30.w)));
                _16431 = float4(_9197, mix(0.07999999821186065673828125, 1.0, (((_9135 * _9135) * _9135) * _9135) * _9135)) * _3626._m8;
            }
            else
            {
                float4 _16428;
                do
                {
                    if ((_1041._m14 & 2048) == 2048)
                    {
                        _16428 = mix(_1178.sample(_1178Smplr, _3626._m6), _1182.sample(_1182Smplr, _3626._m6), float4(_1041._m21));
                        break;
                    }
                    _16428 = _1178.sample(_1178Smplr, _3626._m6);
                    break;
                } while(false);
                _16431 = _16428 * _3626._m8;
            }
            float4 _16434;
            if (_338._m26 == 2)
            {
                float3 _16432;
                do
                {
                    int3 _9432 = clamp(int3(floor(((_3626._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                    int _9459 = (((((_9432.z * int(_338._m5._m3.y)) + _9432.y) * int(_338._m5._m3.x)) + _9432.x) * 2) + 1;
                    if (_1391._m0[_9459] < 3)
                    {
                        _16432 = float3(0.0, 0.20000000298023223876953125, 1.0);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_9459] < 6)
                        {
                            _16432 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                            break;
                        }
                        else
                        {
                            if (_1391._m0[_9459] < 9)
                            {
                                _16432 = float3(1.0, 0.60000002384185791015625, 0.0);
                                break;
                            }
                        }
                    }
                    _16432 = float3(1.0, 0.100000001490116119384765625, 0.0);
                    break;
                } while(false);
                float3 _9381 = _16432 * (0.5 + dot(_16431.xyz, float3(0.2989999949932098388671875, 0.58700001239776611328125, 0.114000000059604644775390625)));
                float4 _16124 = _16431;
                _16124.x = _9381.x;
                _16124.y = _9381.y;
                _16124.z = _9381.z;
                _16434 = _16124;
            }
            else
            {
                _16434 = _16431;
            }
            out.m_3620 = _16434;
            if ((_1041._m14 & 65536) == 65536)
            {
                float _9501 = fast::clamp((_3636 - _338._m17) * 0.0078125, 0.0, 1.0);
                float3 _16634;
                float3 _16635;
                float3 _16640;
                if (_9501 < 1.0)
                {
                    float4 _16562;
                    float3 _16563;
                    if ((_1041._m14 & 131072) == 131072)
                    {
                        _16563 = fast::normalize(_3626._m3);
                        _16562 = float4(_16434.xyz, powr(1.0 + _1041._m11, 4.0));
                    }
                    else
                    {
                        float3 _9633 = float3(_3626._m6, 1.0);
                        float3 _9644 = float3(_1041._m9, _1041._m9, 1.0);
                        float3 _9669 = float3(_3626._m6, 2.0);
                        float4 _9670 = _1016.sample(_1016Smplr, _9669.xy, uint(rint(_9669.z)));
                        float3 _9675 = _9670.xyz * _1041._m10;
                        float4 _16130;
                        _16130.x = _9675.x;
                        _16130.y = _9675.y;
                        _16130.z = _9675.z;
                        float2 _9702;
                        _9702.x = _1016.calculate_clamped_lod(_1016Smplr, _3626._m6);
                        _9702.y = _1016.calculate_unclamped_lod(_1016Smplr, _3626._m6);
                        float _9724 = powr(1.0 + (_1041._m11 * _9670.w), 4.0);
                        _16563 = fast::normalize(float3x3(_3626._m4, _3626._m5, _3626._m3) * (((_1016.sample(_1016Smplr, _9633.xy, uint(rint(_9633.z))).xyz * 2.0) - float3(1.0)) * _9644));
                        _16562 = float4(_16130.xyz * powr((_9724 + 8.0) / (powr(1.0 + _1041._m11, 4.0) + 8.0), 0.4545454680919647216796875), _9724 * fast::min(1.0 / (1.0 + (_9724 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _9633.xy, uint(rint(_9633.z)), level(0.0)).xyz * 2.0) - float3(1.0)) * _9644), 0.0, 1.0)) - 1.0))), 1.0 / (1.0 + (_9724 * ((1.0 / fast::clamp(length(((_1016.sample(_1016Smplr, _9633.xy, uint(rint(_9633.z)), level(fast::max(1.0, _9702.x))).xyz * 2.0) - float3(1.0)) * _9644), 0.0, 1.0)) - 1.0)))));
                    }
                    float3 _9795 = powr(fast::max(_16562.xyz, float3(0.0)), float3(2.2000000476837158203125));
                    float4 _16145;
                    _16145.x = _9795.x;
                    _16145.y = _9795.y;
                    _16145.z = _9795.z;
                    float _9803 = fract(sin(dot(_3626._m0, float3(12.98980045318603515625, 78.233001708984375, 45.16400146484375))) * 43758.546875) * 6.28318500518798828125;
                    float _9513 = sin(_9803);
                    float _9515 = cos(_9803);
                    float3 _9918 = fast::normalize(_3626._m1);
                    float _9939 = 0.5 * _9918.z;
                    float4 _9977 = _1480.sample(_1480Smplr, _3626._m7);
                    float4 _9984 = _1480.sample(_1480Smplr, _3626._m7);
                    float _9949 = fast::max(0.25, _9977.y) * (1.0 - (_9984.x * _338._m16));
                    float3 _16565;
                    _16565 = float3(0.0);
                    for (int _16564 = 0; _16564 < _338._m27; )
                    {
                        float3 _10037 = (_338._m29[_16564]._m1.xyz * _338._m29[_16564]._m1.w) * _338._m13;
                        _16565 += (powr(fast::max(mix(float3(dot(_10037, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10037, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * fast::max(_338._m29[_16564]._m0.z, 0.0));
                        _16564++;
                        continue;
                    }
                    float3 _9972 = (powr(fast::max((powr(float3(2.0) + _911.sample(_911Smplr, _9918, level(6.0)).xyz, float3(2.0)) * float3(_338._m12)) * _9949, float3(0.0)), float3(2.2000000476837158203125)) * mix(0.5, 1.0, 0.5 + _9939)) + (((_16565 * float3(0.1500000059604644775390625, 0.1599999964237213134765625, 0.0900000035762786865234375)) * powr(fast::max(float3(_9949), float3(0.0)), float3(2.2000000476837158203125))) * (0.5 - _9939));
                    float3 _16577;
                    float3 _16580;
                    if (_338._m23 == 0)
                    {
                        int3 _10078 = clamp(int3(floor(((_3626._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                        int _10099 = ((((_10078.z * int(_338._m5._m3.y)) + _10078.y) * int(_338._m5._m3.x)) + _10078.x) * 2;
                        int _10105 = _10099 + 1;
                        float3 _16578;
                        float3 _16581;
                        _16581 = float3(0.0);
                        _16578 = float3(0.0);
                        float3 _17252;
                        float3 _17253;
                        for (int _16566 = 0; _16566 < _1391._m0[_10105]; _16581 = _17253, _16578 = _17252, _16566++)
                        {
                            int _9848 = _1391._m0[_10099] + _16566;
                            do
                            {
                                float3 _10142 = _3009._m1[_1408._m0[_9848]]._m0.xyz - _3626._m0;
                                float _10151 = fast::clamp(1.0 - (length(_10142) / _3009._m1[_1408._m0[_9848]]._m0.w), 0.0, 1.0);
                                if (_10151 <= 0.0)
                                {
                                    _17253 = _16581;
                                    _17252 = _16578;
                                    break;
                                }
                                float3 _10165 = fast::normalize(_338._m2 * float4(_10142, 0.0)).xyz;
                                float _10180 = dot(_10165, _16563);
                                float _17100;
                                if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                                {
                                    _17100 = abs(_10180);
                                }
                                else
                                {
                                    _17100 = fast::max(0.0, _10180);
                                }
                                if ((_10151 * _17100) <= 0.0)
                                {
                                    _17253 = _16581;
                                    _17252 = _16578;
                                    break;
                                }
                                float3 _10252 = (_3009._m1[_1408._m0[_9848]]._m1.xyz * _3009._m1[_1408._m0[_9848]]._m1.w) * _338._m13;
                                float3 _10265 = powr(fast::max(mix(float3(dot(_10252, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10252, float3(_338._m14)) * _10151, float3(0.0)), float3(2.2000000476837158203125));
                                float _17158;
                                do
                                {
                                    if (_3009._m1[_1408._m0[_9848]]._m2.x < 0.0)
                                    {
                                        _17158 = 1.0;
                                        break;
                                    }
                                    float2 _10328 = float2(int2(_2359.get_width(), _2359.get_height()));
                                    float2 _10335 = _3009._m1[_1408._m0[_9848]]._m2 / _10328;
                                    float3 _10345 = _3626._m0 - _3009._m1[_1408._m0[_9848]]._m0.xyz;
                                    float _10357 = ((_3009._m1[_1408._m0[_9848]]._m0.w * 3.0) * (length(_10345) / _3009._m1[_1408._m0[_9848]]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _10379 = (_3626._m0 + ((_3626._m1 * _10357) * (1.0 - fast::max(dot(_3626._m1, fast::normalize(-_10345)), 0.0)))) - _3009._m1[_1408._m0[_9848]]._m0.xyz;
                                    float _10385 = length(_10379) / _3009._m1[_1408._m0[_9848]]._m0.w;
                                    float3 _10516 = abs(_10379);
                                    float _10518 = _10516.x;
                                    float _10520 = _10516.y;
                                    bool _10521 = _10518 >= _10520;
                                    bool _10529;
                                    if (_10521)
                                    {
                                        _10529 = _10518 >= _10516.z;
                                    }
                                    else
                                    {
                                        _10529 = _10521;
                                    }
                                    int _17103;
                                    if (_10529)
                                    {
                                        _17103 = (_10379.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _10555 = _10520 >= _10518;
                                        bool _10563;
                                        if (_10555)
                                        {
                                            _10563 = _10520 >= _10516.z;
                                        }
                                        else
                                        {
                                            _10563 = _10555;
                                        }
                                        int _17105;
                                        if (_10563)
                                        {
                                            _17105 = (_10379.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _17105 = (_10379.z > 0.0) ? 4 : 5;
                                        }
                                        _17103 = _17105;
                                    }
                                    float3 _17108;
                                    float3 _17113;
                                    if (_17103 == 0)
                                    {
                                        _17113 = float3(0.0, -1.0, 0.0);
                                        _17108 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _17109;
                                        float3 _17114;
                                        if (_17103 == 1)
                                        {
                                            _17114 = float3(0.0, -1.0, 0.0);
                                            _17109 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _17110;
                                            float3 _17115;
                                            if (_17103 == 2)
                                            {
                                                _17115 = float3(0.0, 0.0, 1.0);
                                                _17110 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _10627 = _17103 == 3;
                                                float3 _17111;
                                                if (_10627)
                                                {
                                                    _17111 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _17111 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_17103 == 4));
                                                }
                                                _17115 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_10627));
                                                _17110 = _17111;
                                            }
                                            _17114 = _17115;
                                            _17109 = _17110;
                                        }
                                        _17113 = _17114;
                                        _17108 = _17109;
                                    }
                                    float2 _10397 = float2(0.5) / _10328;
                                    float2 _10400 = _10335 + _10397;
                                    float2 _10406 = (_10335 + float2(0.03125)) - _10397;
                                    float _10413 = _10151 * fast::clamp(1.0 - (_3636 * 0.00048828125), 0.0, 1.0);
                                    int _17118;
                                    if (_10413 > 0.300000011920928955078125)
                                    {
                                        _17118 = 1;
                                    }
                                    else
                                    {
                                        _17118 = (_10413 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _10426 = max(1, (_338._m18 / _17118));
                                    float _17120;
                                    _17120 = 0.0;
                                    float _10500;
                                    for (int _17119 = 0; _17119 < _10426; _17120 = _10500, _17119++)
                                    {
                                        float3 _10472 = _10379 + (((_17108 * ((_9515 * _2626[_17119].x) - (_9513 * _2626[_17119].y))) - (_17113 * ((_9513 * _2626[_17119].x) + (_9515 * _2626[_17119].y)))) * _10357);
                                        float3 _10644 = abs(_10472);
                                        float _10646 = _10644.x;
                                        float _10648 = _10644.y;
                                        bool _10649 = _10646 >= _10648;
                                        bool _10657;
                                        if (_10649)
                                        {
                                            _10657 = _10646 >= _10644.z;
                                        }
                                        else
                                        {
                                            _10657 = _10649;
                                        }
                                        float _17121;
                                        float _17126;
                                        float _17131;
                                        int _17136;
                                        if (_10657)
                                        {
                                            bool _10663 = _10472.x > 0.0;
                                            float _17122;
                                            if (_10663)
                                            {
                                                _17122 = -_10472.z;
                                            }
                                            else
                                            {
                                                _17122 = _10472.z;
                                            }
                                            _17136 = _10663 ? 0 : 1;
                                            _17131 = _10646;
                                            _17126 = -_10472.y;
                                            _17121 = _17122;
                                        }
                                        else
                                        {
                                            bool _10683 = _10648 >= _10646;
                                            bool _10691;
                                            if (_10683)
                                            {
                                                _10691 = _10648 >= _10644.z;
                                            }
                                            else
                                            {
                                                _10691 = _10683;
                                            }
                                            float _17123;
                                            float _17128;
                                            float _17133;
                                            int _17138;
                                            if (_10691)
                                            {
                                                bool _10697 = _10472.y > 0.0;
                                                float _17129;
                                                if (_10697)
                                                {
                                                    _17129 = _10472.z;
                                                }
                                                else
                                                {
                                                    _17129 = -_10472.z;
                                                }
                                                _17138 = _10697 ? 2 : 3;
                                                _17133 = _10648;
                                                _17128 = _17129;
                                                _17123 = _10472.x;
                                            }
                                            else
                                            {
                                                bool _10715 = _10472.z > 0.0;
                                                float _17125;
                                                if (_10715)
                                                {
                                                    _17125 = _10472.x;
                                                }
                                                else
                                                {
                                                    _17125 = -_10472.x;
                                                }
                                                _17138 = _10715 ? 4 : 5;
                                                _17133 = _10644.z;
                                                _17128 = -_10472.y;
                                                _17123 = _17125;
                                            }
                                            _17136 = _17138;
                                            _17131 = _17133;
                                            _17126 = _17128;
                                            _17121 = _17123;
                                        }
                                        float2 _10740 = (float2(_17121, _17126) / float2(2.0 * _17131)) + float2(0.5);
                                        _10740.y = 1.0 - _10740.y;
                                        float3 _10496 = float3(fast::clamp(_10335 + (_10740 * float2(0.03125)), _10400, _10406), _10385);
                                        float _17141;
                                        do
                                        {
                                            if (_17136 == 0)
                                            {
                                                _17141 = _2359.sample_compare(_2359Smplr, _10496.xy, _10385);
                                                break;
                                            }
                                            else
                                            {
                                                if (_17136 == 1)
                                                {
                                                    _17141 = _2370.sample_compare(_2370Smplr, _10496.xy, _10385);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_17136 == 2)
                                                    {
                                                        _17141 = _2381.sample_compare(_2381Smplr, _10496.xy, _10385);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_17136 == 3)
                                                        {
                                                            _17141 = _2392.sample_compare(_2392Smplr, _10496.xy, _10385);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_17136 == 4)
                                                            {
                                                                _17141 = _2403.sample_compare(_2403Smplr, _10496.xy, _10385);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _17141 = _2410.sample_compare(_2410Smplr, _10496.xy, _10385);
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
                                        _10500 = _17120 + _17141;
                                    }
                                    _17158 = _17120 / float(_10426);
                                    break;
                                } while(false);
                                if (_17158 <= 0.0)
                                {
                                    _17253 = _16581;
                                    _17252 = _16578;
                                    break;
                                }
                                _17253 = _16581 + ((_10265 * _17100) * _17158);
                                _17252 = _16578 + (((_10265 * _17158) * _16145.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10165 + _3631), _16563)), _16562.w));
                                break;
                            } while(false);
                        }
                        _16580 = _16581;
                        _16577 = _16578;
                    }
                    else
                    {
                        _16580 = float3(0.0);
                        _16577 = float3(0.0);
                    }
                    float3 _16576;
                    float3 _16579;
                    _16579 = _16580;
                    _16576 = _16577;
                    spvUnsafeArray<uint4, 4> _9816;
                    float3 _18072;
                    float3 _18073;
                    for (int _16567 = 0; _16567 < _3039._m0; _16579 = _18073, _16576 = _18072, _16567++)
                    {
                        _9816[0] = _3046._m0[0u];
                        _9816[1] = _3046._m0[1u];
                        _9816[2] = _3046._m0[2u];
                        _9816[3] = _3046._m0[3u];
                        if ((_9816[_16567 >> 7][(_16567 >> 5) & 3] & (1u << uint(_16567 & 31))) != 0u)
                        {
                            float3 _17072;
                            float3 _17073;
                            do
                            {
                                float3 _10866 = _3039._m1[_16567]._m0.xyz - _3626._m0;
                                float _10875 = fast::clamp(1.0 - (length(_10866) / _3039._m1[_16567]._m0.w), 0.0, 1.0);
                                if (_10875 <= 0.0)
                                {
                                    _17073 = _16579;
                                    _17072 = _16576;
                                    break;
                                }
                                float3 _10889 = fast::normalize(_338._m2 * float4(_10866, 0.0)).xyz;
                                float _10904 = dot(_10889, _16563);
                                float _16920;
                                if ((((_1041._m7 & 112) != int(0u)) || ((_1041._m7 & 8) != int(0u))) || (_1041._m14 != 0))
                                {
                                    _16920 = abs(_10904);
                                }
                                else
                                {
                                    _16920 = fast::max(0.0, _10904);
                                }
                                if ((_10875 * _16920) <= 0.0)
                                {
                                    _17073 = _16579;
                                    _17072 = _16576;
                                    break;
                                }
                                float3 _10976 = (_3039._m1[_16567]._m1.xyz * _3039._m1[_16567]._m1.w) * _338._m13;
                                float3 _10989 = powr(fast::max(mix(float3(dot(_10976, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _10976, float3(_338._m14)) * _10875, float3(0.0)), float3(2.2000000476837158203125));
                                float _16978;
                                do
                                {
                                    if (_3039._m1[_16567]._m2.x < 0.0)
                                    {
                                        _16978 = 1.0;
                                        break;
                                    }
                                    float2 _11052 = float2(int2(_2359.get_width(), _2359.get_height()));
                                    float2 _11059 = _3039._m1[_16567]._m2 / _11052;
                                    float3 _11069 = _3626._m0 - _3039._m1[_16567]._m0.xyz;
                                    float _11081 = ((_3039._m1[_16567]._m0.w * 3.0) * (length(_11069) / _3039._m1[_16567]._m0.w)) * 0.004999999888241291046142578125;
                                    float3 _11103 = (_3626._m0 + ((_3626._m1 * _11081) * (1.0 - fast::max(dot(_3626._m1, fast::normalize(-_11069)), 0.0)))) - _3039._m1[_16567]._m0.xyz;
                                    float _11109 = length(_11103) / _3039._m1[_16567]._m0.w;
                                    float3 _11240 = abs(_11103);
                                    float _11242 = _11240.x;
                                    float _11244 = _11240.y;
                                    bool _11245 = _11242 >= _11244;
                                    bool _11253;
                                    if (_11245)
                                    {
                                        _11253 = _11242 >= _11240.z;
                                    }
                                    else
                                    {
                                        _11253 = _11245;
                                    }
                                    int _16923;
                                    if (_11253)
                                    {
                                        _16923 = (_11103.x > 0.0) ? 0 : 1;
                                    }
                                    else
                                    {
                                        bool _11279 = _11244 >= _11242;
                                        bool _11287;
                                        if (_11279)
                                        {
                                            _11287 = _11244 >= _11240.z;
                                        }
                                        else
                                        {
                                            _11287 = _11279;
                                        }
                                        int _16925;
                                        if (_11287)
                                        {
                                            _16925 = (_11103.y > 0.0) ? 2 : 3;
                                        }
                                        else
                                        {
                                            _16925 = (_11103.z > 0.0) ? 4 : 5;
                                        }
                                        _16923 = _16925;
                                    }
                                    float3 _16928;
                                    float3 _16933;
                                    if (_16923 == 0)
                                    {
                                        _16933 = float3(0.0, -1.0, 0.0);
                                        _16928 = float3(0.0, 0.0, -1.0);
                                    }
                                    else
                                    {
                                        float3 _16929;
                                        float3 _16934;
                                        if (_16923 == 1)
                                        {
                                            _16934 = float3(0.0, -1.0, 0.0);
                                            _16929 = float3(0.0, 0.0, 1.0);
                                        }
                                        else
                                        {
                                            float3 _16930;
                                            float3 _16935;
                                            if (_16923 == 2)
                                            {
                                                _16935 = float3(0.0, 0.0, 1.0);
                                                _16930 = float3(1.0, 0.0, 0.0);
                                            }
                                            else
                                            {
                                                bool _11351 = _16923 == 3;
                                                float3 _16931;
                                                if (_11351)
                                                {
                                                    _16931 = float3(1.0, 0.0, 0.0);
                                                }
                                                else
                                                {
                                                    _16931 = select(float3(-1.0, 0.0, 0.0), float3(1.0, 0.0, 0.0), bool3(_16923 == 4));
                                                }
                                                _16935 = select(float3(0.0, -1.0, 0.0), float3(0.0, 0.0, -1.0), bool3(_11351));
                                                _16930 = _16931;
                                            }
                                            _16934 = _16935;
                                            _16929 = _16930;
                                        }
                                        _16933 = _16934;
                                        _16928 = _16929;
                                    }
                                    float2 _11121 = float2(0.5) / _11052;
                                    float2 _11124 = _11059 + _11121;
                                    float2 _11130 = (_11059 + float2(0.03125)) - _11121;
                                    float _11137 = _10875 * fast::clamp(1.0 - (_3636 * 0.00048828125), 0.0, 1.0);
                                    int _16938;
                                    if (_11137 > 0.300000011920928955078125)
                                    {
                                        _16938 = 1;
                                    }
                                    else
                                    {
                                        _16938 = (_11137 > 0.100000001490116119384765625) ? 2 : 4;
                                    }
                                    int _11150 = max(1, (_338._m18 / _16938));
                                    float _16940;
                                    _16940 = 0.0;
                                    float _11224;
                                    for (int _16939 = 0; _16939 < _11150; _16940 = _11224, _16939++)
                                    {
                                        float3 _11196 = _11103 + (((_16928 * ((_9515 * _2626[_16939].x) - (_9513 * _2626[_16939].y))) - (_16933 * ((_9513 * _2626[_16939].x) + (_9515 * _2626[_16939].y)))) * _11081);
                                        float3 _11368 = abs(_11196);
                                        float _11370 = _11368.x;
                                        float _11372 = _11368.y;
                                        bool _11373 = _11370 >= _11372;
                                        bool _11381;
                                        if (_11373)
                                        {
                                            _11381 = _11370 >= _11368.z;
                                        }
                                        else
                                        {
                                            _11381 = _11373;
                                        }
                                        float _16941;
                                        float _16946;
                                        float _16951;
                                        int _16956;
                                        if (_11381)
                                        {
                                            bool _11387 = _11196.x > 0.0;
                                            float _16942;
                                            if (_11387)
                                            {
                                                _16942 = -_11196.z;
                                            }
                                            else
                                            {
                                                _16942 = _11196.z;
                                            }
                                            _16956 = _11387 ? 0 : 1;
                                            _16951 = _11370;
                                            _16946 = -_11196.y;
                                            _16941 = _16942;
                                        }
                                        else
                                        {
                                            bool _11407 = _11372 >= _11370;
                                            bool _11415;
                                            if (_11407)
                                            {
                                                _11415 = _11372 >= _11368.z;
                                            }
                                            else
                                            {
                                                _11415 = _11407;
                                            }
                                            float _16943;
                                            float _16948;
                                            float _16953;
                                            int _16958;
                                            if (_11415)
                                            {
                                                bool _11421 = _11196.y > 0.0;
                                                float _16949;
                                                if (_11421)
                                                {
                                                    _16949 = _11196.z;
                                                }
                                                else
                                                {
                                                    _16949 = -_11196.z;
                                                }
                                                _16958 = _11421 ? 2 : 3;
                                                _16953 = _11372;
                                                _16948 = _16949;
                                                _16943 = _11196.x;
                                            }
                                            else
                                            {
                                                bool _11439 = _11196.z > 0.0;
                                                float _16945;
                                                if (_11439)
                                                {
                                                    _16945 = _11196.x;
                                                }
                                                else
                                                {
                                                    _16945 = -_11196.x;
                                                }
                                                _16958 = _11439 ? 4 : 5;
                                                _16953 = _11368.z;
                                                _16948 = -_11196.y;
                                                _16943 = _16945;
                                            }
                                            _16956 = _16958;
                                            _16951 = _16953;
                                            _16946 = _16948;
                                            _16941 = _16943;
                                        }
                                        float2 _11464 = (float2(_16941, _16946) / float2(2.0 * _16951)) + float2(0.5);
                                        _11464.y = 1.0 - _11464.y;
                                        float3 _11220 = float3(fast::clamp(_11059 + (_11464 * float2(0.03125)), _11124, _11130), _11109);
                                        float _16961;
                                        do
                                        {
                                            if (_16956 == 0)
                                            {
                                                _16961 = _2359.sample_compare(_2359Smplr, _11220.xy, _11109);
                                                break;
                                            }
                                            else
                                            {
                                                if (_16956 == 1)
                                                {
                                                    _16961 = _2370.sample_compare(_2370Smplr, _11220.xy, _11109);
                                                    break;
                                                }
                                                else
                                                {
                                                    if (_16956 == 2)
                                                    {
                                                        _16961 = _2381.sample_compare(_2381Smplr, _11220.xy, _11109);
                                                        break;
                                                    }
                                                    else
                                                    {
                                                        if (_16956 == 3)
                                                        {
                                                            _16961 = _2392.sample_compare(_2392Smplr, _11220.xy, _11109);
                                                            break;
                                                        }
                                                        else
                                                        {
                                                            if (_16956 == 4)
                                                            {
                                                                _16961 = _2403.sample_compare(_2403Smplr, _11220.xy, _11109);
                                                                break;
                                                            }
                                                            else
                                                            {
                                                                _16961 = _2410.sample_compare(_2410Smplr, _11220.xy, _11109);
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
                                        _11224 = _16940 + _16961;
                                    }
                                    _16978 = _16940 / float(_11150);
                                    break;
                                } while(false);
                                if (_16978 <= 0.0)
                                {
                                    _17073 = _16579;
                                    _17072 = _16576;
                                    break;
                                }
                                _17073 = _16579 + ((_10989 * _16920) * _16978);
                                _17072 = _16576 + (((_10989 * _16978) * _16145.xyz) * powr(fast::max(0.0, dot(fast::normalize(_10889 + _3631), _16563)), _16562.w));
                                break;
                            } while(false);
                            _18073 = _17073;
                            _18072 = _17072;
                        }
                        else
                        {
                            _18073 = _16579;
                            _18072 = _16576;
                        }
                    }
                    float3 _16630;
                    do
                    {
                        float4 _11640 = _1465.sample(_1465Smplr, _3626._m7);
                        float3 _11648 = ((_11640.xyz * 2.0) - float3(1.0)) * _338._m15;
                        float _11566 = length(_11648);
                        if (_11566 == 0.0)
                        {
                            _16630 = _16579;
                            break;
                        }
                        float _11592 = _11566 * ((dot(_3626._m3, fast::normalize(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz) * _11648)) < (-0.25)) ? 0.25 : 1.0);
                        if (_11592 == 0.0)
                        {
                            _16630 = _16579;
                            break;
                        }
                        float3 _11608 = (_3626._m0 * 0.0500000007450580596923828125) + float3(float(_338._m11) * 0.0005000000237487256526947021484375);
                        float3 _11663 = floor(_11608);
                        float3 _11666 = _11608 - _11663;
                        float3 _11674 = (_11666 * _11666) * (float3(3.0) - (_11666 * 2.0));
                        float3 _11748 = fract(_11663 * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11757 = _11748 + float3(dot(_11748, _11748.yxz + float3(19.1900005340576171875)));
                        float _11759 = _11757.x;
                        float _11761 = _11757.y;
                        float _11764 = _11757.z;
                        float3 _11791 = fract((_11663 + float3(1.0, 0.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11800 = _11791 + float3(dot(_11791, _11791.yxz + float3(19.1900005340576171875)));
                        float _11802 = _11800.x;
                        float _11804 = _11800.y;
                        float _11807 = _11800.z;
                        float _11688 = _11674.x;
                        float3 _11834 = fract((_11663 + float3(0.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11843 = _11834 + float3(dot(_11834, _11834.yxz + float3(19.1900005340576171875)));
                        float _11845 = _11843.x;
                        float _11847 = _11843.y;
                        float _11850 = _11843.z;
                        float3 _11877 = fract((_11663 + float3(1.0, 0.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11886 = _11877 + float3(dot(_11877, _11877.yxz + float3(19.1900005340576171875)));
                        float _11888 = _11886.x;
                        float _11890 = _11886.y;
                        float _11893 = _11886.z;
                        float _11706 = _11674.z;
                        float3 _11920 = fract((_11663 + float3(0.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11929 = _11920 + float3(dot(_11920, _11920.yxz + float3(19.1900005340576171875)));
                        float _11931 = _11929.x;
                        float _11933 = _11929.y;
                        float _11936 = _11929.z;
                        float3 _11963 = fract((_11663 + float3(1.0, 1.0, 0.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _11972 = _11963 + float3(dot(_11963, _11963.yxz + float3(19.1900005340576171875)));
                        float _11974 = _11972.x;
                        float _11976 = _11972.y;
                        float _11979 = _11972.z;
                        float3 _12006 = fract((_11663 + float3(0.0, 1.0, 1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12015 = _12006 + float3(dot(_12006, _12006.yxz + float3(19.1900005340576171875)));
                        float _12017 = _12015.x;
                        float _12019 = _12015.y;
                        float _12022 = _12015.z;
                        float3 _12049 = fract((_11663 + float3(1.0)) * float3(0.103100001811981201171875, 0.113689996302127838134765625, 0.13786999881267547607421875));
                        float3 _12058 = _12049 + float3(dot(_12049, _12049.yxz + float3(19.1900005340576171875)));
                        float _12060 = _12058.x;
                        float _12062 = _12058.y;
                        float _12065 = _12058.z;
                        float _11743 = mix(mix(mix(dot(_11666, float3(-1.0) + (fract(float3((_11759 + _11761) * _11764, (_11759 + _11764) * _11761, (_11761 + _11764) * _11759)) * 2.0)), dot(_11666 - float3(1.0, 0.0, 0.0), float3(-1.0) + (fract(float3((_11802 + _11804) * _11807, (_11802 + _11807) * _11804, (_11804 + _11807) * _11802)) * 2.0)), _11688), mix(dot(_11666 - float3(0.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11845 + _11847) * _11850, (_11845 + _11850) * _11847, (_11847 + _11850) * _11845)) * 2.0)), dot(_11666 - float3(1.0, 0.0, 1.0), float3(-1.0) + (fract(float3((_11888 + _11890) * _11893, (_11888 + _11893) * _11890, (_11890 + _11893) * _11888)) * 2.0)), _11688), _11706), mix(mix(dot(_11666 - float3(0.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11931 + _11933) * _11936, (_11931 + _11936) * _11933, (_11933 + _11936) * _11931)) * 2.0)), dot(_11666 - float3(1.0, 1.0, 0.0), float3(-1.0) + (fract(float3((_11974 + _11976) * _11979, (_11974 + _11979) * _11976, (_11976 + _11979) * _11974)) * 2.0)), _11688), mix(dot(_11666 - float3(0.0, 1.0, 1.0), float3(-1.0) + (fract(float3((_12017 + _12019) * _12022, (_12017 + _12022) * _12019, (_12019 + _12022) * _12017)) * 2.0)), dot(_11666 - float3(1.0), float3(-1.0) + (fract(float3((_12060 + _12062) * _12065, (_12060 + _12065) * _12062, (_12062 + _12065) * _12060)) * 2.0)), _11688), _11706), _11674.y);
                        _16630 = _16579 + fast::max(float3(0.0), ((_9972 + _16579) * _11592) * fast::clamp(powr(1.019999980926513671875 - abs(_11743), 5.0), 0.0, 1.0));
                        break;
                    } while(false);
                    bool _12110 = (_1041._m7 & 112) != int(0u);
                    bool _12114 = (_1041._m7 & 8) != int(0u);
                    bool _12117 = _1041._m14 != 0;
                    float3 _16632;
                    float3 _16633;
                    _16633 = _16630;
                    _16632 = _16576;
                    float3 _18086;
                    float3 _18087;
                    float _18232;
                    float _16833;
                    for (int _16631 = 0; _16631 < _338._m27; _16833 = _18232, _16633 = _18087, _16632 = _18086, _16631++)
                    {
                        float3 _12137 = fast::normalize(_338._m2 * float4(_338._m29[_16631]._m0.xyz, 0.0)).xyz;
                        float _12141 = dot(_12137, _16563);
                        float _16801;
                        if ((_12110 || _12114) || _12117)
                        {
                            _16801 = abs(_12141);
                        }
                        else
                        {
                            _16801 = fast::max(0.0, _12141);
                        }
                        if (_16801 <= 0.0)
                        {
                            _18232 = _16833;
                            _18087 = _16633;
                            _18086 = _16632;
                            continue;
                        }
                        float _16849;
                        if (_338._m29[_16631]._m5 > 0.0)
                        {
                            float _12256 = mix(1.0, _1814.sample(_1814Smplr, (((_3626._m0.xy + (_338._m41.xy * (_338._m41.z - _3626._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_16631]._m5 * fast::clamp(1.0 - ((_3626._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                            if (_12256 <= 0.0)
                            {
                                _18232 = _16833;
                                _18087 = _16633;
                                _18086 = _16632;
                                continue;
                            }
                            _16849 = _12256;
                        }
                        else
                        {
                            _16849 = 1.0;
                        }
                        float _16828;
                        do
                        {
                            if (_338._m29[_16631]._m3 == 0)
                            {
                                _16828 = 1.0;
                                break;
                            }
                            float2 _12308 = float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy);
                            bool _16820;
                            float _16829;
                            int _16804 = 0;
                            for (;;)
                            {
                                if (_16804 < _338._m29[_16631]._m3)
                                {
                                    int _12391 = _16804 / 4;
                                    int _12393 = spvSMod(_16804, 4);
                                    float4 _12409 = _338._m29[_16631]._m7[_16804] * float4(_3626._m0 + (_9918 * _338._m29[_16631]._m2[_12391][_12393]), 1.0);
                                    float _12412 = _12409.x * 0.5;
                                    float _12413 = _12412 + 0.5;
                                    float _12416 = _12409.y * 0.5;
                                    float _12417 = 0.5 - _12416;
                                    float _12419 = _12409.z;
                                    float3 _12420 = float3(_12413, _12417, _12419);
                                    float _12436 = _12308.x * 2.0;
                                    float _12437 = fast::min(fast::min(_12413, _12417), fast::min(0.5 - _12412, _12416 + 0.5)) - _12436;
                                    if ((isunordered(_12437, 0.0) || _12437 < 0.0))
                                    {
                                        _16804++;
                                        continue;
                                    }
                                    float _12485 = float(_338._m29[_16631]._m4 + _16804);
                                    int _16805;
                                    float _16806;
                                    _16806 = 0.0;
                                    _16805 = -1;
                                    float _16827;
                                    for (; _16805 <= 1; _16806 = _16827, _16805++)
                                    {
                                        _16827 = _16806;
                                        for (int _16825 = -1; _16825 <= 1; )
                                        {
                                            float4 _12512 = float4(_12420.xy + (float2(float(_16805), float(_16825)) * _12308), _12485, _12419);
                                            _16827 += _1929.sample_compare(_1929Smplr, _12512.xy, uint(rint(_12512.z)), _12419);
                                            _16825++;
                                            continue;
                                        }
                                    }
                                    float _12526 = _16806 * 0.111111111938953399658203125;
                                    int _12457 = _16804 + 1;
                                    bool _12463 = _338._m29[_16631]._m6 > 0.0;
                                    float _16807;
                                    if ((_12457 == _338._m29[_16631]._m3) && _12463)
                                    {
                                        _16807 = mix(1.0, _12526, fast::clamp(_12437 / _338._m29[_16631]._m6, 0.0, 1.0));
                                    }
                                    else
                                    {
                                        _16807 = _12526;
                                    }
                                    float _12333 = _12437 * 10.0;
                                    bool _12335 = _12333 < 1.0;
                                    bool _12342;
                                    if (_12335)
                                    {
                                        _12342 = _12457 < _338._m29[_16631]._m3;
                                    }
                                    else
                                    {
                                        _12342 = _12335;
                                    }
                                    float _16817;
                                    if (_12342)
                                    {
                                        float4 _12551 = _338._m29[_16631]._m7[_12457] * float4(_3626._m0 + (_9918 * _338._m29[_16631]._m2[_12457 / 4][spvSMod(_12457, 4)]), 1.0);
                                        float _12554 = _12551.x * 0.5;
                                        float _12555 = _12554 + 0.5;
                                        float _12558 = _12551.y * 0.5;
                                        float _12559 = 0.5 - _12558;
                                        float _12561 = _12551.z;
                                        float3 _12562 = float3(_12555, _12559, _12561);
                                        float _12579 = fast::min(fast::min(_12555, _12559), fast::min(0.5 - _12554, _12558 + 0.5)) - _12436;
                                        float _16818;
                                        if (_12579 >= 0.0)
                                        {
                                            float _12627 = float(_338._m29[_16631]._m4 + _12457);
                                            int _16812;
                                            float _16813;
                                            _16813 = 0.0;
                                            _16812 = -1;
                                            float _16824;
                                            for (; _16812 <= 1; _16813 = _16824, _16812++)
                                            {
                                                _16824 = _16813;
                                                for (int _16822 = -1; _16822 <= 1; )
                                                {
                                                    float4 _12654 = float4(_12562.xy + (float2(float(_16812), float(_16822)) * _12308), _12627, _12561);
                                                    _16824 += _1929.sample_compare(_1929Smplr, _12654.xy, uint(rint(_12654.z)), _12561);
                                                    _16822++;
                                                    continue;
                                                }
                                            }
                                            float _12668 = _16813 * 0.111111111938953399658203125;
                                            float _16814;
                                            if (((_16804 + 2) == _338._m29[_16631]._m3) && _12463)
                                            {
                                                _16814 = mix(1.0, _12668, fast::clamp(_12579 / _338._m29[_16631]._m6, 0.0, 1.0));
                                            }
                                            else
                                            {
                                                _16814 = _12668;
                                            }
                                            _16818 = mix(_16814, _16807, _12333);
                                        }
                                        else
                                        {
                                            float _16819;
                                            if (_12463)
                                            {
                                                _16819 = mix(1.0, _16807, _12333);
                                            }
                                            else
                                            {
                                                _16819 = _16807;
                                            }
                                            _16818 = _16819;
                                        }
                                        _16817 = _16818;
                                    }
                                    else
                                    {
                                        _16817 = _16807;
                                    }
                                    _16829 = _16817;
                                    _16820 = true;
                                    break;
                                }
                                else
                                {
                                    _16829 = _16833;
                                    _16820 = false;
                                    break;
                                }
                            }
                            if (_16820)
                            {
                                _16828 = _16829;
                                break;
                            }
                            _16828 = 1.0;
                            break;
                        } while(false);
                        float _12183 = _16849 * _16828;
                        if (_12183 <= 0.0)
                        {
                            _18232 = _16828;
                            _18087 = _16633;
                            _18086 = _16632;
                            continue;
                        }
                        float3 _12688 = (_338._m29[_16631]._m1.xyz * _338._m29[_16631]._m1.w) * _338._m13;
                        float3 _12701 = powr(fast::max(mix(float3(dot(_12688, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _12688, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125));
                        _18232 = _16828;
                        _18087 = _16633 + ((_12701 * _16801) * _12183);
                        _18086 = _16632 + (((_12701 * _12183) * _16145.xyz) * powr(fast::max(0.0, dot(fast::normalize(_12137 + _3631), _16563)), _16562.w));
                    }
                    _16640 = _16632;
                    _16635 = _16633;
                    _16634 = _9972;
                }
                else
                {
                    _16640 = float3(0.0);
                    _16635 = float3(0.0);
                    _16634 = float3(0.0);
                }
                float3 _16649;
                float3 _16650;
                float3 _16651;
                if (_9501 > 0.0)
                {
                    float3 _9539 = float3(_9501);
                    bool _12753;
                    if (_3646)
                    {
                        _12753 = (_1041._m7 & 120) == 0;
                    }
                    else
                    {
                        _12753 = _3646;
                    }
                    float3 _12756 = fast::normalize(_3626._m1);
                    float3 _16637;
                    _16637 = float3(0.0);
                    float3 _18088;
                    for (int _16636 = 0; _16636 < _338._m27; _16637 = _18088, _16636++)
                    {
                        float _12769 = dot(_338._m29[_16636]._m0.xyz, _12756);
                        float _16779;
                        if (_12753)
                        {
                            _16779 = fast::max(0.0, _12769);
                        }
                        else
                        {
                            _16779 = abs(_12769);
                        }
                        if (_16779 <= 0.0)
                        {
                            _18088 = _16637;
                            continue;
                        }
                        float _16781;
                        if (_338._m29[_16636]._m5 > 0.0)
                        {
                            _16781 = mix(1.0, _1814.sample(_1814Smplr, (((_3626._m0.xy + (_338._m41.xy * (_338._m41.z - _3626._m0.z))) - _338._m40.xy) * _338._m40.zw), level(0.0)).x, _338._m29[_16636]._m5 * fast::clamp(1.0 - ((_3626._m0.z - _338._m41.z) * _338._m41.w), 0.0, 1.0));
                        }
                        else
                        {
                            _16781 = 1.0;
                        }
                        float _16794;
                        if (_16781 > 0.0)
                        {
                            float _16784;
                            do
                            {
                                int _12885 = _338._m29[_16636]._m3 - 1;
                                if (_12885 < 0)
                                {
                                    _16784 = 1.0;
                                    break;
                                }
                                float4 _12966 = _338._m29[_16636]._m7[_12885] * float4(_3626._m0 + (_12756 * _338._m29[_16636]._m2[_12885 / 4][spvSMod(_12885, 4)]), 1.0);
                                float _12969 = _12966.x * 0.5;
                                float _12970 = _12969 + 0.5;
                                float _12973 = _12966.y * 0.5;
                                float _12974 = 0.5 - _12973;
                                float _12976 = _12966.z;
                                float _12994 = fast::min(fast::min(_12970, _12974), fast::min(0.5 - _12969, _12973 + 0.5)) - ((float2(1.0) / float2(int3(_1929.get_width(), _1929.get_height(), _1929.get_array_size()).xy)).x * 2.0);
                                if ((isunordered(_12994, 0.0) || _12994 < 0.0))
                                {
                                    _16784 = 1.0;
                                    break;
                                }
                                float4 _12921 = float4(_12970, _12974, float(_338._m29[_16636]._m4 + _12885), _12976);
                                float _12923 = _1929.sample_compare(_1929Smplr, _12921.xy, uint(rint(_12921.z)), _12976);
                                float _16783;
                                if (_338._m29[_16636]._m6 > 0.0)
                                {
                                    _16783 = mix(1.0, _12923, fast::clamp(_12994 / _338._m29[_16636]._m6, 0.0, 1.0));
                                }
                                else
                                {
                                    _16783 = _12923;
                                }
                                _16784 = _16783;
                                break;
                            } while(false);
                            _16794 = _16781 * _16784;
                        }
                        else
                        {
                            _16794 = _16781;
                        }
                        float3 _13016 = (_338._m29[_16636]._m1.xyz * _338._m29[_16636]._m1.w) * _338._m13;
                        _18088 = _16637 + ((powr(fast::max(mix(float3(dot(_13016, float3(0.2125999927520751953125, 0.715200006961822509765625, 0.072200000286102294921875))), _13016, float3(_338._m14)), float3(0.0)), float3(2.2000000476837158203125)) * _16779) * _16794);
                    }
                    _16651 = mix(_16634, _3626._m9, _9539);
                    _16650 = mix(_16635, _3626._m10 + _16637, _9539);
                    _16649 = _16640 * (1.0 - _9501);
                }
                else
                {
                    _16651 = _16634;
                    _16650 = _16635;
                    _16649 = _16640;
                }
                float _16702;
                do
                {
                    if (_338._m42.x <= 0.0)
                    {
                        _16702 = 1.0;
                        break;
                    }
                    float _16698;
                    if (gl_FragCoord.z >= 0.89999997615814208984375)
                    {
                        _16698 = (gl_FragCoord.z - 0.89999997615814208984375) * 10.0;
                    }
                    else
                    {
                        _16698 = gl_FragCoord.z;
                    }
                    float _13085 = (_338._m9.x * _338._m9.y) / ((_16698 * (_338._m9.y - _338._m9.x)) + _338._m9.x);
                    int2 _13088 = int2(_1542.get_width(), _1542.get_height());
                    float2 _13100 = ((gl_FragCoord.xy / float2(_338._m0.zw)) * float2(_13088)) - float2(0.5);
                    int2 _13103 = int2(floor(_13100));
                    float2 _13107 = _13100 - float2(_13103);
                    float _13110 = (0.02999999932944774627685546875 * _13085) + 0.0500000007450580596923828125;
                    float _16700;
                    float _16701;
                    _16701 = 0.0;
                    _16700 = 0.0;
                    for (int _16699 = 0; _16699 < 4; )
                    {
                        int2 _13120 = int2(_16699 & 1, _16699 >> 1);
                        float4 _13130 = _1542.read(uint2(clamp(_13103 + _13120, int2(0), _13088 - int2(1))), 0);
                        float2 _13137 = mix(float2(1.0) - _13107, _13107, float2(_13120));
                        float _13143 = (_13130.y - _13085) / _13110;
                        float _13153 = 1.0 + (_13143 * _13143);
                        float _13159 = ((_13137.x * _13137.y) + 0.001000000047497451305389404296875) / (_13153 * _13153);
                        _16701 += _13159;
                        _16700 += (_13130.x * _13159);
                        _16699++;
                        continue;
                    }
                    _16702 = _16700 / _16701;
                    break;
                } while(false);
                float4 _3947 = out.m_3620;
                float3 _13198 = powr(fast::max((powr(fast::max(_3947.xyz, float3(0.0)), float3(2.2000000476837158203125)) * mix(float3(1.0), ((_16651 * (1.0 - (in.m_3456 * _338._m16))) * _16702) + _16650, float3(_1041._m19))) + (_16649 * _1041._m19), float3(0.0)), float3(0.4545454680919647216796875));
                out.m_3620.x = _13198.x;
                out.m_3620.y = _13198.y;
                out.m_3620.z = _13198.z;
            }
            if ((_1041._m14 & 262144) == 262144)
            {
                float4 _3973 = out.m_3620;
                float3 _3975 = _3973.xyz + (_16434.xyz * _1041._m20);
                out.m_3620.x = _3975.x;
                out.m_3620.y = _3975.y;
                out.m_3620.z = _3975.z;
            }
            float4 _3983 = out.m_3620;
            float4 _16777;
            do
            {
                float _13331 = _338._m6.w * _338._m34;
                float3 _13405 = transpose(float3x3(_338._m2[0].xyz, _338._m2[1].xyz, _338._m2[2].xyz)) * _338._m2[3].xyz;
                float3 _13406 = -_13405;
                float _13358 = _13406.z;
                float _13362 = fast::min(_13358, _3626._m0.z);
                float _13366 = fast::max(_13358, _3626._m0.z);
                float _13369 = _13366 - _13362;
                float _16754;
                if (_13369 > 1.0)
                {
                    _16754 = ((fast::min(_13366, _338._m35) - fast::min(_13362, _338._m35)) + (_338._m37 * (exp((-fast::max(fast::max(_13362, _338._m35) - _338._m35, 0.0)) / _338._m37) - exp((-fast::max(fast::max(_13366, _338._m35) - _338._m35, 0.0)) / _338._m37)))) / _13369;
                }
                else
                {
                    _16754 = exp((-fast::max((0.5 * (_13362 + _13366)) - _338._m35, 0.0)) / _338._m37);
                }
                float _13345 = _13331 * smoothstep(_338._m7.x, fast::max(_338._m7.y, _338._m7.x + 1.0), _3636 * mix(_16754, 1.0, _338._m36));
                float _16759;
                do
                {
                    if (_338._m6.w <= 0.0)
                    {
                        _16759 = 0.0;
                        break;
                    }
                    float _16755;
                    do
                    {
                        if (_338._m28.y <= 0.0)
                        {
                            _16755 = 0.0;
                            break;
                        }
                        _16755 = smoothstep(_338._m28.x, fast::max(_338._m28.y, _338._m28.x + 1.0), distance(_13406, _3626._m0));
                        break;
                    } while(false);
                    float _16758;
                    do
                    {
                        if (_338._m7.w <= 0.0)
                        {
                            _16758 = 0.0;
                            break;
                        }
                        float _16757;
                        _16757 = 0.0;
                        for (int _16756 = 0; _16756 < 16; )
                        {
                            float2 _13573 = mix(_13406.xy, _3626._m0.xy, float2((float(_16756) + 0.5) * 0.0625));
                            float2 _13584 = fast::min(_13573 - _338._m8.xy, _338._m8.zw - _13573);
                            _16757 += (1.0 - smoothstep(0.0, _338._m7.w, fast::min(_13584.x, _13584.y)));
                            _16756++;
                            continue;
                        }
                        _16758 = 1.0 - exp(-(((_16757 * 0.375) * distance(_13406.xy, _3626._m0.xy)) / _338._m7.w));
                        break;
                    } while(false);
                    _16759 = _338._m6.w * fast::max(_16755, _16758);
                    break;
                } while(false);
                float _16766;
                if ((_1041._m14 & 16777216) == 16777216)
                {
                    _16766 = 1.0 - smoothstep(_1041._m24, _1041._m25, _3636);
                }
                else
                {
                    _16766 = 1.0;
                }
                if ((_1041._m14 & 67108864) == 67108864)
                {
                    float3 _13240 = mix(_3983.xyz, _338._m6.xyz, float3(_13345));
                    float4 _16385;
                    _16385.x = _13240.x;
                    _16385.y = _13240.y;
                    _16385.z = _13240.z;
                    float3 _13624 = fast::normalize(_3626._m0 + _13405);
                    float4 _13658 = _911.sample(_911Smplr, float3(-_13624.x, _13624.yz));
                    float _13681 = fast::max(dot(_13624, _338._m31.xyz), 0.0);
                    float _13685 = 1.0 - abs(_13624.z);
                    float _16772;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _16772 = 0.0;
                            break;
                        }
                        float3 _13740 = fast::normalize(_13624);
                        float _13742 = _13740.z;
                        float _16771;
                        if (_13742 > 0.0)
                        {
                            _16771 = fast::clamp((fast::max(_338._m35 - _13358, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_13358, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_13742 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16771 = 1.0;
                        }
                        _16772 = (_13331 * (1.0 - smoothstep(0.0, _338._m7.z, _13742))) * mix(_16771, 1.0, _338._m36);
                        break;
                    } while(false);
                    _16777 = float4(mix(_16385.xyz, mix((_13658.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_13681 * _13681) * _13681) * _13681) * _13685) * _13685) + (0.5 * powr(_13681, 64.0)))), _338._m6.xyz, float3(fast::max(_16772, _338._m6.w * _338._m30.w))), float3(_16759)), _3983.w * _16766);
                    break;
                }
                float4 _16778;
                if (_1041._m26 < 0.0)
                {
                    if (_16766 < 0.5)
                    {
                        discard_fragment();
                    }
                    float3 _13281 = mix(_3983.xyz, _338._m6.xyz, float3(_13345));
                    float4 _16407 = _3983;
                    _16407.x = _13281.x;
                    _16407.y = _13281.y;
                    _16407.z = _13281.z;
                    float3 _13825 = fast::normalize(_3626._m0 + _13405);
                    float4 _13859 = _911.sample(_911Smplr, float3(-_13825.x, _13825.yz));
                    float _13882 = fast::max(dot(_13825, _338._m31.xyz), 0.0);
                    float _13886 = 1.0 - abs(_13825.z);
                    float _16768;
                    do
                    {
                        if (_338._m7.z <= 0.0)
                        {
                            _16768 = 0.0;
                            break;
                        }
                        float3 _13941 = fast::normalize(_13825);
                        float _13943 = _13941.z;
                        float _16767;
                        if (_13943 > 0.0)
                        {
                            _16767 = fast::clamp((fast::max(_338._m35 - _13358, 0.0) + (_338._m37 * exp((-fast::max(fast::max(_13358, _338._m35) - _338._m35, 0.0)) / _338._m37))) / (_13943 * _338._m7.y), 0.0, 1.0);
                        }
                        else
                        {
                            _16767 = 1.0;
                        }
                        _16768 = (_13331 * (1.0 - smoothstep(0.0, _338._m7.z, _13943))) * mix(_16767, 1.0, _338._m36);
                        break;
                    } while(false);
                    float3 _13294 = mix(_16407.xyz, mix((_13859.xyz * _338._m30.xyz) + (_338._m33.xyz * ((((((_13882 * _13882) * _13882) * _13882) * _13886) * _13886) + (0.5 * powr(_13882, 64.0)))), _338._m6.xyz, float3(fast::max(_16768, _338._m6.w * _338._m30.w))), float3(_16759));
                    float4 _16420 = _16407;
                    _16420.x = _13294.x;
                    _16420.y = _13294.y;
                    _16420.z = _13294.z;
                    _16778 = _16420;
                }
                else
                {
                    _16778 = mix(float4(_1041._m26, _1041._m26, _1041._m26, _1041._m27), _3983, float4(((1.0 - _13345) * (1.0 - _16759)) * _16766));
                }
                _16777 = _16778;
                break;
            } while(false);
            out.m_3620 = _16777;
        }
        if (_338._m26 == 1)
        {
            float3 _17571;
            do
            {
                int3 _14070 = clamp(int3(floor(((_3626._m0 - _338._m5._m0.xyz) * float3(0.03125)) + float3(0.001000000047497451305389404296875))), int3(0), int3(_338._m5._m3.xyz) - int3(1));
                int _14097 = (((((_14070.z * int(_338._m5._m3.y)) + _14070.y) * int(_338._m5._m3.x)) + _14070.x) * 2) + 1;
                if (_1391._m0[_14097] < 3)
                {
                    _17571 = float3(0.0, 0.20000000298023223876953125, 1.0);
                    break;
                }
                else
                {
                    if (_1391._m0[_14097] < 6)
                    {
                        _17571 = float3(0.0, 0.800000011920928955078125, 0.100000001490116119384765625);
                        break;
                    }
                    else
                    {
                        if (_1391._m0[_14097] < 9)
                        {
                            _17571 = float3(1.0, 0.60000002384185791015625, 0.0);
                            break;
                        }
                    }
                }
                _17571 = float3(1.0, 0.100000001490116119384765625, 0.0);
                break;
            } while(false);
            out.m_3620.x = _17571.x;
            out.m_3620.y = _17571.y;
            out.m_3620.z = _17571.z;
        }
        break;
    } while(false);
    return out;
}

